# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CloudWatchOmni
  module Types

    # The caller is not authorized to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code associated with the access denial. Not always
    #   present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :error_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Full AccessGrant structure returned by API operations.
    #
    # @!attribute [rw] grant_id
    #   The unique ID of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] grant_arn
    #   The Amazon Resource Name (ARN) of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AWS account ID that owns the grant.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the domain the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::AccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission granted.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   Who manages the grant.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The principal that created the grant.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the grant was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the grant was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] space_id
    #   The space this grant applies to. Domain-scoped grants are returned
    #   by ListDomainAccessGrantsForOrganization instead.
    #   @return [String]
    #
    # @!attribute [rw] scoped_actions
    #   Groups of actions allowed by the grant, each with the resource
    #   scopes and conditions that limit those actions.
    #   @return [Array<Types::ScopedActions>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessGrant AWS API Documentation
    #
    class AccessGrant < Struct.new(
      :grant_id,
      :grant_arn,
      :name,
      :account_id,
      :domain_id,
      :principal,
      :permission,
      :grant_type,
      :created_by,
      :created_at,
      :updated_at,
      :space_id,
      :scoped_actions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The principal receiving the grant. Specify principalId,
    # principalAttributes, or both.
    #
    # @!attribute [rw] principal_type
    #   The type of principal receiving the grant.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   The ID of the principal receiving the grant.
    #   @return [String]
    #
    # @!attribute [rw] principal_attributes
    #   Attribute conditions for attribute-based access. When provided, the
    #   grant targets any principal matching all specified conditions.
    #   Supported only for IDC\_USER principals.
    #   @return [Array<Types::AccessGrantPrincipalAttribute>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessGrantPrincipal AWS API Documentation
    #
    class AccessGrantPrincipal < Struct.new(
      :principal_type,
      :principal_id,
      :principal_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single attribute condition used to match principals for
    # attribute-based access.
    #
    # @!attribute [rw] key
    #   The Identity Center user attribute to match on. One of userName,
    #   active, userStatus, displayName, email, name.givenName,
    #   name.familyName, enterprise.department, enterprise.division,
    #   enterprise.organization, enterprise.costCenter, or
    #   enterprise.employeeNumber. Each key may appear only once per grant.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The attribute value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessGrantPrincipalAttribute AWS API Documentation
    #
    class AccessGrantPrincipalAttribute < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of an AccessGrant. Call GetAccessGrant for the full grant.
    #
    # @!attribute [rw] grant_id
    #   The unique ID of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] grant_arn
    #   The Amazon Resource Name (ARN) of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the domain the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::AccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission granted.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   Who manages the grant.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The space this grant applies to. Domain-scoped grants are returned
    #   by ListDomainAccessGrantsForOrganization instead.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessGrantSummary AWS API Documentation
    #
    class AccessGrantSummary < Struct.new(
      :grant_id,
      :grant_arn,
      :name,
      :domain_id,
      :principal,
      :permission,
      :grant_type,
      :space_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An Access Profile.
    #
    # @!attribute [rw] profile_id
    #   The unique ID of the access profile.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space the profile belongs to.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of this access profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the access profile.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the access profile was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the access profile was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] assume_status
    #   The calling principal's authorization to assume this access
    #   profile.
    #   @return [String]
    #
    # @!attribute [rw] profile_type
    #   Who manages the access profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessProfile AWS API Documentation
    #
    class AccessProfile < Struct.new(
      :profile_id,
      :space_id,
      :arn,
      :name,
      :description,
      :created_at,
      :updated_at,
      :assume_status,
      :profile_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of an access profile. Call GetAccessProfile for the full
    # profile.
    #
    # @!attribute [rw] profile_id
    #   The unique ID of the access profile.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of this access profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the access profile.
    #   @return [String]
    #
    # @!attribute [rw] profile_type
    #   Who manages the access profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AccessProfileSummary AWS API Documentation
    #
    class AccessProfileSummary < Struct.new(
      :profile_id,
      :arn,
      :name,
      :description,
      :profile_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The AgentCore evaluation role in an organization member account.
    #
    # @!attribute [rw] arn
    #   The ARN of the AgentCore evaluation role in the target account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AgentCoreEvaluationRole AWS API Documentation
    #
    class AgentCoreEvaluationRole < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for the AgentCore evaluation role to create in an
    # organization member account. Setting this structure requests an
    # AgentCore evaluation role; omit it to create none.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AgentCoreEvaluationRoleConfiguration AWS API Documentation
    #
    class AgentCoreEvaluationRoleConfiguration < Aws::EmptyStructure; end

    # An AgentCore Runtime target.
    #
    # @!attribute [rw] runtime_arn
    #   The ARN of the AgentCore Runtime. Each run specifies one of its
    #   endpoints.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AgentCoreRuntimeDefinition AWS API Documentation
    #
    class AgentCoreRuntimeDefinition < Struct.new(
      :runtime_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An endpoint of the experiment's AgentCore Runtime.
    #
    # @!attribute [rw] endpoint_arn
    #   The ARN of the runtime endpoint. Must belong to the experiment's
    #   runtimeArn.
    #   @return [String]
    #
    # @!attribute [rw] request_template
    #   The request sent to the agent for each turn, in the AgentCore
    #   datasetExecutionConfig format: a JSON object containing exactly one
    #   \{\{turn.input}} as a complete string value. The AgentCore default
    #   is \{"prompt":"\{\{turn.input}}"}. An invalid template fails with a
    #   ValidationException.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The runtime version the endpoint pointed to. For hosted runs, output
    #   only and resolved when the run starts. Optional for reported runs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AgentCoreRuntimeTarget AWS API Documentation
    #
    class AgentCoreRuntimeTarget < Struct.new(
      :endpoint_arn,
      :request_template,
      :version)
      SENSITIVE = [:request_template]
      include Aws::Structure
    end

    # Full alert entity, returned by both CreateAlert and GetAlert. A create
    # and a read of the same alert describe it identically except for
    # \{@code state}, which only the read paths populate. UpdateAlert
    # returns an empty response.
    #
    # @!attribute [rw] name
    #   The name of the alert.
    #   @return [String]
    #
    # @!attribute [rw] alert_id
    #   The stable alert identifier (see \{@link AlertId}), minted on create
    #   and immutable across updates. Use it (not \{@code name}) to address
    #   the alert on GetAlert/UpdateAlert/DeleteAlert; it is also the ARN's
    #   resource id.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the alert.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AWS account ID that owns the alert.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space the alert belongs to.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The ID of the access profile associated with the alert.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that defines how the alert is evaluated.
    #   @return [Types::Rule]
    #
    # @!attribute [rw] notification_status
    #   Whether notifications are enabled.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   Live evaluation state (read-only, system-managed). Populated by
    #   GetAlert. ListAlerts reports state on `AlertSummary` instead, where
    #   it stays required.
    #
    #   Absent on CreateAlert: a newly created alert has never been
    #   evaluated, so any state reported there would be a default rather
    #   than an observation. Call GetAlert for live state. Not @required for
    #   that reason — GetAlert always populates it.
    #
    #   `contributorSummary` is nested inside this member, so it too is
    #   absent on CreateAlert.
    #   @return [Types::AlertStateInfo]
    #
    # @!attribute [rw] notification_rules
    #   The notification rules for the alert.
    #   @return [Array<Types::NotificationRule>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the alert was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the alert was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] alert_arn
    #   The Amazon Resource Name (ARN) of the alert.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Alert AWS API Documentation
    #
    class Alert < Struct.new(
      :name,
      :alert_id,
      :description,
      :account_id,
      :space_id,
      :profile_id,
      :rule,
      :notification_status,
      :state,
      :notification_rules,
      :created_at,
      :updated_at,
      :alert_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The condition that determines when the alert fires.
    #
    # On UpdateAlert a supplied condition is replaced whole, not merged: an
    # omitted \{@code warningThreshold} or \{@code criticalThreshold}
    # removes that tier, and an omitted \{@code thresholdField} clears it. A
    # condition must keep at least one tier. \{@code thresholdMode} and
    # \{@code comparator} are optional at the Smithy level (so a single-tier
    # condition is expressible) but are required whenever a threshold is
    # present; enforced by the service-side validator.
    #
    # @!attribute [rw] threshold_mode
    #   How the threshold is applied to query results.
    #   @return [String]
    #
    # @!attribute [rw] threshold_field
    #   The field the threshold is evaluated against.
    #   @return [String]
    #
    # @!attribute [rw] comparator
    #   The comparison operator applied to the threshold.
    #   @return [String]
    #
    # @!attribute [rw] warning_threshold
    #   The value at which the alert enters the WARNING state.
    #   @return [Float]
    #
    # @!attribute [rw] critical_threshold
    #   The value at which the alert enters the CRITICAL state.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertCondition AWS API Documentation
    #
    class AlertCondition < Struct.new(
      :threshold_mode,
      :threshold_field,
      :comparator,
      :warning_threshold,
      :critical_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # Evaluation cadence. \{@code intervalSeconds} must be one of \{30, 60,
    # 120, 300, 600, 900, 1800, 3600}; \{@code pendingDurationSeconds} and
    # \{@code recoveryDurationSeconds} must be multiples of \{@code
    # intervalSeconds}. A duration of 0 means fire/clear immediately with no
    # delay.
    #
    # On UpdateAlert a supplied evaluation block is replaced whole, not
    # merged: an omitted \{@code pendingDurationSeconds} or \{@code
    # recoveryDurationSeconds} is cleared to unset (no such duration), not
    # preserved and not defaulted to 0. \{@code intervalSeconds} is required
    # whenever the block is present. All enforced server-side / by the
    # front-door validator.
    #
    # @!attribute [rw] interval_seconds
    #   The interval between evaluations, in seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] pending_duration_seconds
    #   The duration a breach must persist before the alert fires, in
    #   seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] recovery_duration_seconds
    #   The duration a recovery must persist before the alert clears, in
    #   seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertEvaluation AWS API Documentation
    #
    class AlertEvaluation < Struct.new(
      :interval_seconds,
      :pending_duration_seconds,
      :recovery_duration_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filter criteria for ListAlerts. All members are optional; each omitted
    # member is unconstrained. At most one of \{@code names}, \{@code
    # namePrefix}, \{@code ids} may be provided (mutually exclusive; the
    # service rejects more than one). The remaining members combine with
    # AND.
    #
    # @!attribute [rw] names
    #   Filter to alerts whose name exactly matches any entry (OR
    #   semantics). Mutually exclusive with \{@code namePrefix} and \{@code
    #   ids}.
    #   @return [Array<String>]
    #
    # @!attribute [rw] name_prefix
    #   Filter to alerts whose name starts with this prefix. Mutually
    #   exclusive with \{@code names} and \{@code ids}.
    #   @return [String]
    #
    # @!attribute [rw] ids
    #   Filter to alerts whose \{@link AlertId} exactly matches any entry
    #   (OR semantics). Mutually exclusive with \{@code names} and \{@code
    #   namePrefix}.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state_value
    #   Filter to alerts currently in any of these states (OR semantics).
    #   @return [Array<String>]
    #
    # @!attribute [rw] notifications_enabled
    #   Filter to alerts by whether notifications are enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] slo_ids
    #   Filter to alerts whose \{@code rule.sloRule.sloId} matches any entry
    #   (OR semantics). Alerts with a telemetryRule never match, and an
    #   unknown id matches nothing. Combines with the other filters using
    #   AND; it is not part of the \{@code names}, \{@code namePrefix},
    #   \{@code ids} exclusion.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertFilterCriteria AWS API Documentation
    #
    class AlertFilterCriteria < Struct.new(
      :names,
      :name_prefix,
      :ids,
      :state_value,
      :notifications_enabled,
      :slo_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Query expression and the language it's written in.
    #
    # @!attribute [rw] language
    #   The query language of the expression.
    #   @return [String]
    #
    # @!attribute [rw] expression
    #   The query expression to evaluate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertRuleQuery AWS API Documentation
    #
    class AlertRuleQuery < Struct.new(
      :language,
      :expression)
      SENSITIVE = []
      include Aws::Structure
    end

    # Structured detail about the current evaluation.
    #
    # @!attribute [rw] threshold_breached
    #   For COUNT\_OF\_RESULTS alerts, the row count that breached; null for
    #   FIELD\_VALUE (multi-contributor) alerts.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertStateData AWS API Documentation
    #
    class AlertStateData < Struct.new(
      :threshold_breached)
      SENSITIVE = []
      include Aws::Structure
    end

    # Live evaluation state for an alert. Read-only, system-managed.
    #
    # @!attribute [rw] value
    #   Current flat state.
    #   @return [String]
    #
    # @!attribute [rw] transitioned_at
    #   When the alert transitioned to its current state.
    #   @return [Time]
    #
    # @!attribute [rw] contributor_summary
    #   Counts of contributors currently breaching each severity threshold.
    #   Present only when contributor-level tracking is active; absent until
    #   the first contributor breaches a \{@code WARNING} or \{@code
    #   CRITICAL} threshold.
    #   @return [Types::ContributorSummary]
    #
    # @!attribute [rw] data
    #   Structured detail about why the alert is in its current state.
    #   @return [Types::AlertStateData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertStateInfo AWS API Documentation
    #
    class AlertStateInfo < Struct.new(
      :value,
      :transitioned_at,
      :contributor_summary,
      :data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary representation of an alert used in list responses.
    #
    # @!attribute [rw] name
    #   The name of the alert.
    #   @return [String]
    #
    # @!attribute [rw] alert_id
    #   The stable alert identifier (see \{@link Alert#alertId}). Use it to
    #   address the alert; it is also the ARN's resource id.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space the alert belongs to.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The SLO the alert is built on. Present only for alerts with an
    #   sloRule; absent for telemetry alerts.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The ID of the access profile associated with the alert.
    #   @return [String]
    #
    # @!attribute [rw] notification_status
    #   Whether notifications are enabled.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   Live evaluation state (read-only, system-managed).
    #   @return [Types::AlertStateInfo]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the alert was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the alert was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] alert_arn
    #   The Amazon Resource Name (ARN) of the alert.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AlertSummary AWS API Documentation
    #
    class AlertSummary < Struct.new(
      :name,
      :alert_id,
      :space_id,
      :slo_id,
      :profile_id,
      :notification_status,
      :state,
      :created_at,
      :updated_at,
      :alert_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # An anomaly detected for a monitored service.
    #
    # @!attribute [rw] anomaly_id
    #   The unique identifier of the anomaly episode.
    #   @return [String]
    #
    # @!attribute [rw] service
    #   The monitored service the anomaly was detected on.
    #   @return [String]
    #
    # @!attribute [rw] signal_type
    #   The kind of telemetry signal the anomaly was detected in.
    #   @return [String]
    #
    # @!attribute [rw] anomaly_type
    #   The analyzer-specific classification of what kind of anomaly this
    #   is.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the anomaly as most recently evaluated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description of the detected behavior. Sensitive
    #   customer content.
    #   @return [String]
    #
    # @!attribute [rw] last_seen_at
    #   Timestamp of the most recent occurrence in this episode, serialized
    #   as epoch seconds.
    #   @return [Time]
    #
    # @!attribute [rw] first_seen_at
    #   Timestamp of the first occurrence in this episode, serialized as
    #   epoch seconds.
    #   @return [Time]
    #
    # @!attribute [rw] details
    #   Arbitrary key-value details. Nested values are flattened to strings.
    #   Sensitive customer content.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] title
    #   Short human-readable label assigned by the analyzer. Sensitive
    #   customer content.
    #   @return [String]
    #
    # @!attribute [rw] occurrence_count
    #   Total occurrences merged into this anomaly episode.
    #   @return [Integer]
    #
    # @!attribute [rw] source_account_id
    #   Account that produced the signal (may differ from owner for
    #   centralized monitoring).
    #   @return [String]
    #
    # @!attribute [rw] source_region
    #   Region where the source signal was produced.
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   Topology graph node ID resolved at write time. Absent when the
    #   topology resolver could not match the service to a graph node.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   Whether the node is a service, a resource, or a remote service.
    #   @return [String]
    #
    # @!attribute [rw] cloud_provider
    #   Cloud provider from the topology node identity (e.g. "aws",
    #   "azure").
    #   @return [String]
    #
    # @!attribute [rw] evidence_samples
    #   Up to 100 timestamped per-occurrence samples.
    #   @return [Array<Types::Evidence>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Anomaly AWS API Documentation
    #
    class Anomaly < Struct.new(
      :anomaly_id,
      :service,
      :signal_type,
      :anomaly_type,
      :severity,
      :description,
      :last_seen_at,
      :first_seen_at,
      :details,
      :title,
      :occurrence_count,
      :source_account_id,
      :source_region,
      :node_id,
      :node_type,
      :cloud_provider,
      :evidence_samples)
      SENSITIVE = [:description, :details, :title, :evidence_samples]
      include Aws::Structure
    end

    # An API key used to authenticate an integration with its external
    # system.
    #
    # @!attribute [rw] api_key_value
    #   The API key value used to authenticate with the external system.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ApiKeyCredential AWS API Documentation
    #
    class ApiKeyCredential < Struct.new(
      :api_key_value)
      SENSITIVE = [:api_key_value]
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # One automatic-investigation entry: the integration that investigates
    # observations, and the lowest severity it investigates. An entry covers
    # the entire account.
    #
    # @!attribute [rw] integration_arn
    #   The ARN of an active AWS DevOps Agent integration in the account and
    #   Region of the configuration. At most 1011 characters, the AWS-wide
    #   ARN limit.
    #   @return [String]
    #
    # @!attribute [rw] minimum_severity
    #   The lowest observation severity that starts an investigation. An
    #   investigation starts only for an observation whose severity, ranked
    #   LOW below MEDIUM below HIGH, is at or above this value. In a
    #   PutIntelligenceConfiguration request, an entry for the stored
    #   entry's integration sent without this member keeps the stored
    #   value. A new entry, or an entry for another integration, sent
    #   without it gets HIGH, so only HIGH observations start an
    #   investigation. GetIntelligenceConfiguration and the
    #   PutIntelligenceConfiguration output always show the value in effect,
    #   HIGH for an entry stored without one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AutoInvestigationEntry AWS API Documentation
    #
    class AutoInvestigationEntry < Struct.new(
      :integration_arn,
      :minimum_severity)
      SENSITIVE = []
      include Aws::Structure
    end

    # A set of temporary AWS credentials.
    #
    # @!attribute [rw] access_key_id
    #   The AWS access key ID.
    #   @return [String]
    #
    # @!attribute [rw] secret_access_key
    #   The AWS secret access key.
    #   @return [String]
    #
    # @!attribute [rw] session_token
    #   The AWS session token.
    #   @return [String]
    #
    # @!attribute [rw] expiration
    #   The timestamp when the credentials expire.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/AwsCredentials AWS API Documentation
    #
    class AwsCredentials < Struct.new(
      :access_key_id,
      :secret_access_key,
      :session_token,
      :expiration)
      SENSITIVE = [:access_key_id, :secret_access_key, :session_token]
      include Aws::Structure
    end

    # Progress of the AgentCore batch evaluation for a hosted run.
    #
    # @!attribute [rw] batch_evaluation_arn
    #   The ARN of the AgentCore batch evaluation that runs the hosted run.
    #   Absent until AgentCore accepts the start of the hosted run.
    #   @return [String]
    #
    # @!attribute [rw] total_sessions
    #   The total number of sessions in the batch evaluation.
    #   @return [Integer]
    #
    # @!attribute [rw] sessions_completed
    #   The number of sessions that have completed.
    #   @return [Integer]
    #
    # @!attribute [rw] sessions_in_progress
    #   The number of sessions in progress.
    #   @return [Integer]
    #
    # @!attribute [rw] sessions_failed
    #   The number of sessions that failed.
    #   @return [Integer]
    #
    # @!attribute [rw] sessions_ignored
    #   The number of sessions the batch evaluation ignored.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/BatchEvaluationProgress AWS API Documentation
    #
    class BatchEvaluationProgress < Struct.new(
      :batch_evaluation_arn,
      :total_sessions,
      :sessions_completed,
      :sessions_in_progress,
      :sessions_failed,
      :sessions_ignored)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space that owns the SLOs.
    #   @return [String]
    #
    # @!attribute [rw] slo_ids
    #   The SLOs to report on: 1 to 50 identifiers, each at most once.
    #   @return [Array<String>]
    #
    # @!attribute [rw] burn_rate
    #   The burn-rate window. Omitted means a 60-minute window.
    #   @return [Types::SloReportBurnRateInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/BatchGetOmniSloReportInput AWS API Documentation
    #
    class BatchGetOmniSloReportInput < Struct.new(
      :space_id,
      :slo_ids,
      :burn_rate)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reports
    #   One report for each requested SLO that exists in the space.
    #   @return [Array<Types::SloReport>]
    #
    # @!attribute [rw] errors
    #   One entry for each requested SLO that could not be reported on.
    #   @return [Array<Types::SloReportError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/BatchGetOmniSloReportOutput AWS API Documentation
    #
    class BatchGetOmniSloReportOutput < Struct.new(
      :reports,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A condition a case must meet to pass.
    #
    # @note CaseCriterion is a union - when making an API calls you must set exactly one of the members.
    #
    # @note CaseCriterion is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CaseCriterion corresponding to the set member.
    #
    # @!attribute [rw] evaluator
    #   A condition on the case's result for one of the run's evaluators.
    #   @return [Types::EvaluatorCriterion]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CaseCriterion AWS API Documentation
    #
    class CaseCriterion < Struct.new(
      :evaluator,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Evaluator < CaseCriterion; end
      class Unknown < CaseCriterion; end
    end

    # One evaluator's result for a case: a score or label, or an error.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator that produced this result. Must be one of
    #   the run's evaluators.
    #   @return [String]
    #
    # @!attribute [rw] score
    #   The numeric score, a finite number from -1e9 to 1e9. The service
    #   keeps up to 12 decimal places.
    #   @return [Float]
    #
    # @!attribute [rw] label
    #   The categorical label the evaluator assigned to the case.
    #   @return [String]
    #
    # @!attribute [rw] explanation
    #   The evaluator's explanation of the result. Truncated above 4 KB, in
    #   which case explanationTruncated is true.
    #   @return [String]
    #
    # @!attribute [rw] explanation_truncated
    #   Whether explanation was truncated.
    #   @return [Boolean]
    #
    # @!attribute [rw] error
    #   The error, when the evaluator produced no result for the case.
    #   Cannot be set together with score or label.
    #   @return [Types::ScoringError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CaseEvaluatorResult AWS API Documentation
    #
    class CaseEvaluatorResult < Struct.new(
      :evaluator_id,
      :score,
      :label,
      :explanation,
      :explanation_truncated,
      :error)
      SENSITIVE = [:label, :explanation]
      include Aws::Structure
    end

    # One turn of a case: an input sent to the target and the target's
    # response. Turns are ordered by their position in the list.
    #
    # @!attribute [rw] trace_id
    #   The trace ID of the turn. Required on every turn of a COMPLETED
    #   case. A case that didn't complete may end in turns without a trace
    #   ID, such as turns that weren't run; every turn before them must
    #   have one.
    #   @return [String]
    #
    # @!attribute [rw] input
    #   The input sent to the target for the turn. Truncated above 16 KB
    #   (UTF-8) in the case record, and then listed in truncated.
    #   @return [String]
    #
    # @!attribute [rw] output
    #   The target's response to the turn. Truncated above 16 KB (UTF-8) in
    #   the case record.
    #   @return [String]
    #
    # @!attribute [rw] truncated
    #   The fields that were truncated. List the fields shortened before
    #   sending; the service adds the fields it truncates.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CaseTurn AWS API Documentation
    #
    class CaseTurn < Struct.new(
      :trace_id,
      :input,
      :output,
      :truncated)
      SENSITIVE = [:input, :output]
      include Aws::Structure
    end

    # The result of writing one case with PutExperimentRunResults.
    #
    # @!attribute [rw] case_id
    #   The ID of the case that was written.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the case, derived from its scores and the run's rule,
    #   if the run has one.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status. Present only for statuses that have a
    #   reason.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CaseWriteResult AWS API Documentation
    #
    class CaseWriteResult < Struct.new(
      :case_id,
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run to complete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CompleteExperimentRunInput AWS API Documentation
    #
    class CompleteExperimentRunInput < Struct.new(
      :experiment_id,
      :run_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] run
    #   The details of the completed run, with its summary, evaluator
    #   metrics, and its verdict when it has a rule.
    #   @return [Types::ExperimentRunDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CompleteExperimentRunOutput AWS API Documentation
    #
    class CompleteExperimentRunOutput < Struct.new(
      :run)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation could not be completed because of a conflict with the
    # current state of the resource.
    #
    # @!attribute [rw] message
    #   A human-readable description of the conflict.
    #   @return [String]
    #
    # @!attribute [rw] conflict_type
    #   The type of conflict that caused the request to fail. Not always
    #   present.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource that is in conflict. Not always
    #   present.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that is in conflict. Not always present.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code associated with the conflict. Not always present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :conflict_type,
      :resource_id,
      :resource_type,
      :error_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Counts of contributors currently breaching each severity threshold.
    #
    # @!attribute [rw] warning_count
    #   Number of contributors currently breaching the warning threshold.
    #   @return [Integer]
    #
    # @!attribute [rw] critical_count
    #   Number of contributors currently breaching the critical threshold.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ContributorSummary AWS API Documentation
    #
    class ContributorSummary < Struct.new(
      :warning_count,
      :critical_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # How much worse than the control a metric may be, or how much better it
    # must be.
    #
    # @!attribute [rw] min_delta
    #   The least acceptable change, where positive is always better. For
    #   example, -0.02 allows at most 0.02 worse, 0 requires no worse, and
    #   0.01 requires at least 0.01 better.
    #   @return [Float]
    #
    # @!attribute [rw] mode
    #   Whether minDelta is an absolute change or a change relative to the
    #   control's value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ControlBound AWS API Documentation
    #
    class ControlBound < Struct.new(
      :min_delta,
      :mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # What a run is compared against. Specify exactly one.
    #
    # @note ControlSource is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ControlSource is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ControlSource corresponding to the set member.
    #
    # @!attribute [rw] target
    #   A version of the experiment's target to run alongside the run as a
    #   live control. Hosted runs only. Must be the same kind as the
    #   experiment's target (TARGET\_MISMATCH); not supported on reported
    #   runs (CONTROL\_TARGET\_UNSUPPORTED).
    #   @return [Types::TargetConfig]
    #
    # @!attribute [rw] run_id
    #   The ID of an earlier run of this experiment. The run must be
    #   COMPLETED, must not be a CONTROL run, and must match this run: the
    #   same dataset at the same dataset version (a run with no version
    #   matches only a run with no version), and the same set of evaluator
    #   IDs, in any order. Fails with CONTROL\_RUN\_INVALID otherwise,
    #   naming what differs: the dataset version expected and found, or the
    #   evaluators the control is missing or has in extra.
    #   @return [String]
    #
    # @!attribute [rw] latest_passed
    #   Uses the newest earlier run of this experiment with verdict PASSED
    #   that matches this run: the same dataset at the same dataset version
    #   (a run with no version matches only a run with no version), and the
    #   same set of evaluator IDs, in any order. Resolved when the run
    #   starts, with the endpointArn filter when given. Fails with
    #   CONTROL\_RUN\_NOT\_FOUND if there is none.
    #   @return [Types::LatestPassedFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ControlSource AWS API Documentation
    #
    class ControlSource < Struct.new(
      :target,
      :run_id,
      :latest_passed,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Target < ControlSource; end
      class RunId < ControlSource; end
      class LatestPassed < ControlSource; end
      class Unknown < ControlSource; end
    end

    # @!attribute [rw] domain_id
    #   The ID of the domain that contains the space.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space to scope the grant to.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::AccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission to grant. Exactly one permission is granted per
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] scoped_actions
    #   Groups of actions to allow, each with the resource scopes and
    #   conditions that limit those actions.
    #   @return [Array<Types::ScopedActions>]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the access grant.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAccessGrantInput AWS API Documentation
    #
    class CreateAccessGrantInput < Struct.new(
      :domain_id,
      :space_id,
      :name,
      :principal,
      :permission,
      :scoped_actions,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_grant
    #   The details of the created access grant.
    #   @return [Types::AccessGrant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAccessGrantOutput AWS API Documentation
    #
    class CreateAccessGrantOutput < Struct.new(
      :access_grant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space to create the profile in.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the access profile.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the access profile.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAccessProfileInput AWS API Documentation
    #
    class CreateAccessProfileInput < Struct.new(
      :space_id,
      :name,
      :description,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_profile
    #   The access profile.
    #   @return [Types::AccessProfile]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAccessProfileOutput AWS API Documentation
    #
    class CreateAccessProfileOutput < Struct.new(
      :access_profile)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space to create the alert in.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The ID of the access profile the alert uses to evaluate its query
    #   and execute notifications. The caller supplies it: there is no
    #   managed alert profile, and the service does not pick one on the
    #   caller's behalf.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Alert name, for display. Max 256 (the AlarmName budget). Not the
    #   alert's identity: the backend mints a separate uuid as the \{@link
    #   AlertId}, so the name need not be unique within a space and
    #   addressing an alert never depends on it. UpdateAlert accepts a new
    #   name to rename the alert.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the alert.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that defines how the alert is evaluated.
    #   @return [Types::Rule]
    #
    # @!attribute [rw] notifications_enabled
    #   Whether actions (notifications) are enabled for this alert. Defaults
    #   to true when omitted.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the alert.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] notification_rules
    #   The notification rules that determine when and where notifications
    #   are sent.
    #   @return [Array<Types::NotificationRule>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Retrying with the same token
    #   within the idempotency window returns the original alert instead of
    #   creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAlertInput AWS API Documentation
    #
    class CreateAlertInput < Struct.new(
      :space_id,
      :profile_id,
      :name,
      :description,
      :rule,
      :notifications_enabled,
      :tags,
      :notification_rules,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] alert_arn
    #   Deprecated. Use `alert.alertArn`, which carries the same value. Kept
    #   so an existing caller keeps working while it moves to `alert`.
    #   @return [String]
    #
    # @!attribute [rw] alert
    #   The alert that was created. The same `Alert` shape GetAlert returns,
    #   so a caller need not read the alert back to learn its timestamps or
    #   its minted alert id.
    #
    #   \{@code alert.state} is absent here — see the `state` member of
    #   `Alert`. Every other member is populated exactly as GetAlert
    #   populates it.
    #   @return [Types::Alert]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateAlertOutput AWS API Documentation
    #
    class CreateAlertOutput < Struct.new(
      :alert_arn,
      :alert)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The ID of the organization domain to create the grant on.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::OrganizationAccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission to grant.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the access grant.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainAccessGrantForOrganizationInput AWS API Documentation
    #
    class CreateDomainAccessGrantForOrganizationInput < Struct.new(
      :domain_id,
      :name,
      :principal,
      :permission,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_grant
    #   The details of the created organization access grant.
    #   @return [Types::OrganizationAccessGrant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainAccessGrantForOrganizationOutput AWS API Documentation
    #
    class CreateDomainAccessGrantForOrganizationOutput < Struct.new(
      :access_grant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A name that identifies the organization domain. Must be 3-63
    #   characters: lowercase letters, numbers, and hyphens. It must begin
    #   and end with a letter or number and cannot contain consecutive
    #   hyphens.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers to configure for the domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the domain.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @!attribute [rw] domain_access_role_arn
    #   The ARN of an IAM role in the management account used for domain
    #   access. You must create this role, and its trust policy must allow
    #   the service principal to assume it.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the domain.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainForOrganizationInput AWS API Documentation
    #
    class CreateDomainForOrganizationInput < Struct.new(
      :name,
      :identity_providers,
      :identity_provider_configuration,
      :domain_access_role_arn,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] organization_domain
    #   The details of the created organization domain.
    #   @return [Types::OrganizationDomain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainForOrganizationOutput AWS API Documentation
    #
    class CreateDomainForOrganizationOutput < Struct.new(
      :organization_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A name that identifies the domain. Must be 3-63 characters:
    #   lowercase letters, numbers, and hyphens. It must begin and end with
    #   a letter or number and cannot contain consecutive hyphens.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers to configure for the domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the domain.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the domain.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainInput AWS API Documentation
    #
    class CreateDomainInput < Struct.new(
      :name,
      :identity_providers,
      :identity_provider_configuration,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain
    #   The details of the created domain.
    #   @return [Types::Domain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateDomainOutput AWS API Documentation
    #
    class CreateDomainOutput < Struct.new(
      :domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a second
    #   experiment.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the experiment. Up to 1,024 characters,
    #   with no control characters.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The target that the experiment tests, including its service name,
    #   environment, and definition. Cannot be changed after the experiment
    #   is created.
    #   @return [Types::ExperimentTarget]
    #
    # @!attribute [rw] experiment_type
    #   The type of the experiment. Cannot be changed after the experiment
    #   is created.
    #   @return [String]
    #
    # @!attribute [rw] experiment_config
    #   The configuration for the experiment's type. Its member must match
    #   experimentType: a DATASET experiment takes experimentConfig.dataset.
    #   The caller must have iam:PassRole on the execution role, the role
    #   must be assumable, and the results log group must exist and use the
    #   Standard log class.
    #   @return [Types::ExperimentConfig]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the experiment. Tag keys that begin with
    #   the reserved `aws:` prefix are rejected with a ValidationException.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateExperimentInput AWS API Documentation
    #
    class CreateExperimentInput < Struct.new(
      :client_token,
      :name,
      :description,
      :target,
      :experiment_type,
      :experiment_config,
      :tags)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # @!attribute [rw] experiment
    #   The details of the created experiment.
    #   @return [Types::ExperimentDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateExperimentOutput AWS API Documentation
    #
    class CreateExperimentOutput < Struct.new(
      :experiment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for creating an integration with a third-party provider.
    #
    # @!attribute [rw] integration_type
    #   The type of third-party provider to integrate with.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name for the new integration; unique within the account.
    #   @return [String]
    #
    # @!attribute [rw] credential
    #   The credential used to authenticate with the third-party provider.
    #   @return [Types::IntegrationCredential]
    #
    # @!attribute [rw] integration_attributes
    #   Provider-specific attributes to associate with the integration.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name of the IAM role assumed to access the
    #   integration.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to apply to the integration at creation time (Tagris
    #   tag-on-create).
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Retrying with the same token
    #   returns the original integration instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateIntegrationInput AWS API Documentation
    #
    class CreateIntegrationInput < Struct.new(
      :integration_type,
      :name,
      :credential,
      :integration_attributes,
      :role_arn,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from creating an integration.
    #
    # @!attribute [rw] integration
    #   The details of the created integration. This is the same object
    #   returned by GetIntegration and UpdateIntegration.
    #   @return [Types::Integration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateIntegrationOutput AWS API Documentation
    #
    class CreateIntegrationOutput < Struct.new(
      :integration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the lookup table. Lookup table names must be unique
    #   within the account and Region.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the lookup table. An empty string is equivalent to
    #   omitting this field: the table is created with no description.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The CSV content of the lookup table. Exactly one of body and queryId
    #   must be specified.
    #   @return [String]
    #
    # @!attribute [rw] query_id
    #   The identifier of a query whose results become the lookup table's
    #   content.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of a customer managed KMS key used to encrypt the lookup
    #   table's content.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Resource tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Retrying with the same token
    #   returns the original lookup table instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateLookupRequest AWS API Documentation
    #
    class CreateLookupRequest < Struct.new(
      :name,
      :description,
      :body,
      :query_id,
      :kms_key_arn,
      :tags,
      :client_token)
      SENSITIVE = [:body]
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The ARN of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the lookup table was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateLookupResponse AWS API Documentation
    #
    class CreateLookupResponse < Struct.new(
      :arn,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space to create the dashboard in.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The dashboard definition, as a JSON document. Maximum 1 MiB.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the dashboard.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOmniDashboardInput AWS API Documentation
    #
    class CreateOmniDashboardInput < Struct.new(
      :space_id,
      :name,
      :body,
      :description,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] omni_dashboard
    #   The dashboard.
    #   @return [Types::OmniDashboard]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOmniDashboardOutput AWS API Documentation
    #
    class CreateOmniDashboardOutput < Struct.new(
      :omni_dashboard)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space to create the SLO in.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the SLO. Not unique within a space; the sloId
    #   returned in the response identifies the SLO.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] service_attributes
    #   The service the SLO is about. Descriptive only: it is not checked
    #   against the SLI and never used for authorization.
    #   @return [Types::SloServiceAttributes]
    #
    # @!attribute [rw] sli
    #   What the SLO measures.
    #   @return [Types::Sli]
    #
    # @!attribute [rw] objective
    #   The reliability target, the warning threshold and the window the
    #   target is measured over.
    #   @return [Types::SloObjective]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the SLO.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Retrying with the same token
    #   returns the original SLO instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOmniSloInput AWS API Documentation
    #
    class CreateOmniSloInput < Struct.new(
      :space_id,
      :name,
      :description,
      :service_attributes,
      :sli,
      :objective,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] slo
    #   The SLO that was created, in the same shape GetOmniSlo returns. The
    #   state is absent, because a new SLO has not been evaluated yet.
    #   @return [Types::OmniSlo]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOmniSloOutput AWS API Documentation
    #
    class CreateOmniSloOutput < Struct.new(
      :slo)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The ID of the domain to generate the code for.
    #   @return [String]
    #
    # @!attribute [rw] ttl_seconds
    #   How long the code remains valid, in seconds. Defaults to 300.
    #   @return [Integer]
    #
    # @!attribute [rw] redirect_url
    #   The URL to redirect to after the deep-link code is used. Must be an
    #   HTTPS URL in the domain with a path of /auth/callback, and cannot
    #   include a query string or fragment. If omitted, no redirect is
    #   applied.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOneTimeDeepLinkCodeInput AWS API Documentation
    #
    class CreateOneTimeDeepLinkCodeInput < Struct.new(
      :domain_id,
      :ttl_seconds,
      :redirect_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] code
    #   The one-time deep-link code.
    #   @return [String]
    #
    # @!attribute [rw] deep_link_url
    #   The deep-link URL containing the one-time code.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The timestamp when the code expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateOneTimeDeepLinkCodeOutput AWS API Documentation
    #
    class CreateOneTimeDeepLinkCodeOutput < Struct.new(
      :code,
      :deep_link_url,
      :expires_at)
      SENSITIVE = [:code, :deep_link_url]
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The ID of the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] target_account_id
    #   The ID of the member account to create the roles in.
    #   @return [String]
    #
    # @!attribute [rw] space_data_access_role_configuration
    #   Settings for the space data access role, which is always created.
    #   Omit for the default: only CloudWatchOmniSpaceAccessPolicy is
    #   attached.
    #   @return [Types::SpaceDataAccessRoleConfiguration]
    #
    # @!attribute [rw] agent_core_evaluation_role_configuration
    #   Settings for the AgentCore evaluation role. Omit this to create
    #   none.
    #   @return [Types::AgentCoreEvaluationRoleConfiguration]
    #
    # @!attribute [rw] client_token
    #   A unique token that makes retries create a single set of roles.
    #   Reusing a token with different input is an error. A concurrent
    #   request with the same token returns a ConflictException and can be
    #   retried.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateProvisioningRolesForOrganizationInput AWS API Documentation
    #
    class CreateProvisioningRolesForOrganizationInput < Struct.new(
      :domain_id,
      :target_account_id,
      :space_data_access_role_configuration,
      :agent_core_evaluation_role_configuration,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provisioning_role
    #   The provisioning role in the target account.
    #   @return [Types::ProvisioningRole]
    #
    # @!attribute [rw] space_data_access_role
    #   The space data access role in the target account.
    #   @return [Types::SpaceDataAccessRole]
    #
    # @!attribute [rw] dataset_integration_role
    #   The dataset integration role in the target account.
    #   @return [Types::DatasetIntegrationRole]
    #
    # @!attribute [rw] agent_core_evaluation_role
    #   The AgentCore evaluation role in the target account, for the
    #   service's Region. Present only when
    #   `agentCoreEvaluationRoleConfiguration` is set.
    #   @return [Types::AgentCoreEvaluationRole]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateProvisioningRolesForOrganizationOutput AWS API Documentation
    #
    class CreateProvisioningRolesForOrganizationOutput < Struct.new(
      :provisioning_role,
      :space_data_access_role,
      :dataset_integration_role,
      :agent_core_evaluation_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A name that identifies the space. Must be 3-64 characters: lowercase
    #   letters, numbers, and hyphens. It must begin and end with a letter
    #   or number and cannot contain consecutive hyphens.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the domain to create the space in.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_configuration
    #   Identity Center settings for this space. Omit to use the space's
    #   Region.
    #   @return [Types::SpaceIdentityCenterConfiguration]
    #
    # @!attribute [rw] data_access_role_arn
    #   The ARN of the IAM role used for data access. The role must be in
    #   the caller's account.
    #   @return [String]
    #
    # @!attribute [rw] agent_core_evaluation_role_arn
    #   The ARN of the IAM role used by AgentCore online evaluation. Must be
    #   in the caller's account. Omit if the space does not use AgentCore
    #   online evaluation.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How to encrypt the space's data at rest. Omit for service owned
    #   encryption, which is equivalent to passing `encryptionStrategy`
    #   AWS\_OWNED.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the space.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original result instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateSpaceInput AWS API Documentation
    #
    class CreateSpaceInput < Struct.new(
      :name,
      :domain_id,
      :identity_center_configuration,
      :data_access_role_arn,
      :agent_core_evaluation_role_arn,
      :encryption_configuration,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space
    #   The details of the created space.
    #   @return [Types::Space]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateSpaceOutput AWS API Documentation
    #
    class CreateSpaceOutput < Struct.new(
      :space)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view. Must begin with the "view." prefix. View names
    #   must be unique within the account and region.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The SQL query that defines the view.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the view.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Resource tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Retrying with the same token
    #   returns the original view instead of creating a duplicate.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateViewRequest AWS API Documentation
    #
    class CreateViewRequest < Struct.new(
      :name,
      :definition,
      :description,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The ownership category of the view.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the view.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The SQL query that defines the view.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the view was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the view was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] arn
    #   The ARN of the view.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CreateViewResponse AWS API Documentation
    #
    class CreateViewResponse < Struct.new(
      :name,
      :type,
      :description,
      :definition,
      :created_at,
      :updated_at,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A label for what was tried, for a custom target.
    #
    # @!attribute [rw] version
    #   A label for the version that was tried, for example "sonnet-5.5 +
    #   prompt-v3".
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   A free-form description of where or how the custom target was
    #   invoked, for example a URL or a prompt name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/CustomTarget AWS API Documentation
    #
    class CustomTarget < Struct.new(
      :version,
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # One requested scope: an explicit list of actions for one service. All
    # actions in an entry share one service prefix. The same service may
    # appear in more than one entry.
    #
    # @!attribute [rw] actions
    #   The actions of one service, each with its service prefix, for
    #   example "logs:StartQuery".
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DataAccessTarget AWS API Documentation
    #
    class DataAccessTarget < Struct.new(
      :actions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for a DATASET experiment, whose runs test the target
    # against a dataset's cases. Each run specifies the dataset it tests.
    #
    # @!attribute [rw] execution_role_arn
    #   The ARN of the IAM role that the service assumes to perform hosted
    #   runs and write run records.
    #   @return [String]
    #
    # @!attribute [rw] results_log_group
    #   The name of a Standard-class log group in the caller's account for
    #   run results. Each run writes to its own log stream in it.
    #   @return [String]
    #
    # @!attribute [rw] trace_log_groups
    #   The log groups that contain the target's spans, if they are not in
    #   aws/spans. 1 to 10 log groups.
    #   @return [Array<String>]
    #
    # @!attribute [rw] collect_trace_stats
    #   Whether to collect statistics from the agent's spans after each run
    #   ends. When true, the service collects them for the run's cases
    #   (models, tools, calls, tokens, latency, and failures) and includes
    #   them on the run as traceStats. When absent or false, runs have no
    #   trace stats.
    #
    #   When true, the execution role needs telemetry query permissions, and
    #   the queries are billed to the caller's account. The service
    #   verifies the role's access when this is set: the call fails with
    #   TRACE\_STATS\_ACCESS\_DENIED if access is denied, with
    #   TRACE\_STATS\_CHECK\_FAILED if the check fails for another reason,
    #   and with TRACE\_STATS\_UNAVAILABLE where trace stats are not yet
    #   available.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DatasetExperimentConfig AWS API Documentation
    #
    class DatasetExperimentConfig < Struct.new(
      :execution_role_arn,
      :results_log_group,
      :trace_log_groups,
      :collect_trace_stats)
      SENSITIVE = []
      include Aws::Structure
    end

    # The dataset integration role in an organization member account.
    #
    # @!attribute [rw] arn
    #   The ARN of the dataset integration role in the target account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DatasetIntegrationRole AWS API Documentation
    #
    class DatasetIntegrationRole < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] grant_id
    #   The ID of the access grant to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAccessGrantInput AWS API Documentation
    #
    class DeleteAccessGrantInput < Struct.new(
      :grant_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAccessGrantOutput AWS API Documentation
    #
    class DeleteAccessGrantOutput < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The unique ID of the access profile to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAccessProfileInput AWS API Documentation
    #
    class DeleteAccessProfileInput < Struct.new(
      :space_id,
      :profile_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAccessProfileOutput AWS API Documentation
    #
    class DeleteAccessProfileOutput < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] alert_id
    #   The alert to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAlertInput AWS API Documentation
    #
    class DeleteAlertInput < Struct.new(
      :space_id,
      :alert_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteAlertOutput AWS API Documentation
    #
    class DeleteAlertOutput < Aws::EmptyStructure; end

    # @!attribute [rw] grant_id
    #   The ID of the access grant to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainAccessGrantForOrganizationInput AWS API Documentation
    #
    class DeleteDomainAccessGrantForOrganizationInput < Struct.new(
      :grant_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainAccessGrantForOrganizationOutput AWS API Documentation
    #
    class DeleteDomainAccessGrantForOrganizationOutput < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The ID of the organization domain to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainForOrganizationInput AWS API Documentation
    #
    class DeleteDomainForOrganizationInput < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainForOrganizationOutput AWS API Documentation
    #
    class DeleteDomainForOrganizationOutput < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The unique ID of the domain to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainInput AWS API Documentation
    #
    class DeleteDomainInput < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteDomainOutput AWS API Documentation
    #
    class DeleteDomainOutput < Aws::EmptyStructure; end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteExperimentInput AWS API Documentation
    #
    class DeleteExperimentInput < Struct.new(
      :experiment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteExperimentOutput AWS API Documentation
    #
    class DeleteExperimentOutput < Aws::EmptyStructure; end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to. The experiment must
    #   exist.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteExperimentRunInput AWS API Documentation
    #
    class DeleteExperimentRunInput < Struct.new(
      :experiment_id,
      :run_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteExperimentRunOutput AWS API Documentation
    #
    class DeleteExperimentRunOutput < Aws::EmptyStructure; end

    # The request for deleting an integration.
    #
    # @!attribute [rw] identifier
    #   Identifies the integration to delete — exactly one of integrationId,
    #   integrationArn, or integrationName.
    #   @return [Types::IntegrationIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteIntegrationInput AWS API Documentation
    #
    class DeleteIntegrationInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from deleting an integration. Empty by contract — a
    # successful call indicates the deletion was accepted (DeleteIntegration
    # is idempotent).
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteIntegrationOutput AWS API Documentation
    #
    class DeleteIntegrationOutput < Aws::EmptyStructure; end

    # @!attribute [rw] identifier
    #   The id of the lookup table to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteLookupRequest AWS API Documentation
    #
    class DeleteLookupRequest < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteLookupResponse AWS API Documentation
    #
    class DeleteLookupResponse < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] dashboard_id
    #   The unique ID of the dashboard.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteOmniDashboardInput AWS API Documentation
    #
    class DeleteOmniDashboardInput < Struct.new(
      :space_id,
      :dashboard_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteOmniDashboardOutput AWS API Documentation
    #
    class DeleteOmniDashboardOutput < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The SLO to delete.
    #   @return [String]
    #
    # @!attribute [rw] force
    #   Delete the SLO even when alerts reference it. Those alerts go to
    #   their noData state. Defaults to false.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteOmniSloInput AWS API Documentation
    #
    class DeleteOmniSloInput < Struct.new(
      :space_id,
      :slo_id,
      :force)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteOmniSloOutput AWS API Documentation
    #
    class DeleteOmniSloOutput < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteSpaceInput AWS API Documentation
    #
    class DeleteSpaceInput < Struct.new(
      :space_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteSpaceOutput AWS API Documentation
    #
    class DeleteSpaceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the view to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteViewRequest AWS API Documentation
    #
    class DeleteViewRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DeleteViewResponse AWS API Documentation
    #
    class DeleteViewResponse < Aws::EmptyStructure; end

    # Detailed information about a domain.
    #
    # @!attribute [rw] domain_id
    #   The unique ID of the domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the domain.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers configured for the domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the domain.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @!attribute [rw] domain_endpoint_url
    #   The HTTPS endpoint URL for accessing the domain.
    #   @return [String]
    #
    # @!attribute [rw] custom_endpoint_urls
    #   Additional endpoint URLs derived from the domain name.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_center_application_arn
    #   The ARN of the Identity Center application. Absent for IAM-only
    #   domains.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region where this domain was created.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the domain was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the domain was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   Current status of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Domain AWS API Documentation
    #
    class Domain < Struct.new(
      :domain_id,
      :domain_arn,
      :name,
      :identity_providers,
      :identity_provider_configuration,
      :domain_endpoint_url,
      :custom_endpoint_urls,
      :identity_center_application_arn,
      :region,
      :created_at,
      :updated_at,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a domain. Call GetDomain for the full domain.
    #
    # @!attribute [rw] domain_id
    #   The unique ID of the domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the domain.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_instance_arn
    #   Identity Center instance ARN configured for the domain. Absent for
    #   IAM-only domains.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region where this domain was created.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the domain was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the domain was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   Current status of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/DomainSummary AWS API Documentation
    #
    class DomainSummary < Struct.new(
      :domain_id,
      :domain_arn,
      :name,
      :identity_center_instance_arn,
      :region,
      :created_at,
      :updated_at,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A directed edge in the context graph connecting two nodes.
    #
    # @!attribute [rw] edge_id
    #   The unique identifier of the edge within the context graph.
    #   @return [String]
    #
    # @!attribute [rw] from
    #   The node identifier the edge originates from.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   The node identifier the edge points to.
    #   @return [String]
    #
    # @!attribute [rw] edge_type
    #   The kind of relationship the edge represents.
    #   @return [String]
    #
    # @!attribute [rw] operations
    #   The operations observed on this edge.
    #   @return [Array<String>]
    #
    # @!attribute [rw] edge_properties
    #   Attributes promoted out of the flat attribute map onto typed
    #   members. Which members are present depends on what produced the
    #   edge.
    #   @return [Types::EdgeProperties]
    #
    # @!attribute [rw] telemetry_attributes
    #   The edge's OpenTelemetry (OTel) attributes, as emitted by
    #   telemetry. A key promoted onto an `edgeProperties` member is removed
    #   here, so no value appears twice.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] signal_types
    #   The kinds of telemetry signal observed on this edge.
    #   @return [Array<String>]
    #
    # @!attribute [rw] sources
    #   The discovery sources that contributed this edge.
    #   @return [Array<String>]
    #
    # @!attribute [rw] metadata
    #   Descriptive metadata about the edge. Present only when the request
    #   sets includeMetadata.
    #   @return [Types::Metadata]
    #
    # @!attribute [rw] first_observed_at
    #   When this edge was first observed (UTC), at minute granularity. For
    #   an edge that merged across sources, this is the earliest value any
    #   source reported.
    #   @return [Time]
    #
    # @!attribute [rw] last_observed_at
    #   When this edge was most recently observed (UTC), at minute
    #   granularity. For an edge that merged across sources, this is the
    #   latest value any source reported.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Edge AWS API Documentation
    #
    class Edge < Struct.new(
      :edge_id,
      :from,
      :to,
      :edge_type,
      :operations,
      :edge_properties,
      :telemetry_attributes,
      :signal_types,
      :sources,
      :metadata,
      :first_observed_at,
      :last_observed_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Criteria for filtering edges in a context graph query.
    #
    # @!attribute [rw] edge_id
    #   Match only the edge with this identifier.
    #   @return [String]
    #
    # @!attribute [rw] from
    #   Match only edges originating from this node identifier.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   Match only edges pointing to this node identifier.
    #   @return [String]
    #
    # @!attribute [rw] edge_type
    #   Match only edges of this relationship kind.
    #   @return [String]
    #
    # @!attribute [rw] operations
    #   Match edges carrying any of these operations.
    #   @return [Array<String>]
    #
    # @!attribute [rw] telemetry_attributes
    #   Match edges by their OpenTelemetry (OTel) telemetry attributes. Not
    #   yet enforced: currently accepted but ignored (does not filter),
    #   matching nodeFilters.telemetryAttributes.
    #   @return [Array<Types::KeyFilter>]
    #
    # @!attribute [rw] sources
    #   Match edges contributed by any of these discovery sources.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EdgeFilters AWS API Documentation
    #
    class EdgeFilters < Struct.new(
      :edge_id,
      :from,
      :to,
      :edge_type,
      :operations,
      :telemetry_attributes,
      :sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # Edge attributes promoted out of the flat attribute map onto typed
    # members. Which members are present depends entirely on what produced
    # the edge, so most edges carry only a few of them.
    #
    # @!attribute [rw] protocol
    #   The IANA protocol name for the observed network traffic, such as
    #   "tcp".
    #   @return [String]
    #
    # @!attribute [rw] source_port
    #   The source port of the observed traffic. May be a placeholder when
    #   the port is unknown.
    #   @return [String]
    #
    # @!attribute [rw] destination_port
    #   The destination port of the observed traffic. May be a placeholder
    #   when the port is unknown.
    #   @return [String]
    #
    # @!attribute [rw] blocked
    #   Whether the observed network flow was denied. Absent means the edge
    #   was not derived from network flow data, which is not the same as
    #   allowed.
    #   @return [Boolean]
    #
    # @!attribute [rw] error_code
    #   The error code returned when the call was attempted and refused. Its
    #   presence means the edge exists but the dependency is failing.
    #   @return [String]
    #
    # @!attribute [rw] http_status_code
    #   The HTTP status code observed on the request. Distinct from
    #   errorCode.
    #   @return [String]
    #
    # @!attribute [rw] http_method
    #   The HTTP method observed on the request.
    #   @return [String]
    #
    # @!attribute [rw] service_initiated
    #   Whether the caller was an AWS service principal rather than a user
    #   or role. Absent means the edge was not derived from a source that
    #   reports it.
    #   @return [Boolean]
    #
    # @!attribute [rw] traffic_stats
    #   Traffic counters accumulated over the edge's observation window.
    #   @return [Types::EdgeTrafficStats]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EdgeProperties AWS API Documentation
    #
    class EdgeProperties < Struct.new(
      :protocol,
      :source_port,
      :destination_port,
      :blocked,
      :error_code,
      :http_status_code,
      :http_method,
      :service_initiated,
      :traffic_stats)
      SENSITIVE = []
      include Aws::Structure
    end

    # Additive traffic counters accumulated over an edge's observation
    # window. Which counters are populated depends on what produced the
    # edge.
    #
    # @!attribute [rw] bytes
    #   Total bytes observed across the edge.
    #   @return [Integer]
    #
    # @!attribute [rw] packets
    #   Total packets observed across the edge.
    #   @return [Integer]
    #
    # @!attribute [rw] flows
    #   Total network flows observed across the edge.
    #   @return [Integer]
    #
    # @!attribute [rw] sent_bytes
    #   Total bytes sent to the destination.
    #   @return [Integer]
    #
    # @!attribute [rw] received_bytes
    #   Total bytes received from the destination.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EdgeTrafficStats AWS API Documentation
    #
    class EdgeTrafficStats < Struct.new(
      :bytes,
      :packets,
      :flows,
      :sent_bytes,
      :received_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # How a resource's data at rest is encrypted.
    #
    # `kmsKeyArn` is required when `encryptionStrategy` is CUSTOMER\_MANAGED
    # and must be absent when it is AWS\_OWNED; a mismatch is a
    # ValidationException rather than a silently ignored field, so a caller
    # that selects AWS\_OWNED while still passing a key learns that the key
    # was not applied.
    #
    # @!attribute [rw] encryption_strategy
    #   Which kind of key to use. Required.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   Customer managed KMS key ARN. Required when `encryptionStrategy` is
    #   CUSTOMER\_MANAGED, and must be omitted when it is AWS\_OWNED. Must
    #   be a symmetric ENCRYPT\_DECRYPT key in the caller's account and
    #   region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EncryptionConfiguration AWS API Documentation
    #
    class EncryptionConfiguration < Struct.new(
      :encryption_strategy,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A check's count for one evaluator.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator.
    #   @return [String]
    #
    # @!attribute [rw] count
    #   For regressedScores, the number of cases the target scored worse
    #   than the control on this evaluator.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvaluatorCount AWS API Documentation
    #
    class EvaluatorCount < Struct.new(
      :evaluator_id,
      :count)
      SENSITIVE = []
      include Aws::Structure
    end

    # A condition that a case meets when its score for the evaluator is at
    # least minScore, at most maxScore, or its label is one of passLabels.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator to check. Must be one of the run's
    #   evaluators.
    #   @return [String]
    #
    # @!attribute [rw] threshold
    #   The minimum score, the maximum score or the passing labels for the
    #   evaluator.
    #   @return [Types::RuleThreshold]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvaluatorCriterion AWS API Documentation
    #
    class EvaluatorCriterion < Struct.new(
      :evaluator_id,
      :threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # Statistics for one of the run's evaluators across the run's cases.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator.
    #   @return [String]
    #
    # @!attribute [rw] average
    #   The average score across the scored cases, for a numeric evaluator.
    #   @return [Float]
    #
    # @!attribute [rw] min
    #   The lowest score across the scored cases, for a numeric evaluator.
    #   @return [Float]
    #
    # @!attribute [rw] max
    #   The highest score across the scored cases, for a numeric evaluator.
    #   @return [Float]
    #
    # @!attribute [rw] label_counts
    #   The number of cases with each label, for a categorical evaluator.
    #   @return [Hash<String,Integer>]
    #
    # @!attribute [rw] scored_count
    #   The number of cases the evaluator scored.
    #   @return [Integer]
    #
    # @!attribute [rw] passed_count
    #   The number of cases that met the rule's criterion for this
    #   evaluator. Runs with a rule only.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvaluatorMetric AWS API Documentation
    #
    class EvaluatorMetric < Struct.new(
      :evaluator_id,
      :average,
      :min,
      :max,
      :label_counts,
      :scored_count,
      :passed_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reference to one of the run's evaluators.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator. Must be one of the run's evaluators.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvaluatorRef AWS API Documentation
    #
    class EvaluatorRef < Struct.new(
      :evaluator_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A single per-occurrence evidence sample retained for an anomaly
    # episode. Sensitive customer content.
    #
    # @!attribute [rw] started_at
    #   Start of the window these figures cover.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   End of the window these figures cover.
    #   @return [Time]
    #
    # @!attribute [rw] measurement
    #   What was measured in this window and how it compared to expectation.
    #   @return [Types::EvidenceMeasurement]
    #
    # @!attribute [rw] detector
    #   The rule that raised this occurrence. May differ between occurrences
    #   in the same episode.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   What the figures were computed from.
    #   @return [String]
    #
    # @!attribute [rw] sampled_fraction
    #   The trace sampling rate: the share of the service's calls that its
    #   raw spans kept, measured over the last hour against a view that
    #   counts every call. When `source` is "raw", this is the lowest share
    #   measured against any of the service's views. When `source` names a
    #   view, it is the share measured against that view. Absent when the
    #   view it is measured against (for raw evidence, every view of the
    #   service) counted too few calls in the last hour. Present only on
    #   trace evidence.
    #   @return [Float]
    #
    # @!attribute [rw] top_contributors
    #   What accounted for the anomalous excess, by dimension.
    #   @return [Array<Types::TopContributor>]
    #
    # @!attribute [rw] omitted_contributors
    #   Contributors with excess beyond those listed in topContributors.
    #   @return [Integer]
    #
    # @!attribute [rw] telemetry_samples
    #   Telemetry recorded in this window. May be absent on older
    #   occurrences even when the signal type produces samples, because the
    #   total retained per anomaly is bounded and the most recent
    #   occurrences are kept.
    #   @return [Array<Types::TelemetrySample>]
    #
    # @!attribute [rw] signal_details
    #   Fields specific to the signal type.
    #   @return [Types::EvidenceDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Evidence AWS API Documentation
    #
    class Evidence < Struct.new(
      :started_at,
      :ended_at,
      :measurement,
      :detector,
      :source,
      :sampled_fraction,
      :top_contributors,
      :omitted_contributors,
      :telemetry_samples,
      :signal_details)
      SENSITIVE = [:top_contributors, :telemetry_samples]
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Fields specific to the signal type an evidence window was recorded
    # for.
    #
    # @note EvidenceDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of EvidenceDetails corresponding to the set member.
    #
    # @!attribute [rw] log
    #   This data type is part of Observations, which is in preview release
    #   for Amazon CloudWatch Omni and is subject to change.
    #
    #   Fields specific to a log anomaly's evidence window.
    #   @return [Types::LogEvidenceDetails]
    #
    # @!attribute [rw] metric
    #   This data type is part of Observations, which is in preview release
    #   for Amazon CloudWatch Omni and is subject to change.
    #
    #   Fields specific to a metric anomaly's evidence window. At most one
    #   member is present, matching the family of detector that raised the
    #   occurrence; a plain deviation carries none of them and relies on
    #   `measurement` alone.
    #   @return [Types::MetricEvidenceDetails]
    #
    # @!attribute [rw] trace
    #   This data type is part of Observations, which is in preview release
    #   for Amazon CloudWatch Omni and is subject to change.
    #
    #   Fields specific to a trace anomaly's evidence window.
    #   @return [Types::TraceEvidenceDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvidenceDetails AWS API Documentation
    #
    class EvidenceDetails < Struct.new(
      :log,
      :metric,
      :trace,
      :unknown)
      SENSITIVE = [:log, :metric, :trace]
      include Aws::Structure
      include Aws::Structure::Union

      class Log < EvidenceDetails; end
      class Metric < EvidenceDetails; end
      class Trace < EvidenceDetails; end
      class Unknown < EvidenceDetails; end
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # What was measured in an evidence window, and how it compared to the
    # expectation learned for it.
    #
    # @!attribute [rw] quantity
    #   What was measured. Absent on a metric anomaly, where the anomaly
    #   itself already names the metric.
    #   @return [String]
    #
    # @!attribute [rw] statistic
    #   How the quantity was aggregated, as a CloudWatch statistic name —
    #   "Sum", "Average", "Maximum", "Minimum", "SampleCount" or a
    #   percentile. Absent when nothing aggregated the figure in
    #   CloudWatch's sense, as on a derived error rate or request rate.
    #   @return [String]
    #
    # @!attribute [rw] unit
    #   Unit of currentValue, expectedValue, expectedLower and
    #   expectedUpper. On a metric anomaly this is the unit CloudWatch
    #   published the metric as, so it is absent when the metric was
    #   published without one, and on a counted statistic, which has no
    #   unit.
    #   @return [String]
    #
    # @!attribute [rw] transform
    #   Transform applied before comparison. Absent when the raw value was
    #   compared.
    #   @return [String]
    #
    # @!attribute [rw] current_value
    #   The value observed in this window.
    #   @return [Float]
    #
    # @!attribute [rw] expected_value
    #   The point prediction. Absent when the detector produces a band
    #   instead.
    #   @return [Float]
    #
    # @!attribute [rw] expected_lower
    #   Lower bound of the expected range. Absent when the detector produces
    #   a point prediction instead, or bounds only the other side.
    #   @return [Float]
    #
    # @!attribute [rw] expected_upper
    #   Upper bound of the expected range. Absent when the detector produces
    #   a point prediction instead, or bounds only the other side.
    #   @return [Float]
    #
    # @!attribute [rw] threshold
    #   The value the comparison had to cross for this detector to fire, in
    #   the same unit as currentValue. Distinct from expectedLower and
    #   expectedUpper, which describe the learned normal range: a detector
    #   can fire on a boundary it chose rather than on the edge of that
    #   range. Absent whenever the band itself was the boundary, which is
    #   every anomaly but a trace one today.
    #   @return [Float]
    #
    # @!attribute [rw] sample_count
    #   How many units the figures were computed over — calls for an error
    #   rate, turns for a per-turn quantity, events for a log count, buckets
    #   for a volume drop. A rate alone cannot distinguish 5 failures in 20
    #   calls from 5 in 20,000.
    #   @return [Integer]
    #
    # @!attribute [rw] period_minutes
    #   Minutes the figures cover: the aggregation bucket width on most
    #   detectors, and the elapsed span of the episode so far on detectors
    #   that report running totals.
    #   @return [Integer]
    #
    # @!attribute [rw] baseline_is_new
    #   True when the expectation came from a newly learned, still-thin
    #   baseline, so the comparison is less reliable than usual.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/EvidenceMeasurement AWS API Documentation
    #
    class EvidenceMeasurement < Struct.new(
      :quantity,
      :statistic,
      :unit,
      :transform,
      :current_value,
      :expected_value,
      :expected_lower,
      :expected_upper,
      :threshold,
      :sample_count,
      :period_minutes,
      :baseline_is_new)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of running and scoring one dataset case in a run, as
    # reported with PutExperimentRunResults.
    #
    # @!attribute [rw] case_id
    #   The ID of the dataset case. Each case can appear at most once in a
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] session_id
    #   The ID of the session in which the target ran the case.
    #   @return [String]
    #
    # @!attribute [rw] execution_status
    #   The outcome of running the case against the target, before scoring.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the execution status. Required when executionStatus
    #   is TARGET\_ERROR or TIMED\_OUT, optional for NOT\_RUN, and absent
    #   for COMPLETED.
    #   @return [String]
    #
    # @!attribute [rw] turns
    #   The turns of the case, up to 50, in the order they ran.
    #   @return [Array<Types::CaseTurn>]
    #
    # @!attribute [rw] evaluators
    #   The evaluator results for the case, up to 20. Each entry refers to
    #   one of the run's evaluators.
    #   @return [Array<Types::CaseEvaluatorResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentCaseResult AWS API Documentation
    #
    class ExperimentCaseResult < Struct.new(
      :case_id,
      :session_id,
      :execution_status,
      :status_reason,
      :turns,
      :evaluators)
      SENSITIVE = []
      include Aws::Structure
    end

    # Case counts and rates for a run.
    #
    # Rates use casesTotal as the denominator once the run is COMPLETED, and
    # casesDone while it is RUNNING or STOPPING or when it is
    # DID\_NOT\_FINISH. A rate is absent when its denominator is 0.
    #
    # @!attribute [rw] cases_total
    #   The total number of cases in the run.
    #   @return [Integer]
    #
    # @!attribute [rw] cases_reported
    #   The number of cases reported so far.
    #   @return [Integer]
    #
    # @!attribute [rw] cases_done
    #   The number of cases that have reached a final status.
    #   @return [Integer]
    #
    # @!attribute [rw] passed
    #   The number of cases with status PASSED.
    #   @return [Integer]
    #
    # @!attribute [rw] failed
    #   The number of cases with status FAILED.
    #   @return [Integer]
    #
    # @!attribute [rw] completed
    #   The number of cases with status COMPLETED.
    #   @return [Integer]
    #
    # @!attribute [rw] target_error
    #   The number of cases with status TARGET\_ERROR.
    #   @return [Integer]
    #
    # @!attribute [rw] timed_out
    #   The number of cases with status TIMED\_OUT.
    #   @return [Integer]
    #
    # @!attribute [rw] not_scored
    #   The number of cases with status NOT\_SCORED.
    #   @return [Integer]
    #
    # @!attribute [rw] not_run
    #   The number of cases with status NOT\_RUN, including cases that were
    #   never reported.
    #   @return [Integer]
    #
    # @!attribute [rw] pass_rate
    #   The share of cases that passed, from 0 to 1. Present only for runs
    #   with a rule.
    #   @return [Float]
    #
    # @!attribute [rw] not_scored_rate
    #   The share of cases with no score, from 0 to 1.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentCaseSummary AWS API Documentation
    #
    class ExperimentCaseSummary < Struct.new(
      :cases_total,
      :cases_reported,
      :cases_done,
      :passed,
      :failed,
      :completed,
      :target_error,
      :timed_out,
      :not_scored,
      :not_run,
      :pass_rate,
      :not_scored_rate)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an experiment's type. Set exactly one member,
    # matching experimentType.
    #
    # @note ExperimentConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ExperimentConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ExperimentConfig corresponding to the set member.
    #
    # @!attribute [rw] dataset
    #   The configuration of a DATASET experiment.
    #   @return [Types::DatasetExperimentConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentConfig AWS API Documentation
    #
    class ExperimentConfig < Struct.new(
      :dataset,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Dataset < ExperimentConfig; end
      class Unknown < ExperimentConfig; end
    end

    # Detailed information about an experiment.
    #
    # @!attribute [rw] experiment_id
    #   The ID of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] experiment_arn
    #   The ARN of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   What the experiment tests.
    #   @return [Types::ExperimentTarget]
    #
    # @!attribute [rw] experiment_type
    #   The type of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] experiment_config
    #   The configuration for the experiment's type.
    #   @return [Types::ExperimentConfig]
    #
    # @!attribute [rw] run_count
    #   The number of runs of the experiment, including live control runs.
    #   @return [Integer]
    #
    # @!attribute [rw] target_run_count
    #   The number of runs of the experiment, excluding live control runs,
    #   which share the number of their target run.
    #   @return [Integer]
    #
    # @!attribute [rw] latest_run
    #   The most recently started run, including its verdict when it has a
    #   rule.
    #   @return [Types::ExperimentRunSummary]
    #
    # @!attribute [rw] baseline_run_id
    #   The ID of the run chosen as the experiment's baseline with
    #   UpdateExperiment. Always a COMPLETED target run, never a live
    #   control run. Absent when no baseline is set; deleting that run
    #   clears it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time when the experiment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time when the experiment was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentDetails AWS API Documentation
    #
    class ExperimentDetails < Struct.new(
      :experiment_id,
      :experiment_arn,
      :name,
      :description,
      :target,
      :experiment_type,
      :experiment_config,
      :run_count,
      :target_run_count,
      :latest_run,
      :baseline_run_id,
      :created_at,
      :updated_at)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # An evaluator that a run is scored with.
    #
    # @!attribute [rw] evaluator_id
    #   The ID of the evaluator, unique among the run's evaluators. The
    #   run's rule and case results refer to the evaluator by this ID.
    #   @return [String]
    #
    # @!attribute [rw] rating_scale
    #   The kind of result the evaluator produces. Must be NUMERIC when the
    #   run's rule has an evaluatorAverage gate on this evaluator. When
    #   set, a case criterion's threshold must match it: minScore or
    #   maxScore for NUMERIC, passLabels for CATEGORICAL.
    #   @return [String]
    #
    # @!attribute [rw] score_direction
    #   Whether a higher or a lower score is better for the evaluator. The
    #   default is HIGHER\_IS\_BETTER. A case criterion and an
    #   evaluatorAverage gate on this evaluator must follow it: minScore and
    #   min for HIGHER\_IS\_BETTER, maxScore and max for LOWER\_IS\_BETTER.
    #   When the run is compared with a control, a score that moves the
    #   other way counts as a regression. Not valid when ratingScale is
    #   CATEGORICAL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentEvaluator AWS API Documentation
    #
    class ExperimentEvaluator < Struct.new(
      :evaluator_id,
      :rating_scale,
      :score_direction)
      SENSITIVE = []
      include Aws::Structure
    end

    # The tool or system that runs a reported run's cases and reports their
    # results.
    #
    # @!attribute [rw] kind
    #   The kind of producer.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the producer, from 1 to 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the producer, from 1 to 64 characters.
    #   @return [String]
    #
    # @!attribute [rw] external_id
    #   The ID of the job in the producing system, such as a CI run ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentProducer AWS API Documentation
    #
    class ExperimentProducer < Struct.new(
      :kind,
      :name,
      :version,
      :external_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The pass criteria for a run, set on StartExperimentRun or on the
    # PutExperimentRunResults call that creates the run.
    #
    # A case passes when every case criterion holds; the run passes when
    # every gate holds.
    #
    # @!attribute [rw] source
    #   The origin of the rule. Informational only; it does not change how
    #   the rule is applied.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the rule, from 1 to 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] case_criteria
    #   The conditions each case must meet to pass, up to 20. May be empty
    #   when the rule gates only on run-level metrics.
    #   @return [Array<Types::CaseCriterion>]
    #
    # @!attribute [rw] gates
    #   The run-level checks the run must meet to pass, from 1 to 20.
    #   @return [Array<Types::RunGate>]
    #
    # @!attribute [rw] content_hash
    #   A SHA-256 hash of the rule's caseCriteria and gates, in the form
    #   sha256:&lt;64 hex digits&gt;. Output only; ignored on input. Member
    #   order and explicit default values do not affect the hash; list order
    #   does.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentRule AWS API Documentation
    #
    class ExperimentRule < Struct.new(
      :source,
      :name,
      :case_criteria,
      :gates,
      :content_hash)
      SENSITIVE = []
      include Aws::Structure
    end

    # The dataset a run tested. Runs of one experiment can test different
    # datasets.
    #
    # @!attribute [rw] source
    #   Where the dataset comes from.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The ID of the dataset, from 1 to 256 characters. Required for
    #   AGENTCORE datasets. FILE and OTHER datasets require an id or a name
    #   (DATASET\_ID\_REQUIRED).
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the dataset, from 1 to 256 characters. FILE and OTHER
    #   datasets require an id or a name.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the dataset. For AGENTCORE datasets, a published
    #   version number. Required for hosted runs (FIELD\_REQUIRED without
    #   it), and DRAFT is rejected. Optional and informational for reported
    #   runs.
    #   @return [String]
    #
    # @!attribute [rw] case_count
    #   The number of cases the run will report. Cases that are never
    #   reported count as not run. Output only for hosted runs.
    #   @return [Integer]
    #
    # @!attribute [rw] content_hash
    #   A SHA-256 hash of the dataset's content, in the form sha256:&lt;64
    #   hex digits&gt;. Output only for hosted runs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentRunDataset AWS API Documentation
    #
    class ExperimentRunDataset < Struct.new(
      :source,
      :id,
      :name,
      :version,
      :case_count,
      :content_hash)
      SENSITIVE = []
      include Aws::Structure
    end

    # Detailed information about a run of an experiment.
    #
    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   Whether the run is reported by the caller's code or hosted by the
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the run.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why the run did not finish. Present when status is DID\_NOT\_FINISH.
    #   @return [String]
    #
    # @!attribute [rw] status_detail
    #   Additional detail about the status: the StopExperimentRun detail, or
    #   for RUNNER\_FAILED, the AgentCore error details as one string of up
    #   to 1,000 characters.
    #   @return [String]
    #
    # @!attribute [rw] producer
    #   The producer that reports the run. Reported runs only.
    #   @return [Types::ExperimentProducer]
    #
    # @!attribute [rw] producer_principal
    #   The IAM principal that started the run, without the session name.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The version of the experiment's target that the run tested, as
    #   given when the run was started or created.
    #   @return [Types::TargetConfig]
    #
    # @!attribute [rw] control
    #   What the run is compared against, as given.
    #   @return [Types::ControlSource]
    #
    # @!attribute [rw] control_run_id
    #   The ID of the run this run is compared with, resolved when the run
    #   starts: either the live control run or the earlier run.
    #   @return [String]
    #
    # @!attribute [rw] role
    #   The role of the run: TARGET, or CONTROL for a live control run.
    #   @return [String]
    #
    # @!attribute [rw] target_run_id
    #   For a CONTROL run, the ID of the run it is the control for.
    #   @return [String]
    #
    # @!attribute [rw] dataset
    #   The dataset the run tested.
    #   @return [Types::ExperimentRunDataset]
    #
    # @!attribute [rw] evaluators
    #   The evaluators the run is scored with, as given to
    #   StartExperimentRun for hosted runs or to the creating
    #   PutExperimentRunResults call for reported runs.
    #   @return [Array<Types::ExperimentEvaluator>]
    #
    # @!attribute [rw] rule
    #   The rule the run is checked against, as given to StartExperimentRun
    #   for hosted runs or to the creating PutExperimentRunResults call for
    #   reported runs. Absent when the run has no rule, in which case the
    #   run has no verdict.
    #   @return [Types::ExperimentRule]
    #
    # @!attribute [rw] metadata
    #   Key-value facts about what the run tested, as given when the run was
    #   created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] description
    #   The description of the run, as given to StartExperimentRun for
    #   hosted runs or to the creating PutExperimentRunResults call for
    #   reported runs. Absent when none was given.
    #   @return [String]
    #
    # @!attribute [rw] trace_stats
    #   Statistics from the agent's spans for the run, read after the run
    #   ended. Present once collection has started, which happens for a run
    #   that ends while its experiment has collectTraceStats enabled. Absent
    #   otherwise, including while the run is open.
    #   @return [Types::RunTraceStats]
    #
    # @!attribute [rw] batch_evaluation
    #   The progress of the hosted run's batch evaluation. Hosted runs
    #   only.
    #   @return [Types::BatchEvaluationProgress]
    #
    # @!attribute [rw] summary
    #   Case counts and rates for the run. Updated live for reported runs;
    #   for hosted runs, filled in when the AgentCore batch evaluation
    #   finishes.
    #   @return [Types::ExperimentCaseSummary]
    #
    # @!attribute [rw] metrics
    #   Statistics for each of the run's evaluators.
    #   @return [Array<Types::EvaluatorMetric>]
    #
    # @!attribute [rw] case_records_written
    #   The number of case records written, across every attempt and
    #   revision.
    #   @return [Integer]
    #
    # @!attribute [rw] verdict
    #   The verdict of the run. Present only for runs with a rule, once the
    #   run has ended.
    #   @return [String]
    #
    # @!attribute [rw] verdict_reason_code
    #   The reason for the run's verdict.
    #   @return [String]
    #
    # @!attribute [rw] verdict_reason
    #   A readable explanation of verdictReasonCode, such as "pass rate 82%
    #   (required 90%)".
    #   @return [String]
    #
    # @!attribute [rw] checks
    #   The result of checking each of the rule's gates.
    #   @return [Array<Types::VerdictCheck>]
    #
    # @!attribute [rw] created_at
    #   The time when the run was created.
    #   @return [Time]
    #
    # @!attribute [rw] started_at
    #   The time when the run started. For reported runs, the declared
    #   run.startedAt, or createdAt if none was declared. For hosted runs,
    #   the time when the batch evaluation was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The time when the run ended.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time when the run was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentRunDetails AWS API Documentation
    #
    class ExperimentRunDetails < Struct.new(
      :experiment_id,
      :run_id,
      :source,
      :status,
      :status_reason,
      :status_detail,
      :producer,
      :producer_principal,
      :target,
      :control,
      :control_run_id,
      :role,
      :target_run_id,
      :dataset,
      :evaluators,
      :rule,
      :metadata,
      :description,
      :trace_stats,
      :batch_evaluation,
      :summary,
      :metrics,
      :case_records_written,
      :verdict,
      :verdict_reason_code,
      :verdict_reason,
      :checks,
      :created_at,
      :started_at,
      :completed_at,
      :updated_at)
      SENSITIVE = [:status_detail, :metadata, :description]
      include Aws::Structure
    end

    # Summary of a run, as returned by ListExperimentRuns. Call
    # GetExperimentRun for the full run.
    #
    # @!attribute [rw] run_id
    #   The ID of the run.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   Whether the run is reported by the caller's code or hosted by the
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the run.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why the run did not finish. Present when status is DID\_NOT\_FINISH.
    #   @return [String]
    #
    # @!attribute [rw] producer_kind
    #   The kind of producer that reports the run. Reported runs only.
    #   @return [String]
    #
    # @!attribute [rw] target_version
    #   The version of the run's target.
    #   @return [String]
    #
    # @!attribute [rw] dataset_source
    #   The source of the run's dataset. FILE and OTHER datasets might have
    #   only a name, without an ID.
    #   @return [String]
    #
    # @!attribute [rw] dataset_id
    #   The ID of the run's dataset.
    #   @return [String]
    #
    # @!attribute [rw] dataset_name
    #   The name of the run's dataset.
    #   @return [String]
    #
    # @!attribute [rw] dataset_version
    #   The version of the run's dataset.
    #   @return [String]
    #
    # @!attribute [rw] rule_name
    #   The name of the run's rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_content_hash
    #   The contentHash of the run's rule. Runs with equal hashes have the
    #   same case criteria and gates.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   Key-value facts about what the run tested.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] description
    #   The description of the run.
    #   @return [String]
    #
    # @!attribute [rw] trace_stats
    #   The trace stats of the run. Absent on an experiment's latestRun.
    #   @return [Types::RunTraceStats]
    #
    # @!attribute [rw] verdict
    #   The verdict of the run. Present only for runs with a rule, once the
    #   run has ended.
    #   @return [String]
    #
    # @!attribute [rw] verdict_reason_code
    #   The reason for the run's verdict.
    #   @return [String]
    #
    # @!attribute [rw] verdict_reason
    #   A readable explanation of verdictReasonCode, such as "pass rate 82%
    #   (required 90%)".
    #   @return [String]
    #
    # @!attribute [rw] pass_rate
    #   The share of the run's cases that passed, from 0 to 1. Runs with a
    #   rule only.
    #   @return [Float]
    #
    # @!attribute [rw] control_pass_rate
    #   The control's pass rate under this run's caseCriteria, set when
    #   the run ends.
    #   @return [Float]
    #
    # @!attribute [rw] role
    #   The role of the run: TARGET, or CONTROL for a live control run.
    #   @return [String]
    #
    # @!attribute [rw] control_run_id
    #   The ID of the run this run is compared with.
    #   @return [String]
    #
    # @!attribute [rw] cases_total
    #   The total number of cases in the run.
    #   @return [Integer]
    #
    # @!attribute [rw] passed
    #   The number of cases that passed.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   The time when the run was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The time when the run ended.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentRunSummary AWS API Documentation
    #
    class ExperimentRunSummary < Struct.new(
      :run_id,
      :source,
      :status,
      :status_reason,
      :producer_kind,
      :target_version,
      :dataset_source,
      :dataset_id,
      :dataset_name,
      :dataset_version,
      :rule_name,
      :rule_content_hash,
      :metadata,
      :description,
      :trace_stats,
      :verdict,
      :verdict_reason_code,
      :verdict_reason,
      :pass_rate,
      :control_pass_rate,
      :role,
      :control_run_id,
      :cases_total,
      :passed,
      :created_at,
      :completed_at)
      SENSITIVE = [:metadata, :description]
      include Aws::Structure
    end

    # Summary of an experiment, as returned by ListExperiments. Call
    # GetExperiment for the full experiment.
    #
    # @!attribute [rw] experiment_id
    #   The ID of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] experiment_arn
    #   The ARN of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   What the experiment tests.
    #   @return [Types::ExperimentTarget]
    #
    # @!attribute [rw] experiment_type
    #   The type of the experiment.
    #   @return [String]
    #
    # @!attribute [rw] experiment_config
    #   The configuration for the experiment's type.
    #   @return [Types::ExperimentConfig]
    #
    # @!attribute [rw] run_count
    #   The number of runs of the experiment, including live control runs.
    #   @return [Integer]
    #
    # @!attribute [rw] target_run_count
    #   The number of runs of the experiment, excluding live control runs,
    #   which share the number of their target run.
    #   @return [Integer]
    #
    # @!attribute [rw] latest_run
    #   The most recently started run, including its verdict when it has a
    #   rule.
    #   @return [Types::ExperimentRunSummary]
    #
    # @!attribute [rw] baseline_run_id
    #   The ID of the run chosen as the experiment's baseline with
    #   UpdateExperiment. Always a COMPLETED target run, never a live
    #   control run. Absent when no baseline is set; deleting that run
    #   clears it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time when the experiment was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentSummary AWS API Documentation
    #
    class ExperimentSummary < Struct.new(
      :experiment_id,
      :experiment_arn,
      :name,
      :target,
      :experiment_type,
      :experiment_config,
      :run_count,
      :target_run_count,
      :latest_run,
      :baseline_run_id,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The target that an experiment tests. Each run specifies the version of
    # the target it tests.
    #
    # @!attribute [rw] name
    #   A display name for the target.
    #   @return [String]
    #
    # @!attribute [rw] service_name
    #   The service.name of the target's spans. Copied, with environment,
    #   into every case and run record. Control characters, apostrophes and
    #   backslashes are not allowed, because this value and environment are
    #   matched against span attributes and interpolated into telemetry
    #   query filters.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The environment the target runs in, for example beta or prod.
    #   Copied, with serviceName, into every case and run record.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The kind of target and its identity. Cannot be changed after the
    #   experiment is created.
    #   @return [Types::TargetDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ExperimentTarget AWS API Documentation
    #
    class ExperimentTarget < Struct.new(
      :name,
      :service_name,
      :environment,
      :definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # A telemetry field available for use in query expressions.
    #
    # @!attribute [rw] name
    #   The name of the field. Field names are case-sensitive and must be
    #   used exactly as returned when referencing them in query expressions.
    #   @return [String]
    #
    # @!attribute [rw] children
    #   Child fields nested under this field.
    #   @return [Array<Types::Field>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Field AWS API Documentation
    #
    class Field < Struct.new(
      :name,
      :children)
      SENSITIVE = []
      include Aws::Structure
    end

    # The bound a gate's metric must meet. Specify exactly one.
    #
    # @note GateBound is a union - when making an API calls you must set exactly one of the members.
    #
    # @note GateBound is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of GateBound corresponding to the set member.
    #
    # @!attribute [rw] min
    #   The minimum value of the metric. A finite number from 0 to 1 for a
    #   rate, or from -1e9 to 1e9 for an evaluator average.
    #   @return [Float]
    #
    # @!attribute [rw] max
    #   The maximum value of the metric. A finite number from 0 to 1.
    #   @return [Float]
    #
    # @!attribute [rw] vs_control
    #   A bound relative to the control's value of the same metric, both
    #   over the cases both runs have: passRate and notScoredRate judged by
    #   the rule's criteria on the evaluators both runs have,
    #   evaluatorAverage over the cases both runs scored on it. A check with
    #   nothing to compare (an evaluator the control doesn't have, or no
    #   such cases) is skipped and left out of the checks. Not valid on
    #   regressedCases, fixedCases, regressedScores or unpairedCaseRate,
    #   which already compare with the control (RULE\_BOUND\_INVALID).
    #   Requires a control (RULE\_CONTROL\_REQUIRED).
    #   @return [Types::ControlBound]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GateBound AWS API Documentation
    #
    class GateBound < Struct.new(
      :min,
      :max,
      :vs_control,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Min < GateBound; end
      class Max < GateBound; end
      class VsControl < GateBound; end
      class Unknown < GateBound; end
    end

    # @!attribute [rw] grant_id
    #   The ID of the access grant to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAccessGrantInput AWS API Documentation
    #
    class GetAccessGrantInput < Struct.new(
      :grant_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_grant
    #   The full details of the access grant.
    #   @return [Types::AccessGrant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAccessGrantOutput AWS API Documentation
    #
    class GetAccessGrantOutput < Struct.new(
      :access_grant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The unique ID of the access profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAccessProfileInput AWS API Documentation
    #
    class GetAccessProfileInput < Struct.new(
      :space_id,
      :profile_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_profile
    #   The access profile.
    #   @return [Types::AccessProfile]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAccessProfileOutput AWS API Documentation
    #
    class GetAccessProfileOutput < Struct.new(
      :access_profile)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] alert_id
    #   The alert to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAlertInput AWS API Documentation
    #
    class GetAlertInput < Struct.new(
      :space_id,
      :alert_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] alert
    #   The full alert entity.
    #   @return [Types::Alert]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetAlertOutput AWS API Documentation
    #
    class GetAlertOutput < Struct.new(
      :alert)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for retrieving a slice of the context graph.
    #
    # @!attribute [rw] node_filters
    #   Criteria restricting which nodes are returned.
    #   @return [Types::NodeFilters]
    #
    # @!attribute [rw] edge_filters
    #   Criteria restricting which edges are returned.
    #   @return [Types::EdgeFilters]
    #
    # @!attribute [rw] start_time
    #   Start of the time range (UTC), inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   End of the time range (UTC), inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] depth
    #   How many hops to traverse out from the nodes matched by nodeFilters.
    #   0 returns only the matched nodes themselves.
    #   @return [Integer]
    #
    # @!attribute [rw] max_results
    #   The maximum number of nodes to return in a single page.
    #   @return [Integer]
    #
    # @!attribute [rw] max_edges_per_node
    #   The maximum number of edges to return per node, bounding the fan-out
    #   of a densely connected node.
    #   @return [Integer]
    #
    # @!attribute [rw] include_metadata
    #   Whether to return the metadata block, semantics included, on each
    #   node and edge. Off by default because it costs an extra lookup per
    #   returned node.
    #   @return [Boolean]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous response, to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetContextGraphInput AWS API Documentation
    #
    class GetContextGraphInput < Struct.new(
      :node_filters,
      :edge_filters,
      :start_time,
      :end_time,
      :depth,
      :max_results,
      :max_edges_per_node,
      :include_metadata,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing the requested slice of the context graph.
    #
    # @!attribute [rw] nodes
    #   The page of nodes matching the request. This is the paginated
    #   collection.
    #   @return [Array<Types::Node>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page; absent when there are no more
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetContextGraphOutput AWS API Documentation
    #
    class GetContextGraphOutput < Struct.new(
      :nodes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] grant_id
    #   The ID of the access grant to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainAccessGrantForOrganizationInput AWS API Documentation
    #
    class GetDomainAccessGrantForOrganizationInput < Struct.new(
      :grant_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_grant
    #   The retrieved organization access grant.
    #   @return [Types::OrganizationAccessGrant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainAccessGrantForOrganizationOutput AWS API Documentation
    #
    class GetDomainAccessGrantForOrganizationOutput < Struct.new(
      :access_grant)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The ID of the organization domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainForOrganizationInput AWS API Documentation
    #
    class GetDomainForOrganizationInput < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] organization_domain
    #   The details of the organization domain.
    #   @return [Types::OrganizationDomain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainForOrganizationOutput AWS API Documentation
    #
    class GetDomainForOrganizationOutput < Struct.new(
      :organization_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique ID of the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainInput AWS API Documentation
    #
    class GetDomainInput < Struct.new(
      :domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain
    #   The details of the domain.
    #   @return [Types::Domain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetDomainOutput AWS API Documentation
    #
    class GetDomainOutput < Struct.new(
      :domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetExperimentInput AWS API Documentation
    #
    class GetExperimentInput < Struct.new(
      :experiment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment
    #   The details of the experiment, including its run count and latest
    #   run.
    #   @return [Types::ExperimentDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetExperimentOutput AWS API Documentation
    #
    class GetExperimentOutput < Struct.new(
      :experiment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetExperimentRunInput AWS API Documentation
    #
    class GetExperimentRunInput < Struct.new(
      :experiment_id,
      :run_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] run
    #   The details of the run in its current state.
    #   @return [Types::ExperimentRunDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetExperimentRunOutput AWS API Documentation
    #
    class GetExperimentRunOutput < Struct.new(
      :run)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for retrieving a single integration.
    #
    # @!attribute [rw] identifier
    #   Identifies the integration to return — exactly one of integrationId,
    #   integrationArn, or integrationName.
    #   @return [Types::IntegrationIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetIntegrationInput AWS API Documentation
    #
    class GetIntegrationInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing the requested integration.
    #
    # @!attribute [rw] integration
    #   The details of the requested integration.
    #   @return [Types::Integration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetIntegrationOutput AWS API Documentation
    #
    class GetIntegrationOutput < Struct.new(
      :integration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for retrieving the intelligence configuration of the
    # calling account.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetIntelligenceConfigurationInput AWS API Documentation
    #
    class GetIntelligenceConfigurationInput < Aws::EmptyStructure; end

    # The intelligence configuration for the calling account.
    #
    # @!attribute [rw] account_id
    #   The AWS account ID this configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] intelligence_enabled
    #   Whether Observations, which detects anomalies and correlates them
    #   into observations, is enabled for the account. It is false when the
    #   account has not enabled it.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   The currently active KMS key ARN for customer-managed encryption, if
    #   configured.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   ISO-8601 timestamp of the last update.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   ISO-8601 timestamp of initial creation.
    #   @return [Time]
    #
    # @!attribute [rw] notification_targets
    #   The destinations Intelligence notifications are sent to. Every entry
    #   carries its service-assigned targetId.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::IntelligenceNotificationTargetEntry>]
    #
    # @!attribute [rw] auto_investigations
    #   The automatic-investigation entries for the account in this Region.
    #   Absent or empty means automatic investigations are off.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::AutoInvestigationEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetIntelligenceConfigurationOutput AWS API Documentation
    #
    class GetIntelligenceConfigurationOutput < Struct.new(
      :account_id,
      :intelligence_enabled,
      :kms_key_arn,
      :updated_at,
      :created_at,
      :notification_targets,
      :auto_investigations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The id of the lookup table whose content to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetLookupDataRequest AWS API Documentation
    #
    class GetLookupDataRequest < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rows
    #   The content of the lookup table in CSV: a header record of the
    #   column names, then one record per row.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetLookupDataResponse AWS API Documentation
    #
    class GetLookupDataResponse < Struct.new(
      :rows)
      SENSITIVE = [:rows]
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The id of the lookup table to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetLookupRequest AWS API Documentation
    #
    class GetLookupRequest < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] columns
    #   The column names, in header order.
    #   @return [Array<String>]
    #
    # @!attribute [rw] row_count
    #   The number of data rows, excluding the CSV header record.
    #   @return [Integer]
    #
    # @!attribute [rw] size_bytes
    #   The size in bytes of the CSV content the table was last written
    #   from.
    #   @return [Integer]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of the customer managed KMS key the lookup table's content
    #   is encrypted with, if one was supplied when the table was created.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the lookup table was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the lookup table's content was last written.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetLookupResponse AWS API Documentation
    #
    class GetLookupResponse < Struct.new(
      :name,
      :arn,
      :description,
      :columns,
      :row_count,
      :size_bytes,
      :kms_key_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] dashboard_id
    #   The unique ID of the dashboard.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetOmniDashboardInput AWS API Documentation
    #
    class GetOmniDashboardInput < Struct.new(
      :space_id,
      :dashboard_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] omni_dashboard
    #   The dashboard.
    #   @return [Types::OmniDashboard]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetOmniDashboardOutput AWS API Documentation
    #
    class GetOmniDashboardOutput < Struct.new(
      :omni_dashboard)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The identifier of the SLO to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetOmniSloInput AWS API Documentation
    #
    class GetOmniSloInput < Struct.new(
      :space_id,
      :slo_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] slo
    #   The full SLO entity, including its current state.
    #   @return [Types::OmniSlo]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetOmniSloOutput AWS API Documentation
    #
    class GetOmniSloOutput < Struct.new(
      :slo)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context
    #   Context for credential resolution.
    #   @return [Types::SpaceCredentialRequestContext]
    #
    # @!attribute [rw] credential_type
    #   Selects which member-account credential to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceCredentialsForOrganizationInput AWS API Documentation
    #
    class GetSpaceCredentialsForOrganizationInput < Struct.new(
      :context,
      :credential_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credentials
    #   The temporary AWS credentials for the space.
    #   @return [Types::AwsCredentials]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceCredentialsForOrganizationOutput AWS API Documentation
    #
    class GetSpaceCredentialsForOrganizationOutput < Struct.new(
      :credentials)
      SENSITIVE = [:credentials]
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space to return credentials for.
    #   @return [String]
    #
    # @!attribute [rw] target_scopes
    #   The actions to include in the credentials, grouped by service.
    #   @return [Array<Types::DataAccessTarget>]
    #
    # @!attribute [rw] duration_seconds
    #   The lifetime of the credentials, in seconds. Defaults to 3600.
    #   @return [Integer]
    #
    # @!attribute [rw] audit_context
    #   Caller-supplied key-value pairs that are recorded for auditing. They
    #   do not affect authorization or the permissions of the credentials.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceDataAccessInput AWS API Documentation
    #
    class GetSpaceDataAccessInput < Struct.new(
      :space_id,
      :target_scopes,
      :duration_seconds,
      :audit_context)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] credentials
    #   The temporary AWS credentials for the space.
    #   @return [Types::AwsCredentials]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceDataAccessOutput AWS API Documentation
    #
    class GetSpaceDataAccessOutput < Struct.new(
      :credentials)
      SENSITIVE = [:credentials]
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceInput AWS API Documentation
    #
    class GetSpaceInput < Struct.new(
      :space_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space
    #   The details of the space.
    #   @return [Types::Space]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetSpaceOutput AWS API Documentation
    #
    class GetSpaceOutput < Struct.new(
      :space)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] query_id
    #   The unique ID of the query.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of result rows to return per page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetTelemetryQueryResultsRequest AWS API Documentation
    #
    class GetTelemetryQueryResultsRequest < Struct.new(
      :query_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The current execution status of the query.
    #   @return [String]
    #
    # @!attribute [rw] rows
    #   The result rows returned by the query.
    #   @return [Array<Hash<String,String>>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @!attribute [rw] statistics
    #   Statistics about the query execution.
    #   @return [Types::QueryStatistics]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetTelemetryQueryResultsResponse AWS API Documentation
    #
    class GetTelemetryQueryResultsResponse < Struct.new(
      :status,
      :rows,
      :next_token,
      :statistics)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetViewRequest AWS API Documentation
    #
    class GetViewRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The ownership category of the view.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the view.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The SQL query that defines the view.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the view was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the view was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] arn
    #   The ARN of the view.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/GetViewResponse AWS API Documentation
    #
    class GetViewResponse < Struct.new(
      :name,
      :type,
      :description,
      :definition,
      :created_at,
      :updated_at,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service target reached over HTTPS.
    #
    # @!attribute [rw] base_url
    #   The base URL of the service. Must use https:// and cannot include
    #   userinfo, a query, or a fragment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/HttpsEndpointDefinition AWS API Documentation
    #
    class HttpsEndpointDefinition < Struct.new(
      :base_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # A URL of the experiment's HTTPS service.
    #
    # @!attribute [rw] url
    #   The URL of the service that the run tests. Userinfo and the query
    #   string are removed when it is stored.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The build or release deployed at url.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/HttpsEndpointTarget AWS API Documentation
    #
    class HttpsEndpointTarget < Struct.new(
      :url,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity Center specific configuration.
    #
    # @!attribute [rw] identity_center_instance_arn
    #   Identity Center instance ARN
    #   @return [String]
    #
    # @!attribute [rw] cross_region_configuration
    #   Cross-Region Identity Center access for Spaces in this domain.
    #   @return [Types::IdentityCenterCrossRegionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IdentityCenterConfiguration AWS API Documentation
    #
    class IdentityCenterConfiguration < Struct.new(
      :identity_center_instance_arn,
      :cross_region_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Cross-Region Identity Center settings for Spaces in a domain.
    #
    # @!attribute [rw] enabled
    #   Whether Spaces in this domain may use Identity Center in a different
    #   Region.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IdentityCenterCrossRegionConfiguration AWS API Documentation
    #
    class IdentityCenterCrossRegionConfiguration < Struct.new(
      :enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity provider configuration for domain authentication. Contains
    # provider-specific configuration blocks.
    #
    # @!attribute [rw] identity_center_configuration
    #   Identity Center configuration. Required when identityProviders
    #   includes IDC.
    #   @return [Types::IdentityCenterConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IdentityProviderConfiguration AWS API Documentation
    #
    class IdentityProviderConfiguration < Struct.new(
      :identity_center_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connection between CloudWatch and an external system — such as a
    # source of telemetry or configuration data, a messaging destination, or
    # a model provider.
    #
    # @!attribute [rw] integration_id
    #   The unique identifier of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_type
    #   The type of external system that an integration connects to, such as
    #   a source of configuration data, a messaging destination, or a model
    #   provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The customer-provided name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current lifecycle state of an integration.
    #   @return [String]
    #
    # @!attribute [rw] auth_type
    #   The authentication method that an integration uses to connect to its
    #   external system.
    #   @return [String]
    #
    # @!attribute [rw] credential_arn
    #   The Amazon Resource Name (ARN) of the secret that stores the
    #   integration's credentials.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that CloudWatch
    #   assumes to access the external system.
    #   @return [String]
    #
    # @!attribute [rw] integration_attributes
    #   Provider-specific key/value attributes that configure the
    #   integration.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] authorization_url
    #   The URL the customer visits to authorize the integration. Present
    #   while an OAuth authorization is pending.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A human-readable description of why the integration is in an ERROR
    #   or FAILED state. Present only when the integration has failed.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the integration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the integration was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] scope
    #   Whether this integration is account-scoped (ACCOUNT,
    #   customer-created) or organization-scoped (ORGANIZATION, created by
    #   an org-enablement rule). Absent on legacy records is treated as
    #   ACCOUNT.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Integration AWS API Documentation
    #
    class Integration < Struct.new(
      :integration_id,
      :integration_arn,
      :integration_type,
      :name,
      :status,
      :auth_type,
      :credential_arn,
      :role_arn,
      :integration_attributes,
      :authorization_url,
      :error_message,
      :created_at,
      :updated_at,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # The credential that an integration uses to authenticate with its
    # external system. Exactly one member is set, matching the
    # integration's authentication type.
    #
    # @note IntegrationCredential is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] oauth_code_credential
    #   Credentials for an OAuth 2.0 authorization-code grant.
    #   @return [Types::OAuthCodeCredential]
    #
    # @!attribute [rw] oauth_client_credential
    #   Credentials for an OAuth 2.0 client-credentials grant.
    #   @return [Types::OAuthClientCredential]
    #
    # @!attribute [rw] api_key_credential
    #   An API key credential.
    #   @return [Types::ApiKeyCredential]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntegrationCredential AWS API Documentation
    #
    class IntegrationCredential < Struct.new(
      :oauth_code_credential,
      :oauth_client_credential,
      :api_key_credential,
      :unknown)
      SENSITIVE = [:oauth_code_credential, :oauth_client_credential, :api_key_credential]
      include Aws::Structure
      include Aws::Structure::Union

      class OauthCodeCredential < IntegrationCredential; end
      class OauthClientCredential < IntegrationCredential; end
      class ApiKeyCredential < IntegrationCredential; end
      class Unknown < IntegrationCredential; end
    end

    # Identifies a single integration by exactly one of its unique keys: the
    # integration id, the integration ARN, or the integration name.
    #
    # @note IntegrationIdentifier is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] integration_id
    #   The unique identifier of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_name
    #   The name of the integration; unique within the account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntegrationIdentifier AWS API Documentation
    #
    class IntegrationIdentifier < Struct.new(
      :integration_id,
      :integration_arn,
      :integration_name,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class IntegrationId < IntegrationIdentifier; end
      class IntegrationArn < IntegrationIdentifier; end
      class IntegrationName < IntegrationIdentifier; end
      class Unknown < IntegrationIdentifier; end
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # The routing filter of a notification target, a list of services and a
    # minimum severity. An observation reaches the target only when the
    # service list is empty or absent or the observation names a listed
    # service, and the minimum is absent or the observation's severity is
    # at or above it. An absent filter, or a filter with neither member set,
    # places no restriction on the target. Any other member is rejected.
    #
    # @!attribute [rw] services
    #   The services whose observations reach this target. The observation
    #   reaches the target when any of its affected service names equals a
    #   listed name, ignoring case. An observation can name several
    #   services, and one match is enough. An observation with no affected
    #   services matches no list. Empty or absent means all services. Each
    #   name is 1 to 256 characters with no leading or trailing whitespace,
    #   and two names that differ only in case are rejected as duplicates.
    #   Names are stored as given and are not checked against the account's
    #   services.
    #   @return [Array<String>]
    #
    # @!attribute [rw] minimum_severity
    #   The lowest severity that reaches this target. The observation
    #   reaches the target when its severity, ranked LOW below MEDIUM below
    #   HIGH, is at or above this value. Absent means all severities. LOW
    #   has the same effect as absent.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntelligenceNotificationFilter AWS API Documentation
    #
    class IntelligenceNotificationFilter < Struct.new(
      :services,
      :minimum_severity)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A destination for Intelligence notifications.
    #
    # @!attribute [rw] type
    #   The kind of destination.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   For slack and pagerduty, the ARN of the connected integration, as
    #   returned by ListIntegrations, in the account and Region of the
    #   configuration. This is the integration ARN, not a channel or service
    #   ARN. For sns, the ARN of a standard SNS topic in the same partition
    #   and Region, in any account. At most 1011 characters, the AWS-wide
    #   ARN limit.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   Target-specific metadata. The accepted keys depend on type, and any
    #   other key is rejected with ValidationException.
    #
    #   * slack: channel (required), the Slack channel name, and channelId
    #     (optional), the Slack channel identifier. When a target is added,
    #     the service resolves the channel name to its identifier and stores
    #     it as channelId, and notifications are posted to that identifier,
    #     so renaming the channel does not break the target. A channel the
    #     integration's app cannot see is rejected. A channelId sent with a
    #     new target must identify the named channel. No other key is
    #     accepted.
    #   * pagerduty: service\_name (required), the exact, case-sensitive
    #     name of the PagerDuty service or event orchestration to page, and
    #     the optional keys serviceId (the PagerDuty service identifier),
    #     class, group, and component. No other key is accepted.
    #   * sns: absent or empty. No key is accepted.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntelligenceNotificationTarget AWS API Documentation
    #
    class IntelligenceNotificationTarget < Struct.new(
      :type,
      :arn,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # One notification target stored on the Intelligence configuration, with
    # its service-assigned identifier.
    #
    # @!attribute [rw] target_id
    #   The identifier the service assigns to the entry when it is first
    #   saved. Omit it on a new entry. To keep an existing entry, echo its
    #   targetId and its target unchanged; its filter may change. An entry
    #   whose targetId is not stored on the configuration, or whose target
    #   differs from the stored target for that targetId, is rejected.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The destination.
    #   @return [Types::IntelligenceNotificationTarget]
    #
    # @!attribute [rw] filter
    #   The routing filter that selects which notifications reach this
    #   target. Optional. The filter sent with an entry replaces the stored
    #   one, and an entry sent without filter has no filter, so to keep an
    #   existing entry's filter, send it back with the entry. Unlike
    #   target, the filter of an existing entry may change, and a change to
    #   it is a change to notificationTargets.
    #   @return [Types::IntelligenceNotificationFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntelligenceNotificationTargetEntry AWS API Documentation
    #
    class IntelligenceNotificationTargetEntry < Struct.new(
      :target_id,
      :target,
      :filter)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Time range used to scope anomaly and observation queries. The server
    # validates that end is not before start; a ValidationException is
    # returned if both are provided and end &lt; start.
    #
    # @!attribute [rw] start
    #   The inclusive start of the range.
    #   @return [Time]
    #
    # @!attribute [rw] end
    #   The inclusive end of the range.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/IntelligenceTimeRange AWS API Documentation
    #
    class IntelligenceTimeRange < Struct.new(
      :start,
      :end)
      SENSITIVE = []
      include Aws::Structure
    end

    # An unexpected error occurred while processing the request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code associated with the internal error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :error_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Key-value filter used for tags and attributes filtering. Multiple
    # KeyFilters are AND'ed. Multiple values within a single KeyFilter are
    # OR'ed. Values support pattern syntax: exact, negation (!value),
    # wildcard (*value*, value*, *value).
    #
    # @!attribute [rw] key
    #   The tag or attribute key to filter on.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to match for this key, OR'ed together. Each supports
    #   exact, negation (!value), and wildcard (*value*, value*, *value)
    #   syntax.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/KeyFilter AWS API Documentation
    #
    class KeyFilter < Struct.new(
      :key,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for the run that latestPassed selects. When empty, selects
    # the newest PASSED target run of the experiment on any endpoint.
    #
    # @!attribute [rw] endpoint_arn
    #   The ARN of an endpoint of the experiment's AgentCore runtime.
    #   Selects only runs whose target is this endpoint (TARGET\_MISMATCH
    #   otherwise).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/LatestPassedFilter AWS API Documentation
    #
    class LatestPassedFilter < Struct.new(
      :endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Filter by domain ID.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   Filter by space ID.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   Filter by principal ID.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Filter by principal type.
    #   @return [String]
    #
    # @!attribute [rw] permission
    #   Filter by permission level.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Supply the same
    #   filters used on the request that returned it. Tokens expire after 24
    #   hours.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of access grants to return per page. Defaults to
    #   100. A page can contain fewer results than this value even when more
    #   results remain; continue while nextToken is present.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAccessGrantsInput AWS API Documentation
    #
    class ListAccessGrantsInput < Struct.new(
      :domain_id,
      :space_id,
      :principal_id,
      :principal_type,
      :permission,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of access grant summaries.
    #   @return [Array<Types::AccessGrantSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAccessGrantsOutput AWS API Documentation
    #
    class ListAccessGrantsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of access profiles to return per page. Defaults
    #   to 100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAccessProfilesInput AWS API Documentation
    #
    class ListAccessProfilesInput < Struct.new(
      :space_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of access profile summaries.
    #   @return [Array<Types::AccessProfileSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAccessProfilesOutput AWS API Documentation
    #
    class ListAccessProfilesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] filter_criteria
    #   Filter criteria narrowing which alerts are returned. All members are
    #   optional; the three name/id filters are mutually exclusive.
    #   @return [Types::AlertFilterCriteria]
    #
    # @!attribute [rw] sort_by
    #   The field to sort results by.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   The order in which to sort results.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of alerts to return per page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAlertsInput AWS API Documentation
    #
    class ListAlertsInput < Struct.new(
      :space_id,
      :filter_criteria,
      :sort_by,
      :sort_order,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of alert summaries.
    #   @return [Array<Types::AlertSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAlertsOutput AWS API Documentation
    #
    class ListAlertsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input filters for the ListAnomalies operation.
    #
    # @!attribute [rw] time_range
    #   Time window to scope the anomaly search.
    #   @return [Types::IntelligenceTimeRange]
    #
    # @!attribute [rw] services
    #   Filter by service names.
    #   @return [Array<String>]
    #
    # @!attribute [rw] signal_types
    #   Filter by signal types (e.g. logs, metrics, traces).
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   Maximum number of anomalies to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous response.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   Filter by severity level. Anomaly severities are lowercase, so send
    #   "high", not "HIGH". One level only; there is no severity list and no
    #   minimum-severity filter.
    #   @return [String]
    #
    # @!attribute [rw] source_account_id
    #   Filter by the accounts that produced the signal.
    #   @return [Array<String>]
    #
    # @!attribute [rw] anomaly_ids
    #   Optional batch-get filter. When set, anomalies are fetched by ID
    #   under the caller's account. Pagination still applies: maxResults
    #   bounds the returned anomalies per page; nextToken cursors through
    #   the input ID list. An ID that does not exist, or that the caller is
    #   not permitted to read, is omitted from items; compare the IDs you
    #   requested against the IDs returned across all pages to find them.
    #
    #   anomalyIds is mutually exclusive with the other filters (timeRange,
    #   services, signalTypes, severity, sourceAccountId) — passing any of
    #   them alongside anomalyIds returns a ValidationException. Use a
    #   follow-up ListAnomalies call without anomalyIds for filtered
    #   queries.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAnomaliesInput AWS API Documentation
    #
    class ListAnomaliesInput < Struct.new(
      :time_range,
      :services,
      :signal_types,
      :max_results,
      :next_token,
      :severity,
      :source_account_id,
      :anomaly_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output of the ListAnomalies operation.
    #
    # @!attribute [rw] items
    #   The anomalies matching the request, up to maxResults.
    #   @return [Array<Types::Anomaly>]
    #
    # @!attribute [rw] next_token
    #   Opaque cursor for fetching the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListAnomaliesOutput AWS API Documentation
    #
    class ListAnomaliesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Filter by domain ID.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   Filter by principal ID.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Filter by principal type.
    #   @return [String]
    #
    # @!attribute [rw] permission
    #   Filter by permission level.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Supply the same
    #   filters used on the request that returned it. Tokens expire after 24
    #   hours.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of access grants to return per page. Defaults to
    #   100. A page can contain fewer results than this value even when more
    #   results remain; continue while nextToken is present.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListDomainAccessGrantsForOrganizationInput AWS API Documentation
    #
    class ListDomainAccessGrantsForOrganizationInput < Struct.new(
      :domain_id,
      :principal_id,
      :principal_type,
      :permission,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of organization access grant summaries.
    #   @return [Array<Types::OrganizationAccessGrantSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListDomainAccessGrantsForOrganizationOutput AWS API Documentation
    #
    class ListDomainAccessGrantsForOrganizationOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Tokens expire after 24
    #   hours.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of domains to return per page. Defaults to 100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListDomainsInput AWS API Documentation
    #
    class ListDomainsInput < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of domain summaries.
    #   @return [Array<Types::DomainSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListDomainsOutput AWS API Documentation
    #
    class ListDomainsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment to list runs for.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of runs to return in one page, from 1 to 100.
    #   Defaults to 50.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListExperimentRunsInput AWS API Documentation
    #
    class ListExperimentRunsInput < Struct.new(
      :experiment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The summaries of the experiment's runs on this page, newest first.
    #   @return [Array<Types::ExperimentRunSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListExperimentRunsOutput AWS API Documentation
    #
    class ListExperimentRunsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of experiments to return in one page, from 1 to
    #   100. Defaults to 50.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] experiment_type
    #   Filter by experiment type.
    #   @return [String]
    #
    # @!attribute [rw] target_service_name
    #   Filter by target service name.
    #   @return [String]
    #
    # @!attribute [rw] created_after
    #   Returns only experiments created after this time.
    #   @return [Time]
    #
    # @!attribute [rw] created_before
    #   Returns only experiments created before this time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListExperimentsInput AWS API Documentation
    #
    class ListExperimentsInput < Struct.new(
      :max_results,
      :next_token,
      :experiment_type,
      :target_service_name,
      :created_after,
      :created_before)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of experiment summaries on this page, newest first.
    #   @return [Array<Types::ExperimentSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListExperimentsOutput AWS API Documentation
    #
    class ListExperimentsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for listing the integrations in an account.
    #
    # @!attribute [rw] integration_type
    #   Returns only integrations of this provider type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Returns only integrations in this status.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Returns only the integration with this exact name.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous response; omit for the first page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of integrations to return in one page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListIntegrationsInput AWS API Documentation
    #
    class ListIntegrationsInput < Struct.new(
      :integration_type,
      :status,
      :name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing a page of integrations.
    #
    # @!attribute [rw] items
    #   The page of integrations.
    #   @return [Array<Types::Integration>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page; absent when there are no more
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListIntegrationsOutput AWS API Documentation
    #
    class ListIntegrationsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of lookup tables to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListLookupsRequest AWS API Documentation
    #
    class ListLookupsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of lookup table summaries.
    #   @return [Array<Types::LookupSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListLookupsResponse AWS API Documentation
    #
    class ListLookupsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for listing observations.
    #
    # @!attribute [rw] filters
    #   Criteria restricting which observations are returned.
    #   @return [Types::ObservationFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of observations to return in a single page. Valid
    #   range is 1 to 100. When omitted, the service defaults to 50.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous response, to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] observation_ids
    #   Optional batch-get filter. When set, observations are fetched by ID
    #   under the caller's account. Pagination still applies: maxResults
    #   bounds the returned observations per page; nextToken cursors through
    #   the input ID list. An ID that does not exist, or that the caller is
    #   not permitted to read, is omitted from items; compare the IDs you
    #   requested against the IDs returned across all pages to find them.
    #
    #   observationIds is mutually exclusive with filters: passing filters
    #   alongside observationIds returns a ValidationException. Use a
    #   follow-up ListObservations call without observationIds for filtered
    #   queries.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListObservationsInput AWS API Documentation
    #
    class ListObservationsInput < Struct.new(
      :filters,
      :max_results,
      :next_token,
      :observation_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response containing the matching observations.
    #
    # @!attribute [rw] items
    #   The observations matching the request, most recently updated first.
    #   @return [Array<Types::Observation>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page; absent when there are no more
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListObservationsOutput AWS API Documentation
    #
    class ListObservationsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] name_prefix
    #   Filter to dashboards whose name starts with this prefix.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of dashboards to return per page. Defaults to
    #   100. A page can contain fewer results than this value even when more
    #   results remain; continue while nextToken is present.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListOmniDashboardsInput AWS API Documentation
    #
    class ListOmniDashboardsInput < Struct.new(
      :space_id,
      :name_prefix,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of dashboard summaries.
    #   @return [Array<Types::OmniDashboardSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListOmniDashboardsOutput AWS API Documentation
    #
    class ListOmniDashboardsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] filter_criteria
    #   Filters that narrow which SLOs are returned. All members are
    #   optional; the names, namePrefix and ids filters are mutually
    #   exclusive.
    #   @return [Types::SloFilterCriteria]
    #
    # @!attribute [rw] sort_by
    #   The field to sort results by. Defaults to NAME.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   The order in which to sort results.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of SLOs to return per page. Defaults to 50.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListOmniSlosInput AWS API Documentation
    #
    class ListOmniSlosInput < Struct.new(
      :space_id,
      :filter_criteria,
      :sort_by,
      :sort_order,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The SLO summaries on this page.
    #   @return [Array<Types::OmniSloSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or absent if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListOmniSlosOutput AWS API Documentation
    #
    class ListOmniSlosOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Tokens expire after 24
    #   hours.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of spaces to return per page. Defaults to 100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListSpacesForOrganizationInput AWS API Documentation
    #
    class ListSpacesForOrganizationInput < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of space summaries.
    #   @return [Array<Types::SpaceSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListSpacesForOrganizationOutput AWS API Documentation
    #
    class ListSpacesForOrganizationOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   Filter by domain ID.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Supply the same
    #   filters used on the request that returned it. Tokens expire after 24
    #   hours.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of spaces to return per page. Defaults to 100. A
    #   page can contain fewer results than this value even when more
    #   results remain; continue while nextToken is present.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListSpacesInput AWS API Documentation
    #
    class ListSpacesInput < Struct.new(
      :domain_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of space summaries.
    #   @return [Array<Types::SpaceSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListSpacesOutput AWS API Documentation
    #
    class ListSpacesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_set_name
    #   The name of the dataset to list fields for.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_type
    #   The type of telemetry to filter fields by.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   Inclusive start of the lookback window. When omitted, the service
    #   defaults to the configured lookback before endTime.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   Inclusive end of the lookback window. When omitted, the service
    #   defaults to the current time.
    #   @return [Time]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Reserved for future
    #   pagination; the service does not paginate at this time and returns
    #   null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListTelemetryFieldsRequest AWS API Documentation
    #
    class ListTelemetryFieldsRequest < Struct.new(
      :data_set_name,
      :telemetry_type,
      :start_time,
      :end_time,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fields
    #   The list of fields available for queries.
    #   @return [Array<Types::Field>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListTelemetryFieldsResponse AWS API Documentation
    #
    class ListTelemetryFieldsResponse < Struct.new(
      :fields,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of sessions to return per page.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListTelemetryQuerySessionsRequest AWS API Documentation
    #
    class ListTelemetryQuerySessionsRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sessions
    #   The list of session summaries.
    #   @return [Array<Types::SessionSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListTelemetryQuerySessionsResponse AWS API Documentation
    #
    class ListTelemetryQuerySessionsResponse < Struct.new(
      :sessions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] type
    #   Return only views of this ownership category.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of views to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListViewsRequest AWS API Documentation
    #
    class ListViewsRequest < Struct.new(
      :type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of view summaries.
    #   @return [Array<Types::ViewSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ListViewsResponse AWS API Documentation
    #
    class ListViewsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Fields specific to a log anomaly's evidence window.
    #
    # @!attribute [rw] status_class
    #   The class of HTTP status code a status-code anomaly counted: "1xx"
    #   through "5xx". Open-ended — treat an unrecognized value as opaque
    #   rather than failing.
    #   @return [String]
    #
    # @!attribute [rw] status_code_field
    #   The name of the log field the status codes were read from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/LogEvidenceDetails AWS API Documentation
    #
    class LogEvidenceDetails < Struct.new(
      :status_class,
      :status_code_field)
      SENSITIVE = []
      include Aws::Structure
    end

    # One LOGS query selector block on a node. The `attributes` map's keys
    # are AND'd; each selects with `col = value`. Deliberately
    # RAW/un-normalized so the selector matches the store, not the node's
    # merged identity.
    #
    # @!attribute [rw] attributes
    #   One LOGS query-selector block: an exact log-store column mapped to
    #   the raw value it carries, so the selector matches the emitted
    #   signal. Keys are store column names, not bare attribute names. Every
    #   block carries "@logGroupName"; alongside it a block carries either
    #   the entity columns ("`@entities`.KeyAttributes.Name", ".Type",
    #   ".Environment", "`@entities`.Attributes.PlatformType") or OTel
    #   columns ("resource.attributes\['service.name'\]",
    #   "resource.attributes\['service.namespace'\]",
    #   "resource.attributes\['cloud.provider'\|'cloud.account.id'\|'cloud.region'\]").
    #   A dimension seen under several values — several log groups, or a
    #   service under two namespaces — becomes several blocks with the same
    #   columns and different values, to be OR'd together.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/LogMetadata AWS API Documentation
    #
    class LogMetadata < Struct.new(
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a lookup table. Does not include the
    # table's content.
    #
    # @!attribute [rw] name
    #   The name of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] columns
    #   The column names, in header order.
    #   @return [Array<String>]
    #
    # @!attribute [rw] row_count
    #   The number of data rows, excluding the CSV header record.
    #   @return [Integer]
    #
    # @!attribute [rw] size_bytes
    #   The size in bytes of the CSV content the table was last written
    #   from.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the lookup table was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the lookup table's content was last written.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/LookupSummary AWS API Documentation
    #
    class LookupSummary < Struct.new(
      :name,
      :arn,
      :description,
      :columns,
      :row_count,
      :size_bytes,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Descriptive information about a context graph node or edge, as opposed
    # to its identity and structure. Returned only when the request sets
    # includeMetadata.
    #
    # @!attribute [rw] metrics
    #   The metrics observed on the element.
    #   @return [Array<Types::MetricMetadata>]
    #
    # @!attribute [rw] semantics
    #   Semantic description of the node. Absent on an edge, because
    #   semantics describe a service rather than a relationship.
    #   @return [Types::NodeSemantics]
    #
    # @!attribute [rw] logs
    #   LOGS query selectors: a list of blocks to OR together, each block an
    #   AND of exact store column to raw value. Present on node metadata
    #   only — edges carry trace selectors. Returned when the request sets
    #   includeMetadata.
    #   @return [Array<Types::LogMetadata>]
    #
    # @!attribute [rw] traces
    #   TRACES query selectors, same block shape as the logs selectors.
    #   Present on both node and edge metadata. Returned when the request
    #   sets includeMetadata.
    #   @return [Array<Types::TraceMetadata>]
    #
    # @!attribute [rw] profiles
    #   Profile query selectors. Attributes within one block are ANDed, and
    #   blocks are ORed. Present on nodes only. Label names and values match
    #   the Profile query API exactly. Returned when the request sets
    #   includeMetadata.
    #   @return [Array<Types::ProfileMetadata>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Metadata AWS API Documentation
    #
    class Metadata < Struct.new(
      :metrics,
      :semantics,
      :logs,
      :traces,
      :profiles)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A metric whose event volume fell away. The observed and expected
    # volume are in `measurement`; these are the fields specific to how the
    # drop was judged.
    #
    # @!attribute [rw] zero_count
    #   Buckets in the examined window that reported exactly zero, out of
    #   `measurement.sampleCount`.
    #   @return [Integer]
    #
    # @!attribute [rw] tail_probability
    #   Probability of seeing this many zero buckets under the learned zero
    #   rate.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricCountDrop AWS API Documentation
    #
    class MetricCountDrop < Struct.new(
      :zero_count,
      :tail_probability)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Fields specific to a metric anomaly's evidence window. At most one
    # member is present, matching the family of detector that raised the
    # occurrence; a plain deviation carries none of them and relies on
    # `measurement` alone.
    #
    # @!attribute [rw] signal_loss
    #   Present when the metric stopped reporting.
    #   @return [Types::MetricSignalLoss]
    #
    # @!attribute [rw] signal_onset
    #   Present when the metric resumed reporting after an absence.
    #   @return [Types::MetricSignalOnset]
    #
    # @!attribute [rw] count_drop
    #   Present when the metric's event volume fell away.
    #   @return [Types::MetricCountDrop]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricEvidenceDetails AWS API Documentation
    #
    class MetricEvidenceDetails < Struct.new(
      :signal_loss,
      :signal_onset,
      :count_drop)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single metric observed on a context graph node or edge.
    #
    # @!attribute [rw] name
    #   The metric name as emitted, such as "Duration".
    #   @return [String]
    #
    # @!attribute [rw] preferred_stat
    #   The statistic to chart or alarm on, such as "p99" or "Sum".
    #   Free-form and frequently absent.
    #   @return [String]
    #
    # @!attribute [rw] metric_type
    #   OTel metric kind: "gauge", "sum", "histogram",
    #   "exponential\_histogram", or "summary" (CloudWatch-vended metrics
    #   carry the same kinds). Absent when the producer did not report one.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   Per-metric qualifying attributes used to query this metric's
    #   telemetry. Keys are the metric store's own label names, not bare
    #   OTel attribute names: service identity arrives as
    #   "@resource.service.name" and "@resource.service.namespace", and the
    #   instrumentation scope as "@instrumentation.@name". Span-derived
    #   metrics can additionally carry the service as a bare data point
    #   "service.name" label. Cloud provider, account and region are not
    #   repeated per metric — read those from the node. Values are RAW,
    #   deliberately NOT the node's merged identity, so a selector built
    #   from them matches the emitted series. A merged node can carry
    #   different values per metric, which is why these live here rather
    #   than on the node.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] semantics
    #   What the metric means and the unit it is reported in.
    #   @return [Types::MetricSemantics]
    #
    # @!attribute [rw] aggregation_temporality
    #   Aggregation temporality for the selected metric stream represented
    #   by this metadata entry. Present when known, including cumulative for
    #   OTel Summary metrics. Absent for Gauge metrics or when the
    #   information is unavailable.
    #   @return [String]
    #
    # @!attribute [rw] monotonicity
    #   Whether the selected Sum metric stream represented by this metadata
    #   entry is a non-negative accumulation. Absent for metrics other than
    #   Sum or when the information is unavailable.
    #   @return [String]
    #
    # @!attribute [rw] operations
    #   Names of the operations this metric measures. Each is a key in the
    #   node's `operationDetails`, whose identifier sets select that
    #   operation on this metric. Absent when the metric measures no
    #   operation or when the association is unknown.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricMetadata AWS API Documentation
    #
    class MetricMetadata < Struct.new(
      :name,
      :preferred_stat,
      :metric_type,
      :attributes,
      :semantics,
      :aggregation_temporality,
      :monotonicity,
      :operations)
      SENSITIVE = []
      include Aws::Structure
    end

    # The meaning and unit of a single metric.
    #
    # @!attribute [rw] description
    #   Human-readable description of what the metric measures.
    #   @return [String]
    #
    # @!attribute [rw] unit
    #   The unit the metric is reported in.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricSemantics AWS API Documentation
    #
    class MetricSemantics < Struct.new(
      :description,
      :unit)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A metric that stopped reporting.
    #
    # @!attribute [rw] last_reported_at
    #   When the metric last reported a value.
    #   @return [Time]
    #
    # @!attribute [rw] missing_minutes
    #   Minutes with no data as of this occurrence.
    #   @return [Integer]
    #
    # @!attribute [rw] last_value
    #   The last value reported before the gap.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricSignalLoss AWS API Documentation
    #
    class MetricSignalLoss < Struct.new(
      :last_reported_at,
      :missing_minutes,
      :last_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A metric that started reporting after a period of absence.
    #
    # @!attribute [rw] first_value
    #   The first value reported after the gap.
    #   @return [Float]
    #
    # @!attribute [rw] absent_minutes
    #   Minutes the metric was absent before it returned.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/MetricSignalOnset AWS API Documentation
    #
    class MetricSignalOnset < Struct.new(
      :first_value,
      :absent_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configures how the alert reacts when an evaluation produces no data.
    # \{@code treatAs} carries the resulting state; defaults to \{@code
    # NODATA} when omitted.
    #
    # @!attribute [rw] treat_as
    #   The state to report when an evaluation produces no data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NoData AWS API Documentation
    #
    class NoData < Struct.new(
      :treat_as)
      SENSITIVE = []
      include Aws::Structure
    end

    # A node in the context graph representing a service, resource, or
    # remote service.
    #
    # @!attribute [rw] node_id
    #   The unique identifier of the node within the context graph.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   Whether the node is a service, a resource, or a remote service.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The primary display name of the node.
    #   @return [String]
    #
    # @!attribute [rw] alternate_names
    #   Other names this node was observed under. A node that merged across
    #   sources reports one resolved name, and the names it was merged away
    #   from appear here.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   The tags observed on the underlying resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] node_properties
    #   Identity attributes promoted out of the flat attribute map onto
    #   typed members.
    #   @return [Types::NodeProperties]
    #
    # @!attribute [rw] telemetry_attributes
    #   The node's OpenTelemetry (OTel) attributes, as emitted by telemetry
    #   — the raw values, as opposed to the normalized `nodeProperties`. A
    #   key promoted onto a `nodeProperties` member is removed here, so no
    #   value appears twice.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] operation_details
    #   The operations observed on this node, keyed by operation name. Each
    #   value lists the dimension sets that identify the metric series for
    #   that operation.
    #   @return [Hash<String,Array<Hash<String,String>>>]
    #
    # @!attribute [rw] signal_types
    #   The kinds of telemetry signal observed on this node.
    #   @return [Array<String>]
    #
    # @!attribute [rw] sources
    #   The discovery sources that contributed this node.
    #   @return [Array<String>]
    #
    # @!attribute [rw] metadata
    #   Descriptive metadata about the node. Present only when the request
    #   sets includeMetadata.
    #   @return [Types::Metadata]
    #
    # @!attribute [rw] first_observed_at
    #   When this node was first observed (UTC), at minute granularity. For
    #   a node that merged across sources, this is the earliest value any
    #   source reported.
    #   @return [Time]
    #
    # @!attribute [rw] last_observed_at
    #   When this node was most recently observed (UTC), at minute
    #   granularity. For a node that merged across sources, this is the
    #   latest value any source reported.
    #   @return [Time]
    #
    # @!attribute [rw] edges
    #   Outbound edges originating from this node. Each edge carries its
    #   `from`.
    #   @return [Array<Types::Edge>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Node AWS API Documentation
    #
    class Node < Struct.new(
      :node_id,
      :node_type,
      :name,
      :alternate_names,
      :tags,
      :node_properties,
      :telemetry_attributes,
      :operation_details,
      :signal_types,
      :sources,
      :metadata,
      :first_observed_at,
      :last_observed_at,
      :edges)
      SENSITIVE = []
      include Aws::Structure
    end

    # Criteria for selecting nodes in a context graph query.
    #
    # @!attribute [rw] node_id
    #   Match only the node with this identifier.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   Match only nodes of this type.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Match only nodes with this name.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Match nodes by the tags on the underlying resource.
    #   @return [Array<Types::KeyFilter>]
    #
    # @!attribute [rw] telemetry_attributes
    #   Match nodes by their OpenTelemetry (OTel) telemetry attributes.
    #   @return [Array<Types::KeyFilter>]
    #
    # @!attribute [rw] region
    #   Match nodes in any of these regions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cloud_provider
    #   Match nodes on any of these cloud providers.
    #   @return [Array<String>]
    #
    # @!attribute [rw] source_account_id
    #   Match nodes discovered from telemetry produced by any of these
    #   accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] namespace
    #   Match nodes in any of these logical service groupings.
    #   @return [Array<String>]
    #
    # @!attribute [rw] category
    #   Match nodes of any of these categories.
    #   @return [Array<String>]
    #
    # @!attribute [rw] stage
    #   Match nodes observed in any of these deployment environments.
    #   @return [Array<String>]
    #
    # @!attribute [rw] sources
    #   Match nodes contributed by any of these discovery sources.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NodeFilters AWS API Documentation
    #
    class NodeFilters < Struct.new(
      :node_id,
      :node_type,
      :name,
      :tags,
      :telemetry_attributes,
      :region,
      :cloud_provider,
      :source_account_id,
      :namespace,
      :category,
      :stage,
      :sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # Node identity attributes promoted out of the flat attribute map onto
    # typed members. The first four are part of the node's merge key, so a
    # node that merged across sources reports one resolved value for each.
    #
    # @!attribute [rw] region
    #   The region the node runs in. Falls back to the region the telemetry
    #   was ingested from when the node does not report one.
    #   @return [String]
    #
    # @!attribute [rw] cloud_provider
    #   The cloud provider hosting the node, resolved from the reported
    #   provider, platform, or vendor namespace, and defaulting to "aws".
    #   @return [String]
    #
    # @!attribute [rw] source_account_id
    #   The account that produced the telemetry this node was discovered
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   The logical service grouping the node belongs to. This is not a
    #   metric namespace.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   What kind of thing the node is, coarser than nodeType.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The node's deployment environment. A node may be observed in
    #   several; this is the highest-precedence one. Match any of them with
    #   NodeFilters.stage.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NodeProperties AWS API Documentation
    #
    class NodeProperties < Struct.new(
      :region,
      :cloud_provider,
      :source_account_id,
      :namespace,
      :category,
      :stage)
      SENSITIVE = []
      include Aws::Structure
    end

    # Semantic description of the service a context graph node represents.
    #
    # @!attribute [rw] purpose
    #   What the service does.
    #   @return [String]
    #
    # @!attribute [rw] language
    #   The primary programming language the service is written in.
    #   @return [String]
    #
    # @!attribute [rw] framework
    #   The application framework the service is built on.
    #   @return [String]
    #
    # @!attribute [rw] kind
    #   The kind of workload the service is.
    #   @return [String]
    #
    # @!attribute [rw] repository
    #   The source repository the service is built from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NodeSemantics AWS API Documentation
    #
    class NodeSemantics < Struct.new(
      :purpose,
      :language,
      :framework,
      :kind,
      :repository)
      SENSITIVE = []
      include Aws::Structure
    end

    # Single notification rule: which transitions trigger this rule and
    # where the resulting notification should be sent.
    #
    # @!attribute [rw] trigger
    #   The conditions that trigger this notification rule.
    #   @return [Types::NotificationTrigger]
    #
    # @!attribute [rw] target
    #   The destination for notifications from this rule.
    #   @return [Types::NotificationTarget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NotificationRule AWS API Documentation
    #
    class NotificationRule < Struct.new(
      :trigger,
      :target)
      SENSITIVE = []
      include Aws::Structure
    end

    # The destination for a notification.
    #
    # @!attribute [rw] type
    #   The type of notification target.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the notification target. For
    #   \{@code slack} and \{@code pagerduty}, an integration ARN as
    #   returned by \{@code ListIntegrations}.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   Additional target-specific metadata.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NotificationTarget AWS API Documentation
    #
    class NotificationTarget < Struct.new(
      :type,
      :arn,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Trigger conditions for a notification rule. \{@code stateValues}
    # entries combine with OR semantics; empty / omitted = any state.
    #
    # @!attribute [rw] state_values
    #   Alert state(s) that trigger this rule. Empty / omitted = any state.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/NotificationTrigger AWS API Documentation
    #
    class NotificationTrigger < Struct.new(
      :state_values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Credentials for an OAuth 2.0 client-credentials grant used to
    # authenticate an integration with its external system.
    #
    # @!attribute [rw] client_id
    #   The OAuth 2.0 client identifier registered with the external system.
    #   @return [String]
    #
    # @!attribute [rw] client_secret
    #   The OAuth 2.0 client secret that pairs with the client identifier.
    #   @return [String]
    #
    # @!attribute [rw] provider_id
    #   The identifier of the OAuth provider that issued the client
    #   credentials.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OAuthClientCredential AWS API Documentation
    #
    class OAuthClientCredential < Struct.new(
      :client_id,
      :client_secret,
      :provider_id)
      SENSITIVE = [:client_secret]
      include Aws::Structure
    end

    # Credentials for an OAuth 2.0 authorization-code grant, supplied when
    # completing the authorization of an integration.
    #
    # @!attribute [rw] auth_code
    #   The OAuth 2.0 authorization code returned by the external system's
    #   authorization endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OAuthCodeCredential AWS API Documentation
    #
    class OAuthCodeCredential < Struct.new(
      :auth_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # An issue that Observations raises from correlated anomalies.
    #
    # @!attribute [rw] observation_id
    #   The unique identifier of the observation.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The account the observation belongs to.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A short human-readable headline for the observation.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   A human-readable summary of what was found.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity assigned to the observation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the observation.
    #   @return [String]
    #
    # @!attribute [rw] reasoning
    #   The explanation of how the correlated anomalies led to this
    #   observation. It is either plain text, or a JSON array written as a
    #   string, where each element is an object with a statement and the
    #   anomalyIds that statement is based on, in the order of the
    #   explanation. It is the array form only if it parses as a JSON array
    #   of objects, each with a statement; any other value is plain text.
    #   The value can be empty.
    #   @return [String]
    #
    # @!attribute [rw] anomalies
    #   The identifiers of the anomalies this observation correlates. At
    #   most 100 are listed: when it correlates more, the 100 most recent.
    #   @return [Array<String>]
    #
    # @!attribute [rw] affected_nodes
    #   The nodes this observation affects.
    #   @return [Array<Types::ObservationNode>]
    #
    # @!attribute [rw] related_changes
    #   The changes that the observation cites as related, oldest first. A
    #   change tied to more than one node appears once for each node, with
    #   the same changeId. At most 50 are listed: when the observation cites
    #   more, the 50 oldest. Absent when it cites none.
    #   @return [Array<Types::RelatedChange>]
    #
    # @!attribute [rw] created_at
    #   When the observation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the observation was last modified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Observation AWS API Documentation
    #
    class Observation < Struct.new(
      :observation_id,
      :account_id,
      :title,
      :summary,
      :severity,
      :status,
      :reasoning,
      :anomalies,
      :affected_nodes,
      :related_changes,
      :created_at,
      :updated_at)
      SENSITIVE = [:title, :summary, :reasoning, :anomalies, :affected_nodes, :related_changes]
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Filters for listing observations.
    #
    # @!attribute [rw] status
    #   Match observations in any of these statuses.
    #   @return [Array<String>]
    #
    # @!attribute [rw] severity
    #   Match observations at any of these severities.
    #   @return [Array<String>]
    #
    # @!attribute [rw] services
    #   Match observations affecting any of these services.
    #   @return [Array<String>]
    #
    # @!attribute [rw] time_range
    #   Match observations whose lifetime overlaps this range — those
    #   created at or before end and last updated at or after start.
    #   @return [Types::IntelligenceTimeRange]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ObservationFilters AWS API Documentation
    #
    class ObservationFilters < Struct.new(
      :status,
      :severity,
      :services,
      :time_range)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A node affected by an observation.
    #
    # @!attribute [rw] name
    #   The display name of the affected node.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   Whether the affected node is a service, a resource, or a remote
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The account that owns the affected node.
    #   @return [String]
    #
    # @!attribute [rw] source_account_id
    #   Account where the signal was detected (may differ for centralized
    #   monitoring).
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The region the affected node is in.
    #   @return [String]
    #
    # @!attribute [rw] cloud_provider
    #   The cloud provider hosting the affected node.
    #   @return [String]
    #
    # @!attribute [rw] node_id
    #   The context graph identifier of the affected node, when the
    #   observation resolved to a node already in the graph.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ObservationNode AWS API Documentation
    #
    class ObservationNode < Struct.new(
      :name,
      :node_type,
      :account_id,
      :source_account_id,
      :region,
      :cloud_provider,
      :node_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A dashboard within a space, including its body.
    #
    # @!attribute [rw] dashboard_id
    #   The unique ID of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The dashboard definition.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The principal that created the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with the dashboard.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dashboard was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dashboard was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OmniDashboard AWS API Documentation
    #
    class OmniDashboard < Struct.new(
      :dashboard_id,
      :arn,
      :name,
      :body,
      :created_by,
      :description,
      :tags,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a dashboard. Call GetOmniDashboard for the full dashboard.
    #
    # @!attribute [rw] dashboard_id
    #   The unique ID of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The principal that created the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with the dashboard.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dashboard was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dashboard was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OmniDashboardSummary AWS API Documentation
    #
    class OmniDashboardSummary < Struct.new(
      :dashboard_id,
      :arn,
      :name,
      :created_by,
      :description,
      :tags,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service level objective: a reliability target for a service,
    # measured over a time window, for example 99.9 percent of checkout
    # requests succeed over a rolling 30 days.
    #
    # @!attribute [rw] name
    #   The display name of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The stable identifier of the SLO, used to address it in every
    #   operation.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AWS account ID that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] service_attributes
    #   The service the SLO is about. Absent when the SLO has none.
    #   Descriptive only: never used for authorization.
    #   @return [Types::SloServiceAttributes]
    #
    # @!attribute [rw] sli
    #   What the SLO measures.
    #   @return [Types::Sli]
    #
    # @!attribute [rw] objective
    #   The reliability target, the warning threshold and the window the
    #   target is measured over.
    #   @return [Types::SloObjective]
    #
    # @!attribute [rw] revision
    #   Increments when the SLI changes, including its period length. Marks
    #   the point at which the window totals restarted.
    #   @return [Integer]
    #
    # @!attribute [rw] state
    #   The current state of the SLO. Read-only and system-managed. Absent
    #   when the SLO has not been evaluated yet.
    #   @return [Types::SloStateInfo]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the SLO was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] slo_arn
    #   The Amazon Resource Name (ARN) of the SLO.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OmniSlo AWS API Documentation
    #
    class OmniSlo < Struct.new(
      :name,
      :slo_id,
      :description,
      :account_id,
      :space_id,
      :service_attributes,
      :sli,
      :objective,
      :revision,
      :state,
      :updated_at,
      :slo_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of an SLO, returned by ListOmniSlos. It omits the
    # definition; use GetOmniSlo for it.
    #
    # @!attribute [rw] name
    #   The display name of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The stable identifier of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] space_id
    #   The ID of the space that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] service_attributes
    #   The service the SLO is about. Absent when the SLO has none.
    #   @return [Types::SloServiceAttributes]
    #
    # @!attribute [rw] objective
    #   The target, warning ratio and time window of the SLO, so a list page
    #   can show them without a GetOmniSlo per item.
    #   @return [Types::SloObjective]
    #
    # @!attribute [rw] state
    #   The current state of the SLO. Absent when the SLO has not been
    #   evaluated yet.
    #   @return [Types::SloStateInfo]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the SLO was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] slo_arn
    #   The Amazon Resource Name (ARN) of the SLO.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OmniSloSummary AWS API Documentation
    #
    class OmniSloSummary < Struct.new(
      :name,
      :slo_id,
      :space_id,
      :service_attributes,
      :objective,
      :state,
      :updated_at,
      :slo_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An organization-scoped access grant.
    #
    # @!attribute [rw] grant_id
    #   The unique ID of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] grant_arn
    #   The Amazon Resource Name (ARN) of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the organization domain the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::OrganizationAccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission granted.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   Who manages the grant.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   The principal that created the grant.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the grant was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the grant was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OrganizationAccessGrant AWS API Documentation
    #
    class OrganizationAccessGrant < Struct.new(
      :grant_id,
      :grant_arn,
      :name,
      :domain_id,
      :principal,
      :permission,
      :grant_type,
      :created_by,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The principal receiving an organization-level domain access grant.
    # Specify principalId, principalAttributes, or both.
    #
    # @!attribute [rw] principal_type
    #   The type of principal receiving the grant.
    #   @return [String]
    #
    # @!attribute [rw] principal_id
    #   The ID of the principal receiving the grant.
    #   @return [String]
    #
    # @!attribute [rw] principal_attributes
    #   Attribute conditions for attribute-based access. When provided, the
    #   grant targets any principal matching all specified conditions.
    #   Supported only for IDC\_USER principals.
    #   @return [Array<Types::AccessGrantPrincipalAttribute>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OrganizationAccessGrantPrincipal AWS API Documentation
    #
    class OrganizationAccessGrantPrincipal < Struct.new(
      :principal_type,
      :principal_id,
      :principal_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of an organization access grant. Call
    # GetDomainAccessGrantForOrganization for the full grant.
    #
    # @!attribute [rw] grant_id
    #   The unique ID of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] grant_arn
    #   The Amazon Resource Name (ARN) of the access grant.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the access grant.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the organization domain the grant belongs to.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal receiving the grant.
    #   @return [Types::OrganizationAccessGrantPrincipal]
    #
    # @!attribute [rw] permission
    #   The permission granted.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   Who manages the grant.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the access grant was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the access grant was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OrganizationAccessGrantSummary AWS API Documentation
    #
    class OrganizationAccessGrantSummary < Struct.new(
      :grant_id,
      :grant_arn,
      :name,
      :domain_id,
      :principal,
      :permission,
      :grant_type,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Detailed information about an organization domain.
    #
    # @!attribute [rw] domain_id
    #   The unique ID of the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_endpoint_url
    #   The HTTPS endpoint URL for accessing the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] custom_endpoint_urls
    #   Additional endpoint URLs derived from the domain name.
    #   @return [Array<String>]
    #
    # @!attribute [rw] organization_id
    #   The ID of the AWS Organization that owns the domain.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The AWS account ID that owns the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers configured for the organization domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the organization domain.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @!attribute [rw] identity_center_application_arn
    #   The ARN of the Identity Center application. Absent for IAM-only
    #   domains.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region where this organization domain was created.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the organization domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_access_role_arn
    #   The ARN of the customer-provided IAM role in the management account
    #   used for domain access.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the organization domain was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the organization domain was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/OrganizationDomain AWS API Documentation
    #
    class OrganizationDomain < Struct.new(
      :domain_id,
      :domain_arn,
      :name,
      :domain_endpoint_url,
      :custom_endpoint_urls,
      :organization_id,
      :owner_account_id,
      :identity_providers,
      :identity_provider_configuration,
      :identity_center_application_arn,
      :region,
      :status,
      :domain_access_role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Indicates whether a query returned partial results.
    #
    # @!attribute [rw] partial_results_detected
    #   True when the query returned partial results (some data could not be
    #   read).
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PartialResults AWS API Documentation
    #
    class PartialResults < Struct.new(
      :partial_results_detected)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested actions produce a credential that exceeds the maximum
    # size. Request fewer actions.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PolicyTooLargeException AWS API Documentation
    #
    class PolicyTooLargeException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A user or group matched by SearchPrincipals.
    #
    # @!attribute [rw] principal_id
    #   The unique ID of the principal.
    #   @return [String]
    #
    # @!attribute [rw] principal_type
    #   Whether the principal is a user or a group.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the principal.
    #   @return [String]
    #
    # @!attribute [rw] user_name
    #   The user name of the principal. Present for users only.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description of the principal.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PrincipalSearchResult AWS API Documentation
    #
    class PrincipalSearchResult < Struct.new(
      :principal_id,
      :principal_type,
      :display_name,
      :user_name,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # One exact Profile query selector on a context graph node.
    #
    # @!attribute [rw] attributes
    #   One Profile query selector block. The Profile query API ANDs all
    #   attributes in the block.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ProfileMetadata AWS API Documentation
    #
    class ProfileMetadata < Struct.new(
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The provisioning role in an organization member account.
    #
    # @!attribute [rw] arn
    #   The ARN of the provisioning role in the target account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ProvisioningRole AWS API Documentation
    #
    class ProvisioningRole < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run, chosen by the caller. A runId that is new to the
    #   experiment creates a run. A call that fails validation does not
    #   create the run.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token and identical input return the recorded response. A call that
    #   fails validation frees the token, so the corrected batch can be
    #   resent with the same token.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] run
    #   The details of the run. Required on the call that creates the run;
    #   optional afterwards, and must match the run when present.
    #   @return [Types::ReportedRunInfo]
    #
    # @!attribute [rw] results
    #   The cases to report: up to 25 distinct cases, written atomically so
    #   that all are accepted or none are. Each item is at most 256 KB as
    #   canonical JSON.
    #   @return [Array<Types::ExperimentCaseResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PutExperimentRunResultsInput AWS API Documentation
    #
    class PutExperimentRunResultsInput < Struct.new(
      :experiment_id,
      :run_id,
      :client_token,
      :run,
      :results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run the cases were reported for.
    #   @return [String]
    #
    # @!attribute [rw] case_writes
    #   One entry for each reported case, with the status the service
    #   derived from its scores and the run's rule.
    #   @return [Array<Types::CaseWriteResult>]
    #
    # @!attribute [rw] run_created
    #   Whether this call created the run.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PutExperimentRunResultsOutput AWS API Documentation
    #
    class PutExperimentRunResultsOutput < Struct.new(
      :experiment_id,
      :run_id,
      :case_writes,
      :run_created)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for updating the intelligence configuration of the calling
    # account.
    #
    # @!attribute [rw] intelligence_enabled
    #   Whether to enable Observations, which detects anomalies and
    #   correlates them into observations, for the calling account. Set it
    #   to true to enable and to false to disable.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   Optional KMS key ARN to configure customer-managed encryption for
    #   anomaly data. The key must be in the calling account and in the
    #   current Region. A key in another account or another Region fails
    #   with ValidationException and nothing is saved.
    #   @return [String]
    #
    # @!attribute [rw] remove_kms_key
    #   Set to true to disassociate the configured KMS key. Mutually
    #   exclusive with kmsKeyArn; the service returns ValidationException if
    #   both are provided.
    #   @return [Boolean]
    #
    # @!attribute [rw] client_token
    #   A token that identifies the request: 1 to 64 printable ASCII
    #   characters, with no spaces. For this operation, the token does not
    #   make a retry safe: the service checks only its format, and does not
    #   store the token or compare it with earlier requests, so a request
    #   sent again with the same token is processed again as a new request,
    #   not answered with the first result. Sending the same settings again
    #   saves them again, and a notification target sent without a targetId
    #   is added again with a new targetId. A retry fails with
    #   ConflictException only if another update of the configuration is
    #   saved while the retry is being processed. To find out whether an
    #   earlier attempt was saved, call GetIntelligenceConfiguration.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] notification_targets
    #   The destinations Intelligence notifications are sent to. Omit it to
    #   leave the stored targets unchanged, send an empty list to remove all
    #   targets, and send any other list to replace the stored list in full.
    #
    #   Send a new entry without a targetId; the service assigns one. For an
    #   existing entry, echo its targetId and its target, including
    #   metadata, unchanged; its filter may change. Every write that changes
    #   the list re-validates all of its targets, and if any target fails,
    #   the request fails with ValidationException and nothing is stored.
    #
    #   A save that adds a target, or changes the filter of a stored target,
    #   needs Intelligence already enabled on the account and not turned off
    #   by the same request, permission to view observations
    #   (cloudwatch:ListObservations), and kms:Decrypt on the
    #   configuration's customer managed key when one is set. A save that
    #   adds a slack or pagerduty target, or changes its filter, also needs
    #   cloudwatch:InvokeIntegration on its integration. A save that adds an
    #   sns target also needs sns:GetTopicAttributes on its topic. Removing
    #   targets and sending an empty list need none of these.
    #
    #   The list replaces the targets stored when the service reads the
    #   configuration for this request, so of two requests that change the
    #   targets one after the other, the later one replaces the list the
    #   earlier one saved. If the stored targets change while the request is
    #   being saved, the request fails with ConflictException and nothing is
    #   stored, so the caller reads the configuration again and retries.
    #   There is no version member to send for the targets: the service
    #   compares against the targets it read for this request.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::IntelligenceNotificationTargetEntry>]
    #
    # @!attribute [rw] auto_investigations
    #   The automatic-investigation entries for the account in this Region.
    #   Omit it to leave the stored entries unchanged, send an empty list to
    #   turn automatic investigations off, and send any other list to
    #   replace the stored entries in full. An entry for the stored
    #   integration sent without minimumSeverity keeps the stored
    #   minimumSeverity.
    #
    #   Each entry names the ARN of an active AWS DevOps Agent integration
    #   in the account and Region. For each entry that the request adds, or
    #   whose integration or effective minimumSeverity it changes, the
    #   caller needs permission to view and to invoke that integration. At
    #   most one entry is accepted, and it covers the entire account. If any
    #   check fails, the request fails and nothing is stored. If the stored
    #   entries change while the request is being saved, the request fails
    #   with ConflictException and nothing is stored, so the caller reads
    #   the configuration again and retries. There is no version member to
    #   send for these entries: the service compares against the entries it
    #   read for this request.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::AutoInvestigationEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PutIntelligenceConfigurationInput AWS API Documentation
    #
    class PutIntelligenceConfigurationInput < Struct.new(
      :intelligence_enabled,
      :kms_key_arn,
      :remove_kms_key,
      :client_token,
      :notification_targets,
      :auto_investigations)
      SENSITIVE = []
      include Aws::Structure
    end

    # The intelligence configuration for the calling account after the
    # update.
    #
    # @!attribute [rw] account_id
    #   The AWS account ID this configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] intelligence_enabled
    #   Whether Observations, which detects anomalies and correlates them
    #   into observations, is enabled for the account. It is false when the
    #   account has not enabled it.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   The currently active KMS key ARN for customer-managed encryption, if
    #   configured.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   ISO-8601 timestamp of the last update.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   ISO-8601 timestamp of initial creation.
    #   @return [Time]
    #
    # @!attribute [rw] notification_targets
    #   The destinations Intelligence notifications are sent to. Every entry
    #   carries its service-assigned targetId.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::IntelligenceNotificationTargetEntry>]
    #
    # @!attribute [rw] auto_investigations
    #   The automatic-investigation entries for the account in this Region.
    #   Absent or empty means automatic investigations are off.
    #
    #   Observations is in preview release and is subject to change.
    #   @return [Array<Types::AutoInvestigationEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/PutIntelligenceConfigurationOutput AWS API Documentation
    #
    class PutIntelligenceConfigurationOutput < Struct.new(
      :account_id,
      :intelligence_enabled,
      :kms_key_arn,
      :updated_at,
      :created_at,
      :notification_targets,
      :auto_investigations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Statistics about a telemetry query execution.
    #
    # @!attribute [rw] bytes_scanned
    #   The number of bytes scanned by the query.
    #   @return [Float]
    #
    # @!attribute [rw] percent_complete
    #   The percentage of the query that has completed.
    #   @return [Integer]
    #
    # @!attribute [rw] records_scanned
    #   The total number of records scanned.
    #   @return [Integer]
    #
    # @!attribute [rw] records_matched
    #   The number of records that matched the query criteria.
    #   @return [Integer]
    #
    # @!attribute [rw] partial_results
    #   Information about whether the query returned partial results.
    #   @return [Types::PartialResults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/QueryStatistics AWS API Documentation
    #
    class QueryStatistics < Struct.new(
      :bytes_scanned,
      :percent_complete,
      :records_scanned,
      :records_matched,
      :partial_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # A change that an observation cites as related.
    #
    # @!attribute [rw] change_id
    #   The identifier of the change.
    #   @return [String]
    #
    # @!attribute [rw] changed_at
    #   When the change happened at its source.
    #   @return [Time]
    #
    # @!attribute [rw] type
    #   The kind of change.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The system that reported the change.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   One line on what the change did.
    #   @return [String]
    #
    # @!attribute [rw] node
    #   The node where the change happened, in the same shape as an affected
    #   node.
    #   @return [Types::ObservationNode]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RelatedChange AWS API Documentation
    #
    class RelatedChange < Struct.new(
      :change_id,
      :changed_at,
      :type,
      :source,
      :summary,
      :node)
      SENSITIVE = [:summary]
      include Aws::Structure
    end

    # The definition of a reported run. Required on the
    # PutExperimentRunResults call that creates the run; optional on later
    # calls, where it must match (RUN\_DEFINITION\_MISMATCH).
    #
    # @!attribute [rw] producer
    #   The tool or system that runs the cases and reports their results.
    #   @return [Types::ExperimentProducer]
    #
    # @!attribute [rw] rule
    #   The rule to check the run against. Optional; with a rule, the run
    #   gets a verdict when it completes.
    #   @return [Types::ExperimentRule]
    #
    # @!attribute [rw] control
    #   An earlier run to compare this run with. Only runId or latestPassed
    #   is supported (CONTROL\_TARGET\_UNSUPPORTED for target). Required by
    #   rules that use vsControl bounds or paired metrics.
    #   @return [Types::ControlSource]
    #
    # @!attribute [rw] evaluators
    #   The evaluators the run is scored with, from 1 to 20. Required on the
    #   creating call. The rule and every reported case can name only these
    #   evaluators. Later calls must repeat it exactly or omit the run block
    #   (RUN\_DEFINITION\_MISMATCH).
    #   @return [Array<Types::ExperimentEvaluator>]
    #
    # @!attribute [rw] target
    #   The version of the experiment's target that the run tested. Must be
    #   the same kind as the experiment's target.
    #   @return [Types::TargetConfig]
    #
    # @!attribute [rw] dataset
    #   The dataset the run tested. Required on the creating call, with its
    #   identity and caseCount. Later calls must repeat it exactly or omit
    #   the run block (RUN\_DEFINITION\_MISMATCH).
    #   @return [Types::ExperimentRunDataset]
    #
    # @!attribute [rw] metadata
    #   Key-value facts about what the run tested, beyond the target and
    #   dataset versions.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] description
    #   A description of what the run is for, up to 1024 characters with no
    #   control characters. Later calls must repeat it exactly or omit the
    #   run block (RUN\_DEFINITION\_MISMATCH).
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The time when the producer started the run, if it began before the
    #   first PutExperimentRunResults call.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ReportedRunInfo AWS API Documentation
    #
    class ReportedRunInfo < Struct.new(
      :producer,
      :rule,
      :control,
      :evaluators,
      :target,
      :dataset,
      :metadata,
      :description,
      :started_at)
      SENSITIVE = [:metadata, :description]
      include Aws::Structure
    end

    # The specified resource does not exist.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource that could not be found. Not always
    #   present.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource that could not be found. Not always
    #   present.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code associated with the failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_type,
      :resource_id,
      :error_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single resource scope entry within an AccessGrant. Associates a
    # resource type with optional ARN patterns, tag conditions, and
    # row-level filters.
    #
    # @!attribute [rw] resource_type
    #   Resource type name (e.g., "DataSet", "OmniDashboard").
    #   @return [String]
    #
    # @!attribute [rw] resource_arns
    #   Specific resource ARNs or ARN patterns. When set, actions are
    #   limited to these resources. When absent, defaults to "*".
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Tag-based conditions for dynamic resource scoping. Access applies
    #   only to resources carrying all of the specified tag key/value pairs.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] signal_types
    #   Signal types this scope's row filtering applies to. Required when
    #   rowScopeGroups is set.
    #   @return [Array<String>]
    #
    # @!attribute [rw] row_scope_groups
    #   Row-level filters for this scope, as an OR of AND-groups: a row is
    #   visible when it matches every filter in any one group. Requires
    #   signalTypes.
    #
    #   Row filters are additive across a principal's matching grants. A
    #   signal type with no matching group is unrestricted, and when
    #   rowScopeGroups is omitted all rows are visible for all signal types.
    #   @return [Array<Array<Types::RowScope>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ResourceScope AWS API Documentation
    #
    class ResourceScope < Struct.new(
      :resource_type,
      :resource_arns,
      :tags,
      :signal_types,
      :row_scope_groups)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single additive row-level filter on an AccessGrant. A row is visible
    # when its value for the given field matches the filter's values. Row
    # filters are additive: the visible rows are the union of all row
    # filters across a principal's matching grants.
    #
    # @!attribute [rw] field
    #   The field (column) the allowlist applies to (e.g., "serviceName",
    #   "accountId").
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   Match operator applied to this filter's values.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values the field is matched against.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RowScope AWS API Documentation
    #
    class RowScope < Struct.new(
      :field,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Top-level rule definition. Exactly one member is set.
    #
    # Rule members are optional at the Smithy level to support PATCH
    # semantics on UpdateAlert. Both rule kinds apply only the sub-blocks
    # supplied; a present block replaces that block whole. CreateAlert
    # requires a complete rule through service-side validation.
    #
    # @note Rule is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Rule is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Rule corresponding to the set member.
    #
    # @!attribute [rw] telemetry_rule
    #   The telemetry-based rule definition.
    #   @return [Types::TelemetryRule]
    #
    # @!attribute [rw] slo_rule
    #   An alert on the burn rate or the error budget of a service level
    #   objective (SLO) in the same space. On UpdateAlert, omitted members
    #   stay unchanged and a supplied block replaces that block whole. An
    #   alert cannot switch between telemetryRule and sloRule.
    #   @return [Types::SloRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Rule AWS API Documentation
    #
    class Rule < Struct.new(
      :telemetry_rule,
      :slo_rule,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class TelemetryRule < Rule; end
      class SloRule < Rule; end
      class Unknown < Rule; end
    end

    # The pass threshold for an evaluator. Specify exactly one of minScore,
    # for a numeric evaluator whose scoreDirection is HIGHER\_IS\_BETTER,
    # maxScore, for a numeric evaluator whose scoreDirection is
    # LOWER\_IS\_BETTER, or passLabels, for a categorical evaluator.
    #
    # @note RuleThreshold is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RuleThreshold is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RuleThreshold corresponding to the set member.
    #
    # @!attribute [rw] min_score
    #   The minimum passing score, for a numeric evaluator. A finite number
    #   from -1e9 to 1e9.
    #   @return [Float]
    #
    # @!attribute [rw] max_score
    #   The maximum passing score, for a numeric evaluator whose
    #   scoreDirection is LOWER\_IS\_BETTER. A finite number from -1e9 to
    #   1e9.
    #   @return [Float]
    #
    # @!attribute [rw] pass_labels
    #   The labels that pass, for a categorical evaluator. From 1 to 16
    #   labels, each up to 256 characters.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RuleThreshold AWS API Documentation
    #
    class RuleThreshold < Struct.new(
      :min_score,
      :max_score,
      :pass_labels,
      :unknown)
      SENSITIVE = [:pass_labels]
      include Aws::Structure
      include Aws::Structure::Union

      class MinScore < RuleThreshold; end
      class MaxScore < RuleThreshold; end
      class PassLabels < RuleThreshold; end
      class Unknown < RuleThreshold; end
    end

    # A run-level check, made of a metric and the bound it must meet.
    #
    # @!attribute [rw] metric
    #   The metric the gate measures over the run's cases.
    #   @return [Types::RunMetric]
    #
    # @!attribute [rw] bound
    #   The bound the metric must meet for the gate to hold. Required for
    #   every metric except regressedScores, which takes no bound
    #   (RULE\_BOUND\_INVALID if it has one, FIELD\_REQUIRED if another
    #   metric has none).
    #   @return [Types::GateBound]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RunGate AWS API Documentation
    #
    class RunGate < Struct.new(
      :metric,
      :bound)
      SENSITIVE = []
      include Aws::Structure
    end

    # A metric that a gate measures over the run's cases.
    #
    # @note RunMetric is a union - when making an API calls you must set exactly one of the members.
    #
    # @note RunMetric is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of RunMetric corresponding to the set member.
    #
    # @!attribute [rw] pass_rate
    #   The share of cases that pass. Higher is better.
    #   @return [Types::Unit]
    #
    # @!attribute [rw] not_scored_rate
    #   The share of cases with no score. Lower is better. When no min or
    #   max gate names this metric, a max of 0.05 applies; a vsControl gate
    #   on it does not replace that default.
    #   @return [Types::Unit]
    #
    # @!attribute [rw] evaluator_average
    #   The average score of a numeric evaluator. Higher is better, so the
    #   gate takes min, unless the evaluator's scoreDirection is
    #   LOWER\_IS\_BETTER, when it takes max.
    #   @return [Types::EvaluatorRef]
    #
    # @!attribute [rw] regressed_cases
    #   The cases that pass on the control and fail on the target, of the
    #   cases both runs have, each judged on both sides by the rule's
    #   criteria on the evaluators both runs have. Lower is better. Requires
    #   a control (RULE\_CONTROL\_REQUIRED).
    #   @return [Types::Unit]
    #
    # @!attribute [rw] fixed_cases
    #   The cases that fail on the control and pass on the target, of the
    #   cases both runs have, each judged on both sides by the rule's
    #   criteria on the evaluators both runs have. Higher is better.
    #   Requires a control (RULE\_CONTROL\_REQUIRED).
    #   @return [Types::Unit]
    #
    # @!attribute [rw] regressed_scores
    #   Fails the run when, for any case that both runs scored, on any
    #   evaluator that both runs have, the target scored worse than the
    #   control: lower, or higher for an evaluator whose scoreDirection is
    #   LOWER\_IS\_BETTER on the target run. Requires a control
    #   (RULE\_CONTROL\_REQUIRED). Takes no bound.
    #   @return [Types::Unit]
    #
    # @!attribute [rw] unpaired_case_rate
    #   The share of cases that are not judged on both the target and the
    #   control. Lower is better. Requires a control
    #   (RULE\_CONTROL\_REQUIRED). Checked only when the rule has a gate on
    #   it: comparing with a control adds no gate.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RunMetric AWS API Documentation
    #
    class RunMetric < Struct.new(
      :pass_rate,
      :not_scored_rate,
      :evaluator_average,
      :regressed_cases,
      :fixed_cases,
      :regressed_scores,
      :unpaired_case_rate,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PassRate < RunMetric; end
      class NotScoredRate < RunMetric; end
      class EvaluatorAverage < RunMetric; end
      class RegressedCases < RunMetric; end
      class FixedCases < RunMetric; end
      class RegressedScores < RunMetric; end
      class UnpairedCaseRate < RunMetric; end
      class Unknown < RunMetric; end
    end

    # Statistics from the agent's spans for a run's cases, read after the
    # run ended.
    #
    # Informational only; it is never used for the verdict or for access
    # control. Only spans from the service of the experiment's target are
    # read, and for reported runs, only from its environment.
    #
    # @!attribute [rw] status
    #   The status of the stats. PENDING from the end of the run until they
    #   are computed, usually a minute or two and up to about 15 minutes
    #   while the run's spans are still arriving.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Why the stats are UNAVAILABLE. Absent otherwise.
    #   @return [String]
    #
    # @!attribute [rw] cases_read
    #   The number of cases with a traced turn that were read. All such
    #   cases, up to 1,000; beyond that, the 1,000 whose caseId has the
    #   smallest SHA-256 hash, or fewer when their turns exceed 10,000
    #   traces.
    #   @return [Integer]
    #
    # @!attribute [rw] sampled
    #   Whether the run had more cases with a traced turn than casesRead.
    #   @return [Boolean]
    #
    # @!attribute [rw] cases_with_spans
    #   The number of cases read that had at least one of the agent's
    #   spans. Every value in attributes and metrics is computed over these
    #   cases.
    #   @return [Integer]
    #
    # @!attribute [rw] attributes
    #   The values each span attribute took across the cases with spans, up
    #   to 20 attributes.
    #   @return [Array<Types::TraceAttributeStats>]
    #
    # @!attribute [rw] metrics
    #   Per-case metrics, with their statistics across the cases with spans,
    #   up to 20 metrics.
    #   @return [Array<Types::TraceMetricStats>]
    #
    # @!attribute [rw] computed_at
    #   The time when the stats were computed.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/RunTraceStats AWS API Documentation
    #
    class RunTraceStats < Struct.new(
      :status,
      :status_reason,
      :cases_read,
      :sampled,
      :cases_with_spans,
      :attributes,
      :metrics,
      :computed_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group of actions within an access grant, together with the resource
    # scopes and context conditions that apply to exactly those actions.
    #
    # @!attribute [rw] actions
    #   The actions this group applies to.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resources
    #   Optional resource scopes constraining these actions to specific
    #   resources.
    #   @return [Array<Types::ResourceScope>]
    #
    # @!attribute [rw] context_conditions
    #   Optional context conditions for fine-grained access control on these
    #   actions.
    #   @return [Hash<String,Array<String>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ScopedActions AWS API Documentation
    #
    class ScopedActions < Struct.new(
      :actions,
      :resources,
      :context_conditions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Why an evaluator produced no result for a case.
    #
    # @!attribute [rw] code
    #   The reason the evaluator produced no result.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ScoringError AWS API Documentation
    #
    class ScoringError < Struct.new(
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The ID of the domain to search within.
    #   @return [String]
    #
    # @!attribute [rw] search_query
    #   A search term to match against user names, display names, and IDs.
    #   Pass * to list all principals. Maximum 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return. Defaults to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Supply the same
    #   searchQuery used on the request that returned it. Tokens expire
    #   after 24 hours.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SearchPrincipalsInput AWS API Documentation
    #
    class SearchPrincipalsInput < Struct.new(
      :domain_id,
      :search_query,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] results
    #   The list of matching principals.
    #   @return [Array<Types::PrincipalSearchResult>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results, or null if there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SearchPrincipalsOutput AWS API Documentation
    #
    class SearchPrincipalsOutput < Struct.new(
      :results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service quota was exceeded.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a query session, including its identifier,
    # name, and activity timestamps.
    #
    # @!attribute [rw] session_id
    #   The unique ID of the session.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the session was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_activity_at
    #   The timestamp of the most recent activity in the session.
    #   @return [Time]
    #
    # @!attribute [rw] session_name
    #   The human-readable name of the session. Names under `/aws/` are
    #   reserved for service integrations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SessionSummary AWS API Documentation
    #
    class SessionSummary < Struct.new(
      :session_id,
      :created_at,
      :last_activity_at,
      :session_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # What an SLO measures. Exactly one member is set.
    #
    # @note Sli is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Sli is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Sli corresponding to the set member.
    #
    # @!attribute [rw] events
    #   Request-based: the share of events that were good, out of all
    #   events.
    #   @return [Types::SliEvents]
    #
    # @!attribute [rw] periods
    #   Time-slice: the share of periods that were good.
    #   @return [Types::SliPeriods]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Sli AWS API Documentation
    #
    class Sli < Struct.new(
      :events,
      :periods,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Events < Sli; end
      class Periods < Sli; end
      class Unknown < Sli; end
    end

    # A request-based SLI. Provide total and exactly one of bad or good.
    # When good is provided, bad is derived as total minus good. Each query
    # must aggregate to a single series and count events over whatever range
    # it is given, because the service chooses the range it substitutes for
    # the interval placeholder.
    #
    # @!attribute [rw] bad
    #   Query counting bad events over the given range.
    #   @return [Types::AlertRuleQuery]
    #
    # @!attribute [rw] good
    #   Query counting good events over the given range.
    #   @return [Types::AlertRuleQuery]
    #
    # @!attribute [rw] total
    #   Query counting all events over the given range.
    #   @return [Types::AlertRuleQuery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SliEvents AWS API Documentation
    #
    class SliEvents < Struct.new(
      :bad,
      :good,
      :total)
      SENSITIVE = []
      include Aws::Structure
    end

    # The comparison that judges one period of a time-slice SLI.
    #
    # @!attribute [rw] comparator
    #   The comparison applied to the period's value.
    #   @return [String]
    #
    # @!attribute [rw] threshold
    #   The value the period's result is compared against.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SliPeriodCondition AWS API Documentation
    #
    class SliPeriodCondition < Struct.new(
      :comparator,
      :threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # A time-slice SLI. The query produces one value per period, and each
    # period is judged good or bad against a threshold. Provide exactly one
    # of good or bad. A period whose query returns no data is held for up to
    # an hour in case its data arrives late. If it is still empty after
    # that, it counts as good and is added to the total. Periods that are
    # never evaluated, because evaluation stopped for longer than the
    # catch-up limit, count as neither good nor bad.
    #
    # @!attribute [rw] period_minutes
    #   The length of each period in minutes, aligned to the clock: 1 or 5.
    #   Defaults to 1. The error budget is counted in periods.
    #   @return [Integer]
    #
    # @!attribute [rw] query
    #   Query for the per-period value, such as a p99 latency or a success
    #   ratio, evaluated once per period over that period's data only.
    #   @return [Types::AlertRuleQuery]
    #
    # @!attribute [rw] good
    #   A period is good when its value meets this condition.
    #   @return [Types::SliPeriodCondition]
    #
    # @!attribute [rw] bad
    #   A period is bad when its value meets this condition.
    #   @return [Types::SliPeriodCondition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SliPeriods AWS API Documentation
    #
    class SliPeriods < Struct.new(
      :period_minutes,
      :query,
      :good,
      :bad)
      SENSITIVE = []
      include Aws::Structure
    end

    # The condition of an SLO alert. Exactly one member is set.
    #
    # @note SloAlertCondition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SloAlertCondition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SloAlertCondition corresponding to the set member.
    #
    # @!attribute [rw] burn_rate
    #   Fire on how fast the error budget is being spent.
    #   @return [Types::SloBurnRateCondition]
    #
    # @!attribute [rw] error_budget
    #   Fire on how much of the error budget has been spent.
    #   @return [Types::SloErrorBudgetCondition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloAlertCondition AWS API Documentation
    #
    class SloAlertCondition < Struct.new(
      :burn_rate,
      :error_budget,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class BurnRate < SloAlertCondition; end
      class ErrorBudget < SloAlertCondition; end
      class Unknown < SloAlertCondition; end
    end

    # A burn-rate condition. With a single window, the burn rate over
    # windowMinutes is compared with the thresholds. With a short window as
    # well, the lower of the two burn rates is compared, so the alert fires
    # only when both windows breach. At least one threshold is required;
    # each is breached at or above its value. CRITICAL takes precedence over
    # WARNING.
    #
    # @!attribute [rw] window_minutes
    #   The burn-rate window in multiples of 5 minutes, from 5 through 10080
    #   (7 days).
    #   @return [Integer]
    #
    # @!attribute [rw] short_window_minutes
    #   The short window of a pair, in multiples of 5 minutes from 5 through
    #   10080 and shorter than windowMinutes. Omit for a single window.
    #   Recommended pairs are 60/5, 360/30, 1440/60 and 4320/360.
    #   @return [Integer]
    #
    # @!attribute [rw] warning_threshold
    #   The alert is WARNING when the burn rate reaches or exceeds this
    #   multiple of the sustainable rate. Greater than 0.
    #   @return [Float]
    #
    # @!attribute [rw] critical_threshold
    #   The alert is CRITICAL when the burn rate reaches or exceeds this
    #   multiple of the sustainable rate. Greater than 0, and greater than
    #   warningThreshold when both are set.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloBurnRateCondition AWS API Documentation
    #
    class SloBurnRateCondition < Struct.new(
      :window_minutes,
      :short_window_minutes,
      :warning_threshold,
      :critical_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # A calendar window that restarts at each week or month boundary.
    #
    # @!attribute [rw] unit
    #   The calendar unit of the window.
    #   @return [String]
    #
    # @!attribute [rw] week_start_day
    #   The day a week starts on. Allowed only when the unit is WEEK.
    #   Defaults to MONDAY.
    #   @return [String]
    #
    # @!attribute [rw] time_zone
    #   The IANA time zone that defines the period boundaries, such as
    #   Europe/London. Defaults to UTC.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloCalendarWindow AWS API Documentation
    #
    class SloCalendarWindow < Struct.new(
      :unit,
      :week_start_day,
      :time_zone)
      SENSITIVE = []
      include Aws::Structure
    end

    # The error budget of an SLO over its window so far.
    #
    # @!attribute [rw] unit
    #   Whether the budget is counted in events or in periods.
    #   @return [String]
    #
    # @!attribute [rw] total
    #   The budget allowed in the window so far.
    #   @return [Float]
    #
    # @!attribute [rw] consumed
    #   The budget spent in the window so far.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloErrorBudget AWS API Documentation
    #
    class SloErrorBudget < Struct.new(
      :unit,
      :total,
      :consumed)
      SENSITIVE = []
      include Aws::Structure
    end

    # An error-budget condition on the share of the error budget consumed
    # over the SLO's window, from 0 to 1. At least one threshold is
    # required; each is breached at or above its value. A criticalThreshold
    # of 1 fires when the SLO itself misses its target.
    #
    # @!attribute [rw] warning_threshold
    #   The alert is WARNING when the consumed ratio reaches or exceeds this
    #   value. Greater than 0 and at most 1.
    #   @return [Float]
    #
    # @!attribute [rw] critical_threshold
    #   The alert is CRITICAL when the consumed ratio reaches or exceeds
    #   this value. Greater than 0 and at most 1, and greater than
    #   warningThreshold when both are set.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloErrorBudgetCondition AWS API Documentation
    #
    class SloErrorBudgetCondition < Struct.new(
      :warning_threshold,
      :critical_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters for ListOmniSlos. All members are optional, and each omitted
    # member is unconstrained. At most one of names, namePrefix and ids may
    # be provided. The remaining members combine with AND.
    #
    # @!attribute [rw] name_prefix
    #   SLOs whose name starts with this prefix. Mutually exclusive with
    #   names and ids.
    #   @return [String]
    #
    # @!attribute [rw] names
    #   SLOs whose name exactly matches any entry. Mutually exclusive with
    #   namePrefix and ids.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ids
    #   SLOs whose sloId exactly matches any entry. Mutually exclusive with
    #   names and namePrefix.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state_value
    #   SLOs currently in any of these states.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloFilterCriteria AWS API Documentation
    #
    class SloFilterCriteria < Struct.new(
      :name_prefix,
      :names,
      :ids,
      :state_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The reliability target of an SLO.
    #
    # @!attribute [rw] target
    #   The target attainment as a percentage, greater than 0 and less than
    #   100, with at most three decimal places. For example, 99.9.
    #   @return [Float]
    #
    # @!attribute [rw] warning_budget_consumed_ratio
    #   The share of the error budget consumed at which the SLO enters the
    #   WARNING state, greater than 0 and less than 1. There is no default:
    #   when absent, the SLO is never WARNING.
    #   @return [Float]
    #
    # @!attribute [rw] time_window
    #   The window the target is measured over. Together with the target it
    #   defines the error budget.
    #   @return [Types::SloTimeWindow]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloObjective AWS API Documentation
    #
    class SloObjective < Struct.new(
      :target,
      :warning_budget_consumed_ratio,
      :time_window)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current measurements of one SLO. The figures are absent when the
    # SLO is in the NODATA state, when nothing was counted in its window, or
    # when its figures are not fresh; the state and measuredAt are always
    # present.
    #
    # @!attribute [rw] slo_id
    #   The identifier of the SLO, as requested.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The current state of the SLO.
    #   @return [Types::SloReportState]
    #
    # @!attribute [rw] measured_at
    #   The time the report was computed. The same for every report in a
    #   response. The figures reflect readings published shortly before this
    #   time; a reading too old to use leaves the figures absent rather than
    #   reporting a stale value.
    #   @return [Time]
    #
    # @!attribute [rw] attainment
    #   The percentage of good events or good periods over the SLO's own
    #   window, from 0 to 100.
    #   @return [Float]
    #
    # @!attribute [rw] error_budget_consumed_ratio
    #   The share of the error budget consumed over the window: 0 means
    #   untouched, 1 means used up, and above 1 means overspent.
    #   @return [Float]
    #
    # @!attribute [rw] burn_rate
    #   The burn rate over the requested window.
    #   @return [Types::SloReportBurnRate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloReport AWS API Documentation
    #
    class SloReport < Struct.new(
      :slo_id,
      :state,
      :measured_at,
      :attainment,
      :error_budget_consumed_ratio,
      :burn_rate)
      SENSITIVE = []
      include Aws::Structure
    end

    # The rate at which an SLO is spending its error budget over a recent
    # window.
    #
    # @!attribute [rw] window_minutes
    #   The window actually used, in minutes: the requested window,
    #   shortened to the time the SLO's current SLI took effect when it
    #   reaches back before it.
    #   @return [Integer]
    #
    # @!attribute [rw] value
    #   The rate of budget spend over the window. 1 means on pace to use
    #   exactly the budget over the SLO's window. Absent when there was no
    #   traffic in it.
    #   @return [Float]
    #
    # @!attribute [rw] estimated_exhaustion_time
    #   When the error budget runs out if this burn rate continues. A
    #   projection, not a guarantee. Absent when the budget is used up or
    #   the rate does not exhaust it before the window ends.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloReportBurnRate AWS API Documentation
    #
    class SloReportBurnRate < Struct.new(
      :window_minutes,
      :value,
      :estimated_exhaustion_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The burn-rate window a BatchGetOmniSloReport request asks for.
    #
    # @!attribute [rw] window_minutes
    #   The window in minutes: 10 to 10080 (7 days), a multiple of 5.
    #   Defaults to 60.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloReportBurnRateInput AWS API Documentation
    #
    class SloReportBurnRateInput < Struct.new(
      :window_minutes)
      SENSITIVE = []
      include Aws::Structure
    end

    # An SLO a BatchGetOmniSloReport request could not report on.
    #
    # @!attribute [rw] slo_id
    #   The identifier of the SLO, as requested.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   Why the SLO could not be reported on.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloReportError AWS API Documentation
    #
    class SloReportError < Struct.new(
      :slo_id,
      :error_code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current state of an SLO, without the measurement at its last
    # change.
    #
    # @!attribute [rw] value
    #   The current state of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] no_data_reason
    #   Why the SLO cannot be measured. Set only when the state is NODATA.
    #   @return [String]
    #
    # @!attribute [rw] transitioned_at
    #   When the state last changed. Absent when the SLO has not been
    #   evaluated yet.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloReportState AWS API Documentation
    #
    class SloReportState < Struct.new(
      :value,
      :no_data_reason,
      :transitioned_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A rolling window covering the most recent days.
    #
    # @!attribute [rw] days
    #   The length of the window in days: 1, 7, 28 or 30.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloRollingWindow AWS API Documentation
    #
    class SloRollingWindow < Struct.new(
      :days)
      SENSITIVE = []
      include Aws::Structure
    end

    # An alert built on a service level objective (SLO). The service
    # evaluates the SLO's published burn rates and error budget on the
    # alert's behalf and GetAlert returns the rule as written. CreateAlert
    # requires sloId, condition and evaluation. UpdateAlert applies each
    # supplied member independently and preserves omitted members.
    #
    # @!attribute [rw] slo_id
    #   The SLO the alert is built on. It must be in the same space as the
    #   alert, and the caller must be allowed to read it. Required on
    #   create; omit on update to keep the current SLO.
    #   @return [String]
    #
    # @!attribute [rw] condition
    #   What makes the alert fire. Exactly one member is set. Required on
    #   create; omit on update to keep the current condition. When supplied
    #   on update, the condition block is replaced whole.
    #   @return [Types::SloAlertCondition]
    #
    # @!attribute [rw] evaluation
    #   The evaluation cadence and durations. Required on create; omit on
    #   update to keep the current evaluation settings. When supplied on
    #   update, the evaluation block is replaced whole.
    #   @return [Types::AlertEvaluation]
    #
    # @!attribute [rw] no_data
    #   How the alert behaves when no fresh SLO measurement is available.
    #   Omit on create to use NODATA. Omit on update to keep the current
    #   behavior. When supplied on update, the noData block is replaced
    #   whole.
    #   @return [Types::NoData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloRule AWS API Documentation
    #
    class SloRule < Struct.new(
      :slo_id,
      :condition,
      :evaluation,
      :no_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # The service an SLO is about, as OpenTelemetry resource attributes.
    # Only serviceName is required; set the other members to tell apart
    # services that share a name.
    #
    # @!attribute [rw] service_name
    #   The name of the service, the OpenTelemetry service.name attribute.
    #   @return [String]
    #
    # @!attribute [rw] service_namespace
    #   The namespace of the service, the OpenTelemetry service.namespace
    #   attribute.
    #   @return [String]
    #
    # @!attribute [rw] cloud_provider
    #   The cloud provider the service runs on, the OpenTelemetry
    #   cloud.provider attribute, such as aws.
    #   @return [String]
    #
    # @!attribute [rw] cloud_account_id
    #   The cloud account the service runs in, the OpenTelemetry
    #   cloud.account.id attribute.
    #   @return [String]
    #
    # @!attribute [rw] cloud_region
    #   The cloud region the service runs in, the OpenTelemetry cloud.region
    #   attribute, such as us-east-1.
    #   @return [String]
    #
    # @!attribute [rw] deployment_environment_name
    #   The deployment environment of the service, the OpenTelemetry
    #   deployment.environment.name attribute, such as prod.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloServiceAttributes AWS API Documentation
    #
    class SloServiceAttributes < Struct.new(
      :service_name,
      :service_namespace,
      :cloud_provider,
      :cloud_account_id,
      :cloud_region,
      :deployment_environment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current state of an SLO, with the measurement taken when the state
    # last changed.
    #
    # @!attribute [rw] value
    #   The current state of the SLO.
    #   @return [String]
    #
    # @!attribute [rw] no_data_reason
    #   Why the SLO cannot be measured. Set only when the state is NODATA.
    #   @return [String]
    #
    # @!attribute [rw] transitioned_at
    #   When the state last changed.
    #   @return [Time]
    #
    # @!attribute [rw] state_transition_measurement
    #   The measurement at the time the state last changed. Not a live
    #   figure.
    #   @return [Types::SloStateTransitionMeasurement]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloStateInfo AWS API Documentation
    #
    class SloStateInfo < Struct.new(
      :value,
      :no_data_reason,
      :transitioned_at,
      :state_transition_measurement)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attainment and error budget of an SLO at the time its state last
    # changed.
    #
    # @!attribute [rw] attainment
    #   The percentage of good events or good periods over the window, from
    #   0 to 100.
    #   @return [Float]
    #
    # @!attribute [rw] error_budget_consumed_ratio
    #   The share of the error budget consumed. Greater than 1 when the
    #   state is CRITICAL.
    #   @return [Float]
    #
    # @!attribute [rw] error_budget
    #   The error budget allowed and consumed over the window so far.
    #   @return [Types::SloErrorBudget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloStateTransitionMeasurement AWS API Documentation
    #
    class SloStateTransitionMeasurement < Struct.new(
      :attainment,
      :error_budget_consumed_ratio,
      :error_budget)
      SENSITIVE = []
      include Aws::Structure
    end

    # The window an SLO's objective is measured over. Exactly one member is
    # set.
    #
    # @note SloTimeWindow is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SloTimeWindow is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SloTimeWindow corresponding to the set member.
    #
    # @!attribute [rw] rolling
    #   A window covering the most recent days, moving with every
    #   evaluation.
    #   @return [Types::SloRollingWindow]
    #
    # @!attribute [rw] calendar
    #   A calendar week or month. The totals restart at each boundary.
    #   @return [Types::SloCalendarWindow]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SloTimeWindow AWS API Documentation
    #
    class SloTimeWindow < Struct.new(
      :rolling,
      :calendar,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Rolling < SloTimeWindow; end
      class Calendar < SloTimeWindow; end
      class Unknown < SloTimeWindow; end
    end

    # Detailed information about a space.
    #
    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the space.
    #   @return [String]
    #
    # @!attribute [rw] space_arn
    #   The Amazon Resource Name (ARN) of the space.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain the space belongs to.
    #   Absent when the space is not associated with a domain, so callers
    #   must tolerate its absence.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The region where this space was created.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_configuration
    #   Identity Center settings for this space. Absent for IAM-only spaces.
    #   @return [Types::SpaceIdentityCenterConfiguration]
    #
    # @!attribute [rw] owner_account_id
    #   AWS account ID that owns this space.
    #   @return [String]
    #
    # @!attribute [rw] data_access_role_arn
    #   The ARN of the IAM role used for data access.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the space was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the space was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] agent_core_evaluation_role_arn
    #   The ARN of the IAM role used by AgentCore online evaluation. Absent
    #   when the space was created without one.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the space.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Reason for the current space status.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How the space's data at rest is encrypted. Always populated: a
    #   space with no customer managed key reports `encryptionStrategy`
    #   AWS\_OWNED and no `kmsKeyArn`.
    #   @return [Types::EncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Space AWS API Documentation
    #
    class Space < Struct.new(
      :space_id,
      :name,
      :space_arn,
      :domain_arn,
      :region,
      :identity_center_configuration,
      :owner_account_id,
      :data_access_role_arn,
      :created_at,
      :updated_at,
      :agent_core_evaluation_role_arn,
      :status,
      :status_reason,
      :encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies what the credentials are for: either an existing space, or
    # a target account in a domain. Specify spaceId, or both domainId and
    # targetAccountId.
    #
    # @!attribute [rw] space_id
    #   The ID of an existing space to return credentials for.
    #   @return [String]
    #
    # @!attribute [rw] domain_id
    #   The ID of the domain, when returning credentials for a target
    #   account that does not yet have a space.
    #   @return [String]
    #
    # @!attribute [rw] target_account_id
    #   The ID of the target member account. Required when domainId is set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SpaceCredentialRequestContext AWS API Documentation
    #
    class SpaceCredentialRequestContext < Struct.new(
      :space_id,
      :domain_id,
      :target_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The space data access role in an organization member account.
    #
    # @!attribute [rw] arn
    #   The ARN of the space data access role in the target account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SpaceDataAccessRole AWS API Documentation
    #
    class SpaceDataAccessRole < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Settings for the space data access role created by
    # CreateProvisioningRolesForOrganization.
    #
    # @!attribute [rw] include_policies
    #   Optional AWS managed policies to attach to the space data access
    #   role. Omit or leave empty for none.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SpaceDataAccessRoleConfiguration AWS API Documentation
    #
    class SpaceDataAccessRoleConfiguration < Struct.new(
      :include_policies)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity Center settings for a space.
    #
    # @!attribute [rw] region
    #   The Region where this space sends Identity Center requests.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SpaceIdentityCenterConfiguration AWS API Documentation
    #
    class SpaceIdentityCenterConfiguration < Struct.new(
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of a space. Call GetSpace for the full space.
    #
    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A name that identifies the space.
    #   @return [String]
    #
    # @!attribute [rw] space_arn
    #   The Amazon Resource Name (ARN) of the space.
    #   @return [String]
    #
    # @!attribute [rw] domain_arn
    #   The Amazon Resource Name (ARN) of the domain the space belongs to.
    #   Absent when the space is not associated with a domain, so callers
    #   must tolerate its absence.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The region where this space was created.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   AWS account ID that owns this space.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the space.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Reason for the current space status.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the space was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the space was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SpaceSummary AWS API Documentation
    #
    class SpaceSummary < Struct.new(
      :space_id,
      :name,
      :space_arn,
      :domain_arn,
      :region,
      :owner_account_id,
      :status,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment to start the run in.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token for safe retries. Repeated requests with the same
    #   token return the original run instead of starting another.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   An optional rule. When present, the run gets a verdict when it ends.
    #   @return [Types::ExperimentRule]
    #
    # @!attribute [rw] evaluators
    #   The evaluators to score the run with, from 1 to 10 for a hosted run.
    #   The run's rule can reference only these evaluators.
    #   @return [Array<Types::ExperimentEvaluator>]
    #
    # @!attribute [rw] target
    #   The version of the experiment's target to run. Hosted runs support
    #   only agentCoreRuntime.
    #   @return [Types::TargetConfig]
    #
    # @!attribute [rw] dataset
    #   The dataset to run, with source AGENTCORE, an id and a published
    #   version. Fails with FIELD\_REQUIRED without a version, and the
    #   version cannot be DRAFT. Omit caseCount and contentHash.
    #   @return [Types::ExperimentRunDataset]
    #
    # @!attribute [rw] control
    #   An optional control to compare the run with. A target control starts
    #   a second run on the same dataset alongside this one, which uses a
    #   second AgentCore batch evaluation and counts toward the
    #   experiment's run quota. Required by rules that use vsControl or
    #   paired metrics (RULE\_CONTROL\_REQUIRED).
    #   @return [Types::ControlSource]
    #
    # @!attribute [rw] metadata
    #   Additional details about what the run tested, beyond the target and
    #   dataset versions.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] description
    #   An optional description of the run, up to 1024 characters with no
    #   control characters. Cannot be changed after the run starts.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartExperimentRunInput AWS API Documentation
    #
    class StartExperimentRunInput < Struct.new(
      :experiment_id,
      :client_token,
      :rule,
      :evaluators,
      :target,
      :dataset,
      :control,
      :metadata,
      :description)
      SENSITIVE = [:metadata, :description]
      include Aws::Structure
    end

    # @!attribute [rw] run
    #   The details of the started run, including its service-generated
    #   runId.
    #   @return [Types::ExperimentRunDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartExperimentRunOutput AWS API Documentation
    #
    class StartExperimentRunOutput < Struct.new(
      :run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] query_string
    #   The query string to execute.
    #   @return [String]
    #
    # @!attribute [rw] session_id
    #   The unique ID of the session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartTelemetryQueryRequest AWS API Documentation
    #
    class StartTelemetryQueryRequest < Struct.new(
      :query_string,
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] query_id
    #   The unique ID of the query.
    #   @return [String]
    #
    # @!attribute [rw] session_id
    #   The unique ID of the session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartTelemetryQueryResponse AWS API Documentation
    #
    class StartTelemetryQueryResponse < Struct.new(
      :query_id,
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_name
    #   A human-readable name for the session. Names under `/aws/` are
    #   reserved for service integrations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartTelemetryQuerySessionRequest AWS API Documentation
    #
    class StartTelemetryQuerySessionRequest < Struct.new(
      :session_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_id
    #   The unique ID of the session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StartTelemetryQuerySessionResponse AWS API Documentation
    #
    class StartTelemetryQuerySessionResponse < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment the run belongs to.
    #   @return [String]
    #
    # @!attribute [rw] run_id
    #   The ID of the run to stop.
    #   @return [String]
    #
    # @!attribute [rw] detail
    #   An optional reason for stopping the run, stored as the run's
    #   statusDetail. For example, "agent unreachable after 5 consecutive
    #   errors".
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopExperimentRunInput AWS API Documentation
    #
    class StopExperimentRunInput < Struct.new(
      :experiment_id,
      :run_id,
      :detail)
      SENSITIVE = [:detail]
      include Aws::Structure
    end

    # @!attribute [rw] run
    #   The details of the run after the stop request.
    #   @return [Types::ExperimentRunDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopExperimentRunOutput AWS API Documentation
    #
    class StopExperimentRunOutput < Struct.new(
      :run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] query_id
    #   The unique ID of the query.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopTelemetryQueryRequest AWS API Documentation
    #
    class StopTelemetryQueryRequest < Struct.new(
      :query_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopTelemetryQueryResponse AWS API Documentation
    #
    class StopTelemetryQueryResponse < Aws::EmptyStructure; end

    # @!attribute [rw] session_id
    #   The unique ID of the session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopTelemetryQuerySessionRequest AWS API Documentation
    #
    class StopTelemetryQuerySessionRequest < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/StopTelemetryQuerySessionResponse AWS API Documentation
    #
    class StopTelemetryQuerySessionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] text
    #   The feedback to record, as free text — what was helpful, wrong, or
    #   missing. A request that omits it, or whose value is only whitespace,
    #   returns a ValidationException.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SubmitFeedbackInput AWS API Documentation
    #
    class SubmitFeedbackInput < Struct.new(
      :text)
      SENSITIVE = [:text]
      include Aws::Structure
    end

    # SubmitFeedback returns no body: feedback is opaque to the caller once
    # sent (there is no retrieval path), so the server-minted id is not
    # surfaced.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/SubmitFeedbackOutput AWS API Documentation
    #
    class SubmitFeedbackOutput < Aws::EmptyStructure; end

    # The version of the experiment's target that a run tests. The member
    # must match the experiment's target definition.
    #
    # @note TargetConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TargetConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TargetConfig corresponding to the set member.
    #
    # @!attribute [rw] agent_core_runtime
    #   An endpoint of the experiment's AgentCore Runtime.
    #   @return [Types::AgentCoreRuntimeTarget]
    #
    # @!attribute [rw] https_endpoint
    #   A URL of the experiment's HTTPS service.
    #   @return [Types::HttpsEndpointTarget]
    #
    # @!attribute [rw] custom
    #   A label for what was tried, for a custom target.
    #   @return [Types::CustomTarget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TargetConfig AWS API Documentation
    #
    class TargetConfig < Struct.new(
      :agent_core_runtime,
      :https_endpoint,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AgentCoreRuntime < TargetConfig; end
      class HttpsEndpoint < TargetConfig; end
      class Custom < TargetConfig; end
      class Unknown < TargetConfig; end
    end

    # The kind of target, with its identity.
    #
    # @note TargetDefinition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TargetDefinition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TargetDefinition corresponding to the set member.
    #
    # @!attribute [rw] agent_core_runtime
    #   An AgentCore Runtime, identified by its ARN.
    #   @return [Types::AgentCoreRuntimeDefinition]
    #
    # @!attribute [rw] https_endpoint
    #   A service reached over HTTPS, identified by its base URL.
    #   @return [Types::HttpsEndpointDefinition]
    #
    # @!attribute [rw] custom
    #   Any other target, such as a prompt, a model, or a script. Reported
    #   runs only.
    #   @return [Types::Unit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TargetDefinition AWS API Documentation
    #
    class TargetDefinition < Struct.new(
      :agent_core_runtime,
      :https_endpoint,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AgentCoreRuntime < TargetDefinition; end
      class HttpsEndpoint < TargetDefinition; end
      class Custom < TargetDefinition; end
      class Unknown < TargetDefinition; end
    end

    # Telemetry-based rule: what to query, how to evaluate the result, what
    # condition makes it fire, and what to do on missing data.
    #
    # @!attribute [rw] query
    #   The query expression to evaluate.
    #   @return [Types::AlertRuleQuery]
    #
    # @!attribute [rw] condition
    #   The condition that determines when the alert fires.
    #   @return [Types::AlertCondition]
    #
    # @!attribute [rw] evaluation
    #   The evaluation cadence and durations.
    #   @return [Types::AlertEvaluation]
    #
    # @!attribute [rw] no_data
    #   How the alert behaves when a query produces no data.
    #   @return [Types::NoData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TelemetryRule AWS API Documentation
    #
    class TelemetryRule < Struct.new(
      :query,
      :condition,
      :evaluation,
      :no_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # One sample from a telemetry stream attached to an anomaly.
    #
    # For a log anomaly this is a real log line of the matched pattern. The
    # structure is reused for other anomaly sample types; when a sample type
    # records its own time it populates `recordedAt`, and when it does not
    # (log lines today) the member is absent.
    #
    # @!attribute [rw] recorded_at
    #   Time the sample was recorded. Absent for log samples — the service
    #   does not store a per-line time, so the member is omitted. Present
    #   when a sample type records one.
    #   @return [Time]
    #
    # @!attribute [rw] message
    #   The sample text, as it was recorded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TelemetrySample AWS API Documentation
    #
    class TelemetrySample < Struct.new(
      :recorded_at,
      :message)
      SENSITIVE = [:message]
      include Aws::Structure
    end

    # The request was throttled due to exceeding the allowed request rate.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before retrying the request. Not
    #   always present.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # One contributor to the anomalous excess in an evidence window, and the
    # share of that excess it accounts for.
    #
    # @!attribute [rw] dimension
    #   The dimension this contributor is a value of.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The contributor's name.
    #   @return [String]
    #
    # @!attribute [rw] share
    #   Share attributed to this contributor, from 0.0 to 1.0. The basis
    #   differs by dimension: a tool share is a share of the anomalous
    #   excess, while an error-class or status-code share is a share of the
    #   total. The total is not on the response, so the bases cannot be
    #   reconciled — compare shares within a dimension, and do not sum
    #   across dimensions.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TopContributor AWS API Documentation
    #
    class TopContributor < Struct.new(
      :dimension,
      :name,
      :share)
      SENSITIVE = [:name]
      include Aws::Structure
    end

    # The values one span attribute took across the cases with spans.
    #
    # @!attribute [rw] name
    #   The span attribute these values are for.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the attribute's definition. Two runs' stats are
    #   comparable only at equal versions.
    #   @return [Integer]
    #
    # @!attribute [rw] distinct
    #   The number of distinct values across the cases.
    #   @return [Integer]
    #
    # @!attribute [rw] values_hash
    #   A SHA-256 hash of the sorted distinct values, one per line, in the
    #   form sha256:&lt;64 hex digits&gt;. Equal sets of values have equal
    #   hashes, even when values is truncated.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The most common values, up to 10, ordered by number of cases (most
    #   first) and then by value.
    #   @return [Array<Types::TraceAttributeValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TraceAttributeStats AWS API Documentation
    #
    class TraceAttributeStats < Struct.new(
      :name,
      :version,
      :distinct,
      :values_hash,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # One value of a span attribute and the number of cases it appeared in.
    #
    # @!attribute [rw] value
    #   The value, as the spans carry it.
    #   @return [String]
    #
    # @!attribute [rw] cases
    #   The number of cases with spans that had this value.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TraceAttributeValue AWS API Documentation
    #
    class TraceAttributeValue < Struct.new(
      :value,
      :cases)
      SENSITIVE = []
      include Aws::Structure
    end

    # This data type is part of Observations, which is in preview release
    # for Amazon CloudWatch Omni and is subject to change.
    #
    # Fields specific to a trace anomaly's evidence window.
    #
    # @!attribute [rw] error_count
    #   Failed calls in this window — the exact numerator behind an
    #   error-rate measurement. Kept rather than derived because
    #   reconstructing it from a rounded rate loses precision at high call
    #   volumes.
    #   @return [Integer]
    #
    # @!attribute [rw] alarmed_tools
    #   Tools that also crossed their own threshold in this window. See
    #   topContributors for what accounted for the excess.
    #   @return [Array<String>]
    #
    # @!attribute [rw] alarmed_tools_omitted
    #   Tools that also alarmed beyond those listed in alarmedTools.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TraceEvidenceDetails AWS API Documentation
    #
    class TraceEvidenceDetails < Struct.new(
      :error_count,
      :alarmed_tools,
      :alarmed_tools_omitted)
      SENSITIVE = [:alarmed_tools]
      include Aws::Structure
    end

    # One TRACES query selector block on a node/edge (see LogMetadata).
    #
    # @!attribute [rw] attributes
    #   One TRACES query-selector block: an exact span-store column mapped
    #   to the raw value it carries. Keys are store column names, not bare
    #   attribute names — the service identity and cloud dimensions arrive
    #   as "resource.attributes\['service.name'\]",
    #   "resource.attributes\['service.namespace'\]",
    #   "resource.attributes\['cloud.provider'\]",
    #   "resource.attributes\['cloud.account.id'\]",
    #   "resource.attributes\['cloud.region'\]" and
    #   "resource.attributes\['deployment.environment'\]", and span-level
    #   identity as "attributes\['aws.local.service'\]" and
    #   "attributes\['aws.local.environment'\]". Not every column is
    #   present on every block; which ones appear depends on what the span
    #   carried.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TraceMetadata AWS API Documentation
    #
    class TraceMetadata < Struct.new(
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A per-case metric, with its statistics across the cases with spans.
    #
    # @!attribute [rw] name
    #   The metric these statistics are for.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the metric's definition. Two runs' stats are
    #   comparable only at equal versions.
    #   @return [Integer]
    #
    # @!attribute [rw] count
    #   The number of cases with spans that had a value. The statistics are
    #   computed over these cases.
    #   @return [Integer]
    #
    # @!attribute [rw] mean
    #   The mean across the cases. Absent when count is 0.
    #   @return [Float]
    #
    # @!attribute [rw] p50
    #   The median across the cases. Absent when count is 0.
    #   @return [Float]
    #
    # @!attribute [rw] p90
    #   The 90th percentile across the cases. Absent when count is 0.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/TraceMetricStats AWS API Documentation
    #
    class TraceMetricStats < Struct.new(
      :name,
      :version,
      :count,
      :mean,
      :p50,
      :p90)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/Unit AWS API Documentation
    #
    class Unit < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The unique ID of the access profile to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the access profile. Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description of the access profile. Omit to leave unchanged.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateAccessProfileInput AWS API Documentation
    #
    class UpdateAccessProfileInput < Struct.new(
      :space_id,
      :profile_id,
      :name,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_profile
    #   The access profile.
    #   @return [Types::AccessProfile]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateAccessProfileOutput AWS API Documentation
    #
    class UpdateAccessProfileOutput < Struct.new(
      :access_profile)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] alert_id
    #   The alert to update.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The ID of the access profile associated with the alert.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new display name for the alert. Omit to leave the name unchanged
    #   (apply-if-present / PATCH). Same constraints as CreateAlert.name;
    #   the name is not the alert's identity, so a rename never changes the
    #   alertId.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description of the alert. Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that defines how the alert is evaluated. Omit to leave
    #   unchanged. For a telemetryRule, each of \{@code query}, \{@code
    #   condition}, \{@code evaluation} and \{@code noData} is replaced
    #   whole when present. For an sloRule, each of \{@code sloId}, \{@code
    #   condition}, \{@code evaluation} and \{@code noData} is applied only
    #   when supplied; omitted members keep their stored value, and a
    #   supplied block is replaced whole. Within any supplied block, an
    #   omitted optional member is cleared to unset (null/absent), not
    #   preserved from the stored alert or defaulted. The rule kind cannot
    #   change: supplying a sloRule for a telemetry alert, or a
    #   telemetryRule for an SLO alert, is a validation error.
    #   @return [Types::Rule]
    #
    # @!attribute [rw] notifications_enabled
    #   Whether actions (notifications) are enabled for this alert. Omitted
    #   = leave existing value unchanged.
    #   @return [Boolean]
    #
    # @!attribute [rw] notification_rules
    #   Replaces the entire notification rule list when present;
    #   full-replace, not merge. Omitted = leave existing rules unchanged.
    #   An empty list clears all rules (the alert keeps evaluating; only
    #   notifications stop).
    #   @return [Array<Types::NotificationRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateAlertInput AWS API Documentation
    #
    class UpdateAlertInput < Struct.new(
      :space_id,
      :alert_id,
      :profile_id,
      :name,
      :description,
      :rule,
      :notifications_enabled,
      :notification_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateAlertOutput AWS API Documentation
    #
    class UpdateAlertOutput < Aws::EmptyStructure; end

    # @!attribute [rw] domain_id
    #   The ID of the organization domain to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the organization domain. Omit to leave unchanged.
    #   Must be 3-63 characters: lowercase letters, numbers, and hyphens. It
    #   must begin and end with a letter or number and cannot contain
    #   consecutive hyphens.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers to configure for the domain. Omit to leave
    #   unchanged.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the domain. Omit to leave
    #   unchanged.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateDomainForOrganizationInput AWS API Documentation
    #
    class UpdateDomainForOrganizationInput < Struct.new(
      :domain_id,
      :name,
      :identity_providers,
      :identity_provider_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] organization_domain
    #   The details of the updated organization domain.
    #   @return [Types::OrganizationDomain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateDomainForOrganizationOutput AWS API Documentation
    #
    class UpdateDomainForOrganizationOutput < Struct.new(
      :organization_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_id
    #   The unique ID of the domain to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the domain. Omit to leave unchanged. Must be 3-63
    #   characters: lowercase letters, numbers, and hyphens. It must begin
    #   and end with a letter or number and cannot contain consecutive
    #   hyphens.
    #   @return [String]
    #
    # @!attribute [rw] identity_providers
    #   The identity providers to configure for the domain.
    #   @return [Array<String>]
    #
    # @!attribute [rw] identity_provider_configuration
    #   Identity provider configuration for the domain.
    #   @return [Types::IdentityProviderConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateDomainInput AWS API Documentation
    #
    class UpdateDomainInput < Struct.new(
      :domain_id,
      :name,
      :identity_providers,
      :identity_provider_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain
    #   The details of the updated domain.
    #   @return [Types::Domain]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateDomainOutput AWS API Documentation
    #
    class UpdateDomainOutput < Struct.new(
      :domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] experiment_id
    #   The ID of the experiment to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the experiment. Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description of the experiment. Omit to leave unchanged; an
    #   empty string clears it.
    #   @return [String]
    #
    # @!attribute [rw] experiment_config
    #   A new configuration for the experiment. Omit to leave unchanged.
    #   Replaces the configuration in full, and its member must match the
    #   experiment's type: a DATASET experiment takes only
    #   experimentConfig.dataset. The configuration is validated as in
    #   CreateExperiment: a new execution role requires iam:PassRole, the
    #   role must be assumable, and the results log group must exist and use
    #   the Standard log class. Applies to runs started after the update.
    #   @return [Types::ExperimentConfig]
    #
    # @!attribute [rw] baseline_run_id
    #   The ID of the run to make the experiment's baseline. Omit to leave
    #   unchanged; an empty string clears it. The run must be a COMPLETED
    #   target run of this experiment. A live control's run is rejected
    #   whether or not it has ended, but a run used as another run's
    #   historical control is a target run and is accepted. Otherwise fails
    #   with a ValidationException. Deleting the baseline run clears the
    #   baseline.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateExperimentInput AWS API Documentation
    #
    class UpdateExperimentInput < Struct.new(
      :experiment_id,
      :name,
      :description,
      :experiment_config,
      :baseline_run_id)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # @!attribute [rw] experiment
    #   The updated details of the experiment.
    #   @return [Types::ExperimentDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateExperimentOutput AWS API Documentation
    #
    class UpdateExperimentOutput < Struct.new(
      :experiment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request for updating an existing integration.
    #
    # @!attribute [rw] identifier
    #   Identifies the integration to update — exactly one of integrationId,
    #   integrationArn, or integrationName.
    #   @return [Types::IntegrationIdentifier]
    #
    # @!attribute [rw] credential
    #   The replacement credential used to authenticate with the provider.
    #   @return [Types::IntegrationCredential]
    #
    # @!attribute [rw] integration_attributes
    #   The provider-specific attributes to associate with the integration.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name of the IAM role assumed to access the
    #   integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateIntegrationInput AWS API Documentation
    #
    class UpdateIntegrationInput < Struct.new(
      :identifier,
      :credential,
      :integration_attributes,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The response from updating an integration.
    #
    # @!attribute [rw] integration
    #   The details of the updated integration. This is the same object
    #   returned by GetIntegration and CreateIntegration. Populated on a
    #   successful update; absent only if the post-update read-back of the
    #   resource did not complete.
    #   @return [Types::Integration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateIntegrationOutput AWS API Documentation
    #
    class UpdateIntegrationOutput < Struct.new(
      :integration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The id of the lookup table to update.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description of the lookup table. Omit to leave the
    #   description unchanged, or supply an empty string to remove it,
    #   leaving the table with no description.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The replacement CSV content of the lookup table. Omit to leave the
    #   content unchanged. At most one of body and queryId may be specified.
    #   @return [String]
    #
    # @!attribute [rw] query_id
    #   The identifier of a query whose results become the lookup table's
    #   content.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of a customer managed KMS key used to encrypt the lookup
    #   table's content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateLookupRequest AWS API Documentation
    #
    class UpdateLookupRequest < Struct.new(
      :identifier,
      :description,
      :body,
      :query_id,
      :kms_key_arn)
      SENSITIVE = [:body]
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The ARN of the lookup table.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the lookup table's content was last written.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateLookupResponse AWS API Documentation
    #
    class UpdateLookupResponse < Struct.new(
      :arn,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space.
    #   @return [String]
    #
    # @!attribute [rw] dashboard_id
    #   The unique ID of the dashboard.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The new dashboard definition, as a JSON document. Maximum 1 MiB.
    #   Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the dashboard. Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description of the dashboard. Omit to leave unchanged.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateOmniDashboardInput AWS API Documentation
    #
    class UpdateOmniDashboardInput < Struct.new(
      :space_id,
      :dashboard_id,
      :body,
      :name,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] omni_dashboard
    #   The dashboard.
    #   @return [Types::OmniDashboard]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateOmniDashboardOutput AWS API Documentation
    #
    class UpdateOmniDashboardOutput < Struct.new(
      :omni_dashboard)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space_id
    #   The unique ID of the space that owns the SLO.
    #   @return [String]
    #
    # @!attribute [rw] slo_id
    #   The SLO to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new display name. Renaming never changes the sloId or the ARN.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description.
    #   @return [String]
    #
    # @!attribute [rw] service_attributes
    #   Replaces the whole service attributes block, so resend every member
    #   to keep. Omit it to leave the stored attributes unchanged.
    #   @return [Types::SloServiceAttributes]
    #
    # @!attribute [rw] sli
    #   Replaces the whole SLI. Starts a new revision.
    #   @return [Types::Sli]
    #
    # @!attribute [rw] objective
    #   Replaces the whole objective, including the time window, so resend
    #   every member to keep. The error budget is recomputed from the stored
    #   window totals; no new revision starts.
    #   @return [Types::SloObjective]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateOmniSloInput AWS API Documentation
    #
    class UpdateOmniSloInput < Struct.new(
      :space_id,
      :slo_id,
      :name,
      :description,
      :service_attributes,
      :sli,
      :objective)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateOmniSloOutput AWS API Documentation
    #
    class UpdateOmniSloOutput < Aws::EmptyStructure; end

    # @!attribute [rw] space_id
    #   The unique ID of the space to update.
    #   @return [String]
    #
    # @!attribute [rw] identity_center_configuration
    #   Identity Center settings for this space. Omit to leave the
    #   configuration unchanged.
    #   @return [Types::SpaceIdentityCenterConfiguration]
    #
    # @!attribute [rw] name
    #   A new name for the space. Omit to leave unchanged. Must be 3-64
    #   characters: lowercase letters, numbers, and hyphens. It must begin
    #   and end with a letter or number and cannot contain consecutive
    #   hyphens.
    #   @return [String]
    #
    # @!attribute [rw] agent_core_evaluation_role_arn
    #   The ARN of the IAM role used by AgentCore online evaluation. Must be
    #   in the caller's account. Omit if the space does not use AgentCore
    #   online evaluation.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   How to encrypt the space's data at rest. Omit to leave encryption
    #   unchanged. Pass `encryptionStrategy` AWS\_OWNED to stop using a
    #   customer managed key and revert to service owned encryption.
    #   @return [Types::EncryptionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateSpaceInput AWS API Documentation
    #
    class UpdateSpaceInput < Struct.new(
      :space_id,
      :identity_center_configuration,
      :name,
      :agent_core_evaluation_role_arn,
      :encryption_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] space
    #   The updated details of the space.
    #   @return [Types::Space]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateSpaceOutput AWS API Documentation
    #
    class UpdateSpaceOutput < Struct.new(
      :space)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view to update.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The new SQL query that defines the view. Omit to leave unchanged.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description of the view. Omit to leave unchanged.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateViewRequest AWS API Documentation
    #
    class UpdateViewRequest < Struct.new(
      :name,
      :definition,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the view.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The ownership category of the view.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the view.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The SQL query that defines the view.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the view was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the view was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] arn
    #   The ARN of the view.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/UpdateViewResponse AWS API Documentation
    #
    class UpdateViewResponse < Struct.new(
      :name,
      :type,
      :description,
      :definition,
      :created_at,
      :updated_at,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A parameter is specified incorrectly.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code associated with the validation failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :error_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of checking one of the rule's gates when the run ended.
    #
    # @!attribute [rw] metric
    #   The gate's metric.
    #   @return [Types::RunMetric]
    #
    # @!attribute [rw] bound
    #   The gate's bound. Absent for regressedScores, which takes none.
    #   @return [Types::GateBound]
    #
    # @!attribute [rw] observed
    #   The metric's value for this run.
    #   @return [Float]
    #
    # @!attribute [rw] control_observed
    #   The control's value of the metric. Present for vsControl checks.
    #   @return [Float]
    #
    # @!attribute [rw] delta
    #   The change from the control, in the bound's mode, signed so that
    #   positive is better. Absent when the change is not finite, such as in
    #   RATIO mode against a control value of 0.
    #   @return [Float]
    #
    # @!attribute [rw] passed
    #   Whether the gate held.
    #   @return [Boolean]
    #
    # @!attribute [rw] decisive
    #   Whether this check decided a FAILED verdict.
    #   @return [Boolean]
    #
    # @!attribute [rw] observed_by_evaluator
    #   The regressed scores for each evaluator: one entry for each
    #   evaluator both runs have on which the target scored at least one
    #   case worse than the control. Present only on a regressedScores
    #   check, where it's empty when nothing regressed.
    #   @return [Array<Types::EvaluatorCount>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/VerdictCheck AWS API Documentation
    #
    class VerdictCheck < Struct.new(
      :metric,
      :bound,
      :observed,
      :control_observed,
      :delta,
      :passed,
      :decisive,
      :observed_by_evaluator)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a view. Does not include the view
    # definition.
    #
    # @!attribute [rw] name
    #   The name of the view.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The ownership category of the view.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the view.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the view was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the view was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudwatchomni-2025-01-01/ViewSummary AWS API Documentation
    #
    class ViewSummary < Struct.new(
      :name,
      :type,
      :description,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

