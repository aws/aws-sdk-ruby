# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Assurance
  module Types

    # @!attribute [rw] environment_arn
    #   The ARN of the environment that sent the invitation. At most one
    #   active or pending invitation exists for a given account and
    #   environment at a time.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AcceptInvitationInput AWS API Documentation
    #
    class AcceptInvitationInput < Struct.new(
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The lifecycle state of the invitation. ACTIVE when the connection is
    #   live.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AcceptInvitationOutput AWS API Documentation
    #
    class AcceptInvitationOutput < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # You do not have sufficient access to perform this action. This error
    # occurs when the request is unauthenticated, or is authenticated but
    # lacks permission to invoke the operation.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The scored outcome of one member account in an organization
    # assessment. Use it to find the accounts that need remediation.
    #
    # @!attribute [rw] account_id
    #   The AWS account the outcome belongs to.
    #   @return [String]
    #
    # @!attribute [rw] outcome_percentage
    #   The per-account compliance score.
    #   @return [Float]
    #
    # @!attribute [rw] findings_summary
    #   A summary of the findings.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AccountOutcome AWS API Documentation
    #
    class AccountOutcome < Struct.new(
      :account_id,
      :outcome_percentage,
      :findings_summary)
      SENSITIVE = [:findings_summary]
      include Aws::Structure
    end

    # Shows how many calls the agent made to one API action of one AWS
    # service, and how many of those calls succeeded and failed.
    #
    # @!attribute [rw] service
    #   The endpoint name of the AWS service, such as
    #   `dynamodb.amazonaws.com`.
    #   @return [String]
    #
    # @!attribute [rw] api
    #   The name of the API action, such as `PutItem`.
    #   @return [String]
    #
    # @!attribute [rw] success_count
    #   The number of calls to the API action that succeeded.
    #   @return [Integer]
    #
    # @!attribute [rw] failure_count
    #   The number of calls to the API action that failed.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ActionCallDetail AWS API Documentation
    #
    class ActionCallDetail < Struct.new(
      :service,
      :api,
      :success_count,
      :failure_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary view of an annotation returned in list results.
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the annotation belongs to.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The identifier of the evidence the annotation applies to.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   The version number of the evidence the annotation applies to.
    #   @return [Integer]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AnnotationSummary AWS API Documentation
    #
    class AnnotationSummary < Struct.new(
      :environment,
      :evidence_id,
      :evidence_version,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # One `ListAssessments` filter criterion.
    #
    # A result matches if it equals any of the values you give for one
    # attribute, and must match every attribute you name. Repeating an
    # attribute name combines its value lists.
    #
    # @!attribute [rw] name
    #   The assessment attribute to match on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against, compared for exact
    #   equality.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssessmentFilter AWS API Documentation
    #
    class AssessmentFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single journal or audit record produced during an assessment run.
    #
    # @!attribute [rw] record_id
    #   The unique identifier of the journal record.
    #   @return [String]
    #
    # @!attribute [rw] record_type
    #   The kind of journal record.
    #   @return [String]
    #
    # @!attribute [rw] phase
    #   The assessment phase the record belongs to.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the record was created.
    #   @return [Time]
    #
    # @!attribute [rw] content
    #   The payload of the journal record.
    #   @return [String]
    #
    # @!attribute [rw] invocation_id
    #   The identifier of the agent invocation that produced the record.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssessmentJournalRecord AWS API Documentation
    #
    class AssessmentJournalRecord < Struct.new(
      :record_id,
      :record_type,
      :phase,
      :created_at,
      :content,
      :invocation_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The compliance scores for one time bucket.
    #
    # @!attribute [rw] timestamp
    #   The start of the bucket that the point covers. When the response is
    #   the most recent score, this is the time of the assessment that
    #   produced the score.
    #   @return [Time]
    #
    # @!attribute [rw] outcomes
    #   The scores in the bucket. At `FRAMEWORK` aggregation, this list
    #   contains one entry with no `controlId`. At `CONTROL` aggregation, it
    #   contains one entry for each control that has a score in the bucket,
    #   in ascending order of control ID. The list is never empty.
    #   @return [Array<Types::AssessmentOutcomeEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssessmentOutcomeDataPoint AWS API Documentation
    #
    class AssessmentOutcomeDataPoint < Struct.new(
      :timestamp,
      :outcomes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A compliance score in a time bucket.
    #
    # @!attribute [rw] control_id
    #   The control this score is for. Absent at FRAMEWORK level, where the
    #   score spans the framework rather than any one control.
    #   @return [String]
    #
    # @!attribute [rw] outcome_percentage
    #   The compliance score, from 0 to 100.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssessmentOutcomeEntry AWS API Documentation
    #
    class AssessmentOutcomeEntry < Struct.new(
      :control_id,
      :outcome_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary view of an assessment in list results.
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The canonical state of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] outcome_percentage
    #   The numeric percentage score of the assessment outcome.
    #   @return [Float]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the assessment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the assessment was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] trigger
    #   The event that started the assessment: `SCHEDULE`,
    #   `DETECTED_CHANGE`, or `USER_ACTION`. This field is empty for
    #   assessments that ran before this value was available, or if the
    #   value isn't available for your account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssessmentSummary AWS API Documentation
    #
    class AssessmentSummary < Struct.new(
      :assessment_id,
      :framework,
      :framework_version,
      :control_id,
      :project,
      :status,
      :outcome_percentage,
      :created_at,
      :updated_at,
      :trigger)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   The type of principal the permission set is assigned to.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   The unique identifier of the principal the permission set is
    #   assigned to.
    #   @return [String]
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] scopes
    #   The scopes the assignment applies to.
    #   @return [Array<Types::AssignmentScope>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssignPermissionSetInput AWS API Documentation
    #
    class AssignPermissionSetInput < Struct.new(
      :environment_arn,
      :principal_type,
      :principal_id,
      :permission_set_id,
      :scopes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assignment_ids
    #   The unique identifiers of the permission set assignments.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssignPermissionSetOutput AWS API Documentation
    #
    class AssignPermissionSetOutput < Struct.new(
      :assignment_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # A scope entry for permission set assignment.
    #
    # @!attribute [rw] type
    #   The type of the scope entry. Only PROJECT is accepted; to assign
    #   across the whole environment, omit scopes rather than sending
    #   ENVIRONMENT.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The identifier of the scoped resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/AssignmentScope AWS API Documentation
    #
    class AssignmentScope < Struct.new(
      :type,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A requested comment that the operation could not return, along with
    # the reason.
    #
    # @!attribute [rw] key
    #   The identifier of the comment that the operation could not retrieve.
    #   @return [Types::CommentKey]
    #
    # @!attribute [rw] code
    #   The error code. Known values: NOT\_FOUND, ACCESS\_DENIED, THROTTLED,
    #   INTERNAL\_ERROR.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable explanation of why the operation could not return
    #   this comment. Intended for display and logging; match on `code` for
    #   programmatic handling.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetCommentError AWS API Documentation
    #
    class BatchGetCommentError < Struct.new(
      :key,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The comments to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #   @return [Array<Types::CommentKey>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetCommentInput AWS API Documentation
    #
    class BatchGetCommentInput < Struct.new(
      :environment_arn,
      :project,
      :keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] comments
    #   The list of comments.
    #   @return [Array<Types::Comment>]
    #
    # @!attribute [rw] errors
    #   The entries for requested comments that the operation could not
    #   return. Empty when the operation returned all of them; a request in
    #   which every comment failed still succeeds.
    #   @return [Array<Types::BatchGetCommentError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetCommentOutput AWS API Documentation
    #
    class BatchGetCommentOutput < Struct.new(
      :comments,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A requested control that the operation could not return, along with
    # the reason.
    #
    # @!attribute [rw] key
    #   The identifier of the control that the operation could not retrieve.
    #   @return [Types::ControlKey]
    #
    # @!attribute [rw] code
    #   The error code. Known values: NOT\_FOUND, ACCESS\_DENIED, THROTTLED,
    #   INTERNAL\_ERROR.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable explanation of why the operation could not return
    #   this control. Intended for display and logging; match on `code` for
    #   programmatic handling.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetControlError AWS API Documentation
    #
    class BatchGetControlError < Struct.new(
      :key,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The controls to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #   @return [Array<Types::ControlKey>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetControlInput AWS API Documentation
    #
    class BatchGetControlInput < Struct.new(
      :environment_arn,
      :keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] controls
    #   The controls that were successfully retrieved.
    #   @return [Array<Types::Control>]
    #
    # @!attribute [rw] errors
    #   The entries for requested controls that the operation could not
    #   return. Empty when the operation returned all of them; a request in
    #   which every control failed still succeeds.
    #   @return [Array<Types::BatchGetControlError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetControlOutput AWS API Documentation
    #
    class BatchGetControlOutput < Struct.new(
      :controls,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A requested task that the operation could not return, along with the
    # reason.
    #
    # @!attribute [rw] key
    #   The identifier of the task that the operation could not retrieve.
    #   @return [Types::TaskKey]
    #
    # @!attribute [rw] code
    #   The error code. Known values: NOT\_FOUND, ACCESS\_DENIED, THROTTLED,
    #   INTERNAL\_ERROR.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable explanation of why the operation could not return
    #   this task. Intended for display and logging; match on `code` for
    #   programmatic handling.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetTaskError AWS API Documentation
    #
    class BatchGetTaskError < Struct.new(
      :key,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The tasks to retrieve, 1 to 100 per request. Keys must be unique
    #   within a request.
    #   @return [Array<Types::TaskKey>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetTaskInput AWS API Documentation
    #
    class BatchGetTaskInput < Struct.new(
      :environment_arn,
      :project,
      :keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tasks
    #   The list of tasks.
    #   @return [Array<Types::Task>]
    #
    # @!attribute [rw] errors
    #   The entries for requested tasks that the operation could not return.
    #   Empty when the operation returned all of them; a request in which
    #   every task failed still succeeds.
    #   @return [Array<Types::BatchGetTaskError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/BatchGetTaskOutput AWS API Documentation
    #
    class BatchGetTaskOutput < Struct.new(
      :tasks,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A partial streamed chunk of assistant output.
    #
    # @!attribute [rw] message
    #   The chunk text content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatChunkEvent AWS API Documentation
    #
    class ChatChunkEvent < Struct.new(
      :message,
      :event_type)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # Event carrying an error that occurred mid-stream.
    #
    # @!attribute [rw] message
    #   The error message text.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatErrorEvent AWS API Documentation
    #
    class ChatErrorEvent < Struct.new(
      :message,
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] message
    #   The chat message to send to the AWS Assurance agent.
    #   @return [String]
    #
    # @!attribute [rw] session_id
    #   The session to continue. Pass the `sessionId` returned by a previous
    #   `Chat` call to continue that session. If you omit it, AWS Assurance
    #   starts a new session. If the session doesn't exist or has expired,
    #   the operation returns `ResourceNotFoundException`. If the format
    #   isn't valid, the operation returns `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] expected_sequence_number
    #   The sequence number of the last message you received. If the service
    #   detects a more recent sequence number, the request fails with
    #   `ConflictException`, indicating a concurrent update.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatInput AWS API Documentation
    #
    class ChatInput < Struct.new(
      :message,
      :session_id,
      :environment_arn,
      :expected_sequence_number)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # A single message in a chat session.
    #
    # @!attribute [rw] author
    #   The principal that authored the message.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The message text content.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the message was created.
    #   @return [Time]
    #
    # @!attribute [rw] sequence_number
    #   The position of this message in the session's sequence.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatMessage AWS API Documentation
    #
    class ChatMessage < Struct.new(
      :author,
      :content,
      :created_at,
      :sequence_number)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # @!attribute [rw] event_stream
    #   The stream of chat events returned by the agent.
    #   @return [Types::ChatEventStream]
    #
    # @!attribute [rw] session_id
    #   The ID of the session. If you omitted `sessionId` in the request,
    #   use this value to continue the session in subsequent calls.
    #   @return [String]
    #
    # @!attribute [rw] sequence_number
    #   The updated sequence number for this session. Pass this value as
    #   `expectedSequenceNumber` on your next call.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatOutput AWS API Documentation
    #
    class ChatOutput < Struct.new(
      :event_stream,
      :session_id,
      :sequence_number)
      SENSITIVE = []
      include Aws::Structure
    end

    # Event marking completion of the assistant response.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatResponseEvent AWS API Documentation
    #
    class ChatResponseEvent < Struct.new(
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a chat session in list results.
    #
    # @!attribute [rw] session_id
    #   The identifier of the chat session.
    #   @return [String]
    #
    # @!attribute [rw] last_message_at
    #   The timestamp of the most recent message in the session.
    #   @return [Time]
    #
    # @!attribute [rw] sequence_number
    #   The current sequence number for the session.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatSessionSummary AWS API Documentation
    #
    class ChatSessionSummary < Struct.new(
      :session_id,
      :last_message_at,
      :sequence_number)
      SENSITIVE = []
      include Aws::Structure
    end

    # Event emitted when the agent calls a tool.
    #
    # @!attribute [rw] message
    #   The tool call message content.
    #   @return [String]
    #
    # @!attribute [rw] event_description
    #   A human-readable description of the tool invocation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatToolCallEvent AWS API Documentation
    #
    class ChatToolCallEvent < Struct.new(
      :message,
      :event_description,
      :event_type)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # Full comment structure returned in responses.
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the comment belongs to.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The free-text content of the comment.
    #   @return [String]
    #
    # @!attribute [rw] added_by
    #   The identity of the principal who added the comment.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the comment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the comment was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Comment AWS API Documentation
    #
    class Comment < Struct.new(
      :environment,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :comment_id,
      :content,
      :added_by,
      :created_at,
      :updated_at)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # One `ListComments` filter criterion.
    #
    # A result matches if it equals any of the values you give for one
    # attribute, and must match every attribute you name. Repeating an
    # attribute name combines its value lists.
    #
    # @!attribute [rw] name
    #   The comment attribute to match on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against, compared for exact
    #   equality.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CommentFilter AWS API Documentation
    #
    class CommentFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifying key for a single comment in a batch request (within the
    # environment and project named in the request).
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CommentKey AWS API Documentation
    #
    class CommentKey < Struct.new(
      :framework,
      :framework_version,
      :control_id,
      :comment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a summary of a comment, without its content or author.
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the comment belongs to.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CommentSummary AWS API Documentation
    #
    class CommentSummary < Struct.new(
      :environment,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :comment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A conflict occurred (for example, resource already exists).
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter criterion for `ListEnvironmentConnections`.
    #
    # @!attribute [rw] name
    #   The connection attribute to match. The only valid value is
    #   `connection-type`, which matches the provider type of the
    #   connection, such as `s3`.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against. A connection matches if
    #   its attribute equals any of the values.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ConnectionFilter AWS API Documentation
    #
    class ConnectionFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # An item that a connection can access, such as a folder or a file.
    #
    # @!attribute [rw] id
    #   The identifier of the item. To list the contents of the item, pass
    #   this value as `parentId`. This doesn't apply to a `FILE`.
    #   @return [String]
    #
    # @!attribute [rw] kind
    #   The type of item. Valid values:
    #
    #   * `FILE` – A document that you can link as evidence.
    #
    #   * `FOLDER` – A folder that contains other items.
    #
    #   * `LIBRARY` – A SharePoint document library.
    #
    #   * `REPOSITORY` – A GitHub repository.
    #
    #   * `SITE` – A SharePoint site.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the item.
    #   @return [String]
    #
    # @!attribute [rw] url
    #   The URL of the item. This field is present for a `FILE`. To add the
    #   file as evidence, pass this value as `reference` to `PutEvidence`.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The size of the item in bytes. This field is present for a `FILE`.
    #   @return [Integer]
    #
    # @!attribute [rw] updated_at
    #   The time when the provider last recorded a change to the item. This
    #   field is present for a `FILE`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ConnectionItem AWS API Documentation
    #
    class ConnectionItem < Struct.new(
      :id,
      :kind,
      :name,
      :url,
      :size_bytes,
      :updated_at)
      SENSITIVE = [:id, :name, :url]
      include Aws::Structure
    end

    # Specifies the evidence source of a connection. Set exactly one member.
    #
    # @note ConnectionProviderConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] s3
    #   An Amazon S3 bucket, or a prefix within a bucket.
    #   @return [Types::S3ConnectionConfig]
    #
    # @!attribute [rw] github
    #   A GitHub organization or user account.
    #   @return [Types::GitHubConnectionConfig]
    #
    # @!attribute [rw] sharepoint
    #   A SharePoint Online tenant and the sites to read.
    #   @return [Types::SharePointConnectionConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ConnectionProviderConfig AWS API Documentation
    #
    class ConnectionProviderConfig < Struct.new(
      :s3,
      :github,
      :sharepoint,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < ConnectionProviderConfig; end
      class Github < ConnectionProviderConfig; end
      class Sharepoint < ConnectionProviderConfig; end
      class Unknown < ConnectionProviderConfig; end
    end

    # Identifies a connection by the source that it connects to. Exactly one
    # member is set.
    #
    # @note ConnectionProviderKey is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] s3
    #   An Amazon S3 connection, identified by its source URI.
    #   @return [Types::S3ConnectionKey]
    #
    # @!attribute [rw] github
    #   The account of a GitHub connection.
    #   @return [Types::GitHubConnectionKey]
    #
    # @!attribute [rw] sharepoint
    #   The tenant of a SharePoint connection.
    #   @return [Types::SharePointConnectionKey]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ConnectionProviderKey AWS API Documentation
    #
    class ConnectionProviderKey < Struct.new(
      :s3,
      :github,
      :sharepoint,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < ConnectionProviderKey; end
      class Github < ConnectionProviderKey; end
      class Sharepoint < ConnectionProviderKey; end
      class Unknown < ConnectionProviderKey; end
    end

    # A leaf control within a framework version, with its full attributes
    # including its requirements. To retrieve the attributes of the control
    # group it belongs to, use `GetControlGroup`. To retrieve the other
    # controls in that group, use `ListControls`.
    #
    # @!attribute [rw] type
    #   The type of the control.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] group_id
    #   The parent group ID (for example, "A.2" for control "A.2.2").
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the control.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control.
    #   @return [String]
    #
    # @!attribute [rw] requirements
    #   The individual checks an assessment scores for this control. Absent
    #   when the control has none.
    #   @return [Array<Types::Requirement>]
    #
    # @!attribute [rw] control_intents
    #   The technical control intents classify how an assessment evaluates
    #   this leaf control. Leaf controls only.
    #   @return [Array<String>]
    #
    # @!attribute [rw] workflow_type
    #   How AWS Assurance evaluates the control. Applies only to leaf
    #   controls. Valid values:
    #
    #   * `automated-scan` – Evaluates the configuration of your AWS
    #     resources.
    #
    #   * `document` – Evaluates the evidence documents that you provide.
    #
    #   * `hybrid` – Evaluates both resource configuration and evidence
    #     documents.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the control.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time when you created the control. The response includes it only
    #   for controls in custom frameworks.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time when the control was last modified. Returned for controls
    #   in custom frameworks only.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Control AWS API Documentation
    #
    class Control < Struct.new(
      :type,
      :framework,
      :control_id,
      :framework_version,
      :group_id,
      :title,
      :description,
      :requirements,
      :control_intents,
      :workflow_type,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A control group's own attributes, without its child leaf controls. To
    # retrieve the leaf controls within a group, use `ListControls` with the
    # group's `controlId`.
    #
    # @!attribute [rw] type
    #   The type of the control group.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the control group.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control group.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the control group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlGroup AWS API Documentation
    #
    class ControlGroup < Struct.new(
      :type,
      :framework,
      :control_id,
      :framework_version,
      :title,
      :description,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary view of a control group, without its child controls. Use
    # ListControls with the group's controlId to retrieve the controls
    # within a group.
    #
    # @!attribute [rw] type
    #   The type of the control group.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the control group.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control group.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the control group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlGroupSummary AWS API Documentation
    #
    class ControlGroupSummary < Struct.new(
      :type,
      :control_id,
      :framework,
      :framework_version,
      :title,
      :description,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifying key for a single control in a batch request (within the
    # environment named in the request).
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlKey AWS API Documentation
    #
    class ControlKey < Struct.new(
      :framework,
      :framework_version,
      :control_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Reference to a specific control within a framework version.
    #
    # @!attribute [rw] framework
    #   The framework identifier.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The framework version.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier within the framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlReference AWS API Documentation
    #
    class ControlReference < Struct.new(
      :framework,
      :framework_version,
      :control_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A control that an evidence item is linked to, and how the link was
    # created.
    #
    # @!attribute [rw] framework
    #   The framework identifier.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The framework version.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier within the framework.
    #   @return [String]
    #
    # @!attribute [rw] link_source
    #   The source of the link. The value is one of the following:
    #
    #   * `AUTO` – AWS Assurance added the link based on the evidence
    #     content.
    #
    #   * `MANUAL` – You added the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlReferenceDetail AWS API Documentation
    #
    class ControlReferenceDetail < Struct.new(
      :framework,
      :framework_version,
      :control_id,
      :link_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a leaf control returned by `ListControls`, including
    # identity and display attributes. To retrieve requirements and control
    # intents, use `GetControl` or `BatchGetControl`.
    #
    # @!attribute [rw] type
    #   The type of the control.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the control.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control.
    #   @return [String]
    #
    # @!attribute [rw] workflow_type
    #   How AWS Assurance evaluates the control. Applies only to leaf
    #   controls. Valid values:
    #
    #   * `automated-scan` – Evaluates the configuration of your AWS
    #     resources.
    #
    #   * `document` – Evaluates the evidence documents that you provide.
    #
    #   * `hybrid` – Evaluates both resource configuration and evidence
    #     documents.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the control.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ControlSummary AWS API Documentation
    #
    class ControlSummary < Struct.new(
      :type,
      :control_id,
      :title,
      :description,
      :workflow_type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task to scope the comment to. Optional.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The free-text content of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateCommentInput AWS API Documentation
    #
    class CreateCommentInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :content)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateCommentOutput AWS API Documentation
    #
    class CreateCommentOutput < Struct.new(
      :comment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control group ID (for example, "A.1").
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The display name for the control group.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control group.
    #   @return [String]
    #
    # @!attribute [rw] display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControlGroupInput AWS API Documentation
    #
    class CreateControlGroupInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :title,
      :description,
      :display_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControlGroupOutput AWS API Documentation
    #
    class CreateControlGroupOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] parent_control_id
    #   The identifier of the parent control group.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The display name for the control.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the control.
    #   @return [String]
    #
    # @!attribute [rw] requirements
    #   The individual checks an assessment scores for this control. Assign
    #   each one an `id` that findings, assessment results, and remediation
    #   tasks reference.
    #   @return [Array<Types::Requirement>]
    #
    # @!attribute [rw] display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #   @return [Integer]
    #
    # @!attribute [rw] control_intents
    #   The technical control intents that classify how an assessment
    #   evaluates this leaf control. Supplying at least one intent makes the
    #   control eligible for automated scanning. Leaf controls only.
    #   @return [Array<String>]
    #
    # @!attribute [rw] workflow_type
    #   The optional evaluation workflow type. When omitted and
    #   controlIntents are present, the service defaults this to
    #   automated-scan. Leaf controls only.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControlInput AWS API Documentation
    #
    class CreateControlInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :parent_control_id,
      :title,
      :description,
      :requirements,
      :display_order,
      :control_intents,
      :workflow_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateControlOutput AWS API Documentation
    #
    class CreateControlOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] provider_config
    #   The evidence source to connect. Set exactly one member.
    #   @return [Types::ConnectionProviderConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironmentConnectionInput AWS API Documentation
    #
    class CreateEnvironmentConnectionInput < Struct.new(
      :environment_arn,
      :provider_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the connection. To get the other attributes of the
    #   connection, call `ListEnvironmentConnections`.
    #   @return [String]
    #
    # @!attribute [rw] authorization_url
    #   The URL to open in a browser to approve access at GitHub or
    #   Microsoft. The response includes this URL only for a `github` or
    #   `sharepoint` connection with a status of `PENDING`. The connection
    #   becomes `ACTIVE` after you approve access.
    #
    #   The response includes this URL only once. If you lose it, call
    #   `CreateEnvironmentConnection` again.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironmentConnectionOutput AWS API Documentation
    #
    class CreateEnvironmentConnectionOutput < Struct.new(
      :status,
      :authorization_url)
      SENSITIVE = [:authorization_url]
      include Aws::Structure
    end

    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the environment.
    #   @return [String]
    #
    # @!attribute [rw] domain_prefix
    #   The optional custom domain prefix for the environment portal URL.
    #   The prefix must be unique within the AWS Region. If you don't
    #   specify a prefix, AWS Assurance uses the environment ID. You can't
    #   change the prefix after you create the environment.
    #   @return [String]
    #
    # @!attribute [rw] operator_role
    #   The AWS Identity and Access Management (IAM) role that AWS Assurance
    #   assumes to issue temporary credentials to operators who use your
    #   application. You must specify this role to support operator
    #   sessions. The role's trust policy must allow the AWS Assurance
    #   service principal to call `sts:AssumeRole`.
    #   @return [String]
    #
    # @!attribute [rw] identity_store
    #   The identity store configuration.
    #   @return [Types::IdentityStoreConfig]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of an optional AWS KMS key that encrypts evidence. The AWS
    #   Assurance service role must have `kms:Decrypt` and
    #   `kms:GenerateDataKey` permissions on this key.
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   The AWS Regions to evaluate across. When empty or omitted, the
    #   environment evaluates all generally available Regions in the
    #   partition. Applies to all accounts in scope.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_scope
    #   The set of AWS accounts that the new environment evaluates. If you
    #   omit the scope, AWS Assurance uses `SINGLE_ACCOUNT`. Valid values:
    #
    #   * `ORGANIZATION` – Evaluates the member accounts in your
    #     organization in AWS Organizations. Call this operation from the
    #     management account or a delegated administrator account, with
    #     trusted access for AWS Assurance turned on.
    #
    #   * `SINGLE_ACCOUNT` – Evaluates only the account where you create the
    #     environment.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_ids
    #   The organizational units to scope the organization environment's
    #   evaluation to. Only valid when the environment scope is
    #   ORGANIZATION. When omitted, the entire organization is in scope.
    #   Must contain at least one OU when provided. Accounts in nested OUs
    #   under a listed OU are included.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   The tags attached to the resource, as key-value pairs.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironmentInput AWS API Documentation
    #
    class CreateEnvironmentInput < Struct.new(
      :environment_name,
      :description,
      :domain_prefix,
      :operator_role,
      :identity_store,
      :kms_key_arn,
      :regions,
      :environment_scope,
      :organizational_unit_ids,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the newly created governance environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateEnvironmentOutput AWS API Documentation
    #
    class CreateEnvironmentOutput < Struct.new(
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the framework. The name must not start with `AWS:`.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version that you assign to the framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the framework.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateFrameworkInput AWS API Documentation
    #
    class CreateFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :title,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [Types::Framework]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateFrameworkOutput AWS API Documentation
    #
    class CreateFrameworkOutput < Struct.new(
      :framework)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] invitee_account_id
    #   The ID of the invited AWS account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateInvitationInput AWS API Documentation
    #
    class CreateInvitationInput < Struct.new(
      :environment_arn,
      :invitee_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The lifecycle state of the created invitation. PENDING for a freshly
    #   created invitation. If an active invitation already exists for the
    #   same environment and account, the operation returns the current
    #   state (for example, ACTIVE) unchanged.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the invitation expires if not accepted.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateInvitationOutput AWS API Documentation
    #
    class CreateInvitationOutput < Struct.new(
      :status,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] permissions
    #   The permissions granted by the permission set.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreatePermissionSetInput AWS API Documentation
    #
    class CreatePermissionSetInput < Struct.new(
      :environment_arn,
      :name,
      :description,
      :permissions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] permission_set_id
    #   The identifier of the newly created permission set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreatePermissionSetOutput AWS API Documentation
    #
    class CreatePermissionSetOutput < Struct.new(
      :permission_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] resource_filters
    #   The filters that determine which resources are in scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateProjectInput AWS API Documentation
    #
    class CreateProjectInput < Struct.new(
      :environment_arn,
      :project,
      :resource_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] resource_filters
    #   The filters that determine which resources are in scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/CreateProjectOutput AWS API Documentation
    #
    class CreateProjectOutput < Struct.new(
      :project,
      :resource_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteCommentInput AWS API Documentation
    #
    class DeleteCommentInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :comment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteCommentOutput AWS API Documentation
    #
    class DeleteCommentOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControlGroupInput AWS API Documentation
    #
    class DeleteControlGroupInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControlGroupOutput AWS API Documentation
    #
    class DeleteControlGroupOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControlInput AWS API Documentation
    #
    class DeleteControlInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteControlOutput AWS API Documentation
    #
    class DeleteControlOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the GitHub or SharePoint connection to delete, as returned
    #   by `ListEnvironmentConnections`. An Amazon S3 connection has no ID.
    #   To delete one, use `providerConfig`.
    #
    #   Specify either `connectionId` or `providerConfig`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] provider_config
    #   The connection to delete, identified by the source that it connects
    #   to.
    #   @return [Types::ConnectionProviderKey]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironmentConnectionInput AWS API Documentation
    #
    class DeleteEnvironmentConnectionInput < Struct.new(
      :environment_arn,
      :connection_id,
      :provider_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironmentConnectionOutput AWS API Documentation
    #
    class DeleteEnvironmentConnectionOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironmentInput AWS API Documentation
    #
    class DeleteEnvironmentInput < Struct.new(
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEnvironmentOutput AWS API Documentation
    #
    class DeleteEnvironmentOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEvidenceInput AWS API Documentation
    #
    class DeleteEvidenceInput < Struct.new(
      :environment_arn,
      :evidence_id,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteEvidenceOutput AWS API Documentation
    #
    class DeleteEvidenceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteFrameworkInput AWS API Documentation
    #
    class DeleteFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteFrameworkOutput AWS API Documentation
    #
    class DeleteFrameworkOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] invitee_account_id
    #   The invited or connected account whose invitation or connection to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteInvitationInput AWS API Documentation
    #
    class DeleteInvitationInput < Struct.new(
      :environment_arn,
      :invitee_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteInvitationOutput AWS API Documentation
    #
    class DeleteInvitationOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeletePermissionSetInput AWS API Documentation
    #
    class DeletePermissionSetInput < Struct.new(
      :environment_arn,
      :permission_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeletePermissionSetOutput AWS API Documentation
    #
    class DeletePermissionSetOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteProjectInput AWS API Documentation
    #
    class DeleteProjectInput < Struct.new(
      :environment_arn,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] message
    #   A human-readable confirmation message describing the deletion
    #   result.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeleteProjectOutput AWS API Documentation
    #
    class DeleteProjectOutput < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   The 12-digit AWS account ID of the delegated administrator to
    #   deregister. Must currently be registered as a delegated
    #   administrator for AWS Assurance in the caller's organization.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeregisterOrganizationDelegatedAdminInput AWS API Documentation
    #
    class DeregisterOrganizationDelegatedAdminInput < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   The account ID that was deregistered.
    #   @return [String]
    #
    # @!attribute [rw] organization_id
    #   The ID of the organization that AWS Assurance removed the delegated
    #   administrator from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DeregisterOrganizationDelegatedAdminOutput AWS API Documentation
    #
    class DeregisterOrganizationDelegatedAdminOutput < Struct.new(
      :account_id,
      :organization_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DisableFrameworkInput AWS API Documentation
    #
    class DisableFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment
    #   The name of the governance environment the framework belongs to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project that the framework was disabled for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DisableFrameworkOutput AWS API Documentation
    #
    class DisableFrameworkOutput < Struct.new(
      :environment,
      :framework,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # A resource that is in scope for an environment, project, or control,
    # as returned by `ListDiscoveredResources` and `ListControlResources`.
    #
    # @!attribute [rw] resource_identifier
    #   The identifier (typically the ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type, in lowercase `service:type` form (for example,
    #   `s3:bucket`). This is the form that `resourcetype:` filters use.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AWS account the resource belongs to.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The AWS Region that the resource is in. The value is `global` for
    #   global resources such as IAM.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/DiscoveredResource AWS API Documentation
    #
    class DiscoveredResource < Struct.new(
      :resource_identifier,
      :resource_type,
      :account_id,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_mode
    #   The way that assessments run for the framework. The default is
    #   `SCHEDULED`.
    #
    #   * `CONTINUOUS` – Runs assessments when a relevant change occurs.
    #
    #   * `SCHEDULED` – Runs assessments on a recurring schedule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnableFrameworkInput AWS API Documentation
    #
    class EnableFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :project,
      :framework_version,
      :assessment_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment
    #   The name of the governance environment the framework belongs to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_mode
    #   The way that assessments run for the framework. This field is empty
    #   if assessment modes aren't available for your account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnableFrameworkOutput AWS API Documentation
    #
    class EnableFrameworkOutput < Struct.new(
      :environment,
      :framework,
      :framework_version,
      :project,
      :type,
      :assessment_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # One `ListEnabledFrameworks` filter criterion.
    #
    # A result matches if it equals any of the values you give for one
    # attribute, and must match every attribute you name. Repeating an
    # attribute name combines its value lists.
    #
    # @!attribute [rw] name
    #   The enabled-framework attribute to match on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against, compared for exact
    #   equality.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnabledFrameworkFilter AWS API Documentation
    #
    class EnabledFrameworkFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of an enabled framework record.
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_mode
    #   The way that assessments run for the framework. This field is empty
    #   if assessment modes aren't available for your account.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the framework was enabled.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the enablement was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnabledFrameworkSummary AWS API Documentation
    #
    class EnabledFrameworkSummary < Struct.new(
      :framework,
      :framework_version,
      :assessment_mode,
      :project,
      :type,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about a governance environment, including its
    # configuration, connected identity store, service role, evaluation
    # scope, and lifecycle status.
    #
    # @!attribute [rw] environment_id
    #   The unique identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the environment.
    #   @return [String]
    #
    # @!attribute [rw] identity_store
    #   The identity store configuration.
    #   @return [Types::IdentityStoreInfo]
    #
    # @!attribute [rw] domain_prefix
    #   The optional custom domain prefix for the environment portal URL.
    #   The prefix must be unique within the AWS Region. If you don't
    #   specify a prefix, AWS Assurance uses the environment ID. You can't
    #   change the prefix after you create the environment.
    #   @return [String]
    #
    # @!attribute [rw] service_role
    #   The IAM role AWS Assurance assumes to discover and evaluate the
    #   account's resources. Not set for ORGANIZATION environments, which
    #   always use the AWS Assurance service-linked role
    #   (AWSServiceRoleForAssurance) in each member account.
    #   @return [String]
    #
    # @!attribute [rw] operator_role
    #   The IAM role assumed to issue temporary credentials for operator
    #   application users (both IAM and IAM Identity Center flows). Trust
    #   policy must allow the AWS Assurance service principal to
    #   sts:AssumeRole.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of a customer managed AWS KMS key used to encrypt evidence
    #   at rest. When set, the service encrypts new evidence uploads using
    #   this key.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the environment.
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   The AWS Regions in scope for evaluation. When empty or omitted, the
    #   environment evaluates all generally available Regions in the
    #   partition. Applies to all accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_scope
    #   The set of AWS accounts this environment evaluates (read-only).
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_ids
    #   The organizational units this environment's evaluation is scoped
    #   to. Only present on organization environments. When absent, the
    #   entire organization is in scope. Accounts in nested OUs under a
    #   listed OU are included.
    #   @return [Array<String>]
    #
    # @!attribute [rw] evidence_location
    #   The evidence bucket location. Read-only. To configure evidence
    #   sources, use `CreateEnvironmentConnection`.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags attached to the resource, as key-value pairs.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the environment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the environment was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Environment AWS API Documentation
    #
    class Environment < Struct.new(
      :environment_id,
      :environment_name,
      :environment_arn,
      :description,
      :identity_store,
      :domain_prefix,
      :service_role,
      :operator_role,
      :kms_key_arn,
      :status,
      :regions,
      :environment_scope,
      :organizational_unit_ids,
      :evidence_location,
      :tags,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary view of a single environment connection.
    #
    # @!attribute [rw] connection_type
    #   The type of provider for the connection.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the environment connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the connection. Pass it as `connectionId` to
    #   `ListConnectionItems`, `PutEvidence`, and
    #   `DeleteEnvironmentConnection`. An environment can have more than one
    #   connection to the same provider, and this ID identifies one of them.
    #
    #   An Amazon S3 connection doesn't have this value. To identify an
    #   Amazon S3 connection, use `s3.sourceUri`.
    #   @return [String]
    #
    # @!attribute [rw] s3
    #   The configuration of an Amazon S3 connection. Present when
    #   `connectionType` is `s3`.
    #   @return [Types::S3ConnectionDetails]
    #
    # @!attribute [rw] github
    #   The configuration of a GitHub connection. The summary includes this
    #   field when `connectionType` is `github`.
    #   @return [Types::GitHubConnectionDetails]
    #
    # @!attribute [rw] sharepoint
    #   The configuration of a SharePoint connection. The summary includes
    #   this field when `connectionType` is `sharepoint`.
    #   @return [Types::SharePointConnectionDetails]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the connection was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnvironmentConnectionSummary AWS API Documentation
    #
    class EnvironmentConnectionSummary < Struct.new(
      :connection_type,
      :status,
      :connection_id,
      :s3,
      :github,
      :sharepoint,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The criteria used to identify the environment. Provide exactly one of
    # `environmentArn` or `domain`.
    #
    # @note EnvironmentLookup is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] environment_arn
    #   Specifies lookup by environment ARN.
    #   @return [String]
    #
    # @!attribute [rw] domain
    #   Specifies lookup by domain prefix or UUID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnvironmentLookup AWS API Documentation
    #
    class EnvironmentLookup < Struct.new(
      :environment_arn,
      :domain,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EnvironmentArn < EnvironmentLookup; end
      class Domain < EnvironmentLookup; end
      class Unknown < EnvironmentLookup; end
    end

    # Summary of a governance environment, containing only limited
    # information.
    #
    # @!attribute [rw] environment_id
    #   The unique identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EnvironmentSummary AWS API Documentation
    #
    class EnvironmentSummary < Struct.new(
      :environment_id,
      :environment_name,
      :environment_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # One `ListEvidence` filter criterion.
    #
    # A result matches if it equals any of the values you give for one
    # attribute, and must match every attribute you name. Repeating an
    # attribute name combines its value lists.
    #
    # @!attribute [rw] name
    #   The evidence attribute to match on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against, compared for exact
    #   equality.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EvidenceFilter AWS API Documentation
    #
    class EvidenceFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary view of an evidence item in list results.
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version number of the evidence.
    #   @return [Integer]
    #
    # @!attribute [rw] title
    #   The human-readable title of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the evidence was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the evidence was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] linked_controls
    #   The controls this evidence is linked to.
    #   @return [Array<Types::ControlReferenceDetail>]
    #
    # @!attribute [rw] uploaded_by
    #   The principal that supplied this evidence.
    #   @return [String]
    #
    # @!attribute [rw] connection_type
    #   The environment connection type used to read this reference
    #   evidence. Absent for direct uploads.
    #   @return [String]
    #
    # @!attribute [rw] link_mode
    #   The auto-linking mode in effect for the evidence. AWS Assurance sets
    #   it when you add the evidence, or sets it to `AUTO` when you start a
    #   new analysis with `UpdateEvidence`.
    #   @return [String]
    #
    # @!attribute [rw] purpose
    #   What the evidence is for. AWS Assurance sets the purpose when you
    #   add the evidence.
    #   @return [String]
    #
    # @!attribute [rw] last_auto_analysis_started_at
    #   The time when the most recent automatic linking analysis of this
    #   evidence version started. For the result, see `status`. This field
    #   is absent if no analysis of this version has started.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/EvidenceSummary AWS API Documentation
    #
    class EvidenceSummary < Struct.new(
      :evidence_id,
      :version,
      :title,
      :project,
      :created_at,
      :updated_at,
      :status,
      :linked_controls,
      :uploaded_by,
      :connection_type,
      :link_mode,
      :purpose,
      :last_auto_analysis_started_at)
      SENSITIVE = [:title]
      include Aws::Structure
    end

    # Contains details about a compliance framework, including its name,
    # version, type (MANAGED or CUSTOM), status, and the environment it
    # belongs to.
    #
    # @!attribute [rw] type
    #   The type of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_name
    #   The name of the framework. Names that begin with `AWS:` are reserved
    #   for AWS managed frameworks.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The governance environment the framework belongs to. Present for
    #   CUSTOM frameworks.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version that you assigned to the framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the framework.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The optional description of the framework.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the framework.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the framework was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the framework was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Framework AWS API Documentation
    #
    class Framework < Struct.new(
      :type,
      :framework_name,
      :environment,
      :framework_version,
      :title,
      :description,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a framework resource.
    #
    # @!attribute [rw] type
    #   The type of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the framework belongs to.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The framework version.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the framework.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/FrameworkSummary AWS API Documentation
    #
    class FrameworkSummary < Struct.new(
      :type,
      :framework,
      :environment,
      :framework_version,
      :title,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The identifier of the evidence the annotation applies to.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   The version number of the evidence the annotation applies to.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAnnotationInput AWS API Documentation
    #
    class GetAnnotationInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id,
      :evidence_id,
      :evidence_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The identifier of the evidence the annotation applies to.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   The version number of the evidence the annotation applies to.
    #   @return [Integer]
    #
    # @!attribute [rw] notes
    #   The free-text reviewer note attached to the evidence.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the annotation was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAnnotationOutput AWS API Documentation
    #
    class GetAnnotationOutput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id,
      :evidence_id,
      :evidence_version,
      :notes,
      :created_at)
      SENSITIVE = [:notes]
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentInput AWS API Documentation
    #
    class GetAssessmentInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :project,
      :assessment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the assessment belongs to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The canonical state of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] result
    #   The detailed result of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] outcome_percentage
    #   The numeric percentage score of the assessment outcome.
    #   @return [Float]
    #
    # @!attribute [rw] context
    #   The optional user-provided context or guidance for the assessment
    #   evaluation.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the assessment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the assessment was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] organization_summary
    #   A summary of the assessment across an organization. While the
    #   assessment is IN\_PROGRESS, `totalAccounts` and `evaluatedAccounts`
    #   report progress; the full summary is available once the assessment
    #   finalizes. Omitted for single-account assessments.
    #   @return [Types::OrganizationSummary]
    #
    # @!attribute [rw] trigger
    #   The event that started the assessment. The `trigger` field of the
    #   `StartAssessment` event in your AWS CloudTrail logs has the same
    #   value.
    #
    #   * `SCHEDULE` – The framework's assessment schedule.
    #
    #   * `DETECTED_CHANGE` – A relevant change to your resources.
    #
    #   * `USER_ACTION` – A `StartAssessment` call.
    #
    #   This field is empty for assessments that ran before this value was
    #   available, or if the value isn't available for your account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentOutput AWS API Documentation
    #
    class GetAssessmentOutput < Struct.new(
      :assessment_id,
      :environment,
      :framework,
      :framework_version,
      :control_id,
      :project,
      :status,
      :result,
      :outcome_percentage,
      :context,
      :created_at,
      :updated_at,
      :organization_summary,
      :trigger)
      SENSITIVE = [:result]
      include Aws::Structure
    end

    # Input for `GetAssessmentReportContent`.
    #
    # @!attribute [rw] environment_arn
    #   The ARN of the environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project the export belongs to.
    #   @return [String]
    #
    # @!attribute [rw] export_id
    #   The identifier of an export that has the status `COMPLETED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportContentInput AWS API Documentation
    #
    class GetAssessmentReportContentInput < Struct.new(
      :environment_arn,
      :project,
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `GetAssessmentReportContent`: the prepared report.
    #
    # @!attribute [rw] content
    #   The report file.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The media type of the report. The only value is `PDF`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportContentOutput AWS API Documentation
    #
    class GetAssessmentReportContentOutput < Struct.new(
      :content,
      :content_type)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # Input for `GetAssessmentReportExport`.
    #
    # @!attribute [rw] environment_arn
    #   The ARN of the environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project the export belongs to.
    #   @return [String]
    #
    # @!attribute [rw] export_id
    #   The identifier of the export.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportExportInput AWS API Documentation
    #
    class GetAssessmentReportExportInput < Struct.new(
      :environment_arn,
      :project,
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `GetAssessmentReportExport`: the state of one export.
    #
    # @!attribute [rw] export_id
    #   The identifier of the export.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the export. The status is one of the following values:
    #
    #   * `QUEUED` – The export is waiting to start.
    #
    #   * `IN_PROGRESS` – AWS Assurance is preparing the report.
    #
    #   * `COMPLETED` – The report is ready. Call
    #     `GetAssessmentReportContent` to get it.
    #
    #   * `FAILED` – AWS Assurance couldn't prepare the report.
    #     `failureReason` and `failureMessage` describe the failure.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the framework the report covers.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the framework.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time when the export started.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time when the export status last changed.
    #   @return [Time]
    #
    # @!attribute [rw] control_ids
    #   The control that the report covers. This field is absent when the
    #   report covers the whole framework.
    #   @return [Array<String>]
    #
    # @!attribute [rw] failure_reason
    #   The reason that the export failed. This field is present only when
    #   `status` is `FAILED`. The reason is one of the following values:
    #
    #   * `ENCRYPTED_CONTENT_UNREADABLE` – AWS Assurance couldn't decrypt
    #     content that the report needs. Restore access to the
    #     environment's AWS KMS key, and then start a new export.
    #
    #   * `SYSTEM_ERROR` – AWS Assurance couldn't prepare the report. Start
    #     a new export to try again.
    #   @return [String]
    #
    # @!attribute [rw] failure_message
    #   A description of the failure. This field is present only when
    #   `status` is `FAILED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetAssessmentReportExportOutput AWS API Documentation
    #
    class GetAssessmentReportExportOutput < Struct.new(
      :export_id,
      :status,
      :framework,
      :framework_version,
      :created_at,
      :updated_at,
      :control_ids,
      :failure_reason,
      :failure_message)
      SENSITIVE = [:failure_message]
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] session_id
    #   The identifier of the chat session.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetChatMessagesInput AWS API Documentation
    #
    class GetChatMessagesInput < Struct.new(
      :environment_arn,
      :session_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] messages
    #   The list of chat messages in chronological order.
    #   @return [Array<Types::ChatMessage>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetChatMessagesOutput AWS API Documentation
    #
    class GetChatMessagesOutput < Struct.new(
      :messages,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetCommentInput AWS API Documentation
    #
    class GetCommentInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :comment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] comment
    #   The comment.
    #   @return [Types::Comment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetCommentOutput AWS API Documentation
    #
    class GetCommentOutput < Struct.new(
      :comment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlGroupInput AWS API Documentation
    #
    class GetControlGroupInput < Struct.new(
      :environment_arn,
      :framework,
      :control_id,
      :framework_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] control_group
    #   The control group.
    #   @return [Types::ControlGroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlGroupOutput AWS API Documentation
    #
    class GetControlGroupOutput < Struct.new(
      :control_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlInput AWS API Documentation
    #
    class GetControlInput < Struct.new(
      :environment_arn,
      :framework,
      :control_id,
      :framework_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] control
    #   The control.
    #   @return [Types::Control]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlOutput AWS API Documentation
    #
    class GetControlOutput < Struct.new(
      :control)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetControlStatus`.
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The identifier of the control. The control must exist in the
    #   framework version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlStatusInput AWS API Documentation
    #
    class GetControlStatusInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `GetControlStatus`: the effective status of one control in a
    # project.
    #
    # @!attribute [rw] control_id
    #   The identifier of the control.
    #   @return [String]
    #
    # @!attribute [rw] control_group_id
    #   The identifier of the control group that contains the control.
    #   Absent when the control isn't in a control group.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The effective compliance status of the control. Valid values:
    #
    #   * `COMPLIANT` or `NEEDS_ATTENTION` – Based on the compliance
    #     percentage that the most recent assessment calculated.
    #
    #   * `NOT_APPLICABLE` – The control, or every one of its requirements,
    #     is not applicable to the project.
    #
    #   * `NOT_ASSESSED` – The most recent assessment hasn't finished,
    #     ended in an error, or found no outcome for any applicable
    #     requirement.
    #   @return [String]
    #
    # @!attribute [rw] outcome_percentage
    #   The compliance percentage that the most recent assessment of the
    #   control calculated. A decision that you declare after that
    #   assessment doesn't change this value. The next assessment
    #   calculates a new percentage. Absent when `status` is `NOT_ASSESSED`
    #   or `NOT_APPLICABLE`.
    #   @return [Float]
    #
    # @!attribute [rw] applicable_requirement_count
    #   The number of the control's requirements that apply to the project.
    #   @return [Integer]
    #
    # @!attribute [rw] excluded_requirement_count
    #   The number of the control's requirements whose status is
    #   `not_applicable`. The count includes requirements that you declare
    #   not applicable, directly or through the control. It also includes
    #   requirements that the assessment determines don't apply.
    #   @return [Integer]
    #
    # @!attribute [rw] status_override
    #   The decision declared on the control itself. Absent when no decision
    #   is declared on the control. Decisions on individual requirements are
    #   returned in `requirementStatuses`.
    #   @return [Types::StatusOverride]
    #
    # @!attribute [rw] last_assessment_id
    #   The identifier of the most recent assessment of the control in the
    #   project. Absent if no assessment has run for the control.
    #   @return [String]
    #
    # @!attribute [rw] last_assessed_at
    #   The time when the most recent assessment of the control was last
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] last_assessment_status
    #   The state of the most recent assessment of the control.
    #   @return [String]
    #
    # @!attribute [rw] requirement_statuses
    #   The effective status of each of the control's requirements,
    #   including requirements that are not applicable.
    #   @return [Array<Types::RequirementStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetControlStatusOutput AWS API Documentation
    #
    class GetControlStatusOutput < Struct.new(
      :control_id,
      :control_group_id,
      :status,
      :outcome_percentage,
      :applicable_requirement_count,
      :excluded_requirement_count,
      :status_override,
      :last_assessment_id,
      :last_assessed_at,
      :last_assessment_status,
      :requirement_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] lookup
    #   The lookup criteria used to resolve the item.
    #   @return [Types::EnvironmentLookup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEnvironmentInput AWS API Documentation
    #
    class GetEnvironmentInput < Struct.new(
      :lookup)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment
    #   The governance environment that was retrieved.
    #   @return [Types::Environment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEnvironmentOutput AWS API Documentation
    #
    class GetEnvironmentOutput < Struct.new(
      :environment)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetEvidenceContent`.
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   The version of the evidence to get. To get the latest version, omit
    #   this parameter.
    #   @return [Integer]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidenceContentInput AWS API Documentation
    #
    class GetEvidenceContentInput < Struct.new(
      :environment_arn,
      :evidence_id,
      :evidence_version,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `GetEvidenceContent`: the content of one evidence version.
    #
    # @!attribute [rw] content
    #   The evidence file content.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The MIME type of the content.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] checksum
    #   The checksum of the evidence content. Uploaded and Amazon S3
    #   evidence use SHA-256. GitHub evidence uses SHA-1, because GitHub
    #   reports content hashes only in SHA-1.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version number of the evidence that the content belongs to.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidenceContentOutput AWS API Documentation
    #
    class GetEvidenceContentOutput < Struct.new(
      :content,
      :content_type,
      :title,
      :checksum,
      :version)
      SENSITIVE = [:content, :title]
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   Specifies the version. Omit to get the latest version.
    #   @return [Integer]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidenceInput AWS API Documentation
    #
    class GetEvidenceInput < Struct.new(
      :environment_arn,
      :evidence_id,
      :evidence_version,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version number of the evidence.
    #   @return [Integer]
    #
    # @!attribute [rw] title
    #   The human-readable title of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The optional description of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the evidence was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the evidence was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] checksum
    #   The checksum of the evidence content. Uploaded and Amazon S3
    #   evidence use SHA-256. GitHub evidence uses SHA-1, because GitHub
    #   reports content hashes only in SHA-1.
    #   @return [String]
    #
    # @!attribute [rw] reference
    #   The external reference URI if this is reference-based evidence.
    #   @return [String]
    #
    # @!attribute [rw] linked_controls
    #   The controls this evidence is linked to.
    #   @return [Array<Types::ControlReferenceDetail>]
    #
    # @!attribute [rw] uploaded_by
    #   The principal that supplied this evidence.
    #   @return [String]
    #
    # @!attribute [rw] link_mode
    #   The auto-linking mode in effect for the evidence. AWS Assurance sets
    #   it when you add the evidence, or sets it to `AUTO` when you start a
    #   new analysis with `UpdateEvidence`.
    #   @return [String]
    #
    # @!attribute [rw] purpose
    #   What the evidence is for. AWS Assurance sets the purpose when you
    #   add the evidence.
    #   @return [String]
    #
    # @!attribute [rw] last_auto_analysis_started_at
    #   The time when the most recent automatic linking analysis of this
    #   evidence version started. For the result, see `status`. This field
    #   is absent if no analysis of this version has started.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetEvidenceOutput AWS API Documentation
    #
    class GetEvidenceOutput < Struct.new(
      :evidence_id,
      :version,
      :title,
      :description,
      :created_at,
      :updated_at,
      :status,
      :checksum,
      :reference,
      :linked_controls,
      :uploaded_by,
      :link_mode,
      :purpose,
      :last_auto_analysis_started_at)
      SENSITIVE = [:title, :description, :reference]
      include Aws::Structure
    end

    # @!attribute [rw] framework
    #   The framework name.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The framework version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetFrameworkInput AWS API Documentation
    #
    class GetFrameworkInput < Struct.new(
      :framework,
      :environment_arn,
      :framework_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [Types::Framework]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetFrameworkOutput AWS API Documentation
    #
    class GetFrameworkOutput < Struct.new(
      :framework)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the environment the invitation is for.
    #   @return [String]
    #
    # @!attribute [rw] invitee_account_id
    #   The AWS account ID of the invited account. Supply this value when
    #   you are the environment owner reading a specific invitee's
    #   invitation. Omit it when you are the invited account reading your
    #   own invitation for the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetInvitationInput AWS API Documentation
    #
    class GetInvitationInput < Struct.new(
      :environment_arn,
      :invitee_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the environment that extended the invitation to you. Use
    #   this value to identify the environment or owner account inviting
    #   you.
    #   @return [String]
    #
    # @!attribute [rw] invitee_account_id
    #   The ID of the invited AWS account.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the invitation.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the role that AWS Assurance assumes in the invitee
    #   account. Present only when status is ACTIVE.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time when you created the invitation. If you called
    #   `CreateInvitation` again after the invitation was rejected, revoked,
    #   or expired, this is the time of your most recent call.
    #   @return [Time]
    #
    # @!attribute [rw] expires_at
    #   The time when the invitation expires if not accepted.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time when the invitation last changed state (accept, reject, or
    #   revoke).
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetInvitationOutput AWS API Documentation
    #
    class GetInvitationOutput < Struct.new(
      :environment_arn,
      :invitee_account_id,
      :status,
      :role_arn,
      :created_at,
      :expires_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetPermissionSetInput AWS API Documentation
    #
    class GetPermissionSetInput < Struct.new(
      :environment_arn,
      :permission_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] permission_set
    #   The permission set.
    #   @return [Types::PermissionSetDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetPermissionSetOutput AWS API Documentation
    #
    class GetPermissionSetOutput < Struct.new(
      :permission_set)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetProjectInput AWS API Documentation
    #
    class GetProjectInput < Struct.new(
      :environment_arn,
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] resource_filters
    #   The filters that determine which resources are in scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetProjectOutput AWS API Documentation
    #
    class GetProjectOutput < Struct.new(
      :project,
      :resource_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the environment that the query ran in.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project that the query ran in.
    #   @return [String]
    #
    # @!attribute [rw] query_id
    #   The ID of the query, as returned by `StartResourceActivitiesQuery`.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request for the same
    #   `queryId`. Use it to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return on one page. The default is
    #   50. If more results are available, use the `nextToken` value from
    #   the response to get the next page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetResourceActivitiesQueryResultsInput AWS API Documentation
    #
    class GetResourceActivitiesQueryResultsInput < Struct.new(
      :environment_arn,
      :project,
      :query_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the query. Valid values:
    #
    #   * `COMPLETE` – The query finished, and the results are available.
    #
    #   * `EXPIRED` – The query and its results are no longer available.
    #     Start a new query.
    #
    #   * `FAILED` – The query failed, and no results are available.
    #
    #   * `RUNNING` – The query is still running. Call the operation again
    #     later.
    #   @return [String]
    #
    # @!attribute [rw] entries
    #   A page of query results. The response includes this field only when
    #   `status` is `COMPLETE` and the query found activity.
    #   @return [Array<Types::ResourceActivitiesEntry>]
    #
    # @!attribute [rw] next_token
    #   The pagination token for the next page of results. The response
    #   includes this field only when `status` is `COMPLETE` and more
    #   results are available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetResourceActivitiesQueryResultsOutput AWS API Documentation
    #
    class GetResourceActivitiesQueryResultsOutput < Struct.new(
      :status,
      :entries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetTaskInput AWS API Documentation
    #
    class GetTaskInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] task
    #   The task.
    #   @return [Types::Task]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GetTaskOutput AWS API Documentation
    #
    class GetTaskOutput < Struct.new(
      :task)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitHub account to connect.
    #
    # @!attribute [rw] account
    #   The name of the GitHub organization or user account to connect. You
    #   can omit it for the first connection to an account. Specify it if
    #   another environment already installed the AWS Assurance app on the
    #   account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GitHubConnectionConfig AWS API Documentation
    #
    class GitHubConnectionConfig < Struct.new(
      :account)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitHub account that a connection reads.
    #
    # @!attribute [rw] account
    #   The name of the GitHub organization or user account that has the AWS
    #   Assurance app installed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GitHubConnectionDetails AWS API Documentation
    #
    class GitHubConnectionDetails < Struct.new(
      :account)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a GitHub connection by the account that it reads.
    #
    # @!attribute [rw] account
    #   The name of the GitHub organization or user account. This is the
    #   `github.account` value in `ListEnvironmentConnections`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/GitHubConnectionKey AWS API Documentation
    #
    class GitHubConnectionKey < Struct.new(
      :account)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity store configuration you provide when creating or updating an
    # environment. AWS Assurance creates and manages the IAM Identity Center
    # application on your behalf.
    #
    # @!attribute [rw] instance_arn
    #   The ARN of your IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_role
    #   The IAM role assumed through Trusted Identity Propagation to issue
    #   temporary credentials for IAM Identity Center users. Trust policy
    #   must allow the AWS Assurance service principal to sts:AssumeRole and
    #   sts:SetContext.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/IdentityStoreConfig AWS API Documentation
    #
    class IdentityStoreConfig < Struct.new(
      :instance_arn,
      :identity_center_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity store information returned in responses, includes the
    # service-created application ARN.
    #
    # @!attribute [rw] application_arn
    #   The IAM Identity Center application ARN—created and managed by AWS
    #   Assurance.
    #   @return [String]
    #
    # @!attribute [rw] instance_arn
    #   The ARN of your IAM Identity Center instance, as provided at create
    #   or update time.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The AWS Region of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_role
    #   The IAM role assumed through Trusted Identity Propagation to issue
    #   temporary credentials for IAM Identity Center users.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/IdentityStoreInfo AWS API Documentation
    #
    class IdentityStoreInfo < Struct.new(
      :application_arn,
      :instance_arn,
      :region,
      :identity_center_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # Updates the identity store configuration. Provide a new configuration
    # or set `disabled` to remove the current configuration.
    #
    # @note IdentityStoreUpdate is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] config
    #   The new identity store configuration to apply.
    #   @return [Types::IdentityStoreConfig]
    #
    # @!attribute [rw] disabled
    #   Specifies whether to disable or remove identity store configuration.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/IdentityStoreUpdate AWS API Documentation
    #
    class IdentityStoreUpdate < Struct.new(
      :config,
      :disabled,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Config < IdentityStoreUpdate; end
      class Disabled < IdentityStoreUpdate; end
      class Unknown < IdentityStoreUpdate; end
    end

    # A summary of an inbound invitation as returned by
    # `ListInboundInvitations`. Because the operation returns only your own
    # invitations, the invitee account ID is omitted.
    #
    # @!attribute [rw] environment_arn
    #   The full ARN of the environment that extended the invitation to you.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the invitation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the invitation expires if not accepted. Present only
    #   while the invitation is PENDING.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/InboundInvitationSummary AWS API Documentation
    #
    class InboundInvitationSummary < Struct.new(
      :environment_arn,
      :status,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The evidence item failed integrity verification. The evidence content
    # might have been modified or the version might no longer be available.
    # Verify the evidence item and try your request again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/IntegrityException AWS API Documentation
    #
    class IntegrityException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An internal server error occurred.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of an invitation returned in list responses. Additional
    # fields (such as `roleArn` and `updatedAt`) are available through
    # `GetInvitation`.
    #
    # @!attribute [rw] invitee_account_id
    #   The ID of the invited AWS account.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the invitation.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the invitation expires if not accepted. Present only
    #   while the invitation is PENDING.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/InvitationSummary AWS API Documentation
    #
    class InvitationSummary < Struct.new(
      :invitee_account_id,
      :status,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project the assessment belongs to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The assessment whose annotations are listed.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentAnnotationsInput AWS API Documentation
    #
    class ListAssessmentAnnotationsInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] annotations
    #   The list of annotation summaries returned by the request.
    #   @return [Array<Types::AnnotationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentAnnotationsOutput AWS API Documentation
    #
    class ListAssessmentAnnotationsOutput < Struct.new(
      :annotations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentJournalRecordsInput AWS API Documentation
    #
    class ListAssessmentJournalRecordsInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] records
    #   The list of assessment journal records.
    #   @return [Array<Types::AssessmentJournalRecord>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentJournalRecordsOutput AWS API Documentation
    #
    class ListAssessmentJournalRecordsOutput < Struct.new(
      :records,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `ListAssessmentOutcomes`.
    #
    # @!attribute [rw] environment_arn
    #   The ARN of the environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project the request is scoped to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   Narrows the series to one control's score over time. Omit for the
    #   whole framework's score over time.
    #   @return [String]
    #
    # @!attribute [rw] resource_identifier
    #   Use this parameter to narrow the series to one resource. Specify the
    #   resource identifier that `ListDiscoveredResources` returns, which is
    #   its ARN if one exists, or its AWS Config resource type and resource
    #   ID (separated by a slash) otherwise. If you omit this parameter, the
    #   series reports the score for the whole project.
    #   @return [String]
    #
    # @!attribute [rw] aggregation_level
    #   The level of the scores in each point. Specify one of the following
    #   values:
    #
    #   * `FRAMEWORK` – One score for the framework. This is the default.
    #
    #   * `CONTROL` – One score for each control that has a score in the
    #     bucket. The controls can differ from one point to the next.
    #     Specify a window with `startTime` and `endTime`, or use the `MAX`,
    #     `MIN`, or `AVG` statistic.
    #
    #   You can specify this parameter only together with
    #   `resourceIdentifier`, and not together with `controlId`.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The start of the window, inclusive, in UTC. The default is 7 days
    #   before `endTime`. To get the most recent score instead of a series,
    #   omit both `startTime` and `endTime`.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The end of the window, exclusive, in UTC. The default is the time of
    #   the request. `endTime` must be later than `startTime`. To get the
    #   most recent score instead of a series, omit both `startTime` and
    #   `endTime`.
    #   @return [Time]
    #
    # @!attribute [rw] period
    #   The width of each time bucket. Valid values are `ONE_HOUR` and
    #   `ONE_DAY`. The default is `ONE_DAY`. This parameter has no effect
    #   when the response is the most recent score.
    #   @return [String]
    #
    # @!attribute [rw] statistic
    #   How AWS Assurance combines the scores of the assessments in a
    #   bucket. Specify one of the following values:
    #
    #   * `LAST` – The score of the most recent assessment in the bucket. If
    #     that assessment has no score, the bucket is left out. This is the
    #     default.
    #
    #   * `MAX` – The highest score in the bucket.
    #
    #   * `MIN` – The lowest score in the bucket.
    #
    #   * `AVG` – The average score in the bucket. Each assessment counts
    #     once, so assessments that run more often carry more weight.
    #
    #   At `CONTROL` aggregation, the statistic is applied to each control
    #   separately.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of points to return on one page. If you omit it,
    #   the operation uses its default page size.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentOutcomesInput AWS API Documentation
    #
    class ListAssessmentOutcomesInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :resource_identifier,
      :aggregation_level,
      :start_time,
      :end_time,
      :period,
      :statistic,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `ListAssessmentOutcomes`.
    #
    # @!attribute [rw] assessment_outcomes
    #   The points in the window, newest first. Buckets that have no score
    #   aren't included.
    #   @return [Array<Types::AssessmentOutcomeDataPoint>]
    #
    # @!attribute [rw] next_token
    #   The token to pass to get the next page of results. Absent on the
    #   last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentOutcomesOutput AWS API Documentation
    #
    class ListAssessmentOutcomesOutput < Struct.new(
      :assessment_outcomes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project to list assessments for. Each request is scoped to one
    #   project.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The response filter criteria. Optional. See `AssessmentFilterName`
    #   for the filterable attributes. A result must match every attribute
    #   you name, and matches if it equals any of the values you give for
    #   that attribute. Omitting `filters` returns every assessment in the
    #   project.
    #
    #   Each criterion is matched against response attributes for exact
    #   equality. Criteria are independent, so `control-id` is valid without
    #   `framework`.
    #   @return [Array<Types::AssessmentFilter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentsInput AWS API Documentation
    #
    class ListAssessmentsInput < Struct.new(
      :environment_arn,
      :project,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assessments
    #   The list of assessment summaries.
    #   @return [Array<Types::AssessmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListAssessmentsOutput AWS API Documentation
    #
    class ListAssessmentsOutput < Struct.new(
      :assessments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListChatSessionsInput AWS API Documentation
    #
    class ListChatSessionsInput < Struct.new(
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sessions
    #   The list of chat session summaries.
    #   @return [Array<Types::ChatSessionSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListChatSessionsOutput AWS API Documentation
    #
    class ListChatSessionsOutput < Struct.new(
      :sessions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The response filter criteria. Optional. See `CommentFilterName` for
    #   the filterable attributes. A result must match every attribute you
    #   name, and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every comment in the control.
    #   @return [Array<Types::CommentFilter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListCommentsInput AWS API Documentation
    #
    class ListCommentsInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] comments
    #   The list of comments.
    #   @return [Array<Types::CommentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListCommentsOutput AWS API Documentation
    #
    class ListCommentsOutput < Struct.new(
      :comments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the GitHub or SharePoint connection to browse, as returned
    #   by `ListEnvironmentConnections`. An Amazon S3 connection has no ID.
    #   To browse one, use `providerConfig`.
    #
    #   Specify either `connectionId` or `providerConfig`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] provider_config
    #   The connection to browse, identified by what it connects to.
    #   @return [Types::ConnectionProviderKey]
    #
    # @!attribute [rw] parent_id
    #   The ID of the item whose contents you want to list. To list the top
    #   level, omit this parameter.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return on one page. If you omit it,
    #   the operation uses its default page size.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListConnectionItemsInput AWS API Documentation
    #
    class ListConnectionItemsInput < Struct.new(
      :environment_arn,
      :connection_id,
      :provider_config,
      :parent_id,
      :max_results,
      :next_token)
      SENSITIVE = [:parent_id]
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The items at the requested level.
    #   @return [Array<Types::ConnectionItem>]
    #
    # @!attribute [rw] next_token
    #   The token to pass to get the next page of results. Absent on the
    #   last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListConnectionItemsOutput AWS API Documentation
    #
    class ListConnectionItemsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlGroupsInput AWS API Documentation
    #
    class ListControlGroupsInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] control_groups
    #   The control groups in the framework version, for this page of
    #   results.
    #   @return [Array<Types::ControlGroupSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlGroupsOutput AWS API Documentation
    #
    class ListControlGroupsOutput < Struct.new(
      :control_groups,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The identifier of the control.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   Optional project scope. When provided, only resources that match the
    #   project's resource filters are considered. When omitted, all of the
    #   environment's resources are considered.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return on one page. The default is
    #   50. If more results are available, use the `nextToken` value from
    #   the response to get the next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlResourcesInput AWS API Documentation
    #
    class ListControlResourcesInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :project,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resources
    #   The discovered resources that are in scope for the control.
    #   @return [Array<Types::DiscoveredResource>]
    #
    # @!attribute [rw] next_token
    #   The pagination token for the next page of results. If the value is
    #   null, there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlResourcesOutput AWS API Documentation
    #
    class ListControlResourcesOutput < Struct.new(
      :resources,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_group_id
    #   The control group whose controls the operation returns.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlsInput AWS API Documentation
    #
    class ListControlsInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_group_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] controls
    #   The leaf controls in the requested control group, for this page of
    #   results.
    #   @return [Array<Types::ControlSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListControlsOutput AWS API Documentation
    #
    class ListControlsOutput < Struct.new(
      :controls,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AWS account whose resources the operation returns. When set, the
    #   operation returns only resources owned by this account.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListDiscoveredResourcesInput AWS API Documentation
    #
    class ListDiscoveredResourcesInput < Struct.new(
      :environment_arn,
      :project,
      :account_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_identifiers
    #   The resources for this page of results.
    #   @return [Array<Types::DiscoveredResource>]
    #
    # @!attribute [rw] coverage
    #   Specifies whether the environment's resource inventory has finished
    #   loading. When the value is absent, treat it as `COMPLETE`. Valid
    #   values:
    #
    #   * `COMPLETE` – The inventory has finished loading.
    #
    #   * `PARTIAL` – The inventory is still loading after the environment
    #     was created, so the list can be missing resources that a later
    #     call returns.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListDiscoveredResourcesOutput AWS API Documentation
    #
    class ListDiscoveredResourcesOutput < Struct.new(
      :resource_identifiers,
      :coverage,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project to list enabled frameworks for. Each request is scoped
    #   to one project.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The response filter criteria. Optional. See
    #   `EnabledFrameworkFilterName` for the filterable attributes. A result
    #   must match every attribute you name, and matches if it equals any of
    #   the values you give for that attribute. Omitting `filters` returns
    #   every enabled framework in the environment.
    #
    #   A criterion whose value matches nothing returns an empty page.
    #
    #   When you supply a single-valued `project` criterion alongside the
    #   `project` parameter, both values must match. If they differ, the
    #   response is empty.
    #   @return [Array<Types::EnabledFrameworkFilter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnabledFrameworksInput AWS API Documentation
    #
    class ListEnabledFrameworksInput < Struct.new(
      :environment_arn,
      :project,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] enabled_frameworks
    #   The compliance frameworks that are enabled.
    #   @return [Array<Types::EnabledFrameworkSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnabledFrameworksOutput AWS API Documentation
    #
    class ListEnabledFrameworksOutput < Struct.new(
      :enabled_frameworks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The criteria to filter connections by. Criteria for different
    #   attributes are combined with AND, and values within one criterion
    #   are combined with OR. If you omit this parameter, the response
    #   includes every connection in the environment.
    #   @return [Array<Types::ConnectionFilter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironmentConnectionsInput AWS API Documentation
    #
    class ListEnvironmentConnectionsInput < Struct.new(
      :environment_arn,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The connections in the environment that match the filters, for this
    #   page of results.
    #   @return [Array<Types::EnvironmentConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironmentConnectionsOutput AWS API Documentation
    #
    class ListEnvironmentConnectionsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironmentsInput AWS API Documentation
    #
    class ListEnvironmentsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environments
    #   The list of environments.
    #   @return [Array<Types::EnvironmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEnvironmentsOutput AWS API Documentation
    #
    class ListEnvironmentsOutput < Struct.new(
      :environments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project scope for the annotation list. Each request is scoped to
    #   one project.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The identifier of the evidence whose annotations are listed.
    #   @return [String]
    #
    # @!attribute [rw] evidence_version
    #   The version number of the evidence whose annotations are listed.
    #   Required. The operation returns annotations for exactly one version.
    #   To retrieve annotations across all versions, call `ListEvidence` to
    #   get the available versions, then call this operation once for each
    #   version.
    #   @return [Integer]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidenceAnnotationsInput AWS API Documentation
    #
    class ListEvidenceAnnotationsInput < Struct.new(
      :environment_arn,
      :project,
      :evidence_id,
      :evidence_version,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] annotations
    #   The list of annotation summaries returned by the request.
    #   @return [Array<Types::AnnotationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidenceAnnotationsOutput AWS API Documentation
    #
    class ListEvidenceAnnotationsOutput < Struct.new(
      :annotations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project to list evidence for. Each request is scoped to one
    #   project.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The response filter criteria. Optional. See `EvidenceFilterName` for
    #   the filterable attributes. A result must match every attribute you
    #   name, and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every evidence item in scope.
    #
    #   The `framework`, `framework-version`, and `control-id` filters match
    #   an evidence item when one of its linked controls matches all of
    #   them.
    #   @return [Array<Types::EvidenceFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidenceInput AWS API Documentation
    #
    class ListEvidenceInput < Struct.new(
      :environment_arn,
      :max_results,
      :next_token,
      :project,
      :filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] evidence
    #   The list of evidence summaries returned.
    #   @return [Array<Types::EvidenceSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListEvidenceOutput AWS API Documentation
    #
    class ListEvidenceOutput < Struct.new(
      :evidence,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] type
    #   The optional filter. Values are MANAGED, CUSTOM, or omit for both.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListFrameworksInput AWS API Documentation
    #
    class ListFrameworksInput < Struct.new(
      :type,
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] frameworks
    #   The list of compliance frameworks.
    #   @return [Array<Types::FrameworkSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListFrameworksOutput AWS API Documentation
    #
    class ListFrameworksOutput < Struct.new(
      :frameworks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The lifecycle state to filter results by. When specified, the
    #   operation returns only invitations in this state.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListInboundInvitationsInput AWS API Documentation
    #
    class ListInboundInvitationsInput < Struct.new(
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] invitation_summaries
    #   The invitations addressed to your account, for this page of results.
    #   @return [Array<Types::InboundInvitationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListInboundInvitationsOutput AWS API Documentation
    #
    class ListInboundInvitationsOutput < Struct.new(
      :invitation_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle state to filter results by. When specified, the
    #   operation returns only invitations in this state.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListOutboundInvitationsInput AWS API Documentation
    #
    class ListOutboundInvitationsInput < Struct.new(
      :environment_arn,
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] invitation_summaries
    #   The invitations extended from the environment, for this page of
    #   results.
    #   @return [Array<Types::InvitationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListOutboundInvitationsOutput AWS API Documentation
    #
    class ListOutboundInvitationsOutput < Struct.new(
      :invitation_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSetAssignmentsInput AWS API Documentation
    #
    class ListPermissionSetAssignmentsInput < Struct.new(
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assignments
    #   The list of permission set assignments.
    #   @return [Array<Types::PermissionSetAssignment>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSetAssignmentsOutput AWS API Documentation
    #
    class ListPermissionSetAssignmentsOutput < Struct.new(
      :assignments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSetsInput AWS API Documentation
    #
    class ListPermissionSetsInput < Struct.new(
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] permission_sets
    #   The list of permission sets.
    #   @return [Array<Types::PermissionSetSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListPermissionSetsOutput AWS API Documentation
    #
    class ListPermissionSetsOutput < Struct.new(
      :permission_sets,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListProjectsInput AWS API Documentation
    #
    class ListProjectsInput < Struct.new(
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] projects
    #   The list of projects.
    #   @return [Array<Types::ProjectSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListProjectsOutput AWS API Documentation
    #
    class ListProjectsOutput < Struct.new(
      :projects,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags attached to the resource, as key-value pairs.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTaskHistoryInput AWS API Documentation
    #
    class ListTaskHistoryInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] history
    #   The list of task history entries returned.
    #   @return [Array<Types::TaskHistoryEntry>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTaskHistoryOutput AWS API Documentation
    #
    class ListTaskHistoryOutput < Struct.new(
      :history,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project to list tasks for. Each request is scoped to one
    #   project.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The response filter criteria. Optional. See `TaskFilterName` for the
    #   filterable attributes. A result must match every attribute you name,
    #   and matches if it equals any of the values you give for that
    #   attribute. Omitting `filters` returns every task in the project.
    #
    #   A single-valued criterion for `framework`, `framework-version`, or
    #   `control-id` narrows the results when every broader component is
    #   also supplied. When a broader component is absent, the criterion is
    #   applied to the returned results.
    #
    #   An `assessment-id` criterion returns the task history for that
    #   assessment. It accepts one value and requires single-valued
    #   `framework`, `framework-version`, and `control-id` criteria
    #   alongside it.
    #   @return [Array<Types::TaskFilter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of records to return on one page. If you omit it,
    #   the operation uses its default page size. If more records are
    #   available, use the `nextToken` value from the response to get the
    #   next page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTasksInput AWS API Documentation
    #
    class ListTasksInput < Struct.new(
      :environment_arn,
      :project,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tasks
    #   The list of tasks.
    #   @return [Array<Types::TaskSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned by a previous request. Use it to
    #   retrieve the next page of results. If the value is null, there are
    #   no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ListTasksOutput AWS API Documentation
    #
    class ListTasksOutput < Struct.new(
      :tasks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a multi-account assessment across an organization.
    #
    # While the assessment is in progress, only `totalAccounts` and
    # `evaluatedAccounts` are populated. When the assessment finishes, the
    # remaining members are populated and `evaluatedAccounts` equals
    # `totalAccounts`.
    #
    # Not present for single-account assessments.
    #
    # @!attribute [rw] total_accounts
    #   The total number of member accounts included in the assessment.
    #   @return [Integer]
    #
    # @!attribute [rw] evaluated_accounts
    #   The number of evaluated member accounts, whether they completed or
    #   failed. Together with `totalAccounts`, this value shows assessment
    #   progress. Equals `totalAccounts` when the assessment finalizes.
    #   @return [Integer]
    #
    # @!attribute [rw] passed_count
    #   The accounts whose score was exactly 100.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_count
    #   The accounts whose score was exactly 0.
    #   @return [Integer]
    #
    # @!attribute [rw] partially_passed_count
    #   The accounts scoring strictly between 0 and 100.
    #   @return [Integer]
    #
    # @!attribute [rw] not_applicable_count
    #   The accounts excluded from the score because the control did not
    #   apply (no in-scope resources).
    #   @return [Integer]
    #
    # @!attribute [rw] failed_run_count
    #   The accounts for which the assessment run failed before producing an
    #   outcome. These accounts are excluded from the score.
    #   @return [Integer]
    #
    # @!attribute [rw] lowest_scoring_accounts
    #   The lowest-scoring accounts, ascending by score, at most 5.
    #   @return [Array<Types::AccountOutcome>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/OrganizationSummary AWS API Documentation
    #
    class OrganizationSummary < Struct.new(
      :total_accounts,
      :evaluated_accounts,
      :passed_count,
      :failed_count,
      :partially_passed_count,
      :not_applicable_count,
      :failed_run_count,
      :lowest_scoring_accounts)
      SENSITIVE = []
      include Aws::Structure
    end

    # Updates the organizational unit scope for the environment. Provide a
    # replacement OU list or set `cleared` to evaluate the entire
    # organization.
    #
    # @note OrganizationalUnitIdsUpdate is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] organizational_unit_ids
    #   The replacement list of organizational units. Accounts in nested
    #   organizational units under a listed organizational unit are
    #   included.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cleared
    #   Specifies whether to clear OU scoping and evaluate the entire
    #   organization.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/OrganizationalUnitIdsUpdate AWS API Documentation
    #
    class OrganizationalUnitIdsUpdate < Struct.new(
      :organizational_unit_ids,
      :cleared,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class OrganizationalUnitIds < OrganizationalUnitIdsUpdate; end
      class Cleared < OrganizationalUnitIdsUpdate; end
      class Unknown < OrganizationalUnitIdsUpdate; end
    end

    # A permission set assignment record.
    #
    # @!attribute [rw] assignment_id
    #   The unique identifier of the permission set assignment.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   The type of principal the permission set is assigned to.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   The unique identifier of the principal the permission set is
    #   assigned to.
    #   @return [String]
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] scope_type
    #   The type of the assignment scope. ENVIRONMENT for an
    #   environment-wide assignment, PROJECT when the assignment is scoped
    #   to the project named by scopeId.
    #   @return [String]
    #
    # @!attribute [rw] scope_id
    #   The identifier of the scoped resource. Omitted for environment-wide
    #   assignments.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the assignment was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PermissionSetAssignment AWS API Documentation
    #
    class PermissionSetAssignment < Struct.new(
      :assignment_id,
      :principal_type,
      :principal_id,
      :permission_set_id,
      :scope_type,
      :scope_id,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Full detail of a permission set.
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] permissions
    #   The permissions granted by the permission set.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the permission set was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the permission set was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PermissionSetDetail AWS API Documentation
    #
    class PermissionSetDetail < Struct.new(
      :permission_set_id,
      :name,
      :description,
      :permissions,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a permission set for list operations.
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] permission_count
    #   The number of permissions in the permission set.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PermissionSetSummary AWS API Documentation
    #
    class PermissionSetSummary < Struct.new(
      :permission_set_id,
      :name,
      :permission_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a project.
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ProjectSummary AWS API Documentation
    #
    class ProjectSummary < Struct.new(
      :project)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PublishFrameworkInput AWS API Documentation
    #
    class PublishFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [Types::Framework]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PublishFrameworkOutput AWS API Documentation
    #
    class PublishFrameworkOutput < Struct.new(
      :framework)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `PutControlStatusOverride`.
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The identifier of the control. The control must exist in the
    #   framework version.
    #   @return [String]
    #
    # @!attribute [rw] requirement_id
    #   The identifier of a requirement of the control. Specify it to
    #   declare or remove a decision on that requirement only. Omit it to
    #   apply the decision to the whole control. If the requirement doesn't
    #   belong to the control, AWS Assurance returns a
    #   `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The decision to declare. Specify one of the following values:
    #
    #   * `NOT_APPLICABLE` – Excludes the control or requirement from the
    #     project's outcome. Requires a `justification`. If a decision
    #     already exists, the new justification replaces it, and AWS
    #     Assurance updates `declaredBy` and `declaredAt`.
    #
    #   * `NONE` – Removes the current decision on the specified control or
    #     requirement. If you remove the decision on a control, the
    #     decisions on its individual requirements stay in place. A
    #     requirement stays not applicable while its control is not
    #     applicable.
    #   @return [String]
    #
    # @!attribute [rw] justification
    #   The reason that the control or requirement doesn't apply to the
    #   project. AWS Assurance keeps it as evidence for the decision.
    #   Required when `type` is `NOT_APPLICABLE`, and must contain 1–1,024
    #   characters that aren't all whitespace. Omit it when `type` is
    #   `NONE`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutControlStatusOverrideInput AWS API Documentation
    #
    class PutControlStatusOverrideInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :requirement_id,
      :type,
      :justification)
      SENSITIVE = [:justification]
      include Aws::Structure
    end

    # Output of `PutControlStatusOverride`.
    #
    # @!attribute [rw] status_override
    #   The decision that now applies to the specified control or
    #   requirement. Absent when `type` is `NONE`.
    #   @return [Types::StatusOverride]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutControlStatusOverrideOutput AWS API Documentation
    #
    class PutControlStatusOverrideOutput < Struct.new(
      :status_override)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `PutEvidence`.
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The file content. Required for a direct upload. You can't specify
    #   both `content` and `reference`.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the evidence. When you create new evidence, AWS
    #   Assurance derives the evidence ID from the title, in the form
    #   `assurance://{sanitized-title}`.
    #
    #   Required when you specify `content`. Optional when you specify
    #   `reference`. If you omit it, AWS Assurance uses the name of the
    #   referenced document.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The optional description of the evidence.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The ID of existing evidence. Specify it to add a new version of that
    #   evidence. Omit it to create new evidence.
    #   @return [String]
    #
    # @!attribute [rw] content_mime_type
    #   The declared Multipurpose Internet Mail Extensions (MIME) type of
    #   the file, for example `application/pdf`. AWS Assurance checks the
    #   declared type against the actual file content. For the list of
    #   registered types, see [Media Types][1] on the IANA website.
    #
    #
    #
    #   [1]: https://www.iana.org/assignments/media-types/media-types.xhtml
    #   @return [String]
    #
    # @!attribute [rw] project
    #   Project scope for the evidence.
    #   @return [String]
    #
    # @!attribute [rw] reference
    #   A link to the document. You can't specify both `reference` and
    #   `content`. Supported formats:
    #
    #   * For a file in GitHub, a link in the form
    #     https://github.com/\{owner}/\{repo}/blob/\{ref}/\{path}.
    #
    #   * For a document in SharePoint, any link to the document in the form
    #     https://\{tenant}.sharepoint.com/\{path}, including a sharing
    #     link.
    #
    #   * For an object in Amazon S3, a URI in the form
    #     s3://\{bucket}/\{key}. The bucket must be the evidence bucket
    #     configured for the environment.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the connection to read `reference` through, as returned by
    #   `ListEnvironmentConnections`. Each new version of the document uses
    #   this connection too.
    #
    #   Use this parameter only with `reference`.
    #
    #   If you omit this parameter, the operation uses the single connection
    #   that can read the document. If the environment has more than one
    #   connection to the same provider, specify this parameter.
    #   @return [String]
    #
    # @!attribute [rw] control_references
    #   The controls to link the evidence to when you add it. You can
    #   specify control links only when `purpose` is `CONTROL_EVIDENCE`.
    #   @return [Array<Types::ControlReference>]
    #
    # @!attribute [rw] link_mode
    #   Specifies whether AWS Assurance analyzes the evidence and links it
    #   to relevant controls. A link shows that the evidence is relevant to
    #   a control, not that you meet the control. An assessment determines
    #   whether you meet the control. Specify one of the following values:
    #
    #   * `AUTO` – AWS Assurance analyzes the evidence and adds control
    #     links.
    #
    #   * `MANUAL` – AWS Assurance doesn't analyze the evidence. You add
    #     control links yourself.
    #
    #   Automatic linking is available only to some accounts during the
    #   preview. If you omit this parameter, the default is `AUTO` for those
    #   accounts and `MANUAL` for all other accounts. Evidence whose
    #   `purpose` isn't `CONTROL_EVIDENCE` always has the mode `DISABLED`,
    #   which means that it can't be linked to controls. You can't specify
    #   `AUTO` for that evidence.
    #   @return [String]
    #
    # @!attribute [rw] purpose
    #   What the evidence is for. Specify one of the following values:
    #
    #   * `CONTROL_EVIDENCE` – Evidence that supports controls.
    #
    #   * `FRAMEWORK_SOURCE` – The document that you create a custom
    #     framework from. AWS Assurance never links this evidence to
    #     controls.
    #
    #   You can't specify `SCAN_EVIDENCE`. If you omit this parameter, a
    #   new version keeps the purpose of the existing evidence, and new
    #   evidence uses `CONTROL_EVIDENCE`. You can't change the purpose in a
    #   new version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutEvidenceInput AWS API Documentation
    #
    class PutEvidenceInput < Struct.new(
      :environment_arn,
      :content,
      :title,
      :description,
      :evidence_id,
      :content_mime_type,
      :project,
      :reference,
      :connection_id,
      :control_references,
      :link_mode,
      :purpose)
      SENSITIVE = [:content, :title, :description, :reference]
      include Aws::Structure
    end

    # Output of `PutEvidence`: the evidence item and its version.
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version number of the evidence.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/PutEvidenceOutput AWS API Documentation
    #
    class PutEvidenceOutput < Struct.new(
      :evidence_id,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   The 12-digit AWS account ID of the member account to register as the
    #   delegated administrator. The account must be an active member of the
    #   caller's organization.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RegisterOrganizationDelegatedAdminInput AWS API Documentation
    #
    class RegisterOrganizationDelegatedAdminInput < Struct.new(
      :account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   The account ID that was registered as delegated administrator.
    #   @return [String]
    #
    # @!attribute [rw] organization_id
    #   The ID of the organization in which AWS Assurance registered the
    #   delegated administrator.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RegisterOrganizationDelegatedAdminOutput AWS API Documentation
    #
    class RegisterOrganizationDelegatedAdminOutput < Struct.new(
      :account_id,
      :organization_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the environment that sent the invitation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RejectInvitationInput AWS API Documentation
    #
    class RejectInvitationInput < Struct.new(
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RejectInvitationOutput AWS API Documentation
    #
    class RejectInvitationOutput < Aws::EmptyStructure; end

    # A single check within a leaf control, scored independently during an
    # assessment. For document-based controls, the description defines what
    # the evaluation looks for. Findings, assessment results, and
    # remediation tasks reference the requirement by `id`.
    #
    # @!attribute [rw] id
    #   The unique identifier of the requirement.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the requirement.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Requirement AWS API Documentation
    #
    class Requirement < Struct.new(
      :id,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # The effective status of a single requirement of a control in a
    # project.
    #
    # @!attribute [rw] requirement_id
    #   The unique identifier of the requirement.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the requirement.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The effective outcome of the requirement. The outcome is
    #   `not_applicable` when the requirement or its control is declared not
    #   applicable, or when the most recent assessment determined that the
    #   requirement doesn't apply. It's `unable_to_assess` when no
    #   assessment produced an outcome for the requirement.
    #   @return [String]
    #
    # @!attribute [rw] status_override
    #   The decision declared directly on this requirement. Absent when no
    #   decision is declared on the requirement, including when the
    #   requirement is not applicable only because its control is declared
    #   not applicable.
    #   @return [Types::StatusOverride]
    #
    # @!attribute [rw] rationale
    #   The evaluator's explanation of the outcome from the most recent
    #   assessment.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the remediation task for this requirement in the
    #   project, when one exists. The task can be in any state, including
    #   `CANCELLED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RequirementStatus AWS API Documentation
    #
    class RequirementStatus < Struct.new(
      :requirement_id,
      :description,
      :status,
      :status_override,
      :rationale,
      :task_id)
      SENSITIVE = [:rationale]
      include Aws::Structure
    end

    # One query result. The field that's set shows how the result is
    # grouped.
    #
    # @note ResourceActivitiesEntry is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceActivitiesEntry corresponding to the set member.
    #
    # @!attribute [rw] action_detail
    #   The calls that the agent made to one API action.
    #   @return [Types::ActionCallDetail]
    #
    # @!attribute [rw] resource_detail
    #   The calls that the agent made to one resource.
    #   @return [Types::ResourceCallDetail]
    #
    # @!attribute [rw] session_detail
    #   An agent session in the time range of the query.
    #   @return [Types::SessionDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ResourceActivitiesEntry AWS API Documentation
    #
    class ResourceActivitiesEntry < Struct.new(
      :action_detail,
      :resource_detail,
      :session_detail,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ActionDetail < ResourceActivitiesEntry; end
      class ResourceDetail < ResourceActivitiesEntry; end
      class SessionDetail < ResourceActivitiesEntry; end
      class Unknown < ResourceActivitiesEntry; end
    end

    # A filter for the results of a resource activities query.
    #
    # @!attribute [rw] name
    #   The field to filter on. The only supported value is `sessionId`.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match exactly. A result matches the filter if it
    #   matches any of these values.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ResourceActivitiesFilter AWS API Documentation
    #
    class ResourceActivitiesFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Shows how many calls the agent made to one AWS resource, the kind of
    # access, and how many of those calls succeeded and failed.
    #
    # @!attribute [rw] resource_type
    #   The AWS CloudFormation resource type of the resource, such as
    #   `AWS::DynamoDB::Table`. The response omits this field when the type
    #   isn't known.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] access_type
    #   The kind of access that the agent had to the resource. Valid values:
    #
    #   * `READ` – The agent only read the resource.
    #
    #   * `WRITE` – The agent made at least one call that changed the
    #     resource.
    #   @return [String]
    #
    # @!attribute [rw] success_count
    #   The number of calls to the resource that succeeded.
    #   @return [Integer]
    #
    # @!attribute [rw] failure_count
    #   The number of calls to the resource that failed.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ResourceCallDetail AWS API Documentation
    #
    class ResourceCallDetail < Struct.new(
      :resource_type,
      :arn,
      :access_type,
      :success_count,
      :failure_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested resource was not found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] assignment_id
    #   The unique identifier of the permission set assignment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RevokePermissionSetInput AWS API Documentation
    #
    class RevokePermissionSetInput < Struct.new(
      :environment_arn,
      :assignment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/RevokePermissionSetOutput AWS API Documentation
    #
    class RevokePermissionSetOutput < Aws::EmptyStructure; end

    # The Amazon S3 location that a connection reads evidence from.
    #
    # @!attribute [rw] source_uri
    #   The S3 URI of the bucket or prefix, for example
    #   `s3://amzn-s3-demo-bucket/compliance/`. The bucket must be in the
    #   same AWS Region as the governance environment.
    #   @return [String]
    #
    # @!attribute [rw] expected_bucket_owner
    #   The ID of the AWS account that must own the bucket. Required for a
    #   bucket in another account. AWS Assurance sends this value with each
    #   request to the bucket, and the request fails if a different account
    #   owns the bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/S3ConnectionConfig AWS API Documentation
    #
    class S3ConnectionConfig < Struct.new(
      :source_uri,
      :expected_bucket_owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the source URI and, optionally, the expected bucket owner for
    # an Amazon S3 connection.
    #
    # @!attribute [rw] source_uri
    #   The Amazon S3 URI of the connection. To delete the connection, pass
    #   this value to `DeleteEnvironmentConnection` in
    #   `providerConfig.s3.sourceUri`.
    #   @return [String]
    #
    # @!attribute [rw] expected_bucket_owner
    #   The ID of the AWS account that must own the bucket. Absent if the
    #   connection doesn't specify an expected bucket owner.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/S3ConnectionDetails AWS API Documentation
    #
    class S3ConnectionDetails < Struct.new(
      :source_uri,
      :expected_bucket_owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies an Amazon S3 connection.
    #
    # @!attribute [rw] source_uri
    #   The Amazon S3 URI of the connection. To find it, call
    #   `ListEnvironmentConnections` and read `s3.sourceUri`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/S3ConnectionKey AWS API Documentation
    #
    class S3ConnectionKey < Struct.new(
      :source_uri)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would exceed a service quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An agent session on Amazon Bedrock AgentCore Runtime.
    #
    # @!attribute [rw] session_id
    #   The ID of the session, as reported by Amazon Bedrock AgentCore
    #   Runtime.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/SessionDetail AWS API Documentation
    #
    class SessionDetail < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Microsoft Entra tenant and the SharePoint Online sites to connect.
    #
    # @!attribute [rw] tenant_id
    #   The ID of the Microsoft Entra tenant, in globally unique identifier
    #   (GUID) format. If you specify it, your administrator approves access
    #   in one visit to Microsoft. If you omit it, your administrator
    #   approves access in two visits.
    #   @return [String]
    #
    # @!attribute [rw] sites
    #   The URLs of the SharePoint sites that the connection can read, from
    #   1 to 50. Ask a SharePoint administrator to grant the AWS Assurance
    #   application read access to each site. The connection can't discover
    #   which sites your administrator granted, so list each one here.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/SharePointConnectionConfig AWS API Documentation
    #
    class SharePointConnectionConfig < Struct.new(
      :tenant_id,
      :sites)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Microsoft Entra tenant and SharePoint Online sites that a
    # connection reads.
    #
    # @!attribute [rw] tenant_id
    #   The ID of the Microsoft Entra tenant that the administrator approved
    #   access in.
    #   @return [String]
    #
    # @!attribute [rw] site_url
    #   A site URL that the connection resolved. This field is empty if the
    #   connection didn't resolve a site URL.
    #   @return [String]
    #
    # @!attribute [rw] sites
    #   The URLs of the SharePoint sites that the connection can read.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/SharePointConnectionDetails AWS API Documentation
    #
    class SharePointConnectionDetails < Struct.new(
      :tenant_id,
      :site_url,
      :sites)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a SharePoint connection by its Microsoft Entra tenant.
    #
    # @!attribute [rw] tenant_id
    #   The ID of the Microsoft Entra tenant. This is the
    #   `sharepoint.tenantId` value in `ListEnvironmentConnections`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/SharePointConnectionKey AWS API Documentation
    #
    class SharePointConnectionKey < Struct.new(
      :tenant_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] context
    #   The optional user-provided context or guidance for the assessment
    #   evaluation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessmentInput AWS API Documentation
    #
    class StartAssessmentInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :project,
      :context)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] assessment_id
    #   The identifier of the newly started assessment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessmentOutput AWS API Documentation
    #
    class StartAssessmentOutput < Struct.new(
      :assessment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `StartAssessmentReportExport`.
    #
    # @!attribute [rw] environment_arn
    #   The ARN of the environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project the request is scoped to.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the framework to report on.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the framework.
    #   @return [String]
    #
    # @!attribute [rw] control_ids
    #   The control to include in the report. To report on the whole
    #   framework, omit this parameter.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessmentReportExportInput AWS API Documentation
    #
    class StartAssessmentReportExportInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of `StartAssessmentReportExport`.
    #
    # @!attribute [rw] export_id
    #   The identifier of the export. Use it to check the export status and
    #   to get the report.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartAssessmentReportExportOutput AWS API Documentation
    #
    class StartAssessmentReportExportOutput < Struct.new(
      :export_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of the environment to query in.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The project to query in.
    #   @return [String]
    #
    # @!attribute [rw] actor_arn
    #   The ARN of the agent runtime whose activity to query. The agent
    #   runtime must be in your AWS account.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The start of the time range to query, inclusive. The default is 24
    #   hours before the request.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The end of the time range to query, exclusive. The default is the
    #   time of the request.
    #   @return [Time]
    #
    # @!attribute [rw] aggregation_levels
    #   The ways to group the results. By default, the results include every
    #   grouping. Valid values:
    #
    #   * `ACTION` – Call counts for each AWS service and API action.
    #
    #   * `RESOURCE` – Call counts for each resource.
    #
    #   * `SESSION` – The agent sessions in the time range.
    #   @return [Array<String>]
    #
    # @!attribute [rw] filters
    #   The filters to apply to the results. A result must match every
    #   filter. Within one filter, a result must match at least one of the
    #   values. If you don't specify any filters, the query returns all
    #   activity in the time range.
    #   @return [Array<Types::ResourceActivitiesFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartResourceActivitiesQueryInput AWS API Documentation
    #
    class StartResourceActivitiesQueryInput < Struct.new(
      :environment_arn,
      :project,
      :actor_arn,
      :start_time,
      :end_time,
      :aggregation_levels,
      :filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] query_id
    #   The ID of the query. Pass it to `GetResourceActivitiesQueryResults`
    #   to get the status and results of the query. The ID doesn't give
    #   access to the results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StartResourceActivitiesQueryOutput AWS API Documentation
    #
    class StartResourceActivitiesQueryOutput < Struct.new(
      :query_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A decision declared on a control or requirement in a project, with its
    # justification and attribution.
    #
    # @!attribute [rw] type
    #   The decision.
    #   @return [String]
    #
    # @!attribute [rw] justification
    #   The justification supplied with the decision.
    #   @return [String]
    #
    # @!attribute [rw] declared_by
    #   The principal who declared the decision. If you sign in through AWS
    #   IAM Identity Center, this is your user identifier. Otherwise, it's
    #   the ARN of the AWS Identity and Access Management (IAM) principal
    #   that you used to make the request.
    #   @return [String]
    #
    # @!attribute [rw] declared_at
    #   The time when the decision was declared. AWS Assurance sets this
    #   value and updates it each time you declare the decision again.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/StatusOverride AWS API Documentation
    #
    class StatusOverride < Struct.new(
      :type,
      :justification,
      :declared_by,
      :declared_at)
      SENSITIVE = [:justification]
      include Aws::Structure
    end

    # A key-value tag.
    #
    # @!attribute [rw] key
    #   The tag key.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The tag value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags attached to the resource, as key-value pairs.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # Full task structure returned in responses.
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the task belongs to.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the task.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the task.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The identity of the principal who created the task.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The deadline for the task.
    #   @return [Time]
    #
    # @!attribute [rw] priority
    #   The relative priority of the item.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the task was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/Task AWS API Documentation
    #
    class Task < Struct.new(
      :environment,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :title,
      :description,
      :status,
      :created_by,
      :due_at,
      :priority,
      :created_at,
      :updated_at)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # A single `ListTasks` filter criterion. Values within one criterion are
    # combined with OR; criteria naming different attributes are combined
    # with AND. Repeating an attribute name unions its value lists. Every
    # criterion matches on exact equality.
    #
    # @!attribute [rw] name
    #   The task attribute to match on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match the attribute against, compared for exact
    #   equality.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TaskFilter AWS API Documentation
    #
    class TaskFilter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Entry in task history.
    #
    # @!attribute [rw] comment
    #   The comment.
    #   @return [String]
    #
    # @!attribute [rw] modified_by
    #   The identity of the principal who made this historical change.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when this historical change was made.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TaskHistoryEntry AWS API Documentation
    #
    class TaskHistoryEntry < Struct.new(
      :comment,
      :modified_by,
      :updated_at)
      SENSITIVE = [:comment]
      include Aws::Structure
    end

    # Identifying key for a single task in a batch request (within the
    # environment and project named in the request).
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TaskKey AWS API Documentation
    #
    class TaskKey < Struct.new(
      :framework,
      :framework_version,
      :control_id,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a summary of a task.
    #
    # @!attribute [rw] environment
    #   The name of the governance environment the task belongs to.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of the task.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The identity of the principal who created the task.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The assessment whose task history this task was reached through.
    #   Present when the request selected an assessment.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The deadline for the task.
    #   @return [Time]
    #
    # @!attribute [rw] priority
    #   The relative priority of the item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/TaskSummary AWS API Documentation
    #
    class TaskSummary < Struct.new(
      :environment,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :task_id,
      :title,
      :status,
      :created_by,
      :assessment_id,
      :due_at,
      :priority)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was throttled.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] comment_id
    #   The unique identifier of the comment.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The replacement free-text content of the comment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateCommentInput AWS API Documentation
    #
    class UpdateCommentInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :comment_id,
      :content)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateCommentOutput AWS API Documentation
    #
    class UpdateCommentOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The new display name for the control group. Omit to leave it
    #   unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description for the control group. Omit to leave it
    #   unchanged.
    #   @return [String]
    #
    # @!attribute [rw] display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControlGroupInput AWS API Documentation
    #
    class UpdateControlGroupInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :title,
      :description,
      :display_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControlGroupOutput AWS API Documentation
    #
    class UpdateControlGroupOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] parent_control_id
    #   The identifier of the parent control group.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The new display name for the control. Omit to leave it unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description for the control. Omit to leave it unchanged.
    #   @return [String]
    #
    # @!attribute [rw] requirements
    #   The replacement set of requirements. Supplying this replaces the
    #   control's existing requirements in full; omit to leave them
    #   unchanged.
    #   @return [Array<Types::Requirement>]
    #
    # @!attribute [rw] display_order
    #   The ordering key that determines the display sequence within the
    #   framework.
    #   @return [Integer]
    #
    # @!attribute [rw] control_intents
    #   The technical control intents that classify how an assessment
    #   evaluates this leaf control. Supplying at least one intent makes the
    #   control eligible for automated scanning. Leaf controls only.
    #   @return [Array<String>]
    #
    # @!attribute [rw] workflow_type
    #   The optional evaluation workflow type. When omitted and
    #   controlIntents are present, the service defaults this to
    #   automated-scan. Leaf controls only.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControlInput AWS API Documentation
    #
    class UpdateControlInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :control_id,
      :parent_control_id,
      :title,
      :description,
      :requirements,
      :display_order,
      :control_intents,
      :workflow_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateControlOutput AWS API Documentation
    #
    class UpdateControlOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the environment.
    #   @return [String]
    #
    # @!attribute [rw] identity_store
    #   The update to the identity store configuration. You can provide a
    #   new configuration or disable the identity store.
    #   @return [Types::IdentityStoreUpdate]
    #
    # @!attribute [rw] operator_role
    #   The IAM role that AWS Assurance assumes to issue temporary
    #   credentials to operators who use your application. The role's trust
    #   policy must allow the AWS Assurance service principal to call
    #   `sts:AssumeRole`.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of the AWS KMS key that encrypts evidence. To change the
    #   key, specify a new ARN. To remove the key, specify an empty string.
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   The AWS Regions to evaluate across. Replaces existing list. Send
    #   empty list to revert to all generally available Regions in the
    #   partition.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_scope
    #   The set of AWS accounts this environment evaluates.
    #
    #   ORGANIZATION: convert the environment into an organization
    #   environment. Only valid when the environment is owned by the
    #   organization's management account and AWS Organizations trusted
    #   access for AWS Assurance is enabled; you must be in that
    #   organization. Idempotent when the scope is already ORGANIZATION.
    #
    #   SINGLE\_ACCOUNT: revert the environment to evaluating only its own
    #   account. This operation is idempotent when the scope is already
    #   SINGLE\_ACCOUNT. After this change, the environment no longer
    #   evaluates organization member accounts.
    #
    #   null or omitted: leaves the environment's scope unchanged.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_ids
    #   The replacement organizational unit scope for the environment.
    #   Provide a replacement list of organizational units, or set cleared
    #   to evaluate the entire organization. Only valid on an organization
    #   environment, or together with a scope change to ORGANIZATION. Null
    #   or omitted leaves organizational unit scoping unchanged.
    #   @return [Types::OrganizationalUnitIdsUpdate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEnvironmentInput AWS API Documentation
    #
    class UpdateEnvironmentInput < Struct.new(
      :environment_arn,
      :description,
      :identity_store,
      :operator_role,
      :kms_key_arn,
      :regions,
      :environment_scope,
      :organizational_unit_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEnvironmentOutput AWS API Documentation
    #
    class UpdateEnvironmentOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] evidence_id
    #   The unique identifier of the evidence item.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The optional new title.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The optional new description.
    #   @return [String]
    #
    # @!attribute [rw] add_control_reference_links
    #   The control links to add.
    #   @return [Array<Types::ControlReference>]
    #
    # @!attribute [rw] remove_control_reference_links
    #   The control links to remove. AWS Assurance doesn't suggest removed
    #   links again.
    #   @return [Array<Types::ControlReference>]
    #
    # @!attribute [rw] link_mode
    #   Controls whether AWS Assurance analyzes the latest version of the
    #   evidence again and suggests new control links. Specify one of the
    #   following values:
    #
    #   * `AUTO` – Starts an analysis. The analysis only adds links. It
    #     keeps existing links, and it doesn't suggest links that you
    #     removed.
    #
    #   * `MANUAL` – Doesn't run an analysis. This is the default if you
    #     omit this parameter.
    #
    #   You can't specify `DISABLED`. If an analysis that started less than
    #   10 minutes ago is still running, AWS Assurance returns a
    #   `ConflictException`. Other changes in the same request might already
    #   be applied, so it's safe to retry.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEvidenceInput AWS API Documentation
    #
    class UpdateEvidenceInput < Struct.new(
      :environment_arn,
      :project,
      :evidence_id,
      :title,
      :description,
      :add_control_reference_links,
      :remove_control_reference_links,
      :link_mode)
      SENSITIVE = [:title, :description]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateEvidenceOutput AWS API Documentation
    #
    class UpdateEvidenceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The human-readable title of the framework.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the framework.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateFrameworkInput AWS API Documentation
    #
    class UpdateFrameworkInput < Struct.new(
      :environment_arn,
      :framework,
      :framework_version,
      :title,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [Types::Framework]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateFrameworkOutput AWS API Documentation
    #
    class UpdateFrameworkOutput < Struct.new(
      :framework)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] permission_set_id
    #   The identifier of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the permission set.
    #   @return [String]
    #
    # @!attribute [rw] permissions
    #   The permissions granted by the permission set.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdatePermissionSetInput AWS API Documentation
    #
    class UpdatePermissionSetInput < Struct.new(
      :environment_arn,
      :permission_set_id,
      :name,
      :description,
      :permissions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdatePermissionSetOutput AWS API Documentation
    #
    class UpdatePermissionSetOutput < Aws::EmptyStructure; end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] resource_filters
    #   The filters that determine which resources are in scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateProjectInput AWS API Documentation
    #
    class UpdateProjectInput < Struct.new(
      :environment_arn,
      :project,
      :resource_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] resource_filters
    #   The filters that determine which resources are in scope.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateProjectOutput AWS API Documentation
    #
    class UpdateProjectOutput < Struct.new(
      :project,
      :resource_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The ARN of this governance environment.
    #   @return [String]
    #
    # @!attribute [rw] project
    #   The name of the project.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The name of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] framework_version
    #   The version of the compliance framework.
    #   @return [String]
    #
    # @!attribute [rw] control_id
    #   The control identifier. Optional. If omitted, the operation applies
    #   to the full framework.
    #   @return [String]
    #
    # @!attribute [rw] assessment_id
    #   The identifier of the assessment.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The identifier of the task.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle state to set on the task.
    #   @return [String]
    #
    # @!attribute [rw] due_at
    #   The new deadline for the task.
    #   @return [Time]
    #
    # @!attribute [rw] priority
    #   The relative priority of the item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateTaskInput AWS API Documentation
    #
    class UpdateTaskInput < Struct.new(
      :environment_arn,
      :project,
      :framework,
      :framework_version,
      :control_id,
      :assessment_id,
      :task_id,
      :status,
      :due_at,
      :priority)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] task
    #   The remediation task after the update, including its status,
    #   priority and due date.
    #   @return [Types::Task]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/UpdateTaskOutput AWS API Documentation
    #
    class UpdateTaskOutput < Struct.new(
      :task)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed validation.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Streaming union of chat events emitted during a session.
    #
    # EventStream is an Enumerator of Events.
    #  #event_types #=> Array, returns all modeled event types in the stream
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/assurance-2022-07-26/ChatEventStream AWS API Documentation
    #
    class ChatEventStream < Enumerator

      def event_types
        [
          :chunk,
          :tool_call,
          :response,
          :chat_error
        ]
      end

    end

  end
end

