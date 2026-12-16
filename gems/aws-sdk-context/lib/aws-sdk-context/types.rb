# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Context
  module Types

    # @!attribute [rw] curation_proposal_id
    #   The ID of the proposal to accept.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails
    #   with `ResourceNotFoundException`.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The revisionId the curator observed. A mismatch means a stale view.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry with the same token returns
    #   the proposal's current state, and the same token used with another
    #   proposal returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AcceptCurationProposalRequest AWS API Documentation
    #
    class AcceptCurationProposalRequest < Struct.new(
      :curation_proposal_id,
      :agent_context_id,
      :revision_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The proposal after this call, in its new status.
    #
    # @!attribute [rw] change_set_id
    #   The change set this proposal reviews. UpdateChangeSet edits that
    #   change set in place, so this ID never changes.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line English title that AWS Context composes for the proposal,
    #   at most 1,024 characters. For example, `Add 'orders' and 2 more
    #   entities, and 20 relationships`, `Add 'orders → customers' and 2
    #   more relationships`, or `Associate ontology 'my-ontology' version
    #   2`. The title names the lead node (the node that starts the most
    #   edges, otherwise the first node) by its name, or by its ID if it has
    #   no name. For an edge-only change, it names the lead relationship's
    #   two node IDs. For an ontology load, it names the ontology ID and
    #   version. The title is for display only. It is not translated and is
    #   not meant to be parsed.
    #
    #   For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    #   contains only the verb and the counts, with no node, edge, type, or
    #   ontology. The title is absent when the change set is unreadable or
    #   has nothing to describe, such as a change set that records a
    #   connection's removal. A node name or ID, ontology ID, or ontology
    #   version longer than 128 characters is truncated to 128 characters,
    #   ending in `…`.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set (see `Activity`). This
    #   member can be absent, so handle a proposal that has no activity. For
    #   example, it's absent when the change set is unreadable, when AWS
    #   Context wrote the change set to load an ontology's schema, when the
    #   change set records a connection's removal, and when this API
    #   version doesn't recognize the activity.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token. Pass it back as `revisionId` when you
    #   accept or reject the proposal.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the curation proposal, such as `PENDING_REVIEW` while
    #   it waits for a decision, `APPROVED` or `REJECTED` once it is
    #   decided, or `ARCHIVED` when the connection that produced it was
    #   removed from the agent context. New values can be added, so handle a
    #   status that you don't recognize.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change
    #     set failed. This status is final. To apply the change, submit it
    #     again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   Why the service decided the proposal, when it did: REQUEST\_EXPIRED
    #   when a holding policy's auto-reject window passed with no decision.
    #   Absent when a curator decided it.
    #
    #   Valid values:
    #
    #   * `REQUEST_EXPIRED` - The auto-reject window of a policy that held
    #     the proposal passed with no decision, so the service rejected it.
    #
    #   * `CONNECTION_REMOVED` - The connection was removed from the agent
    #     context. AWS Context removes the data that only that connection
    #     produced, and archives the connection's pending proposals.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   Who can read the authorizing change set's content. See
    #   `AccessControl`. If the value is `ACL_RESTRICTED`,
    #   `ListChangeSetOperations` on `changeSetId` returns the operations
    #   only to an allowed end user. Any other caller gets
    #   `AccessDeniedException`, and `GetChangeSet` returns only metadata,
    #   and the proposal's title has no node names or edge endpoints. The
    #   service returns `accessControl` on every proposal.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the review window closes, which is when a
    #   holding policy's `autoRejectAfterSeconds` elapses. If no curator
    #   has decided the proposal by then, AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    #   `PENDING_REVIEW` and a holding policy set a window. Absent on every
    #   other status.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation proposal was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the curation proposal was last updated, such
    #   as when its change set was edited or the proposal was decided. Equal
    #   to `createdAt` until the first update.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    #   Absent otherwise.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The proposal's opaque instance ID. Requests take it as
    #   `curationProposalId`.
    #   @return [String]
    #
    # @!attribute [rw] triggering_policies
    #   The policies that routed this change set to review (the
    #   `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent
    #   if none held it.
    #   @return [Array<Types::TriggeringPolicy>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AcceptCurationProposalResponse AWS API Documentation
    #
    class AcceptCurationProposalResponse < Struct.new(
      :change_set_id,
      :title,
      :generated_by,
      :revision_id,
      :status,
      :status_reason_code,
      :access_control,
      :agent_context_id,
      :expires_at,
      :created_at,
      :updated_at,
      :status_reason,
      :id,
      :triggering_policies)
      SENSITIVE = []
      include Aws::Structure
    end

    # The authorization that AWS Context uses to read a connection's data
    # source at search time. Specify at most one member. For a third-party
    # connection, configure Credential Broker settings on its AWS Glue
    # connection, not in this structure.
    #
    # @note AccessConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AccessConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AccessConfig corresponding to the set member.
    #
    # @!attribute [rw] iam_role
    #   Assume-role access. The service assumes `roleArn` to read the
    #   connection's data source.
    #   @return [Types::IamRoleAccess]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AccessConfig AWS API Documentation
    #
    class AccessConfig < Struct.new(
      :iam_role,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class IamRole < AccessConfig; end
      class Unknown < AccessConfig; end
    end

    # Who can see information a caller writes into AWS Context: an access
    # control list whose entries each allow or deny one end user or group,
    # or every reader (`*`). Deny wins: a reader matched by a `DENY` entry,
    # by ID, through a group or by `*`, is denied even when an `ALLOW` entry
    # also matches. Otherwise a reader matched by an `ALLOW` entry is
    # allowed. Every other reader is denied. What an absent
    # `AccessControlConfig`, or an absent or empty list, means is stated by
    # the operation member that takes it.
    #
    # @!attribute [rw] access_control_list
    #   Entries, each allowing or denying one principal.
    #   @return [Array<Types::AccessControlEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AccessControlConfig AWS API Documentation
    #
    class AccessControlConfig < Struct.new(
      :access_control_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Allows or denies one end user or group, or every reader (`*`).
    #
    # @!attribute [rw] access
    #   Specifies whether the principal can see the information.
    #
    #   Valid values:
    #
    #   * `ALLOW` - Access is allowed.
    #
    #   * `DENY` - Access is denied.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   The principal's opaque user or group ID, or `*` for every reader
    #   authorized on the resource.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Specifies whether `principalId` names a user or a group. Required
    #   unless `principalId` is `*`, where it is ignored.
    #
    #   Valid values:
    #
    #   * `USER` - An end user.
    #
    #   * `GROUP` - A group of end users.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AccessControlEntry AWS API Documentation
    #
    class AccessControlEntry < Struct.new(
      :access,
      :principal_id,
      :principal_type)
      SENSITIVE = [:principal_id]
      include Aws::Structure
    end

    # You don't have sufficient access to perform this operation. Verify
    # that you have permission to perform the operation on the resource.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Condensed representation of an agent context for ListAgentContexts.
    #
    # @!attribute [rw] id
    #   The agent context's opaque ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The agent context's ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The agent context's friendly name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description. Absent when none was set.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The agent context's lifecycle status.
    #
    #   Valid values:
    #
    #   * `CREATING` - The agent context is being created.
    #
    #   * `ACTIVE` - The agent context is ready to use.
    #
    #   * `UPDATING` - The agent context is being updated.
    #
    #   * `DELETING` - The agent context is being deleted.
    #
    #   * `FAILED` - The agent context failed.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the agent context was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   How your employees sign in to this agent context's MCP server
    #   through your identity provider (workforce sign-in). `status` reads
    #   ENABLED while a sign-in URL is stored, DISABLED otherwise.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgentContextSummary AWS API Documentation
    #
    class AgentContextSummary < Struct.new(
      :id,
      :arn,
      :name,
      :description,
      :status,
      :created_at,
      :updated_at,
      :workforce_sign_in_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # A retrieval the agent decided to run.
    #
    # @!attribute [rw] input_query
    #   The query the agent composed.
    #   @return [String]
    #
    # @!attribute [rw] source_retrievers
    #   The sources that the retrieval targets: an agent context, a
    #   knowledge base, or a data source.
    #   @return [Array<Types::AgenticRetrieveSourceRetriever>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveAction AWS API Documentation
    #
    class AgenticRetrieveAction < Struct.new(
      :input_query,
      :source_retrievers)
      SENSITIVE = [:input_query]
      include Aws::Structure
    end

    # A problem that failed the step.
    #
    # @!attribute [rw] message
    #   A description of the problem that caused the step to fail.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveFailure AWS API Documentation
    #
    class AgenticRetrieveFailure < Struct.new(
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # A question to answer against an agent context, and optional settings
    # for how the answer is retrieved and returned.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context to retrieve from, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] messages
    #   The conversation, as an ordered list of turns. A single-question
    #   caller sends one user message. The list carries multi-turn history
    #   so a follow-up resolves against earlier turns.
    #   @return [Array<Types::Message>]
    #
    # @!attribute [rw] session_id
    #   Optional. A key that you supply to group related calls, for example
    #   the turns of one conversation, for trace storage and analysis.
    #   Grouping is per account, across agent contexts, so use a value that
    #   is unique to each conversation.
    #   @return [String]
    #
    # @!attribute [rw] analysis_configuration
    #   Optional controls for post-call analysis of the retrieval: whether
    #   its trace is stored for analysis.
    #   @return [Types::AnalysisConfiguration]
    #
    # @!attribute [rw] retrieval_configuration
    #   Optional bounds and configuration for the agent loop.
    #   @return [Types::RetrievalConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveRequest AWS API Documentation
    #
    class AgenticRetrieveRequest < Struct.new(
      :agent_context_id,
      :messages,
      :session_id,
      :analysis_configuration,
      :retrieval_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a retrieval. `retrievedContext` is always present. A
    # response that only asks for authorization carries
    # `authorizationRequired` beside an empty `retrievedContext`.
    #
    # @!attribute [rw] retrieved_context
    #   The ranked, structured context that the agent assembled across all
    #   iterations, without duplicates. Always present. Each entry is a
    #   graph node, a graph edge, or a document.
    #   @return [Array<Types::RetrievedContext>]
    #
    # @!attribute [rw] answer
    #   The synthesized natural-language answer, when one was generated.
    #   @return [String]
    #
    # @!attribute [rw] citations
    #   Maps spans of answer to the supporting entities, when an answer was
    #   generated.
    #   @return [Array<Types::Citation>]
    #
    # @!attribute [rw] authorization_required
    #   Present when you must authorize access to a third-party resource. If
    #   `retrievedContext` is empty, no result was retrieved. Otherwise, the
    #   result leaves out one or more resources that you have not
    #   authorized. Show `authorizationUrl` to the user and retry after they
    #   consent.
    #   @return [Types::AuthorizationRequired]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveResponse AWS API Documentation
    #
    class AgenticRetrieveResponse < Struct.new(
      :retrieved_context,
      :answer,
      :citations,
      :authorization_required)
      SENSITIVE = [:answer]
      include Aws::Structure
    end

    # A chunk of the generated answer text.
    #
    # @!attribute [rw] text
    #   The next chunk of the generated answer. Concatenate the `text` of
    #   every response event, in the order received, to get the complete
    #   answer, which the final `result` event also returns.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveResponseEvent AWS API Documentation
    #
    class AgenticRetrieveResponseEvent < Struct.new(
      :text,
      :event_type)
      SENSITIVE = [:text]
      include Aws::Structure
    end

    # The final event of a successful stream: the answer and the ranked
    # retrieved context.
    #
    # @!attribute [rw] retrieved_context
    #   The ranked, structured context that the agent assembled across all
    #   iterations, without duplicates. Always present. Each entry is a
    #   graph node, a graph edge, or a document.
    #   @return [Array<Types::RetrievedContext>]
    #
    # @!attribute [rw] answer
    #   The synthesized natural-language answer, when one was generated.
    #   @return [String]
    #
    # @!attribute [rw] citations
    #   Maps spans of answer to the supporting entities, when an answer was
    #   generated.
    #   @return [Array<Types::Citation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveResultEvent AWS API Documentation
    #
    class AgenticRetrieveResultEvent < Struct.new(
      :retrieved_context,
      :answer,
      :citations,
      :event_type)
      SENSITIVE = [:answer]
      include Aws::Structure
    end

    # A source a retrieval targets.
    #
    # @!attribute [rw] identifier
    #   The source's identifier: an agent context ARN, a knowledge base ID,
    #   or a data source ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveSourceRetriever AWS API Documentation
    #
    class AgenticRetrieveSourceRetriever < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # A question to answer against an agent context, and optional settings
    # for how the answer is retrieved.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context to retrieve from, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] messages
    #   The conversation, as an ordered list of turns. A single-question
    #   caller sends one user message. The list carries multi-turn history
    #   so a follow-up resolves against earlier turns.
    #   @return [Array<Types::Message>]
    #
    # @!attribute [rw] session_id
    #   Optional. A key that you supply to group related calls, for example
    #   the turns of one conversation, for trace storage and analysis.
    #   Grouping is per account, across agent contexts, so use a value that
    #   is unique to each conversation.
    #   @return [String]
    #
    # @!attribute [rw] analysis_configuration
    #   Optional controls for post-call analysis of the retrieval: whether
    #   its trace is stored for analysis. Trace events are streamed either
    #   way.
    #   @return [Types::AnalysisConfiguration]
    #
    # @!attribute [rw] retrieval_configuration
    #   Optional bounds and configuration for the agent loop.
    #   @return [Types::StreamRetrievalConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveStreamRequest AWS API Documentation
    #
    class AgenticRetrieveStreamRequest < Struct.new(
      :agent_context_id,
      :messages,
      :session_id,
      :analysis_configuration,
      :retrieval_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stream
    #   The events of the retrieval, in order: progress events while the
    #   agent context is searched, chunks of the answer as it is written,
    #   and a final result with the answer and the retrieved context. An
    #   error event ends the stream.
    #   @return [Types::AgenticRetrieveStreamOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveStreamResponse AWS API Documentation
    #
    class AgenticRetrieveStreamResponse < Struct.new(
      :stream)
      SENSITIVE = []
      include Aws::Structure
    end

    # A progress event in an AgenticRetrieveStream response. It reports that
    # a planning or retrieval step of the retrieval started, succeeded, or
    # failed.
    #
    # @!attribute [rw] id
    #   Unique identifier for the event.
    #   @return [String]
    #
    # @!attribute [rw] occurred_at
    #   When the event occurred.
    #   @return [Time]
    #
    # @!attribute [rw] attributes
    #   The step that the event reports on, the status of the step, and what
    #   happened in it.
    #   @return [Types::AgenticRetrieveTraceEventAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveTraceEvent AWS API Documentation
    #
    class AgenticRetrieveTraceEvent < Struct.new(
      :id,
      :occurred_at,
      :attributes,
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The details of a trace event: the step it reports on, the status of
    # the step, and the retrievals, warnings, and failures that the step
    # produced.
    #
    # @!attribute [rw] step
    #   The step of the agent loop that this event reports on. Valid values:
    #
    #   * `Planning` - The agent is planning which retrievals to run.
    #
    #   * `Retrieval` - The agent is running a retrieval.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the step. Valid values:
    #
    #   * `IN_PROGRESS` - The step started.
    #
    #   * `SUCCEEDED` - The step finished successfully.
    #
    #   * `FAILED` - The step failed. `failures` describes why.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Human-readable description of the step's state.
    #   @return [String]
    #
    # @!attribute [rw] actions
    #   The retrievals the agent planned. Present on Planning events only.
    #   @return [Array<Types::AgenticRetrieveAction>]
    #
    # @!attribute [rw] warnings
    #   Problems that did not stop the step.
    #   @return [Array<Types::AgenticRetrieveWarning>]
    #
    # @!attribute [rw] failures
    #   Problems that failed the step.
    #   @return [Array<Types::AgenticRetrieveFailure>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveTraceEventAttributes AWS API Documentation
    #
    class AgenticRetrieveTraceEventAttributes < Struct.new(
      :step,
      :status,
      :message,
      :actions,
      :warnings,
      :failures)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # A problem that did not stop the step.
    #
    # @!attribute [rw] message
    #   A description of the problem. The step continued despite it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveWarning AWS API Documentation
    #
    class AgenticRetrieveWarning < Struct.new(
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # Controls post-call analysis of the agent run.
    #
    # @!attribute [rw] emit_trace
    #   Specifies whether AWS Context stores this call's agent trace for
    #   asynchronous analysis. Absent means ENABLED. A trace is stored only
    #   when the agent context's traceAnalysisConfig also has status and
    #   includeContextAgentTraces ENABLED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AnalysisConfiguration AWS API Documentation
    #
    class AnalysisConfiguration < Struct.new(
      :emit_trace)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value of a property on a node or an edge in an agent context.
    # Exactly one member is set, and the member that is set determines the
    # value's type.
    #
    # @note AnyValue is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AnyValue is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AnyValue corresponding to the set member.
    #
    # @!attribute [rw] string_value
    #   A string value, up to 2,048 characters.
    #   @return [String]
    #
    # @!attribute [rw] int_value
    #   A 32-bit signed integer value.
    #   @return [Integer]
    #
    # @!attribute [rw] long_value
    #   A 64-bit signed integer value.
    #   @return [Integer]
    #
    # @!attribute [rw] bool_value
    #   A Boolean value.
    #   @return [Boolean]
    #
    # @!attribute [rw] float_value
    #   A single-precision (32-bit) floating-point value.
    #   @return [Float]
    #
    # @!attribute [rw] double_value
    #   A double-precision (64-bit) floating-point value.
    #   @return [Float]
    #
    # @!attribute [rw] string_list_value
    #   A list of up to 1,000 string values, each up to 2,048 characters.
    #   @return [Array<String>]
    #
    # @!attribute [rw] int_list_value
    #   A list of up to 1,000 32-bit signed integer values.
    #   @return [Array<Integer>]
    #
    # @!attribute [rw] long_list_value
    #   A list of up to 1,000 64-bit signed integer values.
    #   @return [Array<Integer>]
    #
    # @!attribute [rw] float_list_value
    #   A list of up to 1,000 single-precision (32-bit) floating-point
    #   values.
    #   @return [Array<Float>]
    #
    # @!attribute [rw] double_list_value
    #   A list of up to 1,000 double-precision (64-bit) floating-point
    #   values.
    #   @return [Array<Float>]
    #
    # @!attribute [rw] bool_list_value
    #   A list of up to 1,000 Boolean values.
    #   @return [Array<Boolean>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AnyValue AWS API Documentation
    #
    class AnyValue < Struct.new(
      :string_value,
      :int_value,
      :long_value,
      :bool_value,
      :float_value,
      :double_value,
      :string_list_value,
      :int_list_value,
      :long_list_value,
      :float_list_value,
      :double_list_value,
      :bool_list_value,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringValue < AnyValue; end
      class IntValue < AnyValue; end
      class LongValue < AnyValue; end
      class BoolValue < AnyValue; end
      class FloatValue < AnyValue; end
      class DoubleValue < AnyValue; end
      class StringListValue < AnyValue; end
      class IntListValue < AnyValue; end
      class LongListValue < AnyValue; end
      class FloatListValue < AnyValue; end
      class DoubleListValue < AnyValue; end
      class BoolListValue < AnyValue; end
      class Unknown < AnyValue; end
    end

    # @!attribute [rw] agent_context_id
    #   The agent context, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to associate with the agent context.
    #   If the policy doesn't exist in your account, the request fails with
    #   `ResourceNotFoundException`. If it was deleted, the request fails
    #   with `ConflictException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AssociateCurationPolicyRequest AWS API Documentation
    #
    class AssociateCurationPolicyRequest < Struct.new(
      :agent_context_id,
      :curation_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The association between an agent context and a curation policy. The
    # agent context enforces the policy's latest published version.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy that is associated with the agent
    #   context.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AssociateCurationPolicyResponse AWS API Documentation
    #
    class AssociateCurationPolicyResponse < Struct.new(
      :agent_context_id,
      :curation_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The end user must open `authorizationUrl` and consent to third-party
    # access before you retry the request.
    #
    # @!attribute [rw] authorization_url
    #   The URL the end user opens to consent. Single-use and bound to the
    #   caller's identity.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A short, user-facing explanation of what is being authorized.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AuthorizationRequired AWS API Documentation
    #
    class AuthorizationRequired < Struct.new(
      :authorization_url,
      :message)
      SENSITIVE = [:authorization_url]
      include Aws::Structure
    end

    # @!attribute [rw] ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   cancel.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelOntologyInductionRequest AWS API Documentation
    #
    class CancelOntologyInductionRequest < Struct.new(
      :ontology_induction_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the induction, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ontology induction.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the induction after the cancel request. Always
    #   CANCELLED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelOntologyInductionResponse AWS API Documentation
    #
    class CancelOntologyInductionResponse < Struct.new(
      :id,
      :arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context, as an ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the task to cancel.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelTaskRequest AWS API Documentation
    #
    class CancelTaskRequest < Struct.new(
      :agent_context_id,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the task.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the task. It is set by the `inputConfiguration` member
    #   that the task was started with: `IMPORT_DATA_DICTIONARY`,
    #   `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    #   and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    #   is `CANCELLING` until it stops.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the task, as given to StartTask.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the task was last updated, such as when its
    #   status changed. Equal to `createdAt` until the task first changes.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason_code
    #   The code for why the task failed. Present only when `status` is
    #   `FAILED`.
    #
    #   Valid values:
    #
    #   * `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #     available, while the task ran.
    #
    #   * `ONTOLOGY_INVALID` - An ontology is missing, has no loadable
    #     source, or its source is unsafe or too large.
    #
    #   * `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #     because of a temporary problem. Start a new task.
    #
    #   * `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #     imported into the agent context.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The reason the task failed. Present only when status is FAILED.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Counts of the documents that the task analyzed and the change sets
    #   that it created. The counts are final once the task is `COMPLETED`,
    #   `FAILED`, or `CANCELLED`.
    #   @return [Types::TaskStatistics]
    #
    # @!attribute [rw] input_configuration
    #   A summary of the input that the task was started with. Each document
    #   is returned as its name, size, and content type, not its content,
    #   and each ontology is returned as its ARN and, if set, its version.
    #   @return [Types::TaskInputConfigurationSummary]
    #
    # @!attribute [rw] outputs
    #   What the task created, in creation order. Set when it finishes.
    #   @return [Array<Types::TaskOutput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CancelTaskResponse AWS API Documentation
    #
    class CancelTaskResponse < Struct.new(
      :id,
      :arn,
      :agent_context_id,
      :type,
      :status,
      :description,
      :created_at,
      :updated_at,
      :status_reason_code,
      :status_message,
      :statistics,
      :input_configuration,
      :outputs)
      SENSITIVE = [:description, :status_message]
      include Aws::Structure
    end

    # One operation of a change set. Exactly one member is set.
    # `CreateChangeSet` takes it as the operation to write,
    # `ListChangeSetOperations` returns it, and `UpdateChangeSet` takes it
    # to name an operation to remove. Operation values are customer content.
    # A member set beside an unknown one is used and the unknown one is
    # ignored, as an `authorization` member is ignored. An item with no
    # member set, or two, is refused with `ValidationException`. A client
    # built from an older model receives a member it does not know as an
    # unknown member.
    #
    # @note ChangeSetOperation is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ChangeSetOperation is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ChangeSetOperation corresponding to the set member.
    #
    # @!attribute [rw] put
    #   Writes a node or edge in full. Creates it if it does not exist.
    #   @return [Types::PutOperation]
    #
    # @!attribute [rw] update
    #   Changes the properties of a node or edge. Like `put`, it creates a
    #   node that doesn't exist, and every reader of the agent context can
    #   read the node unless the request specifies `accessControlConfig`.
    #   @return [Types::UpdateOperation]
    #
    # @!attribute [rw] delete
    #   Removes a node or edge. A deleted node takes its unowned edges.
    #   @return [Types::DeleteOperation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ChangeSetOperation AWS API Documentation
    #
    class ChangeSetOperation < Struct.new(
      :put,
      :update,
      :delete,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Put < ChangeSetOperation; end
      class Update < ChangeSetOperation; end
      class Delete < ChangeSetOperation; end
      class Unknown < ChangeSetOperation; end
    end

    # A reference to a change set that the task created. Read it with
    # GetChangeSet.
    #
    # @!attribute [rw] change_set_id
    #   The ID of a change set that the task created. Pass it to
    #   GetChangeSet to read the change set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ChangeSetReference AWS API Documentation
    #
    class ChangeSetReference < Struct.new(
      :change_set_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a change set's latest version, as returned by
    # ListChangeSets.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the change set. Valid values:
    #
    #   * `DRAFT` - AWS Context is evaluating the change set against the
    #     agent context's curation policies.
    #
    #   * `PENDING` - Held for review as a curation proposal. While the
    #     change set is `PENDING`, you can remove operations from it with
    #     `UpdateChangeSet`.
    #
    #   * `AUTHORIZED` - The change set is approved, and AWS Context is
    #     applying it.
    #
    #   * `SUPPRESSED` - AWS Context won't apply the change set, because a
    #     curation policy denied it or its curation proposal was closed
    #     without approval.
    #
    #   * `PUBLISHED` - AWS Context applied the change set to the agent
    #     context.
    #
    #   * `FAILED` - AWS Context couldn't apply the change set.
    #
    #   `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    #   still change to `PUBLISHED` or `PENDING` if AWS Context retries
    #   applying it. New values can be added, so handle a status that you
    #   don't recognize.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the change set was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the change set was last updated, such as when
    #   its status changed or its operations were edited.
    #   @return [Time]
    #
    # @!attribute [rw] access_control
    #   See `AccessControl`. The service returns it on every item.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set. A change set that an
    #   `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and
    #   one that a `CreateChangeSet` call makes carries
    #   `DIRECT_MODIFICATION`. A sync of a connected data source's own
    #   metadata, such as an AWS Glue Data Catalog sync, carries
    #   `DATA_SOURCE_INGESTION`. To list the change sets that carry a value,
    #   filter `ListChangeSets` on it.
    #
    #   This member can be absent, so handle a change set that has no
    #   activity. For example, it's absent on a change set that records a
    #   connection's removal, on a change set that AWS Context wrote when
    #   it loaded an ontology's schema, and on a change set whose activity
    #   this API version doesn't recognize.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context created or closed the change set, for example
    #   because a connection was removed from the agent context. AWS Context
    #   keeps it across later status changes, including a curator's
    #   decision. Absent when AWS Context gave no reason.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The change set's opaque instance ID. Requests take it as
    #   `changeSetId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ChangeSetSummary AWS API Documentation
    #
    class ChangeSetSummary < Struct.new(
      :agent_context_id,
      :status,
      :created_at,
      :updated_at,
      :access_control,
      :generated_by,
      :status_reason,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Maps a span of the answer to the entities that support it. The span is
    # answer\[startIndex:endIndex\].
    #
    # @!attribute [rw] start_index
    #   The character offset in `answer` where the cited span begins.
    #   @return [Integer]
    #
    # @!attribute [rw] end_index
    #   The character offset in `answer` where the cited span ends
    #   (exclusive).
    #   @return [Integer]
    #
    # @!attribute [rw] references
    #   The entities in retrievedContext that support the span, referenced
    #   by identity.
    #   @return [Array<Types::Reference>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/Citation AWS API Documentation
    #
    class Citation < Struct.new(
      :start_index,
      :end_index,
      :references)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request conflicts with the current state of the resource. Check
    # the resource's current state before you retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource that caused the conflict. When several
    #   resources caused it, a comma-separated list of their IDs.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that caused the conflict.
    #
    #   Valid values:
    #
    #   * `agent-context` - An agent context.
    #
    #   * `connection` - A connection.
    #
    #   * `curation-policy` - A curation policy.
    #
    #   * `evaluation` - Reserved for future use.
    #
    #   * `ontology` - An ontology.
    #
    #   * `ontology-induction` - An ontology induction.
    #
    #   * `resource-policy` - A resource-based policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of why a connection is `FAILED`. Use `code` to decide how to
    # respond. `message` is a human-readable description that you shouldn't
    # parse. Both members are always present together.
    #
    # @!attribute [rw] code
    #   A code that identifies why the connection failed. Codes include the
    #   following:
    #
    #   * `GLUE_CONNECTION_UNAVAILABLE` - The AWS Glue connection failed AWS
    #     Glue validation or no longer exists, or AWS Context couldn't
    #     provision catalog synchronization. Check the AWS Glue connection
    #     in the AWS Glue console, and then create the connection again.
    #
    #   ^
    #
    #   New codes can be added, so handle a code that you don't recognize.
    #   Use `code`, not `message`, to decide how to respond.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The failure message. For an AWS Glue connection that failed
    #   validation, this is the StatusReason from AWS Glue. Otherwise, it is
    #   a message from AWS Context.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ConnectionFailure AWS API Documentation
    #
    class ConnectionFailure < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connection mapping entry on CreateAgentContext and
    # UpdateAgentContext. Each entry binds a connection to one or more
    # ontologies within the agent context, optionally scoped by a data
    # filter, extraction depth, and path segments.
    #
    # @!attribute [rw] connection_id
    #   The connection, by its ID (which starts with `conn-`) or its full
    #   ARN. Required. AWS Context resolves an ID to an ARN in your account
    #   and the current Region.
    #   @return [String]
    #
    # @!attribute [rw] ontology_mappings
    #   The ontology mappings for this connection mapping. Each entry
    #   identifies an ontology that this mapping targets.
    #   `BEDROCK_KNOWLEDGE_BASE` rejects the AWS managed Data ontology.
    #   `GLUE_DATA_CATALOG` rejects the AWS managed Enterprise and Business
    #   Process ontologies. AWS Context accepts a new or changed mapping to
    #   a customer-owned ontology only on `BEDROCK_KNOWLEDGE_BASE`. An
    #   incompatible mapping, or an ontology that isn't `PUBLISHED`, fails
    #   with `ValidationException`.
    #   @return [Array<Types::OntologyMapping>]
    #
    # @!attribute [rw] data_filter
    #   Optional. The data filter for this connection mapping. A document
    #   matches if it matches any filter in the list. Within a filter, all
    #   conditions must match. If you omit it, every document matches.
    #   @return [Types::DataFilter]
    #
    # @!attribute [rw] extraction_depth
    #   Optional extraction depth override for BEDROCK\_KNOWLEDGE\_BASE
    #   connections.
    #   @return [String]
    #
    # @!attribute [rw] path_segments
    #   The path segments that scope ingestion within the data source, 0–100
    #   segments. Optional. An empty list is the same as omitting the field
    #   and matches everything. The segments name levels from one branch of
    #   the connection type's level hierarchy. The container levels form a
    #   contiguous prefix of that branch that starts at its root, and a link
    #   can also name the table level. AWS Context rejects a link that mixes
    #   branches. The branches are the following:
    #
    #   * `GLUE_DATA_CATALOG` - The native branch (`glueDatabase,
    #     glueTable`) and one branch for each federated AWS data source:
    #     `redshiftNamespace, redshiftDatabase, redshiftSchema,
    #     redshiftTable`, `rdsInstance, rdsDatabase, rdsSchema, rdsTable`,
    #     `s3TableBucket, s3Namespace, s3Table`, and `sagemakerModelGroup`.
    #
    #   * `SNOWFLAKE` - `snowflakeDatabase, snowflakeSchema,
    #     snowflakeTable`.
    #
    #   * `DATABRICKS` - `databricksCatalog, databricksSchema,
    #     databricksTable`.
    #
    #   The connection holds the source's identity, such as the account
    #   locator or metastore ID, so it isn't a segment. AWS Context matches
    #   IDs as opaque strings against the source's coordinate values.
    #   @return [Array<Types::PathSegment>]
    #
    # @!attribute [rw] type
    #   The connection's data source type. AWS Context sets it from the
    #   referenced connection's data source type when you create or update
    #   the mapping. Read-only.
    #
    #   Valid values:
    #
    #   * `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #     connection that fronts a federated AWS data source.
    #
    #   * `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    #
    #   * `DATABRICKS` - A Databricks third-party catalog.
    #
    #   * `SNOWFLAKE` - A Snowflake third-party catalog.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ConnectionMapping AWS API Documentation
    #
    class ConnectionMapping < Struct.new(
      :connection_id,
      :ontology_mappings,
      :data_filter,
      :extraction_depth,
      :path_segments,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a connection, as returned by ListConnections. It includes
    # `name`, so you can find connections by name without calling
    # GetConnection for each one.
    #
    # @!attribute [rw] id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the connection.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connection.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The kind of external data source.
    #
    #   Valid values:
    #
    #   * `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #     connection that fronts a federated AWS data source.
    #
    #   * `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    #
    #   * `DATABRICKS` - A Databricks third-party catalog.
    #
    #   * `SNOWFLAKE` - A Snowflake third-party catalog.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the connection.
    #
    #   Valid values:
    #
    #   * `CREATING` - Validation or provisioning is in progress.
    #
    #   * `ACTIVE` - The data source is reachable and, for a third-party
    #     connection, AWS Glue has provisioned catalog synchronization. This
    #     does not mean a crawl has started or completed.
    #
    #   * `UPDATING` - The connection is being updated.
    #
    #   * `DELETING` - The connection is being deleted.
    #
    #   * `FAILED` - Validation or provisioning failed terminally.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the connection was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the connection was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] data_source
    #   The connection's data source: its type and location ARN, in the
    #   same form as the `dataSource` that GetConnection returns.
    #   @return [Types::DataSourceReference]
    #
    # @!attribute [rw] scope
    #   The part of the data source that the connection ingests, in the same
    #   form as the `scope` that GetConnection returns. Absent or empty if
    #   the connection ingests the whole source.
    #   @return [Types::DataSourceScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ConnectionSummary AWS API Documentation
    #
    class ConnectionSummary < Struct.new(
      :id,
      :arn,
      :name,
      :type,
      :status,
      :created_at,
      :updated_at,
      :data_source,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   Client idempotency token. The AWS SDKs generate one when it is
    #   absent. An identical request with the same token returns the
    #   existing agent context. The same token with a different request
    #   returns ValidationException. `trustedIdentitySources` with the same
    #   entries in another order is the same request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Optional. The name of the agent context. If you omit it, the name is
    #   `default`. You can change it later with UpdateAgentContext.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Optional human-readable description of the agent context. An empty
    #   string is the same as none.
    #   @return [String]
    #
    # @!attribute [rw] connection_mappings
    #   The connection mappings for this agent context, up to 20.
    #   CreateAgentContext requires at least one: an empty list returns
    #   `ValidationException`. Each entry binds a connection to one or more
    #   ontologies, optionally scoped by a data filter, extraction depth,
    #   and path segments. Each referenced connection must exist, be owned
    #   by your account, and be `ACTIVE`. Order is significant. When several
    #   connections reach the same AWS Glue Data Catalog table, AWS Context
    #   tries the connection mapped first, with its own access, and then the
    #   next.
    #   @return [Array<Types::ConnectionMapping>]
    #
    # @!attribute [rw] trace_analysis_config
    #   The agent context's trace analysis settings. Optional. You can
    #   change it with UpdateAgentContext.
    #   @return [Types::TraceAnalysisConfig]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   Optional workforce sign-in settings. A config with `signInUrl` turns
    #   sign-in on (`status` defaults to ENABLED). `status` ENABLED without
    #   `signInUrl` is a ValidationException. You can change it with
    #   UpdateAgentContext.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @!attribute [rw] entity_resolution_config
    #   Optional entity resolution settings. When the config or its `status`
    #   is absent, `status` reads ENABLED. You can change it with
    #   UpdateAgentContext.
    #   @return [Types::EntityResolutionConfig]
    #
    # @!attribute [rw] trusted_identity_sources
    #   Optional identity sources to trust in addition to your account. At
    #   most 100 unique entries, each with exactly one member. Order is not
    #   significant. An empty list and an absent member are the same value:
    #   only your account is trusted. You can change it with
    #   UpdateAgentContext.
    #   @return [Array<Types::TrustedIdentitySource>]
    #
    # @!attribute [rw] tags
    #   Tags to add to the agent context when you create it: up to 200 in
    #   the request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new agent context. If you specify more than 50
    #   user tags, the request fails with `ServiceQuotaExceededException`,
    #   as on TagResource. If an AWS Organizations tag policy refuses a tag,
    #   the request fails with `ValidationException`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] curation_policy_ids
    #   Curation policies to associate with the new agent context, as IDs or
    #   ARNs, instead of the default curation policies. If you omit it or
    #   the list is empty, AWS Context associates the default curation
    #   policies. Each policy must be `ACTIVE` and owned by your account,
    #   and you need `context:AssociateCurationPolicy` permission on each.
    #   AWS Context checks both again on a `clientToken` retry. If a policy
    #   doesn't exist, the request fails with `ResourceNotFoundException`.
    #   If one has been deleted, it fails with `ConflictException`. Change
    #   the policies later with AssociateCurationPolicy and
    #   DisassociateCurationPolicy.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateAgentContextRequest AWS API Documentation
    #
    class CreateAgentContextRequest < Struct.new(
      :client_token,
      :name,
      :description,
      :connection_mappings,
      :trace_analysis_config,
      :workforce_sign_in_config,
      :entity_resolution_config,
      :trusted_identity_sources,
      :tags,
      :curation_policy_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # An agent context, as returned by CreateAgentContext, GetAgentContext,
    # and UpdateAgentContext.
    #
    # @!attribute [rw] id
    #   The agent context's opaque ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the agent context, in the form
    #   `arn:<partition>:context:<region>:<account-id>:agent-context/<id>`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the agent context. If you didn't specify a name when
    #   you created it, the name is `default`.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description, if one was set.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The agent context's lifecycle status.
    #
    #   Valid values:
    #
    #   * `CREATING` - The agent context is being created.
    #
    #   * `ACTIVE` - The agent context is ready to use.
    #
    #   * `UPDATING` - The agent context is being updated.
    #
    #   * `DELETING` - The agent context is being deleted.
    #
    #   * `FAILED` - The agent context failed.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the agent context was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] connection_mappings
    #   The agent context's connection mappings.
    #   @return [Array<Types::ConnectionMapping>]
    #
    # @!attribute [rw] encryption_config
    #   The agent context's encryption settings.
    #   @return [Types::EncryptionConfig]
    #
    # @!attribute [rw] trace_analysis_config
    #   The agent context's trace analysis settings.
    #   @return [Types::TraceAnalysisConfig]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   How your employees sign in to this agent context's MCP server
    #   through your identity provider (workforce sign-in). `status` reads
    #   ENABLED while a sign-in URL is stored, DISABLED otherwise.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @!attribute [rw] entity_resolution_config
    #   The agent context's entity resolution settings. Populated on every
    #   response path that returns the resource.
    #   @return [Types::EntityResolutionConfig]
    #
    # @!attribute [rw] mcp_server_url
    #   The Model Context Protocol (MCP) server URL to give your employees
    #   while workforce sign-in is `ENABLED`. The URL is the agent
    #   context's MCP endpoint, with `workforceSignInConfig.signInUrl` as
    #   its `login_hint` query parameter and the ID that AWS Context assigns
    #   to that sign-in URL as its `tenantId` query parameter. Absent while
    #   workforce sign-in is `DISABLED`.
    #   @return [String]
    #
    # @!attribute [rw] trusted_identity_sources
    #   Identity sources this agent context trusts in addition to its
    #   owner's account. Absent or empty: only the owner's account is
    #   trusted.
    #   @return [Array<Types::TrustedIdentitySource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateAgentContextResponse AWS API Documentation
    #
    class CreateAgentContextResponse < Struct.new(
      :id,
      :arn,
      :name,
      :description,
      :status,
      :created_at,
      :updated_at,
      :connection_mappings,
      :encryption_config,
      :trace_analysis_config,
      :workforce_sign_in_config,
      :entity_resolution_config,
      :mcp_server_url,
      :trusted_identity_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # The members that CreateChangeSet takes.
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry with the same token returns the same
    #   change set.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] access_control_config
    #   Who can read the nodes that this change set writes. AWS Context
    #   refuses it on a change set that only deletes. If you omit it, every
    #   reader of the agent context can read a node that the change creates,
    #   and every other node keeps its access control. If you specify it, it
    #   replaces the access control of every node that the change set
    #   writes, and an absent or empty `accessControlList` lets nobody read
    #   them.
    #   @return [Types::AccessControlConfig]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context to change, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] operations
    #   The operations to write, each a `ChangeSetOperation`, from 1 to
    #   1,000. If the list is empty or names the same entity twice, the
    #   request fails with `ValidationException`.
    #   @return [Array<Types::ChangeSetOperation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateChangeSetRequest AWS API Documentation
    #
    class CreateChangeSetRequest < Struct.new(
      :client_token,
      :access_control_config,
      :agent_context_id,
      :operations)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response of CreateChangeSet.
    #
    # @!attribute [rw] status
    #   PENDING (held for curator review) or PUBLISHED (applied). A replay
    #   reports the change set's current one.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   See `AccessControl`. The service returns it on every response.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the change set, which AWS Context assigns. The create is
    #   idempotent on `clientToken`: a retry with the same token returns the
    #   same change set. Treat this ID as opaque, and don't assume any
    #   relationship to `clientToken`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateChangeSetResponse AWS API Documentation
    #
    class CreateChangeSetResponse < Struct.new(
      :status,
      :access_control,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A client idempotency token. It is optional, so the AWS SDKs can
    #   generate it automatically and reuse it on retries. A retry with an
    #   identical request returns the original connection. A different
    #   request returns `ValidationException`. `acknowledgements`, `tags`
    #   and, once the connection is `ACTIVE`, `publish` are not compared
    #   with the original request. A create refused for a missing
    #   acknowledgement records no token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connection. Required. You can change it later with
    #   UpdateConnection. Starts with a letter and contains 3–63 ASCII
    #   letters, digits, and hyphens.
    #   @return [String]
    #
    # @!attribute [rw] data_source
    #   The external data source that this connection binds to: its `type`
    #   and `location.arn`. The ARN must be in your account, except for
    #   `GLUE_DATA_CATALOG`, where it can name a catalog or an AWS Glue
    #   connection in another account.
    #
    #   * `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog ARN (`:catalog` or
    #     `:catalog/<path>`), or the ARN of an existing AWS Glue connection
    #     (`:connection/<name>`) for a federated AWS data source such as
    #     Amazon Redshift or Amazon RDS. The AWS Glue connection must be a
    #     unified connection (ConnectionSchemaVersion 2) in your partition
    #     and Region that you can read. You can't specify `scope` with an
    #     AWS Glue connection ARN. While AWS Glue is still validating the
    #     connection, the request fails with `ConflictException`. If its
    #     validation failed, the request fails with `AccessDeniedException`.
    #
    #   * `DATABRICKS` or `SNOWFLAKE` - The ARN of an existing AWS Glue
    #     connection whose AWS Glue ConnectionType matches `type`. AWS
    #     Context validates its Credential Broker settings, if present, and
    #     doesn't store them.
    #   @return [Types::DataSourceReference]
    #
    # @!attribute [rw] scope
    #   Optional hierarchical subset of the data source to ingest. Absent
    #   means the whole source. A DATABRICKS scope names at most one
    #   `databricksCatalog`, and a SNOWFLAKE scope one `snowflakeDatabase`.
    #   A GLUE\_DATA\_CATALOG scope can select by service with a
    #   `glueService` segment (see `DataSourceScope`). An unknown service
    #   name, a repeated or misplaced `glueService` segment, a later level
    #   of another service, or `glueService` on another connection type
    #   returns ValidationException.
    #   @return [Types::DataSourceScope]
    #
    # @!attribute [rw] access_config
    #   The access configuration for the data source, which names the AWS
    #   Identity and Access Management (IAM) role for data access. Optional.
    #
    #   For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, `iamRole` is
    #   the IAM role that AWS Context assumes to read the source and the AWS
    #   Glue connections in `glueConnectionMappings`. If you omit
    #   `accessConfig` or set no variant, AWS Context reads them with your
    #   own credentials. This applies whether the source is in your account
    #   or another account. For a source in another account, AWS Context
    #   checks when it creates the connection that `iamRole` can read the
    #   source, and the request fails if it can't. A source in another
    #   account with no `iamRole` isn't checked when the connection is
    #   created. An `accessConfig` with no variant is stored as absent and
    #   is not returned on the connection.
    #
    #   For `DATABRICKS` and `SNOWFLAKE`, AWS Glue reads the source with the
    #   `ROLE_ARN` of the AWS Glue connection in `dataSource`, not with
    #   `accessConfig`. For these types, `accessConfig` is reserved for
    #   other roles.
    #   @return [Types::AccessConfig]
    #
    # @!attribute [rw] sync_schedule
    #   How often AWS Context re-syncs a `DATABRICKS` or `SNOWFLAKE` source.
    #   If you omit it, the default is `DAILY`. Not accepted for
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections. You
    #   can change it with UpdateConnection.
    #   @return [Types::SyncSchedule]
    #
    # @!attribute [rw] ingestion_config
    #   The ingestion configuration: the IAM role that a data producer (AWS
    #   Glue Data Catalog or Amazon Bedrock knowledge base) assumes to push
    #   data into this connection's agent contexts. It is separate from
    #   `accessConfig`, which names the role that AWS Context assumes to
    #   read the source. Required, because a connection can't ingest data
    #   without a role that its data producer can assume. You must have
    #   `iam:PassRole` permission to pass this role to the data producer,
    #   and the role must be in your account.
    #   @return [Types::IngestionConfig]
    #
    # @!attribute [rw] glue_connection_mappings
    #   The AWS Glue connection to use for each `redshiftNamespace`, each
    #   `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    #   `scope`, keyed by `path`. Optional. You can specify 0–20 entries.
    #   The following rules apply:
    #
    #   * Once an entry names a level, every resource of that level in
    #     `scope` needs an entry. While an entry names `rdsInstance`, every
    #     selector that names an `rdsInstance` must also name its
    #     `rdsDatabase`.
    #
    #   * `redshiftNamespace` and `rdsInstance` entries require `dataSource`
    #     to be an AWS Glue Data Catalog ARN. `accessConfig.iamRole` is
    #     optional.
    #
    #   * `snowflakeDatabase` entries require `dataSource` to be an AWS Glue
    #     connection ARN.
    #
    #   * While any entry is present, `scope` cannot contain a selector that
    #     names only a catalog or a `glueService`, because such a selector
    #     covers every resource of the catalog or service. Otherwise, a
    #     selector with a `glueService` segment follows these rules as it
    #     would without that segment. An entry's `path` never names
    #     `glueService`.
    #
    #   * A selector that names only `glueService` `REDSHIFT` or `RDS`, with
    #     no namespace or instance, cannot be combined with any entry. Such
    #     a connection reads only the service's metadata, and you cannot
    #     query its data.
    #   @return [Array<Types::GlueConnectionMapping>]
    #
    # @!attribute [rw] publish
    #   Specifies whether to configure catalog synchronization and wait for
    #   it to be provisioned during this call. If you omit it, the default
    #   is `true`. For a `DATABRICKS` or `SNOWFLAKE` connection, `false`
    #   validates only the AWS Glue connection. The connection is returned
    #   as `CREATING` with `subStatus` `GLUE_CONNECTION_VALIDATED`, and you
    #   publish it later by calling UpdateConnection with `publish` set to
    #   `true`. Ignored for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`
    #   connections, which have no sync job.
    #   @return [Boolean]
    #
    # @!attribute [rw] acknowledgements
    #   The conditions that you acknowledge AWS Context can't honor.
    #   Specify `CUSTOMER_MANAGED_KEY` when the knowledge base is encrypted
    #   with an AWS KMS customer managed key and you accept that AWS Context
    #   stores the ingested data under AWS owned keys. If you omit it,
    #   creating a connection to such a knowledge base fails with
    #   `ValidationException`. An unknown or repeated value also fails with
    #   `ValidationException`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Tags to add to the connection when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new connection. If you specify more than 50 user
    #   tags, the request fails with `ServiceQuotaExceededException`, as on
    #   TagResource. If an AWS Organizations tag policy refuses a tag, the
    #   request fails with `ValidationException`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateConnectionRequest AWS API Documentation
    #
    class CreateConnectionRequest < Struct.new(
      :client_token,
      :name,
      :data_source,
      :scope,
      :access_config,
      :sync_schedule,
      :ingestion_config,
      :glue_connection_mappings,
      :publish,
      :acknowledgements,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connection, as returned by CreateConnection, GetConnection, and
    # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
    # `createdAt`, and `updatedAt` are always present. Every other member is
    # optional.
    #
    # @!attribute [rw] id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the connection.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connection. You set it when you create the
    #   connection and can change it with UpdateConnection. Uses the same
    #   constraints as an agent context name. Always present.
    #   @return [String]
    #
    # @!attribute [rw] data_source
    #   The typed reference to the external data source that this connection
    #   binds to. Its `type`, the authoritative kind of data source, is in
    #   `dataSource.type`.
    #   @return [Types::DataSourceReference]
    #
    # @!attribute [rw] scope
    #   The hierarchical subset of the data source this connection ingests.
    #   @return [Types::DataSourceScope]
    #
    # @!attribute [rw] access_config
    #   Per-connection access configuration: the IAM role used for data
    #   access.
    #   @return [Types::AccessConfig]
    #
    # @!attribute [rw] sync_schedule
    #   The effective sync schedule. Present for `DATABRICKS` and
    #   `SNOWFLAKE` connections (`DAILY` if you didn't specify one). Absent
    #   for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections,
    #   which are event-driven.
    #   @return [Types::SyncSchedule]
    #
    # @!attribute [rw] ingestion_config
    #   The connection's ingestion configuration (the IAM role a data
    #   producer assumes to push into this connection). Absent when no
    #   ingestion role is configured.
    #   @return [Types::IngestionConfig]
    #
    # @!attribute [rw] glue_connection_mappings
    #   The AWS Glue connection for each `redshiftNamespace`, each
    #   `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    #   `scope`. Absent when none is configured.
    #   @return [Array<Types::GlueConnectionMapping>]
    #
    # @!attribute [rw] status
    #   The connection's status. Valid values:
    #
    #   * `CREATING` - Validation or provisioning is still in progress.
    #
    #   * `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #     `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #     synchronization and returned its crawler ARN. This doesn't mean
    #     that a crawl has started or completed.
    #
    #   * `UPDATING` - The connection is being updated.
    #
    #   * `DELETING` - The connection is being deleted.
    #
    #   * `FAILED` - Validation or provisioning failed, and the connection
    #     can't recover.
    #   @return [String]
    #
    # @!attribute [rw] failure
    #   The reason the connection is FAILED. Absent in every other status.
    #   @return [Types::ConnectionFailure]
    #
    # @!attribute [rw] sub_status
    #   The last milestone a third-party connection's lifecycle reached.
    #   Present in two statuses: CREATING, where it shows the resources
    #   provisioned so far, and DELETING, where it shows the resources
    #   removed so far. Absent in every other status and while nothing has
    #   been done yet in the current direction. CREATING at
    #   GLUE\_CONNECTION\_VALIDATED on a connection created with `publish:
    #   false` means it is waiting for UpdateConnection `publish: true`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the connection was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateConnectionResponse AWS API Documentation
    #
    class CreateConnectionResponse < Struct.new(
      :id,
      :arn,
      :name,
      :data_source,
      :scope,
      :access_config,
      :sync_schedule,
      :ingestion_config,
      :glue_connection_mappings,
      :status,
      :failure,
      :sub_status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry with the same token and the same
    #   parameters returns the curation policy that the first request
    #   created. If you don't specify one, the AWS SDKs generate one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy. 3 to 63 characters: it must start
    #   with a letter and can contain only ASCII letters, digits, and
    #   hyphens.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the curation policy. Up to 1,024 characters, with
    #   no control characters.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy's rules, as a Cedar policy document.
    #   @return [String]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a curation proposal held for review under
    #   this policy can wait for a decision before it is rejected
    #   automatically. Valid range: 86,400 (1 day) to 15,552,000 (180 days).
    #   If you omit it, proposals held under this policy are never rejected
    #   automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] tags
    #   Tags to add to the curation policy when you create it: up to 200 in
    #   the request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new curation policy. If you specify more than 50
    #   user tags, the request fails with `ServiceQuotaExceededException`,
    #   as on TagResource. If an AWS Organizations tag policy refuses a tag,
    #   the request fails with `ValidationException`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicyRequest AWS API Documentation
    #
    class CreateCurationPolicyRequest < Struct.new(
      :client_token,
      :name,
      :description,
      :policy_document,
      :auto_reject_after_seconds,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the curation policy. Requests take it as
    #   `curationPolicyId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] last_published_version
    #   Newest published version. Absent until the policy's first version
    #   is created (a DRAFT that has never been published has no version).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token for the working copy. Pass it as
    #   `revisionId` on `UpdateCurationPolicy`. The update applies only if
    #   the token still matches the current working copy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a proposal held for review under this
    #   policy can wait for a decision before AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    #   15,552,000 seconds (180 days). Absent if proposals held under this
    #   policy are never rejected automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   The description of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy's rules, as a Cedar policy document: the rule the engine
    #   evaluates. Always present on the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The policy's status.
    #
    #   Valid values:
    #
    #   * `DRAFT` - The policy has never been published, so no agent context
    #     enforces it.
    #
    #   * `ACTIVE` - The policy has a published version, which the agent
    #     contexts associated with it enforce.
    #
    #   * `DELETED` - The policy is deleted. Nothing enforces it, and only
    #     GetCurationPolicy still returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicyResponse AWS API Documentation
    #
    class CreateCurationPolicyResponse < Struct.new(
      :id,
      :arn,
      :name,
      :last_published_version,
      :revision_id,
      :created_at,
      :updated_at,
      :auto_reject_after_seconds,
      :description,
      :policy_document,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   A token that makes a retry safe. A retry with the same token and the
    #   same parameters returns the current policy instead of creating
    #   another version. A token used with different parameters is a
    #   ValidationException, checked first, and a retry with the same
    #   parameters after the policy was deleted is a ConflictException.
    #   Required at run time. The AWS SDKs generate one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to publish a new version of.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The `revisionId` of the working copy to publish, as last read. A
    #   working copy whose revision has since advanced is a
    #   ConflictException.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicyVersionRequest AWS API Documentation
    #
    class CreateCurationPolicyVersionRequest < Struct.new(
      :client_token,
      :curation_policy_id,
      :revision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the curation policy. Requests take it as
    #   `curationPolicyId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] last_published_version
    #   Newest published version. Absent until the policy's first version
    #   is created (a DRAFT that has never been published has no version).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token for the working copy. Pass it as
    #   `revisionId` on `UpdateCurationPolicy`. The update applies only if
    #   the token still matches the current working copy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a proposal held for review under this
    #   policy can wait for a decision before AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    #   15,552,000 seconds (180 days). Absent if proposals held under this
    #   policy are never rejected automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   The description of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy's rules, as a Cedar policy document: the rule the engine
    #   evaluates. Always present on the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The policy's status.
    #
    #   Valid values:
    #
    #   * `DRAFT` - The policy has never been published, so no agent context
    #     enforces it.
    #
    #   * `ACTIVE` - The policy has a published version, which the agent
    #     contexts associated with it enforce.
    #
    #   * `DELETED` - The policy is deleted. Nothing enforces it, and only
    #     GetCurationPolicy still returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateCurationPolicyVersionResponse AWS API Documentation
    #
    class CreateCurationPolicyVersionResponse < Struct.new(
      :id,
      :arn,
      :name,
      :last_published_version,
      :revision_id,
      :created_at,
      :updated_at,
      :auto_reject_after_seconds,
      :description,
      :policy_document,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   Client idempotency token. A reused token with an identical request
    #   returns the existing ontology with no second write. A reused token
    #   with a different request (any member differs, for example `name`,
    #   `description`, `sourceFormat`, or `source`) is a ValidationException
    #   naming `clientToken`, never a ConflictException. The AWS SDKs
    #   generate the token automatically. A request that arrives without a
    #   token is a ValidationException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Friendly display name for the ontology (for example, "Sales Org").
    #   AWS Context assigns the ontology its opaque ID. This name is a
    #   non-unique label. You can rename the ontology in the AWS Context
    #   console.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Optional description of the ontology. Part of the idempotency
    #   comparison on a replay.
    #   @return [String]
    #
    # @!attribute [rw] source_format
    #   The format of `source`. The only supported value is `TURTLE`.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   An OWL ontology to derive the template from, in `sourceFormat`.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to add to the ontology when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new ontology. If you specify more than 50 user
    #   tags, the request fails with `ServiceQuotaExceededException`, as on
    #   TagResource. If an AWS Organizations tag policy refuses a tag, the
    #   request fails with `ValidationException`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateOntologyRequest AWS API Documentation
    #
    class CreateOntologyRequest < Struct.new(
      :client_token,
      :name,
      :description,
      :source_format,
      :source,
      :tags)
      SENSITIVE = [:source]
      include Aws::Structure
    end

    # The created ontology's identity, and any derivation warnings.
    # GetOntology returns the version's details, and ListOntologies
    # (`OntologySummary`) returns its node and edge type counts.
    #
    # @!attribute [rw] id
    #   The ID of the ontology, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the created ontology.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   When the ontology last changed. On create, the creation time. On a
    #   replay, the current value.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The display name as stored. On a replay, the current one.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description as stored. Absent when there is none. On a replay,
    #   the current one.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The initial version that CreateOntology created, in
    #   MAJOR.MINOR.PATCH form, for example `1.0.0`.
    #   @return [String]
    #
    # @!attribute [rw] validation_issues
    #   Non-fatal warnings from the derivation, such as
    #   `SYNTHESIZED_NODE_ID` or a widened datatype. AWS Context also stores
    #   them on the version, and GetOntology returns them in
    #   `validationIssues`. Absent or empty if the derivation produced no
    #   warnings.
    #   @return [Array<Types::OntologyValidationIssue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CreateOntologyResponse AWS API Documentation
    #
    class CreateOntologyResponse < Struct.new(
      :id,
      :arn,
      :updated_at,
      :name,
      :description,
      :version,
      :validation_issues)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a curation policy, as returned by ListCurationPolicies.
    # It omits the full resource's `description` and `policyDocument`. Get
    # those with GetCurationPolicy.
    #
    # @!attribute [rw] id
    #   The ID of the curation policy. Requests take it as
    #   `curationPolicyId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] last_published_version
    #   Newest published version. Absent until the policy's first version
    #   is created (a DRAFT that has never been published has no version).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token for the working copy. Pass it as
    #   `revisionId` on `UpdateCurationPolicy`. The update applies only if
    #   the token still matches the current working copy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a proposal held for review under this
    #   policy can wait for a decision before AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    #   15,552,000 seconds (180 days). Absent if proposals held under this
    #   policy are never rejected automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The policy's status.
    #
    #   Valid values:
    #
    #   * `DRAFT` - The policy has never been published, so no agent context
    #     enforces it.
    #
    #   * `ACTIVE` - The policy has a published version, which the agent
    #     contexts associated with it enforce.
    #
    #   * `DELETED` - The policy is deleted. Nothing enforces it, and only
    #     GetCurationPolicy still returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CurationPolicySummary AWS API Documentation
    #
    class CurationPolicySummary < Struct.new(
      :id,
      :arn,
      :name,
      :last_published_version,
      :revision_id,
      :created_at,
      :updated_at,
      :auto_reject_after_seconds,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a curation proposal, as returned by
    # ListCurationProposals.
    #
    # @!attribute [rw] change_set_id
    #   The change set this proposal reviews. UpdateChangeSet edits that
    #   change set in place, so this ID never changes.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line English title that AWS Context composes for the proposal,
    #   at most 1,024 characters. For example, `Add 'orders' and 2 more
    #   entities, and 20 relationships`, `Add 'orders → customers' and 2
    #   more relationships`, or `Associate ontology 'my-ontology' version
    #   2`. The title names the lead node (the node that starts the most
    #   edges, otherwise the first node) by its name, or by its ID if it has
    #   no name. For an edge-only change, it names the lead relationship's
    #   two node IDs. For an ontology load, it names the ontology ID and
    #   version. The title is for display only. It is not translated and is
    #   not meant to be parsed.
    #
    #   For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    #   contains only the verb and the counts, with no node, edge, type, or
    #   ontology. The title is absent when the change set is unreadable or
    #   has nothing to describe, such as a change set that records a
    #   connection's removal. A node name or ID, ontology ID, or ontology
    #   version longer than 128 characters is truncated to 128 characters,
    #   ending in `…`.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set (see `Activity`). This
    #   member can be absent, so handle a proposal that has no activity. For
    #   example, it's absent when the change set is unreadable, when AWS
    #   Context wrote the change set to load an ontology's schema, when the
    #   change set records a connection's removal, and when this API
    #   version doesn't recognize the activity.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token. Pass it back as `revisionId` when you
    #   accept or reject the proposal.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the curation proposal, such as `PENDING_REVIEW` while
    #   it waits for a decision, `APPROVED` or `REJECTED` once it is
    #   decided, or `ARCHIVED` when the connection that produced it was
    #   removed from the agent context. New values can be added, so handle a
    #   status that you don't recognize.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change
    #     set failed. This status is final. To apply the change, submit it
    #     again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   Why the service decided the proposal, when it did: REQUEST\_EXPIRED
    #   when a holding policy's auto-reject window passed with no decision.
    #   Absent when a curator decided it.
    #
    #   Valid values:
    #
    #   * `REQUEST_EXPIRED` - The auto-reject window of a policy that held
    #     the proposal passed with no decision, so the service rejected it.
    #
    #   * `CONNECTION_REMOVED` - The connection was removed from the agent
    #     context. AWS Context removes the data that only that connection
    #     produced, and archives the connection's pending proposals.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   Who can read the authorizing change set's content. See
    #   `AccessControl`. If the value is `ACL_RESTRICTED`,
    #   `ListChangeSetOperations` on `changeSetId` returns the operations
    #   only to an allowed end user. Any other caller gets
    #   `AccessDeniedException`, and `GetChangeSet` returns only metadata,
    #   and the proposal's title has no node names or edge endpoints. The
    #   service returns `accessControl` on every proposal.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the review window closes, which is when a
    #   holding policy's `autoRejectAfterSeconds` elapses. If no curator
    #   has decided the proposal by then, AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    #   `PENDING_REVIEW` and a holding policy set a window. Absent on every
    #   other status.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation proposal was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the curation proposal was last updated, such
    #   as when its change set was edited or the proposal was decided. Equal
    #   to `createdAt` until the first update.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    #   Absent otherwise.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The proposal's opaque instance ID. Requests take it as
    #   `curationProposalId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/CurationProposalSummary AWS API Documentation
    #
    class CurationProposalSummary < Struct.new(
      :change_set_id,
      :title,
      :generated_by,
      :revision_id,
      :status,
      :status_reason_code,
      :access_control,
      :agent_context_id,
      :expires_at,
      :created_at,
      :updated_at,
      :status_reason,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The filters for a connection mapping. An asset matches if it matches
    # any filter in the list.
    #
    # @!attribute [rw] filters
    #   The filters. An asset matches if it matches at least one filter in
    #   the list. If the list is absent or empty, every asset matches.
    #   @return [Array<Types::Filter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DataFilter AWS API Documentation
    #
    class DataFilter < Struct.new(
      :filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # Physical location of the data source, given by its `arn`.
    #
    # @!attribute [rw] arn
    #   The ARN of the data source. Its account segment must be your account
    #   when you create the connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DataSourceLocation AWS API Documentation
    #
    class DataSourceLocation < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Typed reference to the external data source a connection binds to: its
    # `type` and its `location`.
    #
    # @!attribute [rw] type
    #   The kind of data source.
    #
    #   Valid values:
    #
    #   * `GLUE_DATA_CATALOG` - An AWS Glue Data Catalog, or an AWS Glue
    #     connection that fronts a federated AWS data source.
    #
    #   * `BEDROCK_KNOWLEDGE_BASE` - An Amazon Bedrock knowledge base.
    #
    #   * `DATABRICKS` - A Databricks third-party catalog.
    #
    #   * `SNOWFLAKE` - A Snowflake third-party catalog.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   Where the data source lives. For this scope, an AWS ARN only.
    #   @return [Types::DataSourceLocation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DataSourceReference AWS API Documentation
    #
    class DataSourceReference < Struct.new(
      :type,
      :location)
      SENSITIVE = []
      include Aws::Structure
    end

    # The part of the data source that a connection ingests, as a list of
    # resource selectors. If you omit it or the list is empty, the
    # connection ingests the whole data source.
    #
    # For a `GLUE_DATA_CATALOG` connection, a selector can name the service
    # whose resources it selects with a `glueService` segment, placed
    # directly after the `glueCatalog` segment, or first if the selector
    # names no `glueCatalog`. For example, `[{glueCatalog: C}, {glueService:
    # SAGEMAKER_AI}]` selects every SageMaker AI resource in catalog `C`,
    # including resources created later, and `[{glueCatalog: C},
    # {glueService: REDSHIFT}, {redshiftNamespace: N}]` selects only
    # namespace `N`. A selector without `glueService` keeps its usual
    # meaning, and one scope can combine selectors for different services.
    # For the segment values, see `PathSegment`.
    #
    # @!attribute [rw] selectors
    #   The selectors describing which parts of the data source are in
    #   scope.
    #   @return [Array<Types::ResourceSelector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DataSourceScope AWS API Documentation
    #
    class DataSourceScope < Struct.new(
      :selectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context to delete, by its ID or ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteAgentContextRequest AWS API Documentation
    #
    class DeleteAgentContextRequest < Struct.new(
      :agent_context_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteAgentContextResponse AWS API Documentation
    #
    class DeleteAgentContextResponse < Aws::EmptyStructure; end

    # @!attribute [rw] connection_id
    #   The connection to delete, by its ID (which starts with `conn-`) or
    #   its ARN.
    #   @return [String]
    #
    # @!attribute [rw] deletion_mode
    #   Specifies what happens to the connectivity resources behind the
    #   connection: the AWS Glue connection, whether AWS Context created it
    #   or you specified an existing one. AWS Context keeps the AWS Glue
    #   connections named in `glueConnectionMappings`. This member doesn't
    #   affect agent context content. To remove the connection's content
    #   from an agent context, remove the connection from the agent context
    #   with UpdateAgentContext. AWS Context never changes your source data.
    #   If you omit it, the default is `RETAIN`. It has no effect on
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteConnectionRequest AWS API Documentation
    #
    class DeleteConnectionRequest < Struct.new(
      :connection_id,
      :deletion_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteConnectionResponse AWS API Documentation
    #
    class DeleteConnectionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteCurationPolicyRequest AWS API Documentation
    #
    class DeleteCurationPolicyRequest < Struct.new(
      :curation_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteCurationPolicyResponse AWS API Documentation
    #
    class DeleteCurationPolicyResponse < Aws::EmptyStructure; end

    # @!attribute [rw] ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntologyInductionRequest AWS API Documentation
    #
    class DeleteOntologyInductionRequest < Struct.new(
      :ontology_induction_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntologyInductionResponse AWS API Documentation
    #
    class DeleteOntologyInductionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] ontology_id
    #   The ontology to delete, by its ID or ARN. ListOntologies and
    #   GetOntology return its ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntologyRequest AWS API Documentation
    #
    class DeleteOntologyRequest < Struct.new(
      :ontology_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOntologyResponse AWS API Documentation
    #
    class DeleteOntologyResponse < Aws::EmptyStructure; end

    # The operation `delete` of a `ChangeSetOperation`.
    #
    # @!attribute [rw] entity
    #   The node or edge to remove.
    #   @return [Types::Entity]
    #
    # @!attribute [rw] properties
    #   An edge delete requires `edgeType`, which with the two node IDs
    #   names the edge. A node delete ignores `properties` on input, so a
    #   listed delete can be sent back. A property value over the `Metadata`
    #   input limit (a long list property of the deleted node) is refused
    #   before it is ignored. `ListChangeSetOperations` returns the
    #   properties the entity had when the change was made: a node's
    #   `nodeType` and `nodeName`, an edge's `edgeType`.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteOperation AWS API Documentation
    #
    class DeleteOperation < Struct.new(
      :entity,
      :properties)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   ARN of the agent context.
    #   @return [String]
    #
    # @!attribute [rw] expected_revision_id
    #   The revision that you last read. The delete succeeds only if it
    #   matches the stored revision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteResourcePolicyRequest AWS API Documentation
    #
    class DeleteResourcePolicyRequest < Struct.new(
      :resource_arn,
      :expected_revision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DeleteResourcePolicyResponse AWS API Documentation
    #
    class DeleteResourcePolicyResponse < Aws::EmptyStructure; end

    # @!attribute [rw] agent_context_id
    #   The agent context to unlink the policy from, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to disassociate from the agent
    #   context.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DisassociateCurationPolicyRequest AWS API Documentation
    #
    class DisassociateCurationPolicyRequest < Struct.new(
      :agent_context_id,
      :curation_policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/DisassociateCurationPolicyResponse AWS API Documentation
    #
    class DisassociateCurationPolicyResponse < Aws::EmptyStructure; end

    # Identifies an edge by its endpoint nodes (edges have no standalone
    # ID). The accompanying properties include the edgeType, so it is not
    # repeated here.
    #
    # @!attribute [rw] from
    #   The ID of the node where the edge starts.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   The ID of the node where the edge ends.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/EdgeIdentifier AWS API Documentation
    #
    class EdgeIdentifier < Struct.new(
      :from,
      :to)
      SENSITIVE = []
      include Aws::Structure
    end

    # The encryption settings for the data that an agent context stores.
    #
    # @!attribute [rw] encryption_mode
    #   How the agent context's stored data is encrypted. Always present on
    #   the resource.
    #
    #   Valid values:
    #
    #   * `AWS_OWNED` - Encrypted with an AWS owned key.
    #
    #   * `CUSTOMER_MANAGED` - Encrypted with the AWS KMS customer managed
    #     key that `keyArn` specifies.
    #   @return [String]
    #
    # @!attribute [rw] key_arn
    #   The ARN of the AWS KMS customer managed key that encrypts the agent
    #   context when `encryptionMode` is `CUSTOMER_MANAGED`. Absent for
    #   `AWS_OWNED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/EncryptionConfig AWS API Documentation
    #
    class EncryptionConfig < Struct.new(
      :encryption_mode,
      :key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The node or edge a change set operation acts on: exactly one of
    # `nodeId` or `edgeId`.
    #
    # @note Entity is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Entity is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Entity corresponding to the set member.
    #
    # @!attribute [rw] node_id
    #   The ID of the node. For an ontology schema node, use its `iri:`
    #   reference, which every write accepts.
    #   @return [String]
    #
    # @!attribute [rw] edge_id
    #   The edge, identified by the IDs of its start and end nodes. The edge
    #   type is in `properties.edgeType`.
    #   @return [Types::EdgeIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/Entity AWS API Documentation
    #
    class Entity < Struct.new(
      :node_id,
      :edge_id,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class NodeId < Entity; end
      class EdgeId < Entity; end
      class Unknown < Entity; end
    end

    # Specifies whether AWS Context resolves duplicate entities in an agent
    # context after ingestion (offline entity resolution), which produces
    # merge suggestions in the curation queue. Also controls grounding the
    # resource's AWS Glue Data Catalog tables in its ontologies. Merged
    # member-wise on Update.
    #
    # @!attribute [rw] status
    #   Specifies whether entity resolution and AWS Glue Data Catalog
    #   grounding run. A resource that has never set it reads ENABLED.
    #   DISABLED stops new runs. A run already started finishes its current
    #   step, and a grounding pass that spans several steps stops at the
    #   next one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/EntityResolutionConfig AWS API Documentation
    #
    class EntityResolutionConfig < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context that owns the connection, by ID or full ARN.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The connection to run against. Must be a GLUE\_DATA\_CATALOG
    #   connection linked to the agent context. Its access configuration
    #   (`accessConfig`) determines how AWS Context reads the tables.
    #   @return [String]
    #
    # @!attribute [rw] query
    #   The query to run: a SQL statement and the AWS Glue tables that it
    #   reads. For the SQL rules and limits, see `SqlQuery`.
    #   @return [Types::SqlDataQuery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ExecuteSqlRequest AWS API Documentation
    #
    class ExecuteSqlRequest < Struct.new(
      :agent_context_id,
      :connection_id,
      :query)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] column_metadata
    #   One entry per result column, in result order. `rows[i].values[j]` is
    #   the value of `columnMetadata[j]`.
    #   @return [Array<Types::SqlColumnMetadata>]
    #
    # @!attribute [rw] rows
    #   The result rows, in result order. Each row holds a positional list
    #   of typed values, one per column.
    #   @return [Array<Types::SqlRow>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ExecuteSqlResponse AWS API Documentation
    #
    class ExecuteSqlResponse < Struct.new(
      :column_metadata,
      :rows)
      SENSITIVE = [:rows]
      include Aws::Structure
    end

    # A filter that selects documents in a connection mapping. All members
    # are optional, and a document must match every condition in the filter.
    # When a mapping has more than one filter, a document that matches any
    # of them is selected. `updatedAfter`, `includeTags`, and `excludeTags`
    # apply to all connection types. `createdAfter` applies only to
    # `BEDROCK_KNOWLEDGE_BASE` connections; for other connection types it
    # doesn't exclude any document. `fileType` and `maxDocumentSizeBytes`
    # apply only to `BEDROCK_KNOWLEDGE_BASE` connections, and specifying
    # either for another connection type fails with `ValidationException`.
    # You can't specify both `includeTags` and `excludeTags` in one filter.
    #
    # @!attribute [rw] file_type
    #   The file type to match, for example PDF or DOCX. Applies only to
    #   BEDROCK\_KNOWLEDGE\_BASE connections.
    #   @return [String]
    #
    # @!attribute [rw] exclude_tags
    #   The tags to exclude: 1–25 strings, each 1–256 characters. Applies to
    #   all connection types. You can't specify both `excludeTags` and
    #   `includeTags` in one filter.
    #   @return [Array<String>]
    #
    # @!attribute [rw] include_tags
    #   The tags to include: 1–25 strings, each 1–256 characters. Applies to
    #   all connection types. You can't specify both `includeTags` and
    #   `excludeTags` in one filter.
    #   @return [Array<String>]
    #
    # @!attribute [rw] updated_after
    #   Documents updated after this time match. Applies to all connection
    #   types.
    #   @return [Time]
    #
    # @!attribute [rw] created_after
    #   Documents created after this time match. Applies only to
    #   `BEDROCK_KNOWLEDGE_BASE` connections. For other connection types, it
    #   doesn't exclude any document.
    #   @return [Time]
    #
    # @!attribute [rw] max_document_size_bytes
    #   The maximum document size, in bytes. Applies only to
    #   BEDROCK\_KNOWLEDGE\_BASE connections. Documents larger than this are
    #   filtered out. If you omit it, there is no size limit. Range: 1 to
    #   52,428,800 bytes (50 MiB).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/Filter AWS API Documentation
    #
    class Filter < Struct.new(
      :file_type,
      :exclude_tags,
      :include_tags,
      :updated_after,
      :created_after,
      :max_document_size_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # An attribute key and the value to compare it with.
    #
    # @!attribute [rw] key
    #   The name of the attribute to compare. 1 to 128 characters, with no
    #   whitespace or backtick characters.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value to compare the attribute with. Use `stringListValue` for
    #   an `in` condition, and `stringValue`, `numberValue`, or
    #   `booleanValue` for any other condition.
    #   @return [Types::FilterValue]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/FilterAttribute AWS API Documentation
    #
    class FilterAttribute < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value a condition compares with: a list for `in`, a single value
    # otherwise.
    #
    # @note FilterValue is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] string_value
    #   A string, 1 to 2,048 characters.
    #   @return [String]
    #
    # @!attribute [rw] number_value
    #   A number. It must be finite.
    #   @return [Float]
    #
    # @!attribute [rw] boolean_value
    #   A Boolean value.
    #   @return [Boolean]
    #
    # @!attribute [rw] string_list_value
    #   A list of 1 to 50 strings, each 1 to 2,048 characters. Valid only
    #   for an `in` condition.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/FilterValue AWS API Documentation
    #
    class FilterValue < Struct.new(
      :string_value,
      :number_value,
      :boolean_value,
      :string_list_value,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringValue < FilterValue; end
      class NumberValue < FilterValue; end
      class BooleanValue < FilterValue; end
      class StringListValue < FilterValue; end
      class Unknown < FilterValue; end
    end

    # @!attribute [rw] agent_context_id
    #   The agent context to return, by its ID or ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetAgentContextRequest AWS API Documentation
    #
    class GetAgentContextRequest < Struct.new(
      :agent_context_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An agent context, as returned by CreateAgentContext, GetAgentContext,
    # and UpdateAgentContext.
    #
    # @!attribute [rw] id
    #   The agent context's opaque ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the agent context, in the form
    #   `arn:<partition>:context:<region>:<account-id>:agent-context/<id>`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the agent context. If you didn't specify a name when
    #   you created it, the name is `default`.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description, if one was set.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The agent context's lifecycle status.
    #
    #   Valid values:
    #
    #   * `CREATING` - The agent context is being created.
    #
    #   * `ACTIVE` - The agent context is ready to use.
    #
    #   * `UPDATING` - The agent context is being updated.
    #
    #   * `DELETING` - The agent context is being deleted.
    #
    #   * `FAILED` - The agent context failed.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the agent context was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] connection_mappings
    #   The agent context's connection mappings.
    #   @return [Array<Types::ConnectionMapping>]
    #
    # @!attribute [rw] encryption_config
    #   The agent context's encryption settings.
    #   @return [Types::EncryptionConfig]
    #
    # @!attribute [rw] trace_analysis_config
    #   The agent context's trace analysis settings.
    #   @return [Types::TraceAnalysisConfig]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   How your employees sign in to this agent context's MCP server
    #   through your identity provider (workforce sign-in). `status` reads
    #   ENABLED while a sign-in URL is stored, DISABLED otherwise.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @!attribute [rw] entity_resolution_config
    #   The agent context's entity resolution settings. Populated on every
    #   response path that returns the resource.
    #   @return [Types::EntityResolutionConfig]
    #
    # @!attribute [rw] mcp_server_url
    #   The Model Context Protocol (MCP) server URL to give your employees
    #   while workforce sign-in is `ENABLED`. The URL is the agent
    #   context's MCP endpoint, with `workforceSignInConfig.signInUrl` as
    #   its `login_hint` query parameter and the ID that AWS Context assigns
    #   to that sign-in URL as its `tenantId` query parameter. Absent while
    #   workforce sign-in is `DISABLED`.
    #   @return [String]
    #
    # @!attribute [rw] trusted_identity_sources
    #   Identity sources this agent context trusts in addition to its
    #   owner's account. Absent or empty: only the owner's account is
    #   trusted.
    #   @return [Array<Types::TrustedIdentitySource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetAgentContextResponse AWS API Documentation
    #
    class GetAgentContextResponse < Struct.new(
      :id,
      :arn,
      :name,
      :description,
      :status,
      :created_at,
      :updated_at,
      :connection_mappings,
      :encryption_config,
      :trace_analysis_config,
      :workforce_sign_in_config,
      :entity_resolution_config,
      :mcp_server_url,
      :trusted_identity_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] change_set_id
    #   The change set to fetch, by its opaque instance ID.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context that owns the change set, by its ID or ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetChangeSetRequest AWS API Documentation
    #
    class GetChangeSetRequest < Struct.new(
      :change_set_id,
      :agent_context_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata of a change set, which is a proposed set of operations on
    # an agent context. To read its operations, call
    # `ListChangeSetOperations`.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the change set. Valid values:
    #
    #   * `DRAFT` - AWS Context is evaluating the change set against the
    #     agent context's curation policies.
    #
    #   * `PENDING` - Held for review as a curation proposal. While the
    #     change set is `PENDING`, you can remove operations from it with
    #     `UpdateChangeSet`.
    #
    #   * `AUTHORIZED` - The change set is approved, and AWS Context is
    #     applying it.
    #
    #   * `SUPPRESSED` - AWS Context won't apply the change set, because a
    #     curation policy denied it or its curation proposal was closed
    #     without approval.
    #
    #   * `PUBLISHED` - AWS Context applied the change set to the agent
    #     context.
    #
    #   * `FAILED` - AWS Context couldn't apply the change set.
    #
    #   `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    #   still change to `PUBLISHED` or `PENDING` if AWS Context retries
    #   applying it. New values can be added, so handle a status that you
    #   don't recognize.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the change set was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the change set was last updated, such as when
    #   its status changed or its operations were edited.
    #   @return [Time]
    #
    # @!attribute [rw] access_control
    #   See `AccessControl`. The service returns it on every item.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set. A change set that an
    #   `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and
    #   one that a `CreateChangeSet` call makes carries
    #   `DIRECT_MODIFICATION`. A sync of a connected data source's own
    #   metadata, such as an AWS Glue Data Catalog sync, carries
    #   `DATA_SOURCE_INGESTION`. To list the change sets that carry a value,
    #   filter `ListChangeSets` on it.
    #
    #   This member can be absent, so handle a change set that has no
    #   activity. For example, it's absent on a change set that records a
    #   connection's removal, on a change set that AWS Context wrote when
    #   it loaded an ontology's schema, and on a change set whose activity
    #   this API version doesn't recognize.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context created or closed the change set, for example
    #   because a connection was removed from the agent context. AWS Context
    #   keeps it across later status changes, including a curator's
    #   decision. Absent when AWS Context gave no reason.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The change set's opaque instance ID. Requests take it as
    #   `changeSetId`.
    #   @return [String]
    #
    # @!attribute [rw] change_set_version
    #   The change set's latest version. Pass it to `UpdateChangeSet`. Each
    #   version is immutable. The number increases by one on each edit and
    #   each status change.
    #   @return [Integer]
    #
    # @!attribute [rw] connection_arn
    #   The ARN of the connection that produced this change set. Absent for
    #   a change that no connection produced, such as a direct
    #   `CreateChangeSet` call, and for every `ACL_RESTRICTED` change set,
    #   because the connection would identify the source of the restricted
    #   content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetChangeSetResponse AWS API Documentation
    #
    class GetChangeSetResponse < Struct.new(
      :agent_context_id,
      :status,
      :created_at,
      :updated_at,
      :access_control,
      :generated_by,
      :status_reason,
      :id,
      :change_set_version,
      :connection_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_id
    #   The connection to return, by its ID (which starts with `conn-`) or
    #   its ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetConnectionRequest AWS API Documentation
    #
    class GetConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connection, as returned by CreateConnection, GetConnection, and
    # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
    # `createdAt`, and `updatedAt` are always present. Every other member is
    # optional.
    #
    # @!attribute [rw] id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the connection.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connection. You set it when you create the
    #   connection and can change it with UpdateConnection. Uses the same
    #   constraints as an agent context name. Always present.
    #   @return [String]
    #
    # @!attribute [rw] data_source
    #   The typed reference to the external data source that this connection
    #   binds to. Its `type`, the authoritative kind of data source, is in
    #   `dataSource.type`.
    #   @return [Types::DataSourceReference]
    #
    # @!attribute [rw] scope
    #   The hierarchical subset of the data source this connection ingests.
    #   @return [Types::DataSourceScope]
    #
    # @!attribute [rw] access_config
    #   Per-connection access configuration: the IAM role used for data
    #   access.
    #   @return [Types::AccessConfig]
    #
    # @!attribute [rw] sync_schedule
    #   The effective sync schedule. Present for `DATABRICKS` and
    #   `SNOWFLAKE` connections (`DAILY` if you didn't specify one). Absent
    #   for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections,
    #   which are event-driven.
    #   @return [Types::SyncSchedule]
    #
    # @!attribute [rw] ingestion_config
    #   The connection's ingestion configuration (the IAM role a data
    #   producer assumes to push into this connection). Absent when no
    #   ingestion role is configured.
    #   @return [Types::IngestionConfig]
    #
    # @!attribute [rw] glue_connection_mappings
    #   The AWS Glue connection for each `redshiftNamespace`, each
    #   `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    #   `scope`. Absent when none is configured.
    #   @return [Array<Types::GlueConnectionMapping>]
    #
    # @!attribute [rw] status
    #   The connection's status. Valid values:
    #
    #   * `CREATING` - Validation or provisioning is still in progress.
    #
    #   * `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #     `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #     synchronization and returned its crawler ARN. This doesn't mean
    #     that a crawl has started or completed.
    #
    #   * `UPDATING` - The connection is being updated.
    #
    #   * `DELETING` - The connection is being deleted.
    #
    #   * `FAILED` - Validation or provisioning failed, and the connection
    #     can't recover.
    #   @return [String]
    #
    # @!attribute [rw] failure
    #   The reason the connection is FAILED. Absent in every other status.
    #   @return [Types::ConnectionFailure]
    #
    # @!attribute [rw] sub_status
    #   The last milestone a third-party connection's lifecycle reached.
    #   Present in two statuses: CREATING, where it shows the resources
    #   provisioned so far, and DELETING, where it shows the resources
    #   removed so far. Absent in every other status and while nothing has
    #   been done yet in the current direction. CREATING at
    #   GLUE\_CONNECTION\_VALIDATED on a connection created with `publish:
    #   false` means it is waiting for UpdateConnection `publish: true`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the connection was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetConnectionResponse AWS API Documentation
    #
    class GetConnectionResponse < Struct.new(
      :id,
      :arn,
      :name,
      :data_source,
      :scope,
      :access_config,
      :sync_schedule,
      :ingestion_config,
      :glue_connection_mappings,
      :status,
      :failure,
      :sub_status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to return.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version to return: `DRAFT` for the working copy, or a published
    #   version number. If you omit it, AWS Context returns the working
    #   copy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationPolicyRequest AWS API Documentation
    #
    class GetCurationPolicyRequest < Struct.new(
      :curation_policy_id,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the curation policy. Requests take it as
    #   `curationPolicyId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] last_published_version
    #   Newest published version. Absent until the policy's first version
    #   is created (a DRAFT that has never been published has no version).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token for the working copy. Pass it as
    #   `revisionId` on `UpdateCurationPolicy`. The update applies only if
    #   the token still matches the current working copy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a proposal held for review under this
    #   policy can wait for a decision before AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    #   15,552,000 seconds (180 days). Absent if proposals held under this
    #   policy are never rejected automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   The description of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy's rules, as a Cedar policy document: the rule the engine
    #   evaluates. Always present on the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The policy's status.
    #
    #   Valid values:
    #
    #   * `DRAFT` - The policy has never been published, so no agent context
    #     enforces it.
    #
    #   * `ACTIVE` - The policy has a published version, which the agent
    #     contexts associated with it enforce.
    #
    #   * `DELETED` - The policy is deleted. Nothing enforces it, and only
    #     GetCurationPolicy still returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationPolicyResponse AWS API Documentation
    #
    class GetCurationPolicyResponse < Struct.new(
      :id,
      :arn,
      :name,
      :last_published_version,
      :revision_id,
      :created_at,
      :updated_at,
      :auto_reject_after_seconds,
      :description,
      :policy_document,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails
    #   with `ResourceNotFoundException`.
    #   @return [String]
    #
    # @!attribute [rw] curation_proposal_id
    #   The proposal to fetch, by its opaque instance ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationProposalRequest AWS API Documentation
    #
    class GetCurationProposalRequest < Struct.new(
      :agent_context_id,
      :curation_proposal_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A curation proposal, with the provenance of its change set.
    #
    # @!attribute [rw] change_set_id
    #   The change set this proposal reviews. UpdateChangeSet edits that
    #   change set in place, so this ID never changes.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line English title that AWS Context composes for the proposal,
    #   at most 1,024 characters. For example, `Add 'orders' and 2 more
    #   entities, and 20 relationships`, `Add 'orders → customers' and 2
    #   more relationships`, or `Associate ontology 'my-ontology' version
    #   2`. The title names the lead node (the node that starts the most
    #   edges, otherwise the first node) by its name, or by its ID if it has
    #   no name. For an edge-only change, it names the lead relationship's
    #   two node IDs. For an ontology load, it names the ontology ID and
    #   version. The title is for display only. It is not translated and is
    #   not meant to be parsed.
    #
    #   For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    #   contains only the verb and the counts, with no node, edge, type, or
    #   ontology. The title is absent when the change set is unreadable or
    #   has nothing to describe, such as a change set that records a
    #   connection's removal. A node name or ID, ontology ID, or ontology
    #   version longer than 128 characters is truncated to 128 characters,
    #   ending in `…`.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set (see `Activity`). This
    #   member can be absent, so handle a proposal that has no activity. For
    #   example, it's absent when the change set is unreadable, when AWS
    #   Context wrote the change set to load an ontology's schema, when the
    #   change set records a connection's removal, and when this API
    #   version doesn't recognize the activity.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token. Pass it back as `revisionId` when you
    #   accept or reject the proposal.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the curation proposal, such as `PENDING_REVIEW` while
    #   it waits for a decision, `APPROVED` or `REJECTED` once it is
    #   decided, or `ARCHIVED` when the connection that produced it was
    #   removed from the agent context. New values can be added, so handle a
    #   status that you don't recognize.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change
    #     set failed. This status is final. To apply the change, submit it
    #     again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   Why the service decided the proposal, when it did: REQUEST\_EXPIRED
    #   when a holding policy's auto-reject window passed with no decision.
    #   Absent when a curator decided it.
    #
    #   Valid values:
    #
    #   * `REQUEST_EXPIRED` - The auto-reject window of a policy that held
    #     the proposal passed with no decision, so the service rejected it.
    #
    #   * `CONNECTION_REMOVED` - The connection was removed from the agent
    #     context. AWS Context removes the data that only that connection
    #     produced, and archives the connection's pending proposals.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   Who can read the authorizing change set's content. See
    #   `AccessControl`. If the value is `ACL_RESTRICTED`,
    #   `ListChangeSetOperations` on `changeSetId` returns the operations
    #   only to an allowed end user. Any other caller gets
    #   `AccessDeniedException`, and `GetChangeSet` returns only metadata,
    #   and the proposal's title has no node names or edge endpoints. The
    #   service returns `accessControl` on every proposal.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the review window closes, which is when a
    #   holding policy's `autoRejectAfterSeconds` elapses. If no curator
    #   has decided the proposal by then, AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    #   `PENDING_REVIEW` and a holding policy set a window. Absent on every
    #   other status.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation proposal was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the curation proposal was last updated, such
    #   as when its change set was edited or the proposal was decided. Equal
    #   to `createdAt` until the first update.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    #   Absent otherwise.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The proposal's opaque instance ID. Requests take it as
    #   `curationProposalId`.
    #   @return [String]
    #
    # @!attribute [rw] triggering_policies
    #   The policies that routed this change set to review (the
    #   `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent
    #   if none held it.
    #   @return [Array<Types::TriggeringPolicy>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetCurationProposalResponse AWS API Documentation
    #
    class GetCurationProposalResponse < Struct.new(
      :change_set_id,
      :title,
      :generated_by,
      :revision_id,
      :status,
      :status_reason_code,
      :access_control,
      :agent_context_id,
      :expires_at,
      :created_at,
      :updated_at,
      :status_reason,
      :id,
      :triggering_policies)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] ontology_induction_id
    #   The ID or Amazon Resource Name (ARN) of the ontology induction to
    #   return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntologyInductionRequest AWS API Documentation
    #
    class GetOntologyInductionRequest < Struct.new(
      :ontology_induction_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the induction, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ontology induction.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ontology induction: `INDUCING` while it runs, then
    #   `DRAFT` once it has created a draft ontology, or `FAILED`. An
    #   induction that CancelOntologyInduction stops is `CANCELLED`.
    #   `DRAFT`, `FAILED`, and `CANCELLED` are final.
    #   @return [String]
    #
    # @!attribute [rw] failure
    #   Why the induction is FAILED. Absent in every other status.
    #   @return [Types::OntologyInductionFailure]
    #
    # @!attribute [rw] ontology_name
    #   The name the induction's ontology gets, as StartOntologyInduction
    #   took it (`ontologyName`). Once the ontology exists, its current name
    #   is GetOntology's.
    #   @return [String]
    #
    # @!attribute [rw] ontology_description
    #   The description the induction's ontology gets
    #   (`ontologyDescription`). Absent when there is none.
    #   @return [String]
    #
    # @!attribute [rw] ontology_id
    #   The ontology the induction created. Present exactly when the status
    #   is DRAFT: the ontology is created as DRAFT, in the same step that
    #   makes the induction DRAFT. Absent while INDUCING, and on a FAILED or
    #   CANCELLED induction, which never has an ontology. Returned even
    #   after the ontology is deleted.
    #   @return [String]
    #
    # @!attribute [rw] ontology_arn
    #   The ARN of `ontologyId`. Present when it is.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ontology induction was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ontology induction was last updated. Set
    #   when the induction is created, and updated on every change, such as
    #   a change of status.
    #   @return [Time]
    #
    # @!attribute [rw] seed_ontology_id
    #   The seed ontology the induction started from. Absent when started
    #   without a seed. Returned in every status.
    #   @return [String]
    #
    # @!attribute [rw] prompt
    #   The prompt that the induction was started with. Absent if the
    #   induction was started without a prompt.
    #   @return [String]
    #
    # @!attribute [rw] input_config
    #   What the induction was started from, without the document content.
    #   @return [Types::OntologyInductionInputConfigSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntologyInductionResponse AWS API Documentation
    #
    class GetOntologyInductionResponse < Struct.new(
      :id,
      :arn,
      :status,
      :failure,
      :ontology_name,
      :ontology_description,
      :ontology_id,
      :ontology_arn,
      :created_at,
      :updated_at,
      :seed_ontology_id,
      :prompt,
      :input_config)
      SENSITIVE = [:prompt]
      include Aws::Structure
    end

    # Identifies the ontology to return and, optionally, the version.
    #
    # @!attribute [rw] ontology_id
    #   The ontology to return, by its ID or ARN (see `OntologyIdentifier`).
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version to return, in MAJOR.MINOR.PATCH form, for example
    #   `1.0.0`. If you omit it, GetOntology returns the current default
    #   version.
    #   @return [String]
    #
    # @!attribute [rw] source_format
    #   Return the version's source document in `source`, in this format,
    #   in place of the template. The response then has no `template`. The
    #   format must be the version's `sourceFormat`. On a `DRAFT` ontology,
    #   GetOntology returns the draft, with or without `version` (its only
    #   version is 1.0.0). If the ontology is AWS managed, whose source is
    #   never returned, or the version has no source document, the request
    #   fails with `ValidationException`. If you omit it, the response has
    #   the template and no source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntologyRequest AWS API Documentation
    #
    class GetOntologyRequest < Struct.new(
      :ontology_id,
      :version,
      :source_format)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resolved ontology version's metadata and template, and the
    # ontology's status. With `sourceFormat`, the response carries no
    # template, and `source` carries the version's source document, or the
    # draft on a DRAFT, with or without `version`. A DRAFT also returns
    # `revisionId`, and the draft's warnings in `validationIssues`.
    #
    # @!attribute [rw] arn
    #   The ARN of the ontology. It has no account for an AWS managed
    #   ontology, and includes the account for a customer-owned one. Use it
    #   to address the same ontology again.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the ontology, in MAJOR.MINOR.PATCH form, for example
    #   `1.0.0`.
    #   @return [String]
    #
    # @!attribute [rw] template
    #   The serialized template JSON for this version (see
    #   OntologyTemplate).
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When this version was created. Absent when the stored version
    #   carries no creation time.
    #   @return [Time]
    #
    # @!attribute [rw] published_at
    #   Publish time of the DEFAULT version. Absent for non-default
    #   versions, and while the ontology is DRAFT: a DRAFT ontology stays a
    #   draft until you publish it in the AWS Context console.
    #   @return [Time]
    #
    # @!attribute [rw] name
    #   The ontology's current display name. The same for every version.
    #   Absent for an AWS managed ontology, which has no name, and for a
    #   customer-owned ontology that was created without a name and hasn't
    #   been named since.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The ontology's description. The same for every version. Absent when
    #   the ontology has none.
    #   @return [String]
    #
    # @!attribute [rw] derivation_version
    #   Identifies the derivation rules that produced this template. Node ID
    #   formulas don't change after a version is published.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the ontology, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The ontology's status. PUBLISHED for every ontology CreateOntology
    #   made. Check it before using the template: a DRAFT ontology stays a
    #   draft until you publish it in the AWS Context console, and until
    #   then its template is the empty template of version 1.0.0 and
    #   GetOntology returns the draft.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   When the ontology itself last changed. Equal to the ontology's
    #   creation time until the first update. The top-level `createdAt`
    #   (from the version fields) is the returned version's creation time,
    #   not the ontology's.
    #   @return [Time]
    #
    # @!attribute [rw] ontology_induction_id
    #   The induction that made the ontology. Absent for an ontology
    #   CreateOntology made.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source document of the returned version, or the draft of a
    #   `DRAFT` ontology, with or without `version`. Set only when the
    #   request set `sourceFormat`. Absent otherwise.
    #   @return [String]
    #
    # @!attribute [rw] source_format
    #   The format of the version's source document. On a `DRAFT`,
    #   `TURTLE`, the format of the draft. Set whether or not the request
    #   asked for `source`, and a `source` in the response is in this
    #   format. On an AWS managed ontology, it names the format that its
    #   template was derived from, but its source is never returned (see
    #   `sourceFormat` on the request).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The revision of the draft. Set only for a DRAFT ontology.
    #   @return [String]
    #
    # @!attribute [rw] validation_issues
    #   Non-fatal warnings raised while deriving the returned version. On a
    #   DRAFT, the warnings from deriving the draft.
    #   @return [Array<Types::OntologyValidationIssue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetOntologyResponse AWS API Documentation
    #
    class GetOntologyResponse < Struct.new(
      :arn,
      :version,
      :template,
      :created_at,
      :published_at,
      :name,
      :description,
      :derivation_version,
      :id,
      :status,
      :updated_at,
      :ontology_induction_id,
      :source,
      :source_format,
      :revision_id,
      :validation_issues)
      SENSITIVE = [:template, :source]
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   ARN of the agent context.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetResourcePolicyRequest AWS API Documentation
    #
    class GetResourcePolicyRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   ARN of the agent context.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The resource-based policy document.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   Current revision. Pass it to PutResourcePolicy or
    #   DeleteResourcePolicy as `expectedRevisionId`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetResourcePolicyResponse AWS API Documentation
    #
    class GetResourcePolicyResponse < Struct.new(
      :resource_arn,
      :policy,
      :revision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context, as an ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   The ID of the task to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetTaskRequest AWS API Documentation
    #
    class GetTaskRequest < Struct.new(
      :agent_context_id,
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the task.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the task. It is set by the `inputConfiguration` member
    #   that the task was started with: `IMPORT_DATA_DICTIONARY`,
    #   `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    #   and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    #   is `CANCELLING` until it stops.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the task, as given to StartTask.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the task was last updated, such as when its
    #   status changed. Equal to `createdAt` until the task first changes.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason_code
    #   The code for why the task failed. Present only when `status` is
    #   `FAILED`.
    #
    #   Valid values:
    #
    #   * `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #     available, while the task ran.
    #
    #   * `ONTOLOGY_INVALID` - An ontology is missing, has no loadable
    #     source, or its source is unsafe or too large.
    #
    #   * `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #     because of a temporary problem. Start a new task.
    #
    #   * `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #     imported into the agent context.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The reason the task failed. Present only when status is FAILED.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Counts of the documents that the task analyzed and the change sets
    #   that it created. The counts are final once the task is `COMPLETED`,
    #   `FAILED`, or `CANCELLED`.
    #   @return [Types::TaskStatistics]
    #
    # @!attribute [rw] input_configuration
    #   A summary of the input that the task was started with. Each document
    #   is returned as its name, size, and content type, not its content,
    #   and each ontology is returned as its ARN and, if set, its version.
    #   @return [Types::TaskInputConfigurationSummary]
    #
    # @!attribute [rw] outputs
    #   What the task created, in creation order. Set when it finishes.
    #   @return [Array<Types::TaskOutput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GetTaskResponse AWS API Documentation
    #
    class GetTaskResponse < Struct.new(
      :id,
      :arn,
      :agent_context_id,
      :type,
      :status,
      :description,
      :created_at,
      :updated_at,
      :status_reason_code,
      :status_message,
      :statistics,
      :input_configuration,
      :outputs)
      SENSITIVE = [:description, :status_message]
      include Aws::Structure
    end

    # A GlueConnectionMapping binds one resource in the connection's
    # `scope` to an existing AWS Glue connection that you specify for it.
    # The mapping covers every scope selector that names that resource. For
    # a `redshiftNamespace`, AWS Context does not check which resource your
    # AWS Glue connection targets. AWS Context does not revalidate an update
    # that resends the stored list unchanged. A response does not return a
    # status for each mapping.
    #
    # @!attribute [rw] path
    #   The resource that this mapping binds, root first, in the same form
    #   as `scope.selectors[].path`. Required. Contains 1–2 segments:
    #
    #   * On a `GLUE_DATA_CATALOG` connection, either a `redshiftNamespace`
    #     segment whose ID is an Amazon Redshift namespace ARN
    #     (`namespace:<id>`, or `namespace/<id>` for Amazon Redshift
    #     Serverless), or an `rdsInstance` segment whose ID is an Amazon RDS
    #     DB cluster or DB instance ARN (`cluster:<id>` or `db:<id>`)
    #     followed by an `rdsDatabase` segment whose ID is the database
    #     name. The ARN must be in your account and Region.
    #
    #   * On a `SNOWFLAKE` connection whose `dataSource` is an AWS Glue
    #     connection, a `snowflakeDatabase` segment whose ID is the database
    #     name, at most 255 characters.
    #   @return [Array<Types::PathSegment>]
    #
    # @!attribute [rw] glue_connection_arn
    #   The ARN of your AWS Glue connection for `path`, in your account and
    #   Region. Required. The connection type must be one that `path`
    #   accepts:
    #
    #   * `redshiftNamespace` - A `REDSHIFT` unified connection
    #     (ConnectionSchemaVersion 2).
    #
    #   * `rdsInstance` and `rdsDatabase` - A `POSTGRESQL` unified
    #     connection, or, for an RDS DB instance, also `ORACLE`, with its
    #     `DATABASE` property set to that `rdsDatabase`.
    #
    #   * `snowflakeDatabase` - A `SNOWFLAKE` connection with a `ROLE_ARN`
    #     and its `DATABASE` property set to that database. The `ROLE_ARN`
    #     must allow `glue:GetConnection` on that connection.
    #
    #   AWS Context synchronizes the database through this connection. It
    #   doesn't change `DATABASE` on a connection that it didn't create.
    #   If AWS Glue is still validating the connection, the request fails
    #   with `ConflictException`. If its validation failed, the request
    #   fails with `AccessDeniedException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/GlueConnectionMapping AWS API Documentation
    #
    class GlueConnectionMapping < Struct.new(
      :path,
      :glue_connection_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IAM role in your account that AWS Context assumes to read the
    # connection's data source.
    #
    # @!attribute [rw] role_arn
    #   The IAM role that AWS Context assumes to read this connection's
    #   data source. The role must be in your account. AWS Context rejects a
    #   role in another account. It has the same format as
    #   `ingestionConfig.roleArn`. You must have `iam:PassRole` permission
    #   on the role to pass it to AWS Context. Otherwise, CreateConnection
    #   and UpdateConnection fail with `AccessDeniedException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/IamRoleAccess AWS API Documentation
    #
    class IamRoleAccess < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Documents of type CSV, JSON, YAML, or MARKDOWN.
    #
    # @!attribute [rw] documents
    #   The documents to import the data dictionary from, sent inline: 1–10
    #   documents of type `CSV`, `JSON`, `YAML`, or `MARKDOWN`, with at most
    #   10,485,760 bytes (10 MiB) of content in total.
    #   @return [Array<Types::InputDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportDataDictionaryTaskConfiguration AWS API Documentation
    #
    class ImportDataDictionaryTaskConfiguration < Struct.new(
      :documents)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input of an `IMPORT_DATA_DICTIONARY` task: the name, size, and
    # content type of each document that the task was started with. The
    # content of the documents isn't returned.
    #
    # @!attribute [rw] documents
    #   The names and sizes of the documents, in request order.
    #   @return [Array<Types::TaskDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportDataDictionaryTaskSummary AWS API Documentation
    #
    class ImportDataDictionaryTaskSummary < Struct.new(
      :documents)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input of a task that imports ontologies into the agent context: 1
    # to 10 ontologies, imported in the order given.
    #
    # @!attribute [rw] ontologies
    #   The ontologies to import, in import order. Each ARN can appear only
    #   once.
    #   @return [Array<Types::OntologyReference>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportOntologyTaskConfiguration AWS API Documentation
    #
    class ImportOntologyTaskConfiguration < Struct.new(
      :ontologies)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input of an `IMPORT_ONTOLOGY` task: the ontologies that the task
    # was started with.
    #
    # @!attribute [rw] ontologies
    #   The ontologies that the task imports, in import order.
    #   @return [Array<Types::OntologyReferenceSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportOntologyTaskSummary AWS API Documentation
    #
    class ImportOntologyTaskSummary < Struct.new(
      :ontologies)
      SENSITIVE = []
      include Aws::Structure
    end

    # Documents of type SQL, CSV, JSON, or TXT.
    #
    # @!attribute [rw] documents
    #   The documents to import the verified queries from, sent inline: 1–10
    #   documents of type `SQL`, `CSV`, `JSON`, or `TXT`, with at most
    #   10,485,760 bytes (10 MiB) of content in total.
    #   @return [Array<Types::InputDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportVerifiedQueriesTaskConfiguration AWS API Documentation
    #
    class ImportVerifiedQueriesTaskConfiguration < Struct.new(
      :documents)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input of an `IMPORT_VERIFIED_QUERIES` task: the name, size, and
    # content type of each document that the task was started with. The
    # content of the documents isn't returned.
    #
    # @!attribute [rw] documents
    #   Names and sizes, in request order.
    #   @return [Array<Types::TaskDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ImportVerifiedQueriesTaskSummary AWS API Documentation
    #
    class ImportVerifiedQueriesTaskSummary < Struct.new(
      :documents)
      SENSITIVE = []
      include Aws::Structure
    end

    # Ingestion configuration a data producer uses to push data into this
    # connection's agent contexts.
    #
    # @!attribute [rw] role_arn
    #   The IAM role in your account that a data producer assumes to push
    #   data into this connection's agent contexts. Your account must own
    #   the role.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/IngestionConfig AWS API Documentation
    #
    class IngestionConfig < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A document for a task to read, sent inline in the StartTask request.
    #
    # @!attribute [rw] name
    #   The name of the document. The name must be unique within the
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   You must specify a content type that the task configuration accepts.
    #   Otherwise, the request fails with ValidationException.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of the document. All the documents in one request can
    #   total at most 10,485,760 bytes (10 MiB).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/InputDocument AWS API Documentation
    #
    class InputDocument < Struct.new(
      :name,
      :content_type,
      :content)
      SENSITIVE = [:name, :content]
      include Aws::Structure
    end

    # The request failed because of an internal error. Retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   Maximum number of results per page (upper bound, not a target).
    #   Defaults to 50 when absent. The service might return fewer items.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListAgentContextsRequest AWS API Documentation
    #
    class ListAgentContextsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The agent contexts in your account, as summaries, most recently
    #   updated first.
    #   @return [Array<Types::AgentContextSummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more results
    #   exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListAgentContextsResponse AWS API Documentation
    #
    class ListAgentContextsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] change_set_id
    #   The change set whose operations to page through, by its opaque
    #   instance ID.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context that owns the change set, as an ID or ARN.
    #   Authorization is on this agent context's ARN, and a change set of
    #   another agent context is a ResourceNotFoundException.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of operations per page (upper bound, not a target).
    #   Defaults to 50. A value outside 1–100 fails with
    #   `ValidationException`.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token from a previous response. Omit it for the first
    #   page.
    #
    #   The request fails with `ValidationException`, and you must start
    #   again without a token, in these cases:
    #
    #   * The token was issued before an `UpdateChangeSet` edit, and the
    #     change set is still `PENDING`.
    #
    #   * The token was issued while an edited change set was `PENDING`, and
    #     the change set's status has since changed.
    #
    #   * The token was issued to another end user or for another change
    #     set.
    #
    #   On an `ACL_RESTRICTED` change set, AWS Context checks access before
    #   it reads the token, so a caller without access gets
    #   `AccessDeniedException` whatever token it sends. For an allowed end
    #   user, the token also carries the access decision, which expires
    #   after a few minutes. AWS Context then checks access again before it
    #   returns the page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSetOperationsRequest AWS API Documentation
    #
    class ListChangeSetOperationsRequest < Struct.new(
      :change_set_id,
      :agent_context_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   This page of the change set's operations.
    #   @return [Array<Types::ChangeSetOperation>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more operations
    #   remain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSetOperationsResponse AWS API Documentation
    #
    class ListChangeSetOperationsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context whose change sets you want to list, by its ID or
    #   ARN.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the change sets to list, for example `PUBLISHED`.
    #   Required. A request lists one status, so to list several statuses,
    #   make one request for each. If you specify a value that isn't
    #   listed, the request fails with `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   The `accessControl` value to list change sets for. If you omit it,
    #   every change set in the status is listed, each with its
    #   `accessControl`. If you specify a value that isn't listed, the
    #   request fails with `ValidationException`.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change sets to list, for example
    #   `ENTITY_RESOLUTION`. If you omit it, change sets from every activity
    #   are listed. If you specify a value that isn't listed, the request
    #   fails with `ValidationException`. A change set without a
    #   `generatedBy`, for example one that AWS Context wrote when it loaded
    #   an ontology's schema, matches no value.
    #
    #   Valid values:
    #
    #   * `DATA_SOURCE_EXTRACTION` - AWS Context extracted the content from
    #     a connected data source with a model, for example from the
    #     documents of an Amazon Bedrock knowledge base.
    #
    #   * `DATA_SOURCE_INGESTION` - AWS Context ingested content from a
    #     connected data source as a repeatable projection of the source,
    #     such as an AWS Glue Data Catalog sync.
    #
    #   * `ENTITY_RESOLUTION` - AWS Context merged duplicate entities into
    #     one canonical entity.
    #
    #   * `ONTOLOGY_GROUNDING` - AWS Context linked an ontology class to the
    #     data entities that instantiate it.
    #
    #   * `TRACE_ANALYSIS` - AWS Context derived skills and instructions
    #     from recorded agent sessions.
    #
    #   * `IMPORT_DATA_DICTIONARY_TASK` - An `IMPORT_DATA_DICTIONARY` task
    #     wrote the content. Change sets from earlier
    #     `IMPORT_VERIFIED_QUERIES` tasks can also carry this value.
    #
    #   * `IMPORT_VERIFIED_QUERIES_TASK` - An `IMPORT_VERIFIED_QUERIES` task
    #     wrote the content.
    #
    #   * `IMPORT_ONTOLOGY_TASK` - An `IMPORT_ONTOLOGY` task imported an
    #     ontology.
    #
    #   * `DIRECT_MODIFICATION` - A person, an agent, or an application
    #     called `CreateChangeSet` directly.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSetsRequest AWS API Documentation
    #
    class ListChangeSetsRequest < Struct.new(
      :agent_context_id,
      :status,
      :access_control,
      :generated_by,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The change set summaries. Always present, and empty when there are
    #   none. Stop paging when `nextToken` is absent, not when a page is
    #   short.
    #   @return [Array<Types::ChangeSetSummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more results
    #   exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListChangeSetsResponse AWS API Documentation
    #
    class ListChangeSetsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   Maximum number of results per page (upper bound, not a target).
    #   Defaults to 50 when absent. The service might return fewer items.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListConnectionsRequest AWS API Documentation
    #
    class ListConnectionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The connections in your account, as summaries. Always present, and
    #   empty when the account has no connections.
    #   @return [Array<Types::ConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more results
    #   exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListConnectionsResponse AWS API Documentation
    #
    class ListConnectionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context whose associated policies you want to list, by its
    #   ID or ARN. If you omit it, every policy in your account is listed.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Return only policies with this status. If you omit it, policies in
    #   both statuses are returned.
    #
    #   Valid values:
    #
    #   * `DRAFT` - Policies that have never been published.
    #
    #   * `ACTIVE` - Policies with a published version.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer. Defaults to 50. A value outside 1–100
    #   fails with `ValidationException`.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationPoliciesRequest AWS API Documentation
    #
    class ListCurationPoliciesRequest < Struct.new(
      :agent_context_id,
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The matching policies, as summaries: the agent context's associated
    #   policies, or every policy in your account when `agentContextId` is
    #   omitted, in no particular order. The account-wide list is eventually
    #   consistent, so a policy created moments ago might be missing. Always
    #   present, and empty when there are none.
    #   @return [Array<Types::CurationPolicySummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more results
    #   exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationPoliciesResponse AWS API Documentation
    #
    class ListCurationPoliciesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context whose proposals you want to list, by its ID or
    #   ARN.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status to scope the queue to, for example, PENDING\_REVIEW for
    #   the review queue. Required: a request lists one status, so list each
    #   status you want in its own request.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change
    #     set failed. This status is final. To apply the change, submit it
    #     again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   The `accessControl` value to list proposals for. If you omit it,
    #   every proposal in the status is listed, each with its
    #   `accessControl`. If you specify a value that isn't listed, the
    #   request fails with `ValidationException`.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of results per page (upper bound, not a target). The
    #   service might return fewer. Defaults to 50. A value outside 1–100
    #   fails with `ValidationException`.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination cursor from a prior response. Omit for the first
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationProposalsRequest AWS API Documentation
    #
    class ListCurationProposalsRequest < Struct.new(
      :agent_context_id,
      :status,
      :access_control,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The curation proposals, as summaries. Always present, and empty when
    #   there are none.
    #   @return [Array<Types::CurationProposalSummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when no more results
    #   exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListCurationProposalsResponse AWS API Documentation
    #
    class ListCurationProposalsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of ontology summaries to return in one page,
    #   1–100. Defaults to 50. A value outside this range fails with
    #   ValidationException. AWS Context doesn't clamp it.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token from a prior response's nextToken. Omit
    #   on the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologiesRequest AWS API Documentation
    #
    class ListOntologiesRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   One entry for each ontology that you own. Always present, and empty
    #   when you have none.
    #   @return [Array<Types::OntologySummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. Pass it as `nextToken` in
    #   your next request. Absent on the last page. Treat the token as
    #   opaque.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologiesResponse AWS API Documentation
    #
    class ListOntologiesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of inductions to return in one page, from 1 to
    #   100. Defaults to 50.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token from a prior response's nextToken. Omit
    #   on the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologyInductionsRequest AWS API Documentation
    #
    class ListOntologyInductionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The ontology inductions in your account. Always present, and empty
    #   when there are none.
    #   @return [Array<Types::OntologyInductionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. Absent on the last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListOntologyInductionsResponse AWS API Documentation
    #
    class ListOntologyInductionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource whose tags you want to list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The resource's tags, including any `aws:` system tags. Empty when
    #   the resource has no tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context, as an ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Specify a status to list only the tasks with that status.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Specify a type to list only the tasks of that type.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of tasks to return in one page, from 1–100. The
    #   service can return fewer. Defaults to 20. A value outside 1–100
    #   fails with `ValidationException`.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token from a previous ListTasks response. Omit it for
    #   the first page, and keep the `status` and `type` filters the same on
    #   every page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTasksRequest AWS API Documentation
    #
    class ListTasksRequest < Struct.new(
      :agent_context_id,
      :status,
      :type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The tasks. Always present, and empty when there are none.
    #   @return [Array<Types::TaskSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results. Absent on the last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ListTasksResponse AWS API Documentation
    #
    class ListTasksResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single conversation turn.
    #
    # @!attribute [rw] role
    #   The role of the participant that produced this turn. Valid values:
    #
    #   * `USER` - The user asked or said this turn.
    #
    #   * `ASSISTANT` - The assistant answered in this turn.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The turn's text content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/Message AWS API Documentation
    #
    class Message < Struct.new(
      :role,
      :content)
      SENSITIVE = [:content]
      include Aws::Structure
    end

    # A node that the traversal reached from the seed node, with its
    # properties, its depth, and the edges on the path to it from the seed
    # node.
    #
    # @!attribute [rw] node_id
    #   Unique identifier of the neighbor node.
    #   @return [String]
    #
    # @!attribute [rw] properties
    #   Arbitrary key-value properties stored on this neighbor node.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @!attribute [rw] depth
    #   The depth at which the traversal found this neighbor (1 = directly
    #   connected to seed, 2 = two edges away, and so on).
    #   @return [Integer]
    #
    # @!attribute [rw] path_edges
    #   The edges along the path from the seed node to this neighbor,
    #   preserving traversal order.
    #   @return [Array<Types::PathEdge>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/NeighborNode AWS API Documentation
    #
    class NeighborNode < Struct.new(
      :node_id,
      :properties,
      :depth,
      :path_edges)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # One input document, uploaded in the request. The documents are the
    # material that the ontology is induced from, not an ontology, so they
    # don't use OntologySourceFormat. Only the seed and the induced result
    # are Turtle.
    #
    # @!attribute [rw] name
    #   The name of the document. Each document in the request needs its own
    #   name, and the name only labels the document, whose type
    #   `contentType` sets.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The document's type. Its bytes must be a real document of this
    #   type. Otherwise the request fails with ValidationException.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of the document, of the type that `contentType`
    #   specifies. Each document can be up to 10,485,760 bytes (10 MiB), and
    #   all the documents in the request together up to 10 MiB.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionDocument AWS API Documentation
    #
    class OntologyInductionDocument < Struct.new(
      :name,
      :content_type,
      :content)
      SENSITIVE = [:name, :content]
      include Aws::Structure
    end

    # An uploaded document as recorded.
    #
    # @!attribute [rw] name
    #   The document's name, as uploaded.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The document's size in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] content_type
    #   The document's content type, as declared in the
    #   StartOntologyInduction request. Absent only for an induction started
    #   before StartOntologyInduction required a content type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionDocumentSummary AWS API Documentation
    #
    class OntologyInductionDocumentSummary < Struct.new(
      :name,
      :size_bytes,
      :content_type)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # Details of why an ontology induction is `FAILED`. Use `code` to decide
    # how to respond. `message` is a human-readable description that you
    # shouldn't parse. Both members are always present together.
    #
    # @!attribute [rw] code
    #   A code that identifies why the induction failed. Codes include the
    #   following:
    #
    #   * `INPUT_UNREADABLE` - AWS Context couldn't read an uploaded
    #     document.
    #
    #   * `TOO_MANY_DOCUMENTS` - The request has more documents than one
    #     induction accepts.
    #
    #   * `SEED_INVALID` - The seed ontology's source document was deleted,
    #     is larger than 400,000 bytes, or doesn't parse.
    #
    #   * `FRAGMENT_EMPTY` - The induction found nothing to induce in the
    #     documents, and there is no seed to start from.
    #
    #   * `FRAGMENT_FAILED` - Inducing from a document failed after retries.
    #
    #   * `DOCUMENT_FILTERED` - The model that drafts the ontology refused
    #     to process a document.
    #
    #   * `MERGE_FAILED` - Merging the results from the documents failed
    #     after retries.
    #
    #   * `INDUCED_TOO_LARGE` - The draft is larger than the maximum size of
    #     an ontology.
    #
    #   * `DRAFT_WRITE_FAILED` - AWS Context couldn't save the draft.
    #
    #   * `TIMED_OUT` - The induction didn't finish within its time limit.
    #
    #   * `RUN_STOPPED` - The run stopped before it finished.
    #
    #   If AWS Context rejects the induced draft, `code` is the code that
    #   CreateOntology reports for the same problem (see
    #   `OntologyIssueCode`), for example `RDF_PARSE_ERROR` or `NO_CLASSES`.
    #
    #   For `INPUT_UNREADABLE`, `TOO_MANY_DOCUMENTS`, `SEED_INVALID`,
    #   `FRAGMENT_EMPTY`, `DOCUMENT_FILTERED`, and `INDUCED_TOO_LARGE`, fix
    #   the input, and then start a new induction. For the other codes,
    #   start a new induction with the same input. New codes can be added,
    #   so handle a code that you don't recognize. Use `code`, not
    #   `message`, to decide how to respond.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of why the induction failed. Use
    #   `code`, not `message`, to decide how to respond.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionFailure AWS API Documentation
    #
    class OntologyInductionFailure < Struct.new(
      :code,
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # The input to induce an ontology from. Set exactly one member.
    # Currently, the only member is `documents`, the documents that you
    # upload in the request.
    #
    # @note OntologyInductionInputConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] documents
    #   Documents uploaded in the request.
    #   @return [Array<Types::OntologyInductionDocument>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionInputConfig AWS API Documentation
    #
    class OntologyInductionInputConfig < Struct.new(
      :documents,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Documents < OntologyInductionInputConfig; end
      class Unknown < OntologyInductionInputConfig; end
    end

    # What an induction was started from, as recorded, for starting the same
    # induction again. Never carries document content.
    #
    # @note OntologyInductionInputConfigSummary is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of OntologyInductionInputConfigSummary corresponding to the set member.
    #
    # @!attribute [rw] documents
    #   The documents uploaded in the request, in the order given.
    #   @return [Array<Types::OntologyInductionDocumentSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionInputConfigSummary AWS API Documentation
    #
    class OntologyInductionInputConfigSummary < Struct.new(
      :documents,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Documents < OntologyInductionInputConfigSummary; end
      class Unknown < OntologyInductionInputConfigSummary; end
    end

    # One induction in a ListOntologyInductions page. Never carries the
    # induced document.
    #
    # @!attribute [rw] id
    #   The ID of the induction, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ontology induction.
    #   @return [String]
    #
    # @!attribute [rw] ontology_name
    #   The name the induction's ontology gets, as StartOntologyInduction
    #   took it (`ontologyName`). Renaming the ontology in the AWS Context
    #   console does not change this value: GetOntology and ListOntologies
    #   return its current name.
    #   @return [String]
    #
    # @!attribute [rw] ontology_description
    #   The description the induction's ontology gets
    #   (`ontologyDescription`). Absent when there is none.
    #   @return [String]
    #
    # @!attribute [rw] ontology_id
    #   The ontology the induction created. Present exactly when the status
    #   is DRAFT: the ontology is created as DRAFT, in the same step that
    #   makes the induction DRAFT. Absent while INDUCING, and on a FAILED or
    #   CANCELLED induction, which never has an ontology.
    #   @return [String]
    #
    # @!attribute [rw] ontology_arn
    #   The ARN of `ontologyId`. Present when it is.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ontology induction: `INDUCING` while it runs, then
    #   `DRAFT` once it has created a draft ontology, or `FAILED`. An
    #   induction that CancelOntologyInduction stops is `CANCELLED`.
    #   `DRAFT`, `FAILED`, and `CANCELLED` are final.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the ontology induction was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the ontology induction was last updated. Set
    #   when the induction is created, and updated on every change, such as
    #   a change of status.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyInductionSummary AWS API Documentation
    #
    class OntologyInductionSummary < Struct.new(
      :id,
      :arn,
      :ontology_name,
      :ontology_description,
      :ontology_id,
      :ontology_arn,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single ontology mapping entry within a ConnectionMapping. Contains
    # the ontology identifier.
    #
    # @!attribute [rw] ontology_id
    #   The ontology that this mapping targets, by its ID or ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyMapping AWS API Documentation
    #
    class OntologyMapping < Struct.new(
      :ontology_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An ontology to import into the agent context, and optionally the
    # version of it to import.
    #
    # @!attribute [rw] ontology_id
    #   An ontology ID or ARN, in the account that owns the agent context.
    #   @return [String]
    #
    # @!attribute [rw] ontology_version
    #   The ontology version to import. If you omit it, the task imports the
    #   ontology's default version at the time the import runs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyReference AWS API Documentation
    #
    class OntologyReference < Struct.new(
      :ontology_id,
      :ontology_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # An ontology that an `IMPORT_ONTOLOGY` task was started with, and the
    # version that was requested.
    #
    # @!attribute [rw] ontology_arn
    #   The Amazon Resource Name (ARN) of the ontology to import.
    #   @return [String]
    #
    # @!attribute [rw] ontology_version
    #   The ontology version, as requested. Absent if the request omitted
    #   it, in which case the task imported the default version at the time
    #   the import ran.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyReferenceSummary AWS API Documentation
    #
    class OntologyReferenceSummary < Struct.new(
      :ontology_arn,
      :ontology_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity, status, DEFAULT-version summary and type counts for one
    # ontology, ordered by ontology ID. Doesn't include the template, which
    # can be up to 2,000,000 characters. Call GetOntology for one
    # ontology's detail.
    #
    # @!attribute [rw] id
    #   The ID of the ontology, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the ontology. Always present: every listed ontology is
    #   customer-owned, so its ARN includes the account.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The ontology's current display name. Present on every summary: only
    #   customer-owned ontologies are listed, and each has a name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description. Absent when the ontology has none.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The ontology's status. PUBLISHED for every ontology CreateOntology
    #   made.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   When the ontology last changed. Equal to its creation time until the
    #   first update.
    #   @return [Time]
    #
    # @!attribute [rw] ontology_induction_id
    #   The induction that made the ontology. Absent for an ontology
    #   CreateOntology made.
    #   @return [String]
    #
    # @!attribute [rw] default_version
    #   The current DEFAULT version. While an induced ontology is DRAFT, its
    #   version 1.0.0, which has an empty template and no source until you
    #   publish the ontology in the AWS Context console.
    #   @return [String]
    #
    # @!attribute [rw] published_at
    #   When that version was published as the DEFAULT. Absent while the
    #   ontology is DRAFT: a DRAFT ontology stays a draft until you publish
    #   it in the AWS Context console.
    #   @return [Time]
    #
    # @!attribute [rw] node_type_count
    #   Number of node types in the DEFAULT version's template. Absent for
    #   an ontology created before counts were stored.
    #   @return [Integer]
    #
    # @!attribute [rw] edge_type_count
    #   Number of edge types in the DEFAULT version's template. Absent for
    #   an ontology created before counts were stored.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologySummary AWS API Documentation
    #
    class OntologySummary < Struct.new(
      :id,
      :arn,
      :name,
      :description,
      :status,
      :updated_at,
      :ontology_induction_id,
      :default_version,
      :published_at,
      :node_type_count,
      :edge_type_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # One reason an uploaded ontology was rejected, or a non-fatal warning
    # about a construct that could not be fully represented in the derived
    # template, also in the draft of an induced ontology.
    #
    # @!attribute [rw] code
    #   A code that identifies the issue, such as `RDF_PARSE_ERROR` or
    #   `UNMAPPABLE_CLASS`. New codes can be added, so handle a code that
    #   you don't recognize.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the issue.
    #   @return [String]
    #
    # @!attribute [rw] line
    #   1-based line in the uploaded source, when the failure is
    #   attributable to a specific triple.
    #   @return [Integer]
    #
    # @!attribute [rw] subject
    #   What the issue is about, when attributable. From an ontology
    #   operation, such as GetOntology: the offending subject/predicate IRI.
    #   In the draft of an induced ontology, the IRI of a term.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/OntologyValidationIssue AWS API Documentation
    #
    class OntologyValidationIssue < Struct.new(
      :code,
      :message,
      :line,
      :subject)
      SENSITIVE = [:message, :subject]
      include Aws::Structure
    end

    # An edge on the path from the seed node to a neighbor node, with the
    # edge's properties.
    #
    # @!attribute [rw] edge_id
    #   Edge identity: the (from, to) node pair. Edges have no standalone
    #   ID. The edge type, `edgeType`, is carried in properties.
    #   @return [Types::EdgeIdentifier]
    #
    # @!attribute [rw] properties
    #   Arbitrary key-value properties stored on this edge.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PathEdge AWS API Documentation
    #
    class PathEdge < Struct.new(
      :edge_id,
      :properties)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # One segment of a resource hierarchy path: the hierarchy `level`, such
    # as `database` or `table`, and the `id` of the resource at that level.
    # Both are required.
    #
    # In a `GLUE_DATA_CATALOG` connection's scope, the level `glueService`
    # names a service instead of a resource. Its `id` is one of the
    # following:
    #
    # * `GLUE` - AWS Glue databases and tables.
    #
    # * `SAGEMAKER_AI` - Amazon SageMaker AI resources.
    #
    # * `REDSHIFT` - Amazon Redshift resources.
    #
    # * `RDS` - Amazon RDS resources.
    #
    # * `MSK` - Amazon Managed Streaming for Apache Kafka (Amazon MSK)
    #   resources.
    #
    # * `KINESIS` - Amazon Kinesis Data Streams resources.
    #
    # * `FIREHOSE` - Amazon Data Firehose resources.
    #
    # * `DYNAMODB` - Amazon DynamoDB resources.
    #
    # * `KEYSPACES` - Amazon Keyspaces (for Apache Cassandra) resources.
    #
    # * `ELASTICACHE` - Amazon ElastiCache resources.
    #
    # * `OPENSEARCH` - Amazon OpenSearch Service resources.
    #
    # * `NEPTUNE` - Amazon Neptune resources.
    #
    # * `TIMESTREAM` - Amazon Timestream resources.
    #
    # * `ATHENA` - Amazon Athena resources.
    #
    # * `GLUE_SCHEMA_REGISTRY` - AWS Glue Schema Registry resources.
    #
    # * `S3` - Amazon S3 resources.
    #
    # * `S3_VECTORS` - Amazon S3 Vectors resources.
    #
    # Every later segment of the selector must name a level of that service.
    # Any other value, a second `glueService` segment, or a `glueService`
    # segment in any other position returns `ValidationException`. A
    # resource path never contains `glueService`.
    #
    # @!attribute [rw] level
    #   The hierarchy level name for this segment (for example,
    #   "database", "table"). Non-blank, no whitespace.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the resource at this level. Non-blank. Can contain spaces,
    #   backticks, and `%` (it is a resource name), but no control
    #   characters. AWS Context matches it exactly.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PathSegment AWS API Documentation
    #
    class PathSegment < Struct.new(
      :level,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The `put` operation of a `ChangeSetOperation`, which writes a node or
    # an edge. A put of a node replaces the stored node: properties that you
    # don't include are removed. To change only some properties, use
    # `UpdateOperation`. On `CreateChangeSet`, the reserved `properties`
    # keys work as follows:
    #
    # * An edge names its endpoints in `entity.edgeId` and its type in
    #   `properties.edgeType`, which is required and isn't stored as a
    #   property. The type is up to 128 characters in one or more segments
    #   separated by `::`. Each segment starts with an uppercase letter and
    #   contains only uppercase letters, digits, and underscores, for
    #   example `HAS_COLUMN`. AWS Context refuses `nodeType` and `nodeName`
    #   on an edge.
    #
    # * An edge carries at most 49 customer properties, because `edgeType`
    #   counts toward the limit of 50 `properties` entries.
    #
    # * `edgeType` can't be `MAPPED_TO`, which is reserved for the ontology
    #   links that AWS Context writes. `CreateChangeSet` refuses it with
    #   `ValidationException`.
    #
    # * A node needs no `entity`, and AWS Context refuses `edgeType` on a
    #   node. AWS Context builds a node's ID from its `nodeType` and
    #   identity properties, using the ID rules of the node type's
    #   ontology, and ignores any `entity.nodeId` that you send. An edge
    #   names its endpoints by these built IDs.
    #
    # * An `authorization` member in the item is unknown and ignored, so no
    #   access control is applied from it.
    #
    # @!attribute [rw] entity
    #   Names the edge to write in `entity.edgeId`. Required for an edge.
    #   Omit it to write a node: a node's ID comes from its properties, so
    #   AWS Context ignores `entity.nodeId`. `ListChangeSetOperations`
    #   returns a node put's `entity.nodeId` as a placeholder of the form
    #   `~operations/<index>`, which isn't the node's ID in the agent
    #   context.
    #   @return [Types::Entity]
    #
    # @!attribute [rw] properties
    #   Up to 50 properties. `{}` when there are none. A node requires
    #   `nodeType`. An edge requires `edgeType`. `ListChangeSetOperations`
    #   returns the operation's properties as stored, plus `edgeType` on an
    #   edge and the recorded `nodeType` / `nodeName` on a node (a written
    #   `nodeType`, or a name under `nodeName`, `name`, `title` or
    #   `displayName`, wins), in key order after those. AWS Context doesn't
    #   list stored keys that aren't customer content (`aws:*`, `~*`, and
    #   an edge's identity keys), or a property cut by the 50-entry cap.
    #   `UpdateChangeSet` cannot remove such an item.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutOperation AWS API Documentation
    #
    class PutOperation < Struct.new(
      :entity,
      :properties)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   ARN of the agent context to attach the policy to.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The resource-based policy document.
    #   @return [String]
    #
    # @!attribute [rw] expected_revision_id
    #   The revision that you last read. The write succeeds only if it
    #   matches the stored revision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutResourcePolicyRequest AWS API Documentation
    #
    class PutResourcePolicyRequest < Struct.new(
      :resource_arn,
      :policy,
      :expected_revision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   ARN of the agent context.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   Revision of the stored policy after this call.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutResourcePolicyResponse AWS API Documentation
    #
    class PutResourcePolicyResponse < Struct.new(
      :resource_arn,
      :revision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_id
    #   The agent session this trace belongs to and the grouping key:
    #   multiple PutTrace calls with the same `sessionId` are one session.
    #   Optional. If you omit it, the service generates one and returns it
    #   in the response. It is not the `traceId`: an OTLP batch carries many
    #   trace\_ids under one session.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Makes the call idempotent. A retry with the same token and the same
    #   request returns the same `sessionId` and does not write the traces
    #   again. Reusing the token fails with `ValidationException` if the
    #   request is different, or if another caller reuses it when
    #   `accessControlConfig` names no entries. A token is honored for 8
    #   hours after its first use. When `accessControlConfig` names no
    #   entries and the caller's end user cannot be resolved at the time of
    #   the retry, the retry fails with `ValidationException` even if the
    #   first attempt stored traces. To complete them, resend with explicit
    #   entries under a new token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the documents in `traceDocuments`. Valid values:
    #
    #   * `OTEL` - OpenTelemetry traces in OTLP/JSON.
    #
    #   * `ANTHROPIC` - Claude Code session logs, one log line per document.
    #
    #   * `BEDROCK_CONVERSE` - Amazon Bedrock Converse messages, one message
    #     (`role` and `content`) per document, in conversation order.
    #
    #   * `KIRO` - Kiro IDE or Kiro CLI session logs.
    #   @return [String]
    #
    # @!attribute [rw] trace_documents
    #   The raw trace documents, in the trace schema that `format` selects.
    #   You can send 1–100 documents per call, and each document can be up
    #   to 5 MiB (5,242,880 bytes) before encoding. If you use an AWS SDK,
    #   pass each document's raw bytes. If you call PutTrace through the
    #   agent context's MCP server or another JSON client, send each
    #   document as a base64-encoded string.
    #   @return [Array<String>]
    #
    # @!attribute [rw] agent_context_arns
    #   The ARNs of the agent contexts that the traces are about: 1–10
    #   `agent-context/` ARNs that name at most 5 distinct agent contexts,
    #   in this Region and partition, all in your account. If you name more,
    #   the request fails with `ValidationException`. AWS Context authorizes
    #   `context:PutTrace` once for each agent context. If any authorization
    #   is denied, the whole call fails with `AccessDeniedException`, and
    #   nothing is stored. After authorization, if trace analysis is
    #   disabled for an agent context, the call fails with
    #   `ValidationException`, and nothing is stored.
    #   @return [Array<String>]
    #
    # @!attribute [rw] trace_metadata
    #   Client-supplied key-value pairs, stored with the traces as-is. The
    #   key `analysisMode` is reserved. A request that sets it fails with
    #   `AccessDeniedException`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] access_control_config
    #   The principals who can see the insights that AWS Context generates
    #   from the traces. If you provide entries, the caller is not included
    #   unless an entry names it.
    #
    #   If you provide no entries (`accessControlConfig` absent, or
    #   `accessControlList` absent or empty), only the end user that the
    #   caller's trusted identity propagation session names can see the
    #   insights. If the session names no end user, or there is no session,
    #   the call fails with `ValidationException` and stores nothing. In
    #   that case, name the principals, or send `ALLOW` for `*` so that
    #   every reader of the agent contexts can see the insights.
    #
    #   An entry other than `*` without `principalType`, a `principalId`
    #   that is not valid Unicode, or entries that total more than 65,536
    #   bytes of UTF-8 are rejected with `ValidationException`. AWS Context
    #   stores principal IDs as given and does not verify them against a
    #   directory. A session's access control is the union of its traces'
    #   entries. A call that would take that union over 100 entries, or over
    #   65,536 bytes of UTF-8, fails with `ValidationException` and stores
    #   nothing.
    #   @return [Types::AccessControlConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutTraceRequest AWS API Documentation
    #
    class PutTraceRequest < Struct.new(
      :session_id,
      :client_token,
      :format,
      :trace_documents,
      :agent_context_arns,
      :trace_metadata,
      :access_control_config)
      SENSITIVE = [:trace_documents, :trace_metadata]
      include Aws::Structure
    end

    # @!attribute [rw] session_id
    #   The session ID for the traces: the `sessionId` that you specified,
    #   or one that AWS Context generated if you omitted it. A successful
    #   response means that AWS Context stored every document. A failed call
    #   might leave some documents stored. To store the rest without
    #   duplicates, retry with the same `clientToken`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/PutTraceResponse AWS API Documentation
    #
    class PutTraceResponse < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reference by entity identity into retrievedContext (one of nodeId,
    # edgeId, or documentId).
    #
    # @!attribute [rw] node_id
    #   Identifier of the referenced node. Set when the reference is a node.
    #   @return [String]
    #
    # @!attribute [rw] edge_id
    #   Identifier of the referenced edge. Set when the reference is an
    #   edge.
    #   @return [Types::EdgeIdentifier]
    #
    # @!attribute [rw] document_id
    #   Identifier of the referenced document. Set when the reference is a
    #   document.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/Reference AWS API Documentation
    #
    class Reference < Struct.new(
      :node_id,
      :edge_id,
      :document_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] curation_proposal_id
    #   The ID of the proposal to reject.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context that the proposal belongs to, by its ID or ARN. If
    #   the proposal belongs to another agent context, the request fails
    #   with `ResourceNotFoundException`.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The revisionId the curator observed. A mismatch means a stale view.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry with the same token returns
    #   the rejected proposal, and the same token used with another proposal
    #   returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RejectCurationProposalRequest AWS API Documentation
    #
    class RejectCurationProposalRequest < Struct.new(
      :curation_proposal_id,
      :agent_context_id,
      :revision_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The proposal after this call, in its new status.
    #
    # @!attribute [rw] change_set_id
    #   The change set this proposal reviews. UpdateChangeSet edits that
    #   change set in place, so this ID never changes.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line English title that AWS Context composes for the proposal,
    #   at most 1,024 characters. For example, `Add 'orders' and 2 more
    #   entities, and 20 relationships`, `Add 'orders → customers' and 2
    #   more relationships`, or `Associate ontology 'my-ontology' version
    #   2`. The title names the lead node (the node that starts the most
    #   edges, otherwise the first node) by its name, or by its ID if it has
    #   no name. For an edge-only change, it names the lead relationship's
    #   two node IDs. For an ontology load, it names the ontology ID and
    #   version. The title is for display only. It is not translated and is
    #   not meant to be parsed.
    #
    #   For an `ACL_RESTRICTED` change set (see `accessControl`), the title
    #   contains only the verb and the counts, with no node, edge, type, or
    #   ontology. The title is absent when the change set is unreadable or
    #   has nothing to describe, such as a change set that records a
    #   connection's removal. A node name or ID, ontology ID, or ontology
    #   version longer than 128 characters is truncated to 128 characters,
    #   ending in `…`.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set (see `Activity`). This
    #   member can be absent, so handle a proposal that has no activity. For
    #   example, it's absent when the change set is unreadable, when AWS
    #   Context wrote the change set to load an ontology's schema, when the
    #   change set records a connection's removal, and when this API
    #   version doesn't recognize the activity.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token. Pass it back as `revisionId` when you
    #   accept or reject the proposal.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the curation proposal, such as `PENDING_REVIEW` while
    #   it waits for a decision, `APPROVED` or `REJECTED` once it is
    #   decided, or `ARCHIVED` when the connection that produced it was
    #   removed from the agent context. New values can be added, so handle a
    #   status that you don't recognize.
    #
    #   Valid values:
    #
    #   * `PENDING_REVIEW` - Waiting for a curator's decision. The only
    #     status Accept and Reject act on.
    #
    #   * `APPROVED` - A curator accepted it. Its change set is published or
    #     publishing.
    #
    #   * `REJECTED` - Closed without applying its change set: a curator
    #     rejected it, or the service did when a holding policy's review
    #     window passed with no decision (`statusReasonCode`
    #     REQUEST\_EXPIRED).
    #
    #   * `SUPERSEDED` - A newer proposal for the same document replaced it.
    #
    #   * `FAILED` - The proposal was accepted, but publishing its change
    #     set failed. This status is final. To apply the change, submit it
    #     again.
    #
    #   * `PUBLISHING` - Accepted and publishing asynchronously (an
    #     ontology-schema publish). The status then changes to APPROVED or
    #     FAILED.
    #
    #   * `ARCHIVED` - The connection that produced it was removed from the
    #     agent context. `statusReason.code` is CONNECTION\_REMOVED.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   Why the service decided the proposal, when it did: REQUEST\_EXPIRED
    #   when a holding policy's auto-reject window passed with no decision.
    #   Absent when a curator decided it.
    #
    #   Valid values:
    #
    #   * `REQUEST_EXPIRED` - The auto-reject window of a policy that held
    #     the proposal passed with no decision, so the service rejected it.
    #
    #   * `CONNECTION_REMOVED` - The connection was removed from the agent
    #     context. AWS Context removes the data that only that connection
    #     produced, and archives the connection's pending proposals.
    #   @return [String]
    #
    # @!attribute [rw] access_control
    #   Who can read the authorizing change set's content. See
    #   `AccessControl`. If the value is `ACL_RESTRICTED`,
    #   `ListChangeSetOperations` on `changeSetId` returns the operations
    #   only to an allowed end user. Any other caller gets
    #   `AccessDeniedException`, and `GetChangeSet` returns only metadata,
    #   and the proposal's title has no node names or edge endpoints. The
    #   service returns `accessControl` on every proposal.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The date and time when the review window closes, which is when a
    #   holding policy's `autoRejectAfterSeconds` elapses. If no curator
    #   has decided the proposal by then, AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. Present only while `status` is
    #   `PENDING_REVIEW` and a holding policy set a window. Absent on every
    #   other status.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation proposal was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the curation proposal was last updated, such
    #   as when its change set was edited or the proposal was decided. Equal
    #   to `createdAt` until the first update.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context closed the proposal. Set on an `ARCHIVED` proposal.
    #   Absent otherwise.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The proposal's opaque instance ID. Requests take it as
    #   `curationProposalId`.
    #   @return [String]
    #
    # @!attribute [rw] triggering_policies
    #   The policies that routed this change set to review (the
    #   `HOLD_FOR_REVIEW` entries in the change set's evaluation). Absent
    #   if none held it.
    #   @return [Array<Types::TriggeringPolicy>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RejectCurationProposalResponse AWS API Documentation
    #
    class RejectCurationProposalResponse < Struct.new(
      :change_set_id,
      :title,
      :generated_by,
      :revision_id,
      :status,
      :status_reason_code,
      :access_control,
      :agent_context_id,
      :expires_at,
      :created_at,
      :updated_at,
      :status_reason,
      :id,
      :triggering_policies)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource was not found. Check that the ID is correct and
    # that the resource exists in your account and Region.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource that was not found.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that wasn't found.
    #
    #   Valid values:
    #
    #   * `agent-context` - An agent context.
    #
    #   * `connection` - A connection.
    #
    #   * `curation-policy` - A curation policy.
    #
    #   * `evaluation` - Reserved for future use.
    #
    #   * `ontology` - An ontology.
    #
    #   * `ontology-induction` - An ontology induction.
    #
    #   * `resource-policy` - A resource-based policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :event_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single selector: an ordered path of `{level, id}` segments
    # identifying a node in the data source's resource hierarchy. On a
    # GLUE\_DATA\_CATALOG connection the path can also name at most one
    # `glueService` segment, which selects a service rather than a node (see
    # `DataSourceScope`).
    #
    # @!attribute [rw] path
    #   Ordered hierarchy path from the root to the selected resource. Must
    #   be non-empty.
    #   @return [Array<Types::PathSegment>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ResourceSelector AWS API Documentation
    #
    class ResourceSelector < Struct.new(
      :path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Bounds and configures the agent loop. The loop stops once
    # maxIterations is reached (or the service's wall-clock ceiling
    # elapses), or earlier once the agent judges the answer complete.
    #
    # @!attribute [rw] max_iterations
    #   The maximum number of agent turns, from 2 to 50. One turn is roughly
    #   one round of tool calls and their results. If you omit it, AWS
    #   Context uses 30. The minimum is 2, because the agent needs at least
    #   one planning turn and one acting turn.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RetrievalConfiguration AWS API Documentation
    #
    class RetrievalConfiguration < Struct.new(
      :max_iterations)
      SENSITIVE = []
      include Aws::Structure
    end

    # One entity in the context that AgenticRetrieveStream returns: a graph
    # node, a graph edge, or a document.
    #
    # @!attribute [rw] node_id
    #   Identifier of the node. Set when this result is a node (one of
    #   nodeId, edgeId, or documentId).
    #   @return [String]
    #
    # @!attribute [rw] edge_id
    #   Identifier of the edge. Set when this result is an edge (one of
    #   nodeId, edgeId, or documentId).
    #   @return [Types::EdgeIdentifier]
    #
    # @!attribute [rw] document_id
    #   Identifier of the document. Set when this result is a document (one
    #   of nodeId, edgeId, or documentId).
    #   @return [String]
    #
    # @!attribute [rw] entity_type
    #   Specifies whether this result is a node, an edge, or a document.
    #   Valid values:
    #
    #   * `NODE` - The result is a node.
    #
    #   * `EDGE` - The result is an edge.
    #
    #   * `DOCUMENT` - The result is a document.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   Human-readable description or summary of the entity.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The retrieved content of the entity.
    #   @return [Types::RetrievedContextContent]
    #
    # @!attribute [rw] properties
    #   Arbitrary key-value properties stored on the entity.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RetrievedContext AWS API Documentation
    #
    class RetrievedContext < Struct.new(
      :node_id,
      :edge_id,
      :document_id,
      :entity_type,
      :summary,
      :content,
      :properties)
      SENSITIVE = [:summary, :properties]
      include Aws::Structure
    end

    # The content retrieved for an entity.
    #
    # @!attribute [rw] byte_content
    #   The binary content of the retrieved entity.
    #   @return [String]
    #
    # @!attribute [rw] text
    #   The text content of the retrieved entity.
    #   @return [String]
    #
    # @!attribute [rw] mime_type
    #   The Multipurpose Internet Mail Extensions (MIME) type of the
    #   retrieved content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/RetrievedContextContent AWS API Documentation
    #
    class RetrievedContextContent < Struct.new(
      :byte_content,
      :text,
      :mime_type)
      SENSITIVE = [:byte_content, :text]
      include Aws::Structure
    end

    # The request for SearchAgentContext.
    #
    # @!attribute [rw] max_results
    #   Maximum number of results to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token from a prior response. Omit on the first
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context to search, by ID or full Amazon Resource Name
    #   (ARN).
    #   @return [String]
    #
    # @!attribute [rw] query
    #   The natural-language query or keywords to search for in the agent
    #   context. AWS Context interprets it based on `searchType`: as literal
    #   text for `KEYWORD`, as a semantic concept for `SEMANTIC`, or as both
    #   for `AUTO`.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Optional filter on node attributes: a single comparison, or `andAll`
    #   of comparisons that must all match.
    #   @return [Types::SearchFilter]
    #
    # @!attribute [rw] search_type
    #   The search strategy to use. Valid values:
    #
    #   * `KEYWORD` - Full-text keyword matching (BM25).
    #
    #   * `SEMANTIC` - Vector similarity of embeddings.
    #
    #   * `AUTO` - Keyword matches first, then semantic matches for the
    #     remaining results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SearchAgentContextRequest AWS API Documentation
    #
    class SearchAgentContextRequest < Struct.new(
      :max_results,
      :next_token,
      :agent_context_id,
      :query,
      :filter,
      :search_type)
      SENSITIVE = [:query, :filter]
      include Aws::Structure
    end

    # The response of SearchAgentContext.
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when there are no more
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] items
    #   The matching entities, ranked by relevance.
    #   @return [Array<Types::SearchAgentContextResultEntity>]
    #
    # @!attribute [rw] authorization_required
    #   Present when the end user must authorize access to a third-party
    #   resource before the search can run. In that case, `items` is empty.
    #   Show `authorizationUrl` to the end user, and retry after the user
    #   consents. Through the agent context's MCP server, you receive this
    #   as an MCP elicitation request that contains the URL.
    #   @return [Types::AuthorizationRequired]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SearchAgentContextResponse AWS API Documentation
    #
    class SearchAgentContextResponse < Struct.new(
      :next_token,
      :items,
      :authorization_required)
      SENSITIVE = []
      include Aws::Structure
    end

    # One SearchAgentContext result.
    #
    # @!attribute [rw] node_id
    #   Identifier of the matched node. Set when this result is a node (at
    #   most one of nodeId or edgeId).
    #   @return [String]
    #
    # @!attribute [rw] edge_id
    #   Identifier of the matched edge, set when this result is an edge (at
    #   most one of nodeId or edgeId). Edge search isn't supported, so AWS
    #   Context doesn't set this member. An edge document indexed by a
    #   custom ontology is returned with neither nodeId nor edgeId set.
    #   @return [Types::EdgeIdentifier]
    #
    # @!attribute [rw] entity_type
    #   Specifies whether this result is a node or an edge. Valid values:
    #
    #   * `NODE` - The result is a node. This is the only value that AWS
    #     Context returns.
    #
    #   * `EDGE` - The result is an edge.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   Human-readable description or summary of the entity.
    #   @return [String]
    #
    # @!attribute [rw] score
    #   Relevance score indicating how well this entity matches the query.
    #   @return [Float]
    #
    # @!attribute [rw] properties
    #   Arbitrary key-value properties stored on the entity.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SearchAgentContextResultEntity AWS API Documentation
    #
    class SearchAgentContextResultEntity < Struct.new(
      :node_id,
      :edge_id,
      :entity_type,
      :summary,
      :score,
      :properties)
      SENSITIVE = [:summary, :properties]
      include Aws::Structure
    end

    # Filter on entity attributes: a single comparison, or `andAll` of
    # comparisons that must all match.
    #
    # @note SearchFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] equal_to
    #   Matches entities whose attribute equals the value. The value must be
    #   a `stringValue`, `numberValue`, or `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] not_equal_to
    #   Matches entities whose attribute does not equal the value. The value
    #   must be a `stringValue`, `numberValue`, or `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] greater_than
    #   Matches entities whose attribute is greater than the value. The
    #   value must be a `stringValue`, `numberValue`, or `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] greater_than_or_equal_to
    #   Matches entities whose attribute is greater than or equal to the
    #   value. The value must be a `stringValue`, `numberValue`, or
    #   `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] less_than
    #   Matches entities whose attribute is less than the value. The value
    #   must be a `stringValue`, `numberValue`, or `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] less_than_or_equal_to
    #   Matches entities whose attribute is less than or equal to the value.
    #   The value must be a `stringValue`, `numberValue`, or `booleanValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] in
    #   Matches entities whose attribute equals any of the values. The value
    #   must be a `stringListValue`.
    #   @return [Types::FilterAttribute]
    #
    # @!attribute [rw] and_all
    #   Matches entities that match every condition in the list. Specify 2
    #   to 5 conditions. A condition in the list can't itself be an
    #   `andAll`.
    #   @return [Array<Types::SearchFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SearchFilter AWS API Documentation
    #
    class SearchFilter < Struct.new(
      :equal_to,
      :not_equal_to,
      :greater_than,
      :greater_than_or_equal_to,
      :less_than,
      :less_than_or_equal_to,
      :in,
      :and_all,
      :unknown)
      SENSITIVE = [:and_all]
      include Aws::Structure
      include Aws::Structure::Union

      class EqualTo < SearchFilter; end
      class NotEqualTo < SearchFilter; end
      class GreaterThan < SearchFilter; end
      class GreaterThanOrEqualTo < SearchFilter; end
      class LessThan < SearchFilter; end
      class LessThanOrEqualTo < SearchFilter; end
      class In < SearchFilter; end
      class AndAll < SearchFilter; end
      class Unknown < SearchFilter; end
    end

    # The request would exceed a service quota. Check the quota that
    # `quotaCode` names, reduce your usage, and then retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The code of the quota that the request would exceed.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The code of the service that owns the quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource that the quota applies to.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that the quota applies to.
    #
    #   Valid values:
    #
    #   * `agent-context` - An agent context.
    #
    #   * `connection` - A connection.
    #
    #   * `curation-policy` - A curation policy.
    #
    #   * `evaluation` - Reserved for future use.
    #
    #   * `ontology` - An ontology.
    #
    #   * `ontology-induction` - An ontology induction.
    #
    #   * `resource-policy` - A resource-based policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :quota_code,
      :service_code,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A result column.
    #
    # @!attribute [rw] name
    #   The column name or alias as the engine reports it. Not unique:
    #   `SELECT a.id, b.id` returns two `id` columns.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The column's portable SQL type. It fixes which `SqlValue` member
    #   the column's values use.
    #   @return [String]
    #
    # @!attribute [rw] type_name
    #   The engine's own type, for example `Timestamp(MICROSECOND, UTC)` or
    #   `Decimal(12, 2, 128)`.
    #   @return [String]
    #
    # @!attribute [rw] nullable
    #   Specifies whether the column can hold NULL.
    #   @return [Boolean]
    #
    # @!attribute [rw] precision
    #   DECIMAL: total digits. TIME and TIMESTAMP: fractional-second digits.
    #   @return [Integer]
    #
    # @!attribute [rw] scale
    #   DECIMAL: digits after the decimal point.
    #   @return [Integer]
    #
    # @!attribute [rw] time_zone
    #   TIMESTAMP only: set when the engine stores an instant, for example
    #   `UTC`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlColumnMetadata AWS API Documentation
    #
    class SqlColumnMetadata < Struct.new(
      :name,
      :type,
      :type_name,
      :nullable,
      :precision,
      :scale,
      :time_zone)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # The query for ExecuteSql to run. Set exactly one member.
    #
    # @note SqlDataQuery is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] sql
    #   A SQL statement and the tables it reads.
    #   @return [Types::SqlQuery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlDataQuery AWS API Documentation
    #
    class SqlDataQuery < Struct.new(
      :sql,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Sql < SqlDataQuery; end
      class Unknown < SqlDataQuery; end
    end

    # A SQL statement for ExecuteSql to run, and the AWS Glue tables that
    # the statement reads.
    #
    # @!attribute [rw] statement
    #   One read-only SELECT or WITH statement, without a trailing `;`, in
    #   PostgreSQL-compatible SQL as the query engine parses it.
    #   Double-quote every identifier: unquoted identifiers are upper-cased
    #   and matching is case-sensitive. Reference each table by its quoted,
    #   fully qualified AWS Glue table ARN, for example `SELECT "order_id"
    #   FROM "arn:aws:glue:us-east-1:111122223333:table/db/orders" LIMIT
    #   10`. At most 50,000 rows are returned whatever the statement's own
    #   LIMIT.
    #   @return [String]
    #
    # @!attribute [rw] tables
    #   Every table the statement reads. The service does not parse the SQL
    #   to find tables, and the engine resolves only the tables listed here.
    #   @return [Array<Types::SqlTableReference>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlQuery AWS API Documentation
    #
    class SqlQuery < Struct.new(
      :statement,
      :tables)
      SENSITIVE = [:statement]
      include Aws::Structure
    end

    # One result row.
    #
    # @!attribute [rw] values
    #   The row's values, one per column, in column order.
    #   @return [Array<Types::SqlValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlRow AWS API Documentation
    #
    class SqlRow < Struct.new(
      :values)
      SENSITIVE = [:values]
      include Aws::Structure
    end

    # One table the statement reads. Exactly one member is set. Every table
    # must belong to the requested connection in this agent context.
    #
    # @note SqlTableReference is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] glue_table_arn
    #   An AWS Glue table, by its fully qualified AWS Glue table ARN, in
    #   your account and the current Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlTableReference AWS API Documentation
    #
    class SqlTableReference < Struct.new(
      :glue_table_arn,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GlueTableArn < SqlTableReference; end
      class Unknown < SqlTableReference; end
    end

    # One value. Exactly one member is set, and the column's `type`
    # determines which member.
    #
    # @note SqlValue is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SqlValue corresponding to the set member.
    #
    # @!attribute [rw] null_value
    #   Specifies whether the value is a SQL NULL. Always `true` when
    #   present.
    #   @return [Boolean]
    #
    # @!attribute [rw] boolean_value
    #   A BOOLEAN column value.
    #   @return [Boolean]
    #
    # @!attribute [rw] long_value
    #   A TINYINT, SMALLINT, INTEGER, or BIGINT column value.
    #   @return [Integer]
    #
    # @!attribute [rw] double_value
    #   REAL and DOUBLE, except NaN and infinities, which are `stringValue`
    #   (`NaN`, `Infinity`, `-Infinity`).
    #   @return [Float]
    #
    # @!attribute [rw] string_value
    #   VARCHAR, and the types whose exact form is text: DECIMAL and
    #   unsigned 64-bit integers in plain notation, DATE (`yyyy-MM-dd`),
    #   TIME and TIMESTAMP (ISO-8601 at the column's precision; `Z` when
    #   `timeZone` is set), and INTERVAL (ISO-8601 duration). An UNKNOWN
    #   column's values are NULL. A non-null value of a type the service
    #   cannot return fails the request with ValidationException (cast the
    #   column to VARCHAR).
    #   @return [String]
    #
    # @!attribute [rw] blob_value
    #   A VARBINARY column value, as binary data.
    #   @return [String]
    #
    # @!attribute [rw] json_value
    #   An ARRAY, STRUCT, or MAP column value, as JSON text: an array, an
    #   object, and an array of `{"key": ..., "value": ...}` entries. Nested
    #   values follow the same rules, with NULL as `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SqlValue AWS API Documentation
    #
    class SqlValue < Struct.new(
      :null_value,
      :boolean_value,
      :long_value,
      :double_value,
      :string_value,
      :blob_value,
      :json_value,
      :unknown)
      SENSITIVE = [:string_value, :json_value]
      include Aws::Structure
      include Aws::Structure::Union

      class NullValue < SqlValue; end
      class BooleanValue < SqlValue; end
      class LongValue < SqlValue; end
      class DoubleValue < SqlValue; end
      class StringValue < SqlValue; end
      class BlobValue < SqlValue; end
      class JsonValue < SqlValue; end
      class Unknown < SqlValue; end
    end

    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. A retry of the same request with the same token
    #   returns the induction that the first request created, and the same
    #   token used with a different request returns a `ValidationException`.
    #   If that induction, or the ontology it created, was deleted since, a
    #   retry with the token fails with `ConflictException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] ontology_name
    #   The new ontology's display name.
    #   @return [String]
    #
    # @!attribute [rw] ontology_description
    #   Optional. The new ontology's description. An empty string is the
    #   same as none.
    #   @return [String]
    #
    # @!attribute [rw] input_config
    #   The input to induce the ontology from. Set exactly one member.
    #   @return [Types::OntologyInductionInputConfig]
    #
    # @!attribute [rw] seed_ontology_id
    #   Optional. An existing ontology to start from, by ID or ARN. If you
    #   omit it, AWS Context induces the ontology from the documents alone.
    #   The seed must be an ontology that you own, it must be `PUBLISHED`,
    #   and its current version must be derived from a Turtle source
    #   document. You also need `context:GetOntology` permission on the
    #   seed. If the seed doesn't exist, the request fails with
    #   `ResourceNotFoundException`. If it can't be used, the request fails
    #   with `ValidationException`. If the seed's source document is
    #   deleted while the induction runs, is larger than 400,000 bytes, or
    #   doesn't parse, the induction fails with `SEED_INVALID`.
    #   @return [String]
    #
    # @!attribute [rw] prompt
    #   Optional. Instructions for the induction.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to add to the induction when you create it: up to 200 in the
    #   request, of which at most 50 can be user tags. Keys can't start
    #   with `aws:`. To add tags, you also need `context:TagResource`
    #   permission on the new induction. If you specify more than 50 user
    #   tags, the request fails with `ServiceQuotaExceededException`, as on
    #   TagResource. If an AWS Organizations tag policy refuses a tag, the
    #   request fails with `ValidationException`. These tags go on the
    #   induction only. `ontologyTags` go on the ontology.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] ontology_tags
    #   Tags to add to the ontology the induction creates at DRAFT, with the
    #   same limits and rules as `tags`. They are checked here, and
    #   supplying them also requires `context:TagResource` on the new
    #   ontology. These tags go on the ontology only. `tags` go on the
    #   induction.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartOntologyInductionRequest AWS API Documentation
    #
    class StartOntologyInductionRequest < Struct.new(
      :client_token,
      :ontology_name,
      :ontology_description,
      :input_config,
      :seed_ontology_id,
      :prompt,
      :tags,
      :ontology_tags)
      SENSITIVE = [:prompt]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the induction, assigned by AWS Context.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the ontology induction.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Always INDUCING on a fresh start. The stored status on an idempotent
    #   replay. The ontology is created at DRAFT: GetOntologyInduction
    #   returns its ID from then on. It stays a draft until you publish it
    #   in the AWS Context console.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartOntologyInductionResponse AWS API Documentation
    #
    class StartOntologyInductionResponse < Struct.new(
      :id,
      :arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] agent_context_id
    #   The agent context, as an ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the request completes no more than one time. The token is scoped to
    #   your account and the agent context. If you reuse a token on the same
    #   agent context with different parameters, the request fails with
    #   `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the task. Up to 1,024 characters, with no control
    #   characters.
    #   @return [String]
    #
    # @!attribute [rw] input_configuration
    #   What the task imports. Set exactly one member. The member that you
    #   set determines the task's `type`.
    #   @return [Types::TaskInputConfiguration]
    #
    # @!attribute [rw] access_control_config
    #   Who can see the content that the task adds to the agent context. AWS
    #   Context supports only one entry: `ALLOW` with `principalId` `*`, so
    #   that every reader of the agent context can see it. If you omit it or
    #   send no entries, AWS Context uses that entry. If you name any other
    #   principal, include a `DENY` entry, or send more than one entry, the
    #   request fails with `ValidationException`, and no task is started.
    #   @return [Types::AccessControlConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartTaskRequest AWS API Documentation
    #
    class StartTaskRequest < Struct.new(
      :agent_context_id,
      :client_token,
      :description,
      :input_configuration,
      :access_control_config)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the task.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the task. It is set by the `inputConfiguration` member
    #   that the task was started with: `IMPORT_DATA_DICTIONARY`,
    #   `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    #   and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    #   is `CANCELLING` until it stops.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the task, as given to StartTask.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the task was last updated, such as when its
    #   status changed. Equal to `createdAt` until the task first changes.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason_code
    #   The code for why the task failed. Present only when `status` is
    #   `FAILED`.
    #
    #   Valid values:
    #
    #   * `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #     available, while the task ran.
    #
    #   * `ONTOLOGY_INVALID` - An ontology is missing, has no loadable
    #     source, or its source is unsafe or too large.
    #
    #   * `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #     because of a temporary problem. Start a new task.
    #
    #   * `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #     imported into the agent context.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The reason the task failed. Present only when status is FAILED.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Counts of the documents that the task analyzed and the change sets
    #   that it created. The counts are final once the task is `COMPLETED`,
    #   `FAILED`, or `CANCELLED`.
    #   @return [Types::TaskStatistics]
    #
    # @!attribute [rw] input_configuration
    #   A summary of the input that the task was started with. Each document
    #   is returned as its name, size, and content type, not its content,
    #   and each ontology is returned as its ARN and, if set, its version.
    #   @return [Types::TaskInputConfigurationSummary]
    #
    # @!attribute [rw] outputs
    #   What the task created, in creation order. Set when it finishes.
    #   @return [Array<Types::TaskOutput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StartTaskResponse AWS API Documentation
    #
    class StartTaskResponse < Struct.new(
      :id,
      :arn,
      :agent_context_id,
      :type,
      :status,
      :description,
      :created_at,
      :updated_at,
      :status_reason_code,
      :status_message,
      :statistics,
      :input_configuration,
      :outputs)
      SENSITIVE = [:description, :status_message]
      include Aws::Structure
    end

    # Why AWS Context created or closed a change set or curation proposal.
    # For example, when a connection is removed from an agent context, the
    # change sets that record and remove its data and the proposals AWS
    # Context archives carry `CONNECTION_REMOVED`, and `message` names the
    # connection.
    #
    # @!attribute [rw] code
    #   Why the change happened. AWS Context currently sets
    #   `CONNECTION_REMOVED`. Handle a value you don't recognize.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description. Don't parse it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StatusReason AWS API Documentation
    #
    class StatusReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for how the answer is retrieved.
    #
    # @!attribute [rw] max_iterations
    #   The maximum number of agent turns, from 2 to 50. One turn is roughly
    #   one round of tool calls and their results. If you omit it, AWS
    #   Context uses 30. The minimum is 2, because the agent needs at least
    #   one planning turn and one acting turn.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/StreamRetrievalConfiguration AWS API Documentation
    #
    class StreamRetrievalConfiguration < Struct.new(
      :max_iterations)
      SENSITIVE = []
      include Aws::Structure
    end

    # How often AWS Context re-syncs metadata from a third-party source.
    # Applies to DATABRICKS and SNOWFLAKE. For GLUE\_DATA\_CATALOG and
    # BEDROCK\_KNOWLEDGE\_BASE, which are event-driven, it fails with
    # ValidationException. Specify exactly one member: a fixed cadence or an
    # exact cron expression.
    #
    # @note SyncSchedule is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SyncSchedule is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SyncSchedule corresponding to the set member.
    #
    # @!attribute [rw] frequency
    #   How often catalog synchronization runs. AWS Glue determines the
    #   schedule's start time. Valid values:
    #
    #   * `HOURLY` - Every 60 minutes.
    #
    #   * `DAILY` - Every 1,440 minutes.
    #
    #   * `WEEKLY` - Not supported. You can save this value on a connection
    #     created with `publish` set to `false`, but publishing the
    #     connection with this value returns `ValidationException`.
    #
    #   * `MONTHLY` - Not supported. You can save this value on a connection
    #     created with `publish` set to `false`, but publishing the
    #     connection with this value returns `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] cron_expression
    #   Not supported. Catalog synchronization doesn't support cron
    #   schedules, so publishing a connection with this member returns
    #   `ValidationException`. Use `frequency` instead.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/SyncSchedule AWS API Documentation
    #
    class SyncSchedule < Struct.new(
      :frequency,
      :cron_expression,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Frequency < SyncSchedule; end
      class CronExpression < SyncSchedule; end
      class Unknown < SyncSchedule; end
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add, 1–200 per request. Keys must not start with `aws:`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The name, size, and content type of a document that a task was started
    # with. The document's content isn't returned.
    #
    # @!attribute [rw] name
    #   The name of the document, as given in the StartTask request.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The size of the document's content, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] content_type
    #   The content type of the document, as declared in the StartTask
    #   request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskDocument AWS API Documentation
    #
    class TaskDocument < Struct.new(
      :name,
      :size_bytes,
      :content_type)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # What a task does and what it reads: exactly one member, which sets the
    # task's type.
    #
    # @note TaskInputConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] import_data_dictionary
    #   Imports a data dictionary into the agent context from documents of
    #   type `CSV`, `JSON`, `YAML`, or `MARKDOWN`. The task's type is
    #   `IMPORT_DATA_DICTIONARY`.
    #   @return [Types::ImportDataDictionaryTaskConfiguration]
    #
    # @!attribute [rw] import_verified_queries
    #   Imports verified queries into the agent context from documents of
    #   type `SQL`, `CSV`, `JSON`, or `TXT`. The task's type is
    #   `IMPORT_VERIFIED_QUERIES`.
    #   @return [Types::ImportVerifiedQueriesTaskConfiguration]
    #
    # @!attribute [rw] import_ontology
    #   Imports one or more ontologies into the agent context. The task's
    #   type is `IMPORT_ONTOLOGY`.
    #   @return [Types::ImportOntologyTaskConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskInputConfiguration AWS API Documentation
    #
    class TaskInputConfiguration < Struct.new(
      :import_data_dictionary,
      :import_verified_queries,
      :import_ontology,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ImportDataDictionary < TaskInputConfiguration; end
      class ImportVerifiedQueries < TaskInputConfiguration; end
      class ImportOntology < TaskInputConfiguration; end
      class Unknown < TaskInputConfiguration; end
    end

    # The task's input as StartTask received it, except that document
    # content is never returned.
    #
    # @note TaskInputConfigurationSummary is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TaskInputConfigurationSummary corresponding to the set member.
    #
    # @!attribute [rw] import_data_dictionary
    #   The data dictionary documents that an `IMPORT_DATA_DICTIONARY` task
    #   was started with.
    #   @return [Types::ImportDataDictionaryTaskSummary]
    #
    # @!attribute [rw] import_verified_queries
    #   The verified query documents that an `IMPORT_VERIFIED_QUERIES` task
    #   was started with.
    #   @return [Types::ImportVerifiedQueriesTaskSummary]
    #
    # @!attribute [rw] import_ontology
    #   The ontologies that an `IMPORT_ONTOLOGY` task was started with.
    #   @return [Types::ImportOntologyTaskSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskInputConfigurationSummary AWS API Documentation
    #
    class TaskInputConfigurationSummary < Struct.new(
      :import_data_dictionary,
      :import_verified_queries,
      :import_ontology,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ImportDataDictionary < TaskInputConfigurationSummary; end
      class ImportVerifiedQueries < TaskInputConfigurationSummary; end
      class ImportOntology < TaskInputConfigurationSummary; end
      class Unknown < TaskInputConfigurationSummary; end
    end

    # One thing a task created: exactly one member.
    #
    # @note TaskOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TaskOutput corresponding to the set member.
    #
    # @!attribute [rw] change_set
    #   A change set that the task created. Pass its `changeSetId` to
    #   GetChangeSet to read it.
    #   @return [Types::ChangeSetReference]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskOutput AWS API Documentation
    #
    class TaskOutput < Struct.new(
      :change_set,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ChangeSet < TaskOutput; end
      class Unknown < TaskOutput; end
    end

    # Counts for the task. The counts are final once the task reaches a
    # terminal status.
    #
    # @!attribute [rw] number_of_documents_analyzed
    #   The number of input documents that the task has analyzed.
    #   @return [Integer]
    #
    # @!attribute [rw] number_of_change_sets_created
    #   The number of change sets that the task has created.
    #   @return [Integer]
    #
    # @!attribute [rw] number_of_change_sets_auto_approved
    #   The number of change sets that the agent context's curation
    #   policies published without review.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskStatistics AWS API Documentation
    #
    class TaskStatistics < Struct.new(
      :number_of_documents_analyzed,
      :number_of_change_sets_created,
      :number_of_change_sets_auto_approved)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a task, as returned by ListTasks: its ID,
    # ARN, agent context, type, status, description, timestamps, status
    # reason code and message, and statistics. It omits the task's input
    # configuration and outputs, which GetTask returns.
    #
    # @!attribute [rw] id
    #   The ID of the task. Pass it as `taskId` to GetTask or CancelTask.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the task.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the task. It is set by the `inputConfiguration` member
    #   that the task was started with: `IMPORT_DATA_DICTIONARY`,
    #   `IMPORT_VERIFIED_QUERIES`, or `IMPORT_ONTOLOGY`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the task. A task moves from `PENDING` to `IN_PROGRESS`
    #   and ends `COMPLETED`, `FAILED`, or `CANCELLED`. After CancelTask, it
    #   is `CANCELLING` until it stops.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the task, as given to StartTask.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the task was last updated, such as when its
    #   status changed. Equal to `createdAt` until the task first changes.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason_code
    #   The code for why the task failed. Present only when `status` is
    #   `FAILED`.
    #
    #   Valid values:
    #
    #   * `GRAPH_NOT_ACTIVE` - The agent context was deleted, or was not yet
    #     available, while the task ran.
    #
    #   * `ONTOLOGY_INVALID` - An ontology is missing, has no loadable
    #     source, or its source is unsafe or too large.
    #
    #   * `ONTOLOGY_IMPORT_UNAVAILABLE` - An ontology couldn't be imported
    #     because of a temporary problem. Start a new task.
    #
    #   * `ONTOLOGY_ALREADY_IMPORTED` - This ontology version is already
    #     imported into the agent context.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The reason the task failed. Present only when status is FAILED.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Counts of the documents that the task analyzed and the change sets
    #   that it created. The counts are final once the task is `COMPLETED`,
    #   `FAILED`, or `CANCELLED`.
    #   @return [Types::TaskStatistics]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TaskSummary AWS API Documentation
    #
    class TaskSummary < Struct.new(
      :id,
      :arn,
      :agent_context_id,
      :type,
      :status,
      :description,
      :created_at,
      :updated_at,
      :status_reason_code,
      :status_message,
      :statistics)
      SENSITIVE = [:description, :status_message]
      include Aws::Structure
    end

    # The request was denied because it exceeded a request rate quota. Wait,
    # then retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The code of the service whose quota throttled the request.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The code of the quota that throttled the request.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before you retry the request, if AWS
    #   Context provides one.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :service_code,
      :quota_code,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # An agent context's agentic trace analysis settings.
    #
    # @!attribute [rw] status
    #   Specifies whether you allow AWS Context to use `traceAnalysisRole`
    #   to analyze this agent context's agent traces, and to capture its
    #   own agents' traces as `includeContextAgentTraces` specifies.
    #   Defaults to `ENABLED` when you set `traceAnalysisConfig` on
    #   CreateAgentContext. Setting it to `ENABLED` requires
    #   `traceAnalysisRole`. Setting it to `DISABLED` removes the role. An
    #   agent context that has never set it reads `ENABLED` when it has a
    #   `traceAnalysisRole`, and `DISABLED` otherwise.
    #   @return [String]
    #
    # @!attribute [rw] trace_analysis_role
    #   The IAM role that AWS Context assumes to access the agent context's
    #   connected source data when it analyzes agent traces. The role must
    #   be in the same account as the agent context. Its trust policy must
    #   allow the AWS Context service principal, with `aws:SourceArn` set to
    #   the agent context's ARN and `aws:SourceAccount` set to its account.
    #   You must have `iam:PassRole` permission on the role to pass it to
    #   AWS Context. Otherwise, the request fails with
    #   `AccessDeniedException`. Required to set `status` to `ENABLED`. You
    #   can't set it while `status` is `DISABLED`.
    #   @return [String]
    #
    # @!attribute [rw] include_context_agent_traces
    #   Specifies whether trace analysis includes traces from the agents
    #   built into AWS Context, such as the retrieval agent. Uses
    #   `traceAnalysisRole` and takes effect only while `status` is
    #   `ENABLED`. An agent context that has never set it reads `ENABLED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TraceAnalysisConfig AWS API Documentation
    #
    class TraceAnalysisConfig < Struct.new(
      :status,
      :trace_analysis_role,
      :include_context_agent_traces)
      SENSITIVE = []
      include Aws::Structure
    end

    # The traversal settings for TraverseAgentContext: which edge types to
    # follow, in which direction, and how deep.
    #
    # @!attribute [rw] edge_types
    #   Edge types to follow. When omitted, all edge types are traversed.
    #   @return [Array<String>]
    #
    # @!attribute [rw] direction
    #   Direction of edge traversal.
    #
    #   Valid values:
    #
    #   * `OUTGOING` - Follow edges pointing away from the current node
    #     (source -&gt; target).
    #
    #   * `INCOMING` - Follow edges pointing toward the current node (target
    #     -&gt; source).
    #
    #   * `BOTH` - Follow edges in both directions.
    #   @return [String]
    #
    # @!attribute [rw] max_depth
    #   The maximum traversal depth from the seed node, from 1 to 3.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TraversalStrategy AWS API Documentation
    #
    class TraversalStrategy < Struct.new(
      :edge_types,
      :direction,
      :max_depth)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for TraverseAgentContext.
    #
    # @!attribute [rw] max_results
    #   Maximum total neighbors to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token from a prior response. Omit on the first
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context to traverse, by ID or full Amazon Resource Name
    #   (ARN).
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   The ID of the seed node to start traversal from.
    #   @return [String]
    #
    # @!attribute [rw] traversal_strategy
    #   Traversal directives: which edge types to follow, direction, and max
    #   depth.
    #   @return [Types::TraversalStrategy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TraverseAgentContextRequest AWS API Documentation
    #
    class TraverseAgentContextRequest < Struct.new(
      :max_results,
      :next_token,
      :agent_context_id,
      :node_id,
      :traversal_strategy)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response of TraverseAgentContext.
    #
    # @!attribute [rw] next_token
    #   Pagination cursor for the next page. Absent when there are no more
    #   results.
    #   @return [String]
    #
    # @!attribute [rw] items
    #   The neighbors reached from the seed node.
    #   @return [Array<Types::NeighborNode>]
    #
    # @!attribute [rw] authorization_required
    #   Present when the end user must authorize access to a third-party
    #   resource before the traversal can run. In that case, `items` is
    #   empty. Show `authorizationUrl` to the end user, and retry after the
    #   user consents. Through the agent context's MCP server, you receive
    #   this as an MCP elicitation request that contains the URL.
    #   @return [Types::AuthorizationRequired]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TraverseAgentContextResponse AWS API Documentation
    #
    class TraverseAgentContextResponse < Struct.new(
      :next_token,
      :items,
      :authorization_required)
      SENSITIVE = []
      include Aws::Structure
    end

    # A policy that routed the change set to review.
    #
    # @!attribute [rw] policy_id
    #   The ID of the curation policy that routed the change set to review.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TriggeringPolicy AWS API Documentation
    #
    class TriggeringPolicy < Struct.new(
      :policy_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An identity source to trust. Set exactly one member. An ARN of any
    # other resource type is a ValidationException.
    #
    # @note TrustedIdentitySource is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TrustedIdentitySource is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TrustedIdentitySource corresponding to the set member.
    #
    # @!attribute [rw] identity_store_arn
    #   An IAM Identity Center identity store ARN, for example
    #   `arn:aws:identitystore::111122223333:identitystore/d-1234567890`.
    #   IAM Identity Center DescribeInstance returns it as
    #   `IdentityStoreArn`.
    #   @return [String]
    #
    # @!attribute [rw] identity_provider_arn
    #   An IAM OIDC or SAML identity provider ARN, for example
    #   `arn:aws:iam::111122223333:oidc-provider/example.com`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/TrustedIdentitySource AWS API Documentation
    #
    class TrustedIdentitySource < Struct.new(
      :identity_store_arn,
      :identity_provider_arn,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class IdentityStoreArn < TrustedIdentitySource; end
      class IdentityProviderArn < TrustedIdentitySource; end
      class Unknown < TrustedIdentitySource; end
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource to untag.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove, 1–200 per request.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] agent_context_id
    #   The agent context to update, by its ID or ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name. If you omit it, the name is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description. Absent leaves the description unchanged. An
    #   empty string removes it.
    #   @return [String]
    #
    # @!attribute [rw] connection_mappings
    #   The connection mappings for this agent context, 0–20 entries. If you
    #   provide a list, it replaces the stored set: AWS Context removes
    #   entries that are not in the list, adds new entries, and overwrites
    #   retained entries with exactly the values that you provide, without
    #   merging fields. An empty list removes all connection links. If you
    #   omit this member, the existing links are unchanged.
    #
    #   Each newly referenced connection must exist, be owned by your
    #   account, and be `ACTIVE`. Order is significant. When several
    #   connections reach the same AWS Glue Data Catalog table, AWS Context
    #   tries the connection mapped first, with its own access, and then the
    #   next.
    #   @return [Array<Types::ConnectionMapping>]
    #
    # @!attribute [rw] trace_analysis_config
    #   Merged into the agent context's trace analysis settings: an absent
    #   member leaves its stored value unchanged. `status` ENABLED requires
    #   a role, supplied here or already on the agent context. A role
    #   supplied without `status` requires the agent context's `status` to
    #   read ENABLED.
    #   @return [Types::TraceAnalysisConfig]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   Merged into the agent context's workforce sign-in settings: an
    #   absent member leaves its stored value unchanged. `signInUrl`
    #   replaces the stored URL and reads ENABLED. `status` DISABLED removes
    #   the stored URL. `status` ENABLED requires a URL, supplied here or
    #   already on the agent context.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @!attribute [rw] entity_resolution_config
    #   Merged into the agent context's entity resolution settings: an
    #   absent member leaves its stored value unchanged.
    #   @return [Types::EntityResolutionConfig]
    #
    # @!attribute [rw] trusted_identity_sources
    #   Identity sources to trust in addition to your account. A present
    #   list replaces the stored list, `[]` clears it so only your account
    #   is trusted, and an absent field leaves it unchanged. Order is not
    #   significant: a list with the stored entries in another order changes
    #   nothing. A change takes effect within about a minute.
    #   @return [Array<Types::TrustedIdentitySource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateAgentContextRequest AWS API Documentation
    #
    class UpdateAgentContextRequest < Struct.new(
      :agent_context_id,
      :name,
      :description,
      :connection_mappings,
      :trace_analysis_config,
      :workforce_sign_in_config,
      :entity_resolution_config,
      :trusted_identity_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # An agent context, as returned by CreateAgentContext, GetAgentContext,
    # and UpdateAgentContext.
    #
    # @!attribute [rw] id
    #   The agent context's opaque ID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the agent context, in the form
    #   `arn:<partition>:context:<region>:<account-id>:agent-context/<id>`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the agent context. If you didn't specify a name when
    #   you created it, the name is `default`.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description, if one was set.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The agent context's lifecycle status.
    #
    #   Valid values:
    #
    #   * `CREATING` - The agent context is being created.
    #
    #   * `ACTIVE` - The agent context is ready to use.
    #
    #   * `UPDATING` - The agent context is being updated.
    #
    #   * `DELETING` - The agent context is being deleted.
    #
    #   * `FAILED` - The agent context failed.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the agent context was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] connection_mappings
    #   The agent context's connection mappings.
    #   @return [Array<Types::ConnectionMapping>]
    #
    # @!attribute [rw] encryption_config
    #   The agent context's encryption settings.
    #   @return [Types::EncryptionConfig]
    #
    # @!attribute [rw] trace_analysis_config
    #   The agent context's trace analysis settings.
    #   @return [Types::TraceAnalysisConfig]
    #
    # @!attribute [rw] workforce_sign_in_config
    #   How your employees sign in to this agent context's MCP server
    #   through your identity provider (workforce sign-in). `status` reads
    #   ENABLED while a sign-in URL is stored, DISABLED otherwise.
    #   @return [Types::WorkforceSignInConfig]
    #
    # @!attribute [rw] entity_resolution_config
    #   The agent context's entity resolution settings. Populated on every
    #   response path that returns the resource.
    #   @return [Types::EntityResolutionConfig]
    #
    # @!attribute [rw] mcp_server_url
    #   The Model Context Protocol (MCP) server URL to give your employees
    #   while workforce sign-in is `ENABLED`. The URL is the agent
    #   context's MCP endpoint, with `workforceSignInConfig.signInUrl` as
    #   its `login_hint` query parameter and the ID that AWS Context assigns
    #   to that sign-in URL as its `tenantId` query parameter. Absent while
    #   workforce sign-in is `DISABLED`.
    #   @return [String]
    #
    # @!attribute [rw] trusted_identity_sources
    #   Identity sources this agent context trusts in addition to its
    #   owner's account. Absent or empty: only the owner's account is
    #   trusted.
    #   @return [Array<Types::TrustedIdentitySource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateAgentContextResponse AWS API Documentation
    #
    class UpdateAgentContextResponse < Struct.new(
      :id,
      :arn,
      :name,
      :description,
      :status,
      :created_at,
      :updated_at,
      :connection_mappings,
      :encryption_config,
      :trace_analysis_config,
      :workforce_sign_in_config,
      :entity_resolution_config,
      :mcp_server_url,
      :trusted_identity_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] change_set_id
    #   The change set to edit: the `changeSetId` that GetCurationProposal
    #   returns.
    #   @return [String]
    #
    # @!attribute [rw] agent_context_id
    #   The agent context that the change set belongs to, by its ID or ARN.
    #   AWS Context authorizes the request on this agent context's ARN. If
    #   the change set belongs to another agent context, the request fails
    #   with `ResourceNotFoundException`.
    #   @return [String]
    #
    # @!attribute [rw] change_set_version
    #   The change set version that you read with GetChangeSet. The edit
    #   applies only if it's still the latest version. Otherwise, the
    #   request fails with `ConflictException`.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to make the
    #   request idempotent. For 8 hours, a retry of the same request with
    #   the same token returns the change set's latest version without
    #   writing again, and the same token used for another change set or a
    #   different request returns a `ValidationException`.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] operations_to_remove
    #   Operations to remove, copied unchanged from
    #   `ListChangeSetOperations`. A retry must resend the same list with
    #   the same clientToken.
    #   @return [Array<Types::ChangeSetOperation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateChangeSetRequest AWS API Documentation
    #
    class UpdateChangeSetRequest < Struct.new(
      :change_set_id,
      :agent_context_id,
      :change_set_version,
      :client_token,
      :operations_to_remove)
      SENSITIVE = []
      include Aws::Structure
    end

    # The change set version the edit created. Read its operations with
    # ListChangeSetOperations.
    #
    # @!attribute [rw] agent_context_id
    #   The agent context's ID.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the change set. Valid values:
    #
    #   * `DRAFT` - AWS Context is evaluating the change set against the
    #     agent context's curation policies.
    #
    #   * `PENDING` - Held for review as a curation proposal. While the
    #     change set is `PENDING`, you can remove operations from it with
    #     `UpdateChangeSet`.
    #
    #   * `AUTHORIZED` - The change set is approved, and AWS Context is
    #     applying it.
    #
    #   * `SUPPRESSED` - AWS Context won't apply the change set, because a
    #     curation policy denied it or its curation proposal was closed
    #     without approval.
    #
    #   * `PUBLISHED` - AWS Context applied the change set to the agent
    #     context.
    #
    #   * `FAILED` - AWS Context couldn't apply the change set.
    #
    #   `SUPPRESSED` and `PUBLISHED` are final. A `FAILED` change set can
    #   still change to `PUBLISHED` or `PENDING` if AWS Context retries
    #   applying it. New values can be added, so handle a status that you
    #   don't recognize.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the change set was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time when the change set was last updated, such as when
    #   its status changed or its operations were edited.
    #   @return [Time]
    #
    # @!attribute [rw] access_control
    #   See `AccessControl`. The service returns it on every item.
    #
    #   Valid values:
    #
    #   * `ACL_RESTRICTED` - Only an allowed end user can read the content
    #     (its operations), and the change set can't be edited. Every
    #     caller can read its metadata, and its proposal's `title` names no
    #     nodes or edges.
    #
    #   * `NO_ACL` - Every caller can read the content.
    #   @return [String]
    #
    # @!attribute [rw] generated_by
    #   The activity that generated the change set. A change set that an
    #   `IMPORT_ONTOLOGY` task writes carries `IMPORT_ONTOLOGY_TASK`, and
    #   one that a `CreateChangeSet` call makes carries
    #   `DIRECT_MODIFICATION`. A sync of a connected data source's own
    #   metadata, such as an AWS Glue Data Catalog sync, carries
    #   `DATA_SOURCE_INGESTION`. To list the change sets that carry a value,
    #   filter `ListChangeSets` on it.
    #
    #   This member can be absent, so handle a change set that has no
    #   activity. For example, it's absent on a change set that records a
    #   connection's removal, on a change set that AWS Context wrote when
    #   it loaded an ontology's schema, and on a change set whose activity
    #   this API version doesn't recognize.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why AWS Context created or closed the change set, for example
    #   because a connection was removed from the agent context. AWS Context
    #   keeps it across later status changes, including a curator's
    #   decision. Absent when AWS Context gave no reason.
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] id
    #   The change set's opaque instance ID. Requests take it as
    #   `changeSetId`.
    #   @return [String]
    #
    # @!attribute [rw] change_set_version
    #   The version the edit created. Pass it to the next UpdateChangeSet.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateChangeSetResponse AWS API Documentation
    #
    class UpdateChangeSetResponse < Struct.new(
      :agent_context_id,
      :status,
      :created_at,
      :updated_at,
      :access_control,
      :generated_by,
      :status_reason,
      :id,
      :change_set_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_id
    #   The connection to update, by its ID (which starts with `conn-`) or
    #   its ARN.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name. If you omit it, the name is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The new ingestion scope for the connection. If you omit it, the
    #   existing scope is unchanged. The rules of
    #   `CreateConnectionRequest.scope` apply, with the following additions:
    #
    #   * A `DATABRICKS` or `SNOWFLAKE` scope names at most one
    #     `databricksCatalog` or `snowflakeDatabase`, unless the existing
    #     scope already names each one.
    #
    #   * If the stored scope has a selector with a `glueService` segment,
    #     the new scope can't be empty. Every selector that it adds must
    #     also have a `glueService` segment. Otherwise, the request fails
    #     with `ValidationException`. You can keep a selector that the
    #     stored scope already has, so resending the stored scope unchanged
    #     succeeds.
    #   @return [Types::DataSourceScope]
    #
    # @!attribute [rw] access_config
    #   The updated access configuration for the data source. If you omit
    #   it, the existing configuration is unchanged. If you provide one, it
    #   replaces the stored configuration, including its variant.
    #
    #   For `DATABRICKS` and `SNOWFLAKE`, a configuration with no variant
    #   clears a stored `iamRole`, and the connection is then returned with
    #   no `accessConfig`.
    #
    #   For `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE`, you cannot add
    #   or remove the `iamRole`. An update that adds an `iamRole` to a
    #   connection stored without one fails with `ValidationException`. So
    #   does an update that provides a configuration without `iamRole` for a
    #   connection that has one. You can replace a stored role with another
    #   role. To change how such a connection reads its data source, delete
    #   the connection and create it again.
    #   @return [Types::AccessConfig]
    #
    # @!attribute [rw] sync_schedule
    #   The new sync schedule for a `DATABRICKS` or `SNOWFLAKE` source. If
    #   you omit it, the existing schedule is unchanged. Not accepted for
    #   `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections.
    #   @return [Types::SyncSchedule]
    #
    # @!attribute [rw] ingestion_config
    #   The ingestion configuration: the IAM role that a data producer
    #   assumes to push data into this connection. Required on every update,
    #   so that an existing connection always has an ingestion role that AWS
    #   Context can authorize. You must have `iam:PassRole` permission to
    #   pass this role to the data producer, and the role must be in your
    #   account. You can't clear the role.
    #   @return [Types::IngestionConfig]
    #
    # @!attribute [rw] glue_connection_mappings
    #   The AWS Glue connection for each `redshiftNamespace`, and for each
    #   `rdsInstance` and `rdsDatabase` pair, in `scope`. If you omit it,
    #   the stored list is kept. A list replaces the stored list, and an
    #   empty list clears it. If the update changes `scope`, or changes the
    #   role of a connection to another account's catalog, AWS Context
    #   validates the kept list again. The rules are those of
    #   `CreateConnectionRequest.glueConnectionMappings`. You can't change
    #   the list of a `SNOWFLAKE` connection, which is keyed by
    #   `snowflakeDatabase`: omit it or send it unchanged.
    #   @return [Array<Types::GlueConnectionMapping>]
    #
    # @!attribute [rw] publish
    #   Specifies whether to publish a third-party connection created with
    #   `publish: false`. If `true`, AWS Context configures catalog
    #   synchronization. The connection moves to ACTIVE when AWS Glue
    #   finishes provisioning the managed crawler. This has no effect on an
    #   ACTIVE connection. `false` is not accepted, because a connection
    #   can't be unpublished. Delete the connection instead.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateConnectionRequest AWS API Documentation
    #
    class UpdateConnectionRequest < Struct.new(
      :connection_id,
      :name,
      :scope,
      :access_config,
      :sync_schedule,
      :ingestion_config,
      :glue_connection_mappings,
      :publish)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connection, as returned by CreateConnection, GetConnection, and
    # UpdateConnection. `id`, `arn`, `name`, `dataSource`, `status`,
    # `createdAt`, and `updatedAt` are always present. Every other member is
    # optional.
    #
    # @!attribute [rw] id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the connection.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connection. You set it when you create the
    #   connection and can change it with UpdateConnection. Uses the same
    #   constraints as an agent context name. Always present.
    #   @return [String]
    #
    # @!attribute [rw] data_source
    #   The typed reference to the external data source that this connection
    #   binds to. Its `type`, the authoritative kind of data source, is in
    #   `dataSource.type`.
    #   @return [Types::DataSourceReference]
    #
    # @!attribute [rw] scope
    #   The hierarchical subset of the data source this connection ingests.
    #   @return [Types::DataSourceScope]
    #
    # @!attribute [rw] access_config
    #   Per-connection access configuration: the IAM role used for data
    #   access.
    #   @return [Types::AccessConfig]
    #
    # @!attribute [rw] sync_schedule
    #   The effective sync schedule. Present for `DATABRICKS` and
    #   `SNOWFLAKE` connections (`DAILY` if you didn't specify one). Absent
    #   for `GLUE_DATA_CATALOG` and `BEDROCK_KNOWLEDGE_BASE` connections,
    #   which are event-driven.
    #   @return [Types::SyncSchedule]
    #
    # @!attribute [rw] ingestion_config
    #   The connection's ingestion configuration (the IAM role a data
    #   producer assumes to push into this connection). Absent when no
    #   ingestion role is configured.
    #   @return [Types::IngestionConfig]
    #
    # @!attribute [rw] glue_connection_mappings
    #   The AWS Glue connection for each `redshiftNamespace`, each
    #   `rdsInstance` and `rdsDatabase` pair, or each `snowflakeDatabase` in
    #   `scope`. Absent when none is configured.
    #   @return [Array<Types::GlueConnectionMapping>]
    #
    # @!attribute [rw] status
    #   The connection's status. Valid values:
    #
    #   * `CREATING` - Validation or provisioning is still in progress.
    #
    #   * `ACTIVE` - The data source is reachable and, for a `DATABRICKS` or
    #     `SNOWFLAKE` connection, AWS Glue has provisioned catalog
    #     synchronization and returned its crawler ARN. This doesn't mean
    #     that a crawl has started or completed.
    #
    #   * `UPDATING` - The connection is being updated.
    #
    #   * `DELETING` - The connection is being deleted.
    #
    #   * `FAILED` - Validation or provisioning failed, and the connection
    #     can't recover.
    #   @return [String]
    #
    # @!attribute [rw] failure
    #   The reason the connection is FAILED. Absent in every other status.
    #   @return [Types::ConnectionFailure]
    #
    # @!attribute [rw] sub_status
    #   The last milestone a third-party connection's lifecycle reached.
    #   Present in two statuses: CREATING, where it shows the resources
    #   provisioned so far, and DELETING, where it shows the resources
    #   removed so far. Absent in every other status and while nothing has
    #   been done yet in the current direction. CREATING at
    #   GLUE\_CONNECTION\_VALIDATED on a connection created with `publish:
    #   false` means it is waiting for UpdateConnection `publish: true`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the connection was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateConnectionResponse AWS API Documentation
    #
    class UpdateConnectionResponse < Struct.new(
      :id,
      :arn,
      :name,
      :data_source,
      :scope,
      :access_config,
      :sync_schedule,
      :ingestion_config,
      :glue_connection_mappings,
      :status,
      :failure,
      :sub_status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   Makes a retry safe: the same token with the same parameters returns
    #   the current policy instead of a ConflictException. A token used with
    #   different parameters is a ValidationException whose message names
    #   `clientToken`, checked first. A retry with the same parameters after
    #   the policy was deleted is a ConflictException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] curation_policy_id
    #   The ID of the curation policy to update.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The `revisionId` of the working copy that you edited, as you last
    #   read it. If a concurrent edit advanced the revision, the request
    #   fails with `ConflictException`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name. If you omit it, the name is unchanged. This operation
    #   updates only the members that you include. You can't use it to
    #   clear an optional member.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description. If you omit it, the description is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The new Cedar policy document. If you omit it, the document is
    #   unchanged.
    #   @return [String]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The new auto-reject window, in seconds, from 86,400 (1 day) to
    #   15,552,000 (180 days). If you omit it, the window is unchanged. You
    #   can't clear it with this operation.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateCurationPolicyRequest AWS API Documentation
    #
    class UpdateCurationPolicyRequest < Struct.new(
      :client_token,
      :curation_policy_id,
      :revision_id,
      :name,
      :description,
      :policy_document,
      :auto_reject_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The ID of the curation policy. Requests take it as
    #   `curationPolicyId`.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] last_published_version
    #   Newest published version. Absent until the policy's first version
    #   is created (a DRAFT that has never been published has no version).
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   An opaque revision token for the working copy. Pass it as
    #   `revisionId` on `UpdateCurationPolicy`. The update applies only if
    #   the token still matches the current working copy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time when the curation policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the resource last changed. Equal to `createdAt` until the first
    #   update.
    #   @return [Time]
    #
    # @!attribute [rw] auto_reject_after_seconds
    #   The number of seconds that a proposal held for review under this
    #   policy can wait for a decision before AWS Context rejects it with
    #   `statusReasonCode` `REQUEST_EXPIRED`. From 86,400 seconds (1 day) to
    #   15,552,000 seconds (180 days). Absent if proposals held under this
    #   policy are never rejected automatically.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   The description of the curation policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy's rules, as a Cedar policy document: the rule the engine
    #   evaluates. Always present on the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The policy's status.
    #
    #   Valid values:
    #
    #   * `DRAFT` - The policy has never been published, so no agent context
    #     enforces it.
    #
    #   * `ACTIVE` - The policy has a published version, which the agent
    #     contexts associated with it enforce.
    #
    #   * `DELETED` - The policy is deleted. Nothing enforces it, and only
    #     GetCurationPolicy still returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateCurationPolicyResponse AWS API Documentation
    #
    class UpdateCurationPolicyResponse < Struct.new(
      :id,
      :arn,
      :name,
      :last_published_version,
      :revision_id,
      :created_at,
      :updated_at,
      :auto_reject_after_seconds,
      :description,
      :policy_document,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation `update` of a `ChangeSetOperation`. Its `properties`
    # keys mean what they mean on `PutOperation`. An update of a node merges
    # into the stored node: only the properties that you include change, and
    # the others are kept.
    #
    # @!attribute [rw] entity
    #   The node or edge to change. A node's ID is built from its
    #   `nodeType` and identity properties, so `entity.nodeId` is a
    #   placeholder that must differ for each node in one write.
    #   @return [Types::Entity]
    #
    # @!attribute [rw] properties
    #   The properties to set, up to 50. `{}` when there are none.
    #   `ListChangeSetOperations` lists them as it lists those of
    #   `PutOperation`.
    #   @return [Hash<String,Types::AnyValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/UpdateOperation AWS API Documentation
    #
    class UpdateOperation < Struct.new(
      :entity,
      :properties)
      SENSITIVE = [:properties]
      include Aws::Structure
    end

    # The input fails to satisfy the constraints of the operation. Correct
    # the input before you retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that the input failed validation. Valid values:
    #
    #   * `unknownOperation` - The operation isn't recognized.
    #
    #   * `cannotParse` - The request couldn't be parsed.
    #
    #   * `fieldValidationFailed` - One or more fields failed validation.
    #     `fieldList` describes them.
    #
    #   * `other` - Another reason. `message` describes it.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   The fields that failed validation, each with a message that
    #   describes why.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a field in the request that failed validation.
    #
    # @!attribute [rw] name
    #   The name of the field that failed validation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message that describes why the field failed validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the settings for workforce sign-in. Your employees can sign
    # in to an agent context's Model Context Protocol (MCP) server through
    # your own identity provider. While ENABLED, the resource's
    # `mcpServerUrl` carries `signInUrl` as its `login_hint`, so an MCP
    # client that connects without credentials is sent to that identity
    # provider to sign in.
    #
    # On `UpdateAgentContext`, AWS Context merges the members that you send
    # into the stored settings. Setting `status` to DISABLED clears them.
    #
    # @!attribute [rw] status
    #   Whether workforce sign-in is on. Reads ENABLED while a `signInUrl`
    #   is stored, DISABLED otherwise. On Create, a config with a
    #   `signInUrl` defaults to ENABLED. On Update, DISABLED removes the
    #   stored `signInUrl`. ENABLED requires a `signInUrl`, supplied in the
    #   same request or already stored on the resource.
    #   @return [String]
    #
    # @!attribute [rw] sign_in_url
    #   The URL that starts a sign-in to your AWS application at the
    #   identity provider. For example, an Okta application link, a
    #   Microsoft Entra My Apps link, or an IAM Identity Center access
    #   portal URL. HTTPS only, a single line with no whitespace, 9 to 2048
    #   characters. Sent alone, it replaces the stored URL and turns sign-in
    #   ENABLED. It cannot be sent together with `status` DISABLED in the
    #   same request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/WorkforceSignInConfig AWS API Documentation
    #
    class WorkforceSignInConfig < Struct.new(
      :status,
      :sign_in_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # Events produced during a streaming retrieval.
    #
    # EventStream is an Enumerator of Events.
    #  #event_types #=> Array, returns all modeled event types in the stream
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/context-2022-07-26/AgenticRetrieveStreamOutput AWS API Documentation
    #
    class AgenticRetrieveStreamOutput < Enumerator

      def event_types
        [
          :trace_event,
          :response_event,
          :result,
          :access_denied_exception,
          :resource_not_found_exception,
          :internal_server_exception
        ]
      end

    end

  end
end

