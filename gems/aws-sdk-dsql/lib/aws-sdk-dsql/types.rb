# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::DSQL
  module Types

    # You do not have sufficient access to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies where a new cluster's data comes from. To create a cluster
    # from a source cluster's data at a point in time, specify
    # `pointInTime`. If you don't specify a source, the cluster is created
    # empty.
    #
    # @note ClusterSource is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] point_in_time
    #   Creates the cluster from a source cluster's data at a point in
    #   time.
    #   @return [Types::PointInTimeSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ClusterSource AWS API Documentation
    #
    class ClusterSource < Struct.new(
      :point_in_time,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PointInTime < ClusterSource; end
      class Unknown < ClusterSource; end
    end

    # Contains information about the source that you created a cluster from,
    # including the source cluster's ARN.
    #
    # @note ClusterSourceDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ClusterSourceDetails corresponding to the set member.
    #
    # @!attribute [rw] point_in_time
    #   The source cluster that the cluster was created from.
    #   @return [Types::PointInTimeSourceDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ClusterSourceDetails AWS API Documentation
    #
    class ClusterSourceDetails < Struct.new(
      :point_in_time,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PointInTime < ClusterSourceDetails; end
      class Unknown < ClusterSourceDetails; end
    end

    # Contains the reason that a cluster is in its current status.
    # *GetCluster* returns it when the status is `FAILED`, for example when
    # a cluster that you create from a source can't be restored.
    #
    # @!attribute [rw] error
    #   The reason code. For what each code means, see [Troubleshooting
    #   point-in-time restore failures][1] in the *Aurora DSQL User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/point-in-time-recovery.html#pitr-restore-failures
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ClusterStatusReason AWS API Documentation
    #
    class ClusterStatusReason < Struct.new(
      :error)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of the properties of a cluster.
    #
    # @!attribute [rw] identifier
    #   The ID of the cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ClusterSummary AWS API Documentation
    #
    class ClusterSummary < Struct.new(
      :identifier,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The submitted action has conflicts.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Resource Id
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Resource Type
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] deletion_protection_enabled
    #   If enabled, you can't delete your cluster. You must first disable
    #   this property before you can delete your cluster.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_encryption_key
    #   The KMS key that encrypts and protects the data on your cluster. You
    #   can specify the ARN, ID, or alias of an existing key or have Amazon
    #   Web Services create a default key for you.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key and value pairs to use to tag your cluster.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. Idempotency ensures that an API request
    #   completes only once. With an idempotent request, if the original
    #   request completes successfully, the subsequent retries with the same
    #   client token return the result from the original successful request
    #   and they have no additional effect.
    #
    #   If you don't specify a client token, the Amazon Web Services SDK
    #   automatically generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] multi_region_properties
    #   Specifies the multi-Region cluster configuration for the new
    #   cluster, such as the `multiRegionEnabled` setting, a witness Region,
    #   or a set of peer clusters. The members you provide depend on the
    #   cluster's topology.
    #   @return [Types::MultiRegionProperties]
    #
    # @!attribute [rw] policy
    #   An optional resource-based policy document in JSON format that
    #   defines access permissions for the cluster.
    #   @return [String]
    #
    # @!attribute [rw] recovery_period_in_days
    #   The number of days that you can recover the cluster to an earlier
    #   point in time. To opt the cluster out of point-in-time recovery,
    #   specify 0.
    #
    #   If you don't specify `recoveryPeriodInDays` and you create a new
    #   cluster, it defaults to 0. If you create a cluster from a source and
    #   don't specify it, the new cluster copies the source cluster's
    #   recovery period, unless the new cluster is ephemeral.
    #
    #   You can't recover an ephemeral cluster to an earlier point in time.
    #   If you specify `ephemeral`, the recovery period is 0, even if you
    #   create the cluster from a source cluster that has a recovery period.
    #   If you specify `ephemeral` and a `recoveryPeriodInDays` greater than
    #   0, the request fails.
    #   @return [Integer]
    #
    # @!attribute [rw] source
    #   The data to create the cluster from. To create a cluster from a
    #   source cluster's data at a point in time, specify `pointInTime`. If
    #   you omit this parameter, the cluster is created empty.
    #
    #   Creating a cluster from a source doesn't change the source cluster.
    #   The new cluster is `CREATING` until its data is restored. While it
    #   is, *GetCluster* returns its progress in `creationProgressPercent`.
    #
    #   To create an ephemeral copy of the source cluster, also specify
    #   `ephemeral` and `earlyAccess`.
    #
    #   To create a multi-Region cluster from a multi-Region source, call
    #   *CreateCluster* in each Region with that Region's source cluster
    #   and the same point in time, then peer the new clusters. If the
    #   Regions don't agree on the source, the clusters fail when they
    #   peer, and *GetCluster* returns the reason in `statusReason`.
    #   @return [Types::ClusterSource]
    #
    # @!attribute [rw] metric_groups
    #   The metric groups to enable for advanced monitoring on the cluster.
    #   Advanced monitoring collects detailed database metrics and logs to
    #   help you analyze and resolve performance issues. If you omit this
    #   parameter, no metric groups are enabled.
    #   @return [Array<Types::MetricGroupRequest>]
    #
    # @!attribute [rw] bypass_policy_lockout_safety_check
    #   An optional field that controls whether to bypass the lockout
    #   prevention check. When set to true, this parameter allows you to
    #   apply a policy that might lock you out of the cluster. Use with
    #   caution.
    #   @return [Boolean]
    #
    # @!attribute [rw] ephemeral
    #   The amount of time that the cluster exists before Aurora DSQL
    #   deletes it automatically, as an ISO 8601 duration such as `PT12H` or
    #   `P3D`. The maximum is 7 days (`P7D`). If you omit this parameter,
    #   the cluster isn't ephemeral.
    #
    #   If you specify `ephemeral`, you must also specify at least one
    #   feature in `earlyAccess`. You can't create an ephemeral
    #   multi-Region cluster, and you can't change how long an ephemeral
    #   cluster exists after you create it.
    #
    #   You can't recover an ephemeral cluster to an earlier point in time.
    #   Its recovery period is 0, even if you create it from a source
    #   cluster that has a recovery period. If you specify `ephemeral` and a
    #   `recoveryPeriodInDays` greater than 0, the request fails.
    #   @return [String]
    #
    # @!attribute [rw] early_access
    #   The early-access features to enable for the cluster. Each feature
    #   can appear only once. For example:
    #
    #   version-upgrades
    #
    #   : Makes the cluster eligible for a major version upgrade. To upgrade
    #     the cluster, specify `versions` in *UpdateCluster* or use the
    #     Aurora DSQL console. For more information, see [Upgrading cluster
    #     versions in Aurora DSQL][1] in the *Aurora DSQL User Guide*.
    #
    #   preview-versions
    #
    #   : You can create the cluster on a preview major version. You must
    #     specify the preview version in `versions`.
    #
    #   Both `version-upgrades` and `preview-versions` require an ephemeral
    #   cluster, so you must also specify `ephemeral`:
    #
    #   * To create an ephemeral cluster on a preview version, specify
    #     `ephemeral`, `preview-versions` in `earlyAccess`, and one preview
    #     version in `versions`.
    #
    #   * To create an ephemeral cluster from a source, specify `ephemeral`
    #     and `version-upgrades` in `earlyAccess`, and omit `versions`. You
    #     can't specify `preview-versions` together with `source`.
    #
    #   You can't add or remove early-access features after you create the
    #   cluster.
    #
    #   For more information, see [Early-access features and ephemeral
    #   clusters in Aurora DSQL][2] in the *Aurora DSQL User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/version-upgrade.html
    #   [2]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/ephemeral-clusters.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] versions
    #   The major version to create the cluster on. Specify one version. If
    #   you omit this parameter, Aurora DSQL chooses the version.
    #
    #   To create a cluster on a preview version, such as `MVR.2026.1`, also
    #   specify `preview-versions` in `earlyAccess` and a duration in
    #   `ephemeral`.
    #
    #   You can't specify `versions` together with `source`. A cluster that
    #   you create from a source uses the source cluster's version.
    #   @return [Array<Types::CreateClusterVersionEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/CreateClusterInput AWS API Documentation
    #
    class CreateClusterInput < Struct.new(
      :deletion_protection_enabled,
      :kms_encryption_key,
      :tags,
      :client_token,
      :multi_region_properties,
      :policy,
      :recovery_period_in_days,
      :source,
      :metric_groups,
      :bypass_policy_lockout_safety_check,
      :ephemeral,
      :early_access,
      :versions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of a created cluster.
    #
    # @!attribute [rw] identifier
    #   The ID of the created cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the created cluster.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the created cluster.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time when Aurora DSQL created the cluster.
    #   @return [Time]
    #
    # @!attribute [rw] multi_region_properties
    #   The multi-Region cluster configuration details that were set during
    #   cluster creation
    #   @return [Types::MultiRegionProperties]
    #
    # @!attribute [rw] encryption_details
    #   The encryption configuration for the cluster that was specified
    #   during the creation process, including the KMS key identifier and
    #   encryption state.
    #   @return [Types::EncryptionDetails]
    #
    # @!attribute [rw] deletion_protection_enabled
    #   Whether deletion protection is enabled on this cluster.
    #   @return [Boolean]
    #
    # @!attribute [rw] endpoint
    #   The connection endpoint for the created cluster.
    #   @return [String]
    #
    # @!attribute [rw] recovery_details
    #   The point-in-time recovery settings of the created cluster.
    #   @return [Types::RecoveryDetails]
    #
    # @!attribute [rw] source
    #   The source cluster that you created the cluster from. Absent if you
    #   created an empty cluster.
    #   @return [Types::ClusterSourceDetails]
    #
    # @!attribute [rw] metric_groups
    #   The metric groups that you enabled for advanced monitoring on the
    #   created cluster.
    #   @return [Array<Types::MetricGroupResponse>]
    #
    # @!attribute [rw] versions
    #   The major versions of the created cluster, with the action and
    #   status of each.
    #   @return [Array<Types::VersionEntryResponse>]
    #
    # @!attribute [rw] ephemeral
    #   When Aurora DSQL deletes the created cluster automatically. Absent
    #   if the cluster isn't ephemeral.
    #   @return [Types::EphemeralDetails]
    #
    # @!attribute [rw] early_access
    #   The early-access features that you requested for the created
    #   cluster.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/CreateClusterOutput AWS API Documentation
    #
    class CreateClusterOutput < Struct.new(
      :identifier,
      :arn,
      :status,
      :creation_time,
      :multi_region_properties,
      :encryption_details,
      :deletion_protection_enabled,
      :endpoint,
      :recovery_details,
      :source,
      :metric_groups,
      :versions,
      :ephemeral,
      :early_access)
      SENSITIVE = []
      include Aws::Structure
    end

    # A major version to create a cluster on.
    #
    # @!attribute [rw] version
    #   The major version, such as `MVR.2026.1`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/CreateClusterVersionEntry AWS API Documentation
    #
    class CreateClusterVersionEntry < Struct.new(
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster for which to create the stream.
    #   @return [String]
    #
    # @!attribute [rw] target_definition
    #   The target destination configuration for the stream. Contains
    #   Kinesis stream configuration including stream ARN and IAM role ARN.
    #   @return [Types::TargetDefinition]
    #
    # @!attribute [rw] ordering
    #   The ordering mode for the stream. Determines how change events are
    #   ordered when delivered to the target.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the stream records.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key and value pairs to use to tag your stream.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. Idempotency ensures that an API request
    #   completes only once. With an idempotent request, if the original
    #   request completes successfully, the subsequent retries with the same
    #   client token return the result from the original successful request
    #   and they have no additional effect.
    #
    #   If you don't specify a client token, the Amazon Web Services SDK
    #   automatically generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/CreateStreamInput AWS API Documentation
    #
    class CreateStreamInput < Struct.new(
      :cluster_identifier,
      :target_definition,
      :ordering,
      :format,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of a created stream.
    #
    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster for the created stream.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the created stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the created stream.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the created stream.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time when Aurora DSQL created the stream.
    #   @return [Time]
    #
    # @!attribute [rw] ordering
    #   The ordering mode of the created stream.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the created stream records.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/CreateStreamOutput AWS API Documentation
    #
    class CreateStreamOutput < Struct.new(
      :cluster_identifier,
      :stream_identifier,
      :arn,
      :status,
      :creation_time,
      :ordering,
      :format)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster to delete.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. Idempotency ensures that an API request
    #   completes only once. With an idempotent request, if the original
    #   request completes successfully. The subsequent retries with the same
    #   client token return the result from the original successful request
    #   and they have no additional effect.
    #
    #   If you don't specify a client token, the Amazon Web Services SDK
    #   automatically generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteClusterInput AWS API Documentation
    #
    class DeleteClusterInput < Struct.new(
      :identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output from a deleted cluster.
    #
    # @!attribute [rw] identifier
    #   The ID of the deleted cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the deleted cluster.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the cluster.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time of when the cluster was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteClusterOutput AWS API Documentation
    #
    class DeleteClusterOutput < Struct.new(
      :identifier,
      :arn,
      :status,
      :creation_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster.
    #   @return [String]
    #
    # @!attribute [rw] expected_policy_version
    #   The expected version of the policy to delete. This parameter ensures
    #   that you're deleting the correct version of the policy and helps
    #   prevent accidental deletions.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token so a request is only processed once.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteClusterPolicyInput AWS API Documentation
    #
    class DeleteClusterPolicyInput < Struct.new(
      :identifier,
      :expected_policy_version,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy_version
    #   The version of the policy that was deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteClusterPolicyOutput AWS API Documentation
    #
    class DeleteClusterPolicyOutput < Struct.new(
      :policy_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster containing the stream to delete.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the stream to delete.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. Idempotency ensures that an API request
    #   completes only once. With an idempotent request, if the original
    #   request completes successfully, the subsequent retries with the same
    #   client token return the result from the original successful request
    #   and they have no additional effect.
    #
    #   If you don't specify a client token, the Amazon Web Services SDK
    #   automatically generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteStreamInput AWS API Documentation
    #
    class DeleteStreamInput < Struct.new(
      :cluster_identifier,
      :stream_identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output from a deleted stream.
    #
    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster for the deleted stream.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the deleted stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the deleted stream.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the stream.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time when the stream was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/DeleteStreamOutput AWS API Documentation
    #
    class DeleteStreamOutput < Struct.new(
      :cluster_identifier,
      :stream_identifier,
      :arn,
      :status,
      :creation_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration details about encryption for the cluster including the
    # KMS key ARN, encryption type, and encryption status.
    #
    # @!attribute [rw] encryption_type
    #   The type of encryption that protects the data on your cluster.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of the KMS key that encrypts data in the cluster.
    #   @return [String]
    #
    # @!attribute [rw] encryption_status
    #   The status of encryption for the cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/EncryptionDetails AWS API Documentation
    #
    class EncryptionDetails < Struct.new(
      :encryption_type,
      :kms_key_arn,
      :encryption_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the details of an ephemeral cluster. An ephemeral cluster is
    # a cluster that Aurora DSQL deletes automatically after a set time.
    #
    # @!attribute [rw] cluster_will_be_deleted_at
    #   The time when Aurora DSQL deletes the cluster automatically.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/EphemeralDetails AWS API Documentation
    #
    class EphemeralDetails < Struct.new(
      :cluster_will_be_deleted_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster to retrieve.
    #   @return [String]
    #
    # @!attribute [rw] include_deleted
    #   Specifies whether to return a deleted cluster that you can still
    #   recover. If `true`, a deleted cluster is returned with the status
    #   `DELETED` until its `recoverableUntil` time. If you omit this
    #   parameter or specify `false`, a deleted cluster isn't found.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetClusterInput AWS API Documentation
    #
    class GetClusterInput < Struct.new(
      :identifier,
      :include_deleted)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of a cluster.
    #
    # @!attribute [rw] identifier
    #   The ID of the retrieved cluster.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the retrieved cluster.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the retrieved cluster.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time of when the cluster was created.
    #   @return [Time]
    #
    # @!attribute [rw] deletion_protection_enabled
    #   Whether deletion protection is enabled in this cluster.
    #   @return [Boolean]
    #
    # @!attribute [rw] deletion_time
    #   The last point in time that Aurora DSQL keeps data for the cluster.
    #   It's close to the time when you deleted the cluster. Present only
    #   when the status is `DELETING` or `DELETED`.
    #   @return [Time]
    #
    # @!attribute [rw] multi_region_properties
    #   The current multi-Region cluster configuration, which includes the
    #   peer clusters and, for a cluster that has a witness Region, the
    #   witness Region.
    #   @return [Types::MultiRegionProperties]
    #
    # @!attribute [rw] tags
    #   Map of tags.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] encryption_details
    #   The current encryption configuration details for the cluster.
    #   @return [Types::EncryptionDetails]
    #
    # @!attribute [rw] endpoint
    #   The connection endpoint for the cluster.
    #   @return [String]
    #
    # @!attribute [rw] recovery_details
    #   The point-in-time recovery settings and recovery window of the
    #   cluster.
    #   @return [Types::RecoveryDetails]
    #
    # @!attribute [rw] source
    #   The source cluster that you created the cluster from. Absent if you
    #   created an empty cluster.
    #   @return [Types::ClusterSourceDetails]
    #
    # @!attribute [rw] creation_progress_percent
    #   The percentage of the cluster's data restored so far when you
    #   create the cluster from a source. Present only while a cluster that
    #   you create from a source is `CREATING`.
    #   @return [Integer]
    #
    # @!attribute [rw] status_reason
    #   The reason that the cluster is in its current status. Present only
    #   when the status is `FAILED`.
    #   @return [Types::ClusterStatusReason]
    #
    # @!attribute [rw] metric_groups
    #   The metric groups that you enabled for advanced monitoring on the
    #   cluster. If you haven't enabled any metric groups, the list is
    #   empty.
    #   @return [Array<Types::MetricGroupResponse>]
    #
    # @!attribute [rw] versions
    #   The major versions of the cluster. Each entry shows the version, the
    #   most recent action for it, and the status of that action.
    #   @return [Array<Types::VersionEntryResponse>]
    #
    # @!attribute [rw] ephemeral
    #   When Aurora DSQL deletes the cluster automatically. Present only on
    #   ephemeral clusters.
    #   @return [Types::EphemeralDetails]
    #
    # @!attribute [rw] early_access
    #   The early-access features that are in effect on the cluster.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetClusterOutput AWS API Documentation
    #
    class GetClusterOutput < Struct.new(
      :identifier,
      :arn,
      :status,
      :creation_time,
      :deletion_protection_enabled,
      :deletion_time,
      :multi_region_properties,
      :tags,
      :encryption_details,
      :endpoint,
      :recovery_details,
      :source,
      :creation_progress_percent,
      :status_reason,
      :metric_groups,
      :versions,
      :ephemeral,
      :early_access)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster to retrieve the policy from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetClusterPolicyInput AWS API Documentation
    #
    class GetClusterPolicyInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy
    #   The resource-based policy document attached to the cluster, returned
    #   as a JSON string.
    #   @return [String]
    #
    # @!attribute [rw] policy_version
    #   The version of the policy document. This version number is
    #   incremented each time the policy is updated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetClusterPolicyOutput AWS API Documentation
    #
    class GetClusterPolicyOutput < Struct.new(
      :policy,
      :policy_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster containing the stream to retrieve.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the stream to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetStreamInput AWS API Documentation
    #
    class GetStreamInput < Struct.new(
      :cluster_identifier,
      :stream_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of a retrieved stream.
    #
    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster for the retrieved stream.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the retrieved stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the retrieved stream.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the retrieved stream.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time when the stream was created.
    #   @return [Time]
    #
    # @!attribute [rw] ordering
    #   The ordering mode of the stream.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the stream records.
    #   @return [String]
    #
    # @!attribute [rw] target_definition
    #   The target definition for the stream destination.
    #   @return [Types::TargetDefinition]
    #
    # @!attribute [rw] status_reason
    #   Stream status reason with error code and timestamp (if applicable).
    #   @return [Types::StatusReason]
    #
    # @!attribute [rw] tags
    #   A map of tags associated with the stream.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetStreamOutput AWS API Documentation
    #
    class GetStreamOutput < Struct.new(
      :cluster_identifier,
      :stream_identifier,
      :arn,
      :status,
      :creation_time,
      :ordering,
      :format,
      :target_definition,
      :status_reason,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetVpcEndpointServiceNameInput AWS API Documentation
    #
    class GetVpcEndpointServiceNameInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] service_name
    #   The VPC endpoint service name.
    #   @return [String]
    #
    # @!attribute [rw] cluster_vpc_endpoint
    #   The VPC connection endpoint for the cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/GetVpcEndpointServiceNameOutput AWS API Documentation
    #
    class GetVpcEndpointServiceNameOutput < Struct.new(
      :service_name,
      :cluster_vpc_endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request processing has failed because of an unknown error,
    # exception or failure.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Retry after seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Kinesis stream target configuration.
    #
    # @!attribute [rw] stream_arn
    #   The ARN of the Kinesis stream.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the IAM role that grants permission to write to the
    #   Kinesis stream. This can be a standard role
    #   (`arn:aws:iam::account-id:role/role-name`) or a role with a path
    #   prefix (`arn:aws:iam::account-id:role/service-role/role-name`), such
    #   as roles auto-created by the console.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/KinesisTargetDefinition AWS API Documentation
    #
    class KinesisTargetDefinition < Struct.new(
      :stream_arn,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use nextToken to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial ListClusters operation returns a nextToken, you can
    #   include the returned nextToken in following ListClusters operations,
    #   which returns results in the next page.
    #   @return [String]
    #
    # @!attribute [rw] include_deleted
    #   Specifies whether to include deleted clusters that you can still
    #   recover. If `true`, the list includes deleted clusters whose
    #   `recoverableUntil` time hasn't passed. If you omit this parameter
    #   or specify `false`, deleted clusters aren't listed.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListClustersInput AWS API Documentation
    #
    class ListClustersInput < Struct.new(
      :max_results,
      :next_token,
      :include_deleted)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If nextToken is returned, there are more results available. The
    #   value of nextToken is a unique pagination token for each page. To
    #   retrieve the next page, make the call again using the returned
    #   token.
    #   @return [String]
    #
    # @!attribute [rw] clusters
    #   An array of the returned clusters.
    #   @return [Array<Types::ClusterSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListClustersOutput AWS API Documentation
    #
    class ListClustersOutput < Struct.new(
      :next_token,
      :clusters)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster for which to list streams.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use nextToken to display the next page of
    #   results. Default: 10.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   If your initial ListStreams operation returns a nextToken, you can
    #   include the returned nextToken in following ListStreams operations,
    #   which returns results in the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListStreamsInput AWS API Documentation
    #
    class ListStreamsInput < Struct.new(
      :cluster_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If nextToken is returned, there are more results available. The
    #   value of nextToken is a unique pagination token for each page. To
    #   retrieve the next page, make the call again using the returned
    #   token.
    #   @return [String]
    #
    # @!attribute [rw] streams
    #   An array of the returned streams.
    #   @return [Array<Types::StreamSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListStreamsOutput AWS API Documentation
    #
    class ListStreamsOutput < Struct.new(
      :next_token,
      :streams)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource for which you want to list the tags.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   A map of key and value pairs that you used to tag your resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A metric group to enable for advanced monitoring.
    #
    # @!attribute [rw] metric_group
    #   The name of the metric group to enable.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/MetricGroupRequest AWS API Documentation
    #
    class MetricGroupRequest < Struct.new(
      :metric_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # A metric group that you enabled for advanced monitoring on a cluster.
    #
    # @!attribute [rw] metric_group
    #   The name of the metric group that you enabled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/MetricGroupResponse AWS API Documentation
    #
    class MetricGroupResponse < Struct.new(
      :metric_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the structure for multi-Region cluster configurations,
    # including the peer clusters and, for a cluster that has a witness
    # Region, the witness Region.
    #
    # @!attribute [rw] witness_region
    #   The Amazon Web Services Region that serves as the witness region for
    #   a multi-Region cluster. The witness Region helps maintain cluster
    #   consistency and quorum.
    #
    #   This property applies only to a multi-Region cluster that has two
    #   peer Regions and a witness Region. A multi-Region cluster that has
    #   three peer Regions has no witness Region and doesn't include this
    #   property.
    #   @return [String]
    #
    # @!attribute [rw] clusters
    #   The Amazon Resource Names (ARNs) of the clusters in the multi-Region
    #   cluster, one cluster per Amazon Web Services Region. In a request,
    #   specify the ARNs of the peer clusters. *GetCluster* returns the ARNs
    #   of all the clusters in the multi-Region cluster, including the
    #   cluster that you requested.
    #   @return [Array<String>]
    #
    # @!attribute [rw] multi_region_enabled
    #   Specifies whether to create the cluster as part of a multi-Region
    #   cluster. To create a multi-Region cluster that has three peer
    #   Regions and no witness Region, set this property to `true` and omit
    #   `witnessRegion`. The cluster stays in the `PENDING_SETUP` state
    #   until you peer it with the other clusters by using *UpdateCluster*.
    #   For the steps, see [Create a three-Region cluster][1] in the *Aurora
    #   DSQL User Guide*.
    #
    #   Specify this property only in requests. *GetCluster* doesn't return
    #   `multiRegionEnabled`.
    #
    #   Aurora DSQL rejects the request in the following cases:
    #
    #   * You provide `multiRegionProperties` without `multiRegionEnabled`,
    #     a `witnessRegion`, or `clusters`. To create a single-Region
    #     cluster, omit `multiRegionProperties`.
    #
    #   * In *CreateCluster*, you set `multiRegionEnabled` to `false` and
    #     also provide a `witnessRegion` or a non-empty `clusters` list.
    #
    #   * In *UpdateCluster*, you set `multiRegionEnabled` to `false`.
    #
    #   Removing `multiRegionProperties` doesn't change a multi-Region
    #   cluster into a single-Region cluster.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/multi-region-aws-cli.html#creating-three-region-clusters
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/MultiRegionProperties AWS API Documentation
    #
    class MultiRegionProperties < Struct.new(
      :witness_region,
      :clusters,
      :multi_region_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the source cluster and the point in its history to create a
    # new cluster from. The point in time must be within the source
    # cluster's recovery window. Creating a cluster from a source doesn't
    # change the source cluster.
    #
    # @!attribute [rw] source_cluster_identifier
    #   The source cluster's ID or ARN. You can specify the source cluster
    #   as either of the following:
    #
    #   * The source cluster ID.
    #
    #   * The source cluster ARN.
    #
    #   The source cluster must be in the same partition, Amazon Web
    #   Services Region, and account as the new cluster. You can specify a
    #   deleted cluster until its `recoverableUntil` time.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The point in the source cluster's history to create the cluster
    #   from.
    #   @return [Types::PointInTimeTarget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/PointInTimeSource AWS API Documentation
    #
    class PointInTimeSource < Struct.new(
      :source_cluster_identifier,
      :target)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about the source cluster that you created a
    # cluster from.
    #
    # @!attribute [rw] source_cluster_arn
    #   The ARN of the source cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/PointInTimeSourceDetails AWS API Documentation
    #
    class PointInTimeSourceDetails < Struct.new(
      :source_cluster_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies a point in a source cluster's history, either as a
    # timestamp to millisecond precision or as a `Timespec` to nanosecond
    # precision. Specify exactly one.
    #
    # @note PointInTimeTarget is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] timestamp
    #   The point in time, to millisecond precision.
    #   @return [Time]
    #
    # @!attribute [rw] timespec
    #   The point in time, to nanosecond precision.
    #   @return [Types::Timespec]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/PointInTimeTarget AWS API Documentation
    #
    class PointInTimeTarget < Struct.new(
      :timestamp,
      :timespec,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Timestamp < PointInTimeTarget; end
      class Timespec < PointInTimeTarget; end
      class Unknown < PointInTimeTarget; end
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The resource-based policy document to attach to the cluster. This
    #   should be a valid JSON policy document that defines permissions and
    #   conditions.
    #   @return [String]
    #
    # @!attribute [rw] bypass_policy_lockout_safety_check
    #   A flag that allows you to bypass the policy lockout safety check.
    #   When set to true, this parameter allows you to apply a policy that
    #   might lock you out of the cluster. Use with caution.
    #   @return [Boolean]
    #
    # @!attribute [rw] expected_policy_version
    #   The expected version of the current policy. This parameter ensures
    #   that you're updating the correct version of the policy and helps
    #   prevent concurrent modification conflicts.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token so a request is only processed once.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/PutClusterPolicyInput AWS API Documentation
    #
    class PutClusterPolicyInput < Struct.new(
      :identifier,
      :policy,
      :bypass_policy_lockout_safety_check,
      :expected_policy_version,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy_version
    #   The version of the policy after it has been updated or created.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/PutClusterPolicyOutput AWS API Documentation
    #
    class PutClusterPolicyOutput < Struct.new(
      :policy_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a cluster's point-in-time recovery settings and recovery
    # window. You can recover a cluster to any point from
    # `earliestRecoverableTime` to the current time. For a `DELETING` or
    # `DELETED` cluster, that range ends at `deletionTime`. After you delete
    # a cluster, you can recover it until `recoverableUntil`.
    #
    # @!attribute [rw] earliest_recoverable_time
    #   The earliest point in time that you can recover the cluster to.
    #   Absent when `recoveryPeriodInDays` is 0, and absent until the
    #   cluster first becomes `ACTIVE`.
    #   @return [Time]
    #
    # @!attribute [rw] recovery_period_in_days
    #   The number of days that you can recover the cluster to an earlier
    #   point in time. A value of 0 means that the cluster is opted out of
    #   point-in-time recovery.
    #   @return [Integer]
    #
    # @!attribute [rw] recoverable_until
    #   The time until which you can restore a deleted cluster: its deletion
    #   time plus its recovery period. After this time, Aurora DSQL
    #   permanently deletes the cluster. Present only when the status is
    #   `DELETING` or `DELETED` and the cluster can still be recovered.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/RecoveryDetails AWS API Documentation
    #
    class RecoveryDetails < Struct.new(
      :earliest_recoverable_time,
      :recovery_period_in_days,
      :recoverable_until)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resource could not be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The resource ID could not be found.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type could not be found.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The service limit was exceeded.
    #
    # @!attribute [rw] message
    #   The service exception for exceeding a quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The resource ID exceeds a quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type exceeds a quota.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The request exceeds a service quota.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The service exceeds a quota.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :service_code,
      :quota_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Stream status reason with error and timestamp.
    #
    # @!attribute [rw] error
    #   The error code for the stream failure.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the status was updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/StatusReason AWS API Documentation
    #
    class StatusReason < Struct.new(
      :error,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a stream.
    #
    # @!attribute [rw] cluster_identifier
    #   The ID of the cluster.
    #   @return [String]
    #
    # @!attribute [rw] stream_identifier
    #   The ID of the stream.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the stream.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The timestamp when the stream was created.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The current status of the stream.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/StreamSummary AWS API Documentation
    #
    class StreamSummary < Struct.new(
      :cluster_identifier,
      :stream_identifier,
      :arn,
      :creation_time,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource that you want to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of key and value pairs to use to tag your resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Target definition for stream destination.
    #
    # @note TargetDefinition is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TargetDefinition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TargetDefinition corresponding to the set member.
    #
    # @!attribute [rw] kinesis
    #   Kinesis stream target configuration.
    #   @return [Types::KinesisTargetDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/TargetDefinition AWS API Documentation
    #
    class TargetDefinition < Struct.new(
      :kinesis,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Kinesis < TargetDefinition; end
      class Unknown < TargetDefinition; end
    end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   The message that the request was denied due to request throttling.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The request exceeds a service quota.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The request exceeds a request rate quota.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The request exceeds a request rate quota. Retry after seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :service_code,
      :quota_code,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies a point in time to nanosecond precision, as a number of
    # whole seconds since the Unix epoch (1970-01-01T00:00:00Z) plus a
    # number of nanoseconds within that second. Use it when you need finer
    # precision than a timestamp.
    #
    # @!attribute [rw] seconds
    #   The number of whole seconds since the Unix epoch
    #   (1970-01-01T00:00:00Z). The maximum value is 9999-12-31T23:59:59Z.
    #   @return [Integer]
    #
    # @!attribute [rw] nanoseconds
    #   The number of nanoseconds after `seconds`. The default is 0.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/Timespec AWS API Documentation
    #
    class Timespec < Struct.new(
      :seconds,
      :nanoseconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource from which to remove tags.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The array of keys of the tags that you want to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The ID of the cluster you want to update.
    #   @return [String]
    #
    # @!attribute [rw] deletion_protection_enabled
    #   Specifies whether to enable deletion protection in your cluster.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_encryption_key
    #   The KMS key that encrypts and protects the data on your cluster. You
    #   can specify the ARN, ID, or alias of an existing key or have Amazon
    #   Web Services create a default key for you.
    #
    #   To switch to the key owned by Amazon Web Services, specify the
    #   reserved value `AWS_OWNED_KMS_KEY`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. Idempotency ensures that an API request
    #   completes only once. With an idempotent request, if the original
    #   request completes successfully. The subsequent retries with the same
    #   client token return the result from the original successful request
    #   and they have no additional effect.
    #
    #   If you don't specify a client token, the Amazon Web Services SDK
    #   automatically generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] multi_region_properties
    #   The new multi-Region cluster configuration settings to be applied
    #   during an update operation.
    #   @return [Types::MultiRegionProperties]
    #
    # @!attribute [rw] recovery_period_in_days
    #   The number of days that you can recover the cluster to an earlier
    #   point in time. To opt the cluster out of point-in-time recovery,
    #   specify 0. If you omit this parameter, the recovery period doesn't
    #   change.
    #
    #   You can't specify a value greater than 0 for an ephemeral cluster.
    #   @return [Integer]
    #
    # @!attribute [rw] metric_groups
    #   The complete set of metric groups to enable for advanced monitoring
    #   on the cluster. This list replaces the current set, so any metric
    #   group that you don't include is disabled. To disable all metric
    #   groups, specify an empty list (`[]`). If you omit this parameter,
    #   the current setting doesn't change.
    #
    #   To view the metric groups enabled on a cluster, use *GetCluster*.
    #   @return [Array<Types::MetricGroupRequest>]
    #
    # @!attribute [rw] versions
    #   The complete list of major versions for the cluster, with the action
    #   for each version. This list replaces the current list. If you omit
    #   this parameter, the versions don't change.
    #
    #   You can specify `versions` only for a cluster that has the
    #   `version-upgrades` early-access feature. To enable this feature,
    #   specify it in `earlyAccess` when you create the cluster with
    #   *CreateCluster*. You can't add it later. For more information, see
    #   [Early-access features and ephemeral clusters in Aurora DSQL][1] in
    #   the *Aurora DSQL User Guide*.
    #
    #   The list can contain at most two versions. Each version can appear
    #   only once, and exactly one version must have the `DEFAULT` action.
    #   Use this parameter to do the following:
    #
    #   * To start an upgrade, keep the current version as `DEFAULT` and add
    #     the new version with the `ALLOW` action. You can't add a new
    #     version as `DEFAULT`.
    #
    #   * To make the new version the default for new connections, specify
    #     `DEFAULT` for the new version and `ALLOW` for the previous
    #     version.
    #
    #   * To retire the previous version, specify `DRAIN` for it. After the
    #     drain is complete, specify `DECOMMISSION`. You can't undo
    #     `DECOMMISSION`. After the decommission is complete, *GetCluster*
    #     continues to return the most recently decommissioned version, with
    #     the `DECOMMISSION` action and the `COMPLETE` status.
    #
    #   * To cancel an upgrade, omit the new version from the list. You
    #     can't specify `CANCEL`.
    #
    #   *UpdateCluster* returns before the change is complete. To view the
    #   action and status of each version, use *GetCluster*.
    #
    #   For more information, see [Upgrading cluster versions in Aurora
    #   DSQL][2] in the *Aurora DSQL User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/ephemeral-clusters.html
    #   [2]: https://docs.aws.amazon.com/aurora-dsql/latest/userguide/version-upgrade.html
    #   @return [Array<Types::VersionEntryRequest>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/UpdateClusterInput AWS API Documentation
    #
    class UpdateClusterInput < Struct.new(
      :identifier,
      :deletion_protection_enabled,
      :kms_encryption_key,
      :client_token,
      :multi_region_properties,
      :recovery_period_in_days,
      :metric_groups,
      :versions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The details of the cluster after it has been updated.
    #
    # @!attribute [rw] identifier
    #   The ID of the cluster to update.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the updated cluster.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the updated cluster.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   The time of when the cluster was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/UpdateClusterOutput AWS API Documentation
    #
    class UpdateClusterOutput < Struct.new(
      :identifier,
      :arn,
      :status,
      :creation_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input failed to satisfy the constraints specified by an Amazon Web
    # Services service.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason for the validation exception.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   A list of fields that didn't validate.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Stores information about a field passed inside a request that resulted
    # in an validation error.
    #
    # @!attribute [rw] name
    #   The name of the field.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message describing why this field failed validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A major version of a cluster and the action for that version, in an
    # *UpdateCluster* request.
    #
    # @!attribute [rw] version
    #   The major version, such as `MVR.2026.1`.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The action for the version. You can specify the following actions:
    #
    #   DEFAULT
    #
    #   : The version accepts connections and is the default for new
    #     connections. Exactly one version in the list must have this
    #     action.
    #
    #   ALLOW
    #
    #   : The version accepts connections that request it, but isn't the
    #     default.
    #
    #   DRAIN
    #
    #   : The version stops accepting new connections and ends existing
    #     connections.
    #
    #   DECOMMISSION
    #
    #   : Aurora DSQL retires the version permanently. You can't undo this
    #     action.
    #
    #   You can't specify `CANCEL`, which appears only in responses. To
    #   cancel an upgrade, omit the new version from the list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/VersionEntryRequest AWS API Documentation
    #
    class VersionEntryRequest < Struct.new(
      :version,
      :action)
      SENSITIVE = []
      include Aws::Structure
    end

    # A major version of a cluster, with the most recent action for that
    # version and the status of the action.
    #
    # @!attribute [rw] version
    #   The major version, such as `MVR.2026.1`.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The most recent action for the version. The following actions are
    #   available:
    #
    #   DEFAULT
    #
    #   : The version accepts connections and is the default for new
    #     connections.
    #
    #   ALLOW
    #
    #   : The version accepts connections that request it, but isn't the
    #     default.
    #
    #   DRAIN
    #
    #   : The version stops accepting new connections and ends existing
    #     connections.
    #
    #   CANCEL
    #
    #   : Aurora DSQL removes the version because the upgrade to it was
    #     canceled.
    #
    #   DECOMMISSION
    #
    #   : Aurora DSQL retires the version permanently.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the action. The following statuses are available:
    #
    #   IN\_PROGRESS
    #
    #   : The action is in progress.
    #
    #   PENDING\_MULTI\_REGION\_SYNC
    #
    #   : In a multi-Region cluster, the action is waiting for the peer
    #     clusters.
    #
    #   COMPLETE
    #
    #   : The action is complete.
    #
    #   FAILED
    #
    #   : The action failed.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   More information about the status, such as why the action failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/dsql-2018-05-10/VersionEntryResponse AWS API Documentation
    #
    class VersionEntryResponse < Struct.new(
      :version,
      :action,
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

