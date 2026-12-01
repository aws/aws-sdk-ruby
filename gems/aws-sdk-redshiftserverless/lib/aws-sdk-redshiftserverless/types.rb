# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::RedshiftServerless
  module Types

    # You do not have sufficient access to perform this action.
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents the custom domain name association.
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_expiry_time
    #   The expiration time for the certificate.
    #   @return [Time]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Association AWS API Documentation
    #
    class Association < Struct.new(
      :custom_domain_certificate_arn,
      :custom_domain_certificate_expiry_time,
      :custom_domain_name,
      :workgroup_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An array of key-value pairs to set for advanced control over Amazon
    # Redshift Serverless.
    #
    # @!attribute [rw] parameter_key
    #   The key of the parameter. The options are `auto_mv`, `datestyle`,
    #   `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    #   `enable_user_activity_logging`, `query_group`, `search_path`,
    #   `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration`
    #   or query monitoring metrics that let you define performance
    #   boundaries. You can either specify individual query monitoring
    #   metrics (such as `max_scan_row_count`, `max_query_execution_time`)
    #   or use `wlm_json_configuration` to define query queues with rules,
    #   but not both. If you're using `wlm_json_configuration`, the maximum
    #   size of `parameterValue` is 8000 characters. For more information
    #   about query monitoring rules and available metrics, see [Query
    #   monitoring metrics for Amazon Redshift Serverless][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless
    #   @return [String]
    #
    # @!attribute [rw] parameter_value
    #   The value of the parameter to set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ConfigParameter AWS API Documentation
    #
    class ConfigParameter < Struct.new(
      :parameter_key,
      :parameter_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The submitted action has conflicts.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_point_id
    #   The unique identifier of the recovery point.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] retention_period
    #   How long to retain the snapshot.
    #   @return [Integer]
    #
    # @!attribute [rw] tags
    #   An array of [Tag objects][1] to associate with the created snapshot.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ConvertRecoveryPointToSnapshotRequest AWS API Documentation
    #
    class ConvertRecoveryPointToSnapshotRequest < Struct.new(
      :recovery_point_id,
      :snapshot_name,
      :retention_period,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot
    #   The snapshot converted from the recovery point.
    #   @return [Types::Snapshot]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ConvertRecoveryPointToSnapshotResponse AWS API Documentation
    #
    class ConvertRecoveryPointToSnapshotResponse < Struct.new(
      :snapshot)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name to associate with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateCustomDomainAssociationRequest AWS API Documentation
    #
    class CreateCustomDomainAssociationRequest < Struct.new(
      :workgroup_name,
      :custom_domain_name,
      :custom_domain_certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] custom_domain_name
    #   The custom domain name to associate with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_expiry_time
    #   The expiration time for the certificate.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateCustomDomainAssociationResponse AWS API Documentation
    #
    class CreateCustomDomainAssociationResponse < Struct.new(
      :custom_domain_name,
      :workgroup_name,
      :custom_domain_certificate_arn,
      :custom_domain_certificate_expiry_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint_name
    #   The name of the VPC endpoint. An endpoint name must contain 1-30
    #   characters. Valid characters are A-Z, a-z, 0-9, and hyphen(-). The
    #   first character must be a letter. The name can't contain two
    #   consecutive hyphens or end with a hyphen.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The unique identifers of subnets from which Amazon Redshift
    #   Serverless chooses one to deploy a VPC endpoint.
    #   @return [Array<String>]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup to associate with the VPC endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpc_security_group_ids
    #   The unique identifiers of the security group that defines the ports,
    #   protocols, and sources for inbound traffic that you are authorizing
    #   into your endpoint.
    #   @return [Array<String>]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services account for the Amazon Redshift
    #   Serverless workgroup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateEndpointAccessRequest AWS API Documentation
    #
    class CreateEndpointAccessRequest < Struct.new(
      :endpoint_name,
      :subnet_ids,
      :workgroup_name,
      :vpc_security_group_ids,
      :owner_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint
    #   The created VPC endpoint.
    #   @return [Types::EndpointAccess]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateEndpointAccessResponse AWS API Documentation
    #
    class CreateEndpointAccessResponse < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace.
    #   @return [String]
    #
    # @!attribute [rw] admin_username
    #   The username of the administrator for the first database created in
    #   the namespace.
    #   @return [String]
    #
    # @!attribute [rw] admin_user_password
    #   The password of the administrator for the first database created in
    #   the namespace.
    #
    #   You can't use `adminUserPassword` if `manageAdminPassword` is true.
    #   @return [String]
    #
    # @!attribute [rw] db_name
    #   The name of the first database created in the namespace.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_id
    #   The ID of the Amazon Web Services Key Management Service key used to
    #   encrypt your data.
    #   @return [String]
    #
    # @!attribute [rw] default_iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to set as a default
    #   in the namespace.
    #   @return [String]
    #
    # @!attribute [rw] iam_roles
    #   A list of IAM roles to associate with the namespace.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_exports
    #   The types of logs the namespace can export. Available export types
    #   are `userlog`, `connectionlog`, and `useractivitylog`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   A list of tag instances.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] manage_admin_password
    #   If `true`, Amazon Redshift uses Secrets Manager to manage the
    #   namespace's admin credentials. You can't use `adminUserPassword`
    #   if `manageAdminPassword` is true. If `manageAdminPassword` is false
    #   or not set, Amazon Redshift uses `adminUserPassword` for the admin
    #   user account's password.
    #   @return [Boolean]
    #
    # @!attribute [rw] admin_password_secret_kms_key_id
    #   The ID of the Key Management Service (KMS) key used to encrypt and
    #   store the namespace's admin credentials secret. You can only use
    #   this parameter if `manageAdminPassword` is true.
    #   @return [String]
    #
    # @!attribute [rw] redshift_idc_application_arn
    #   The ARN for the Redshift application that integrates with IAM
    #   Identity Center.
    #   @return [String]
    #
    # @!attribute [rw] identity_configuration
    #   The identity configuration for the namespace.
    #   @return [Types::IdentityConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateNamespaceRequest AWS API Documentation
    #
    class CreateNamespaceRequest < Struct.new(
      :namespace_name,
      :admin_username,
      :admin_user_password,
      :db_name,
      :kms_key_id,
      :default_iam_role_arn,
      :iam_roles,
      :log_exports,
      :tags,
      :manage_admin_password,
      :admin_password_secret_kms_key_id,
      :redshift_idc_application_arn,
      :identity_configuration)
      SENSITIVE = [:admin_username, :admin_user_password]
      include Aws::Structure
    end

    # @!attribute [rw] namespace
    #   The created namespace object.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateNamespaceResponse AWS API Documentation
    #
    class CreateNamespaceResponse < Struct.new(
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] capacity
    #   The number of Redshift Processing Units (RPUs) to reserve.
    #   @return [Integer]
    #
    # @!attribute [rw] offering_id
    #   The ID of the offering associated with the reservation. The offering
    #   determines the payment schedule for the reservation.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If not provided, the Amazon Web Services
    #   SDK populates this field. This token must be a valid UUIDv4 value.
    #   For more information about idempotency, see [ Making retries safe
    #   with idempotent APIs ][1].
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #
    #
    #
    #   [1]: https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateReservationRequest AWS API Documentation
    #
    class CreateReservationRequest < Struct.new(
      :capacity,
      :offering_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservation
    #   The reservation object that the `CreateReservation` action created.
    #   @return [Types::Reservation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateReservationResponse AWS API Documentation
    #
    class CreateReservationResponse < Struct.new(
      :reservation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint. Only
    #   `express-default` is supported, and it must be in the same Amazon
    #   Web Services account as the caller. The ARN format is
    #   `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    #   for example
    #   `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    #   @return [String]
    #
    # @!attribute [rw] role_type
    #   The case-sensitive system-defined role to associate the principal
    #   with. Valid values are `sys:superuser`, `sys:operator`, `sys:dba`,
    #   `sys:secadmin`, and `sys:monitor`. On the express configuration,
    #   `sys:operator`, `sys:dba`, and `sys:superuser` give the same
    #   permissions.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The IAM role or IAM user to associate with the role type, specified
    #   by its ARN. The principal must exist and must be in the same Amazon
    #   Web Services account as the caller.
    #   @return [Types::PrincipalInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateRoleAssociationRequest AWS API Documentation
    #
    class CreateRoleAssociationRequest < Struct.new(
      :target_arn,
      :role_type,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_type
    #   The system-defined role the principal is associated with.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The associated principal, including its resolved unique ID.
    #   @return [Types::PrincipalOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateRoleAssociationResponse AWS API Documentation
    #
    class CreateRoleAssociationResponse < Struct.new(
      :target_arn,
      :role_type,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action_name
    #   The name of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] target_action
    #   A JSON format string of the Amazon Redshift Serverless API operation
    #   with input parameters. The following is an example of a target
    #   action.
    #
    #   `"{"CreateSnapshot": {"NamespaceName":
    #   "sampleNamespace","SnapshotName": "sampleSnapshot",
    #   "retentionPeriod": "1"}}"`
    #   @return [Types::TargetAction]
    #
    # @!attribute [rw] schedule
    #   The schedule for a one-time (at timestamp format) or recurring (cron
    #   format) scheduled action. Schedule invocations must be separated by
    #   at least one hour. Times are in UTC.
    #
    #   * Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #     `2016-03-04T17:27:00`.
    #
    #   * Format of cron expression is `(Minutes Hours Day-of-month Month
    #     Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #     information, see [Cron Expressions][1] in the *Amazon CloudWatch
    #     Events User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions
    #   @return [Types::Schedule]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the IAM role to assume to run the scheduled action. This
    #   IAM role must have permission to run the Amazon Redshift Serverless
    #   API operation in the scheduled action. This IAM role must allow the
    #   Amazon Redshift scheduler to schedule creating snapshots. (Principal
    #   scheduler.redshift.amazonaws.com) to assume permissions on your
    #   behalf. For more information about the IAM role to use with the
    #   Amazon Redshift scheduler, see [Using Identity-Based Policies for
    #   Amazon Redshift][1] in the Amazon Redshift Management Guide
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace for which to create a scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   Indicates whether the schedule is enabled. If false, the scheduled
    #   action does not trigger. For more information about `state` of the
    #   scheduled action, see [ScheduledAction][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_ScheduledAction.html
    #   @return [Boolean]
    #
    # @!attribute [rw] scheduled_action_description
    #   The description of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The start time in UTC when the schedule is active. Before this time,
    #   the scheduled action does not trigger.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The end time in UTC when the schedule is no longer active. After
    #   this time, the scheduled action does not trigger.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateScheduledActionRequest AWS API Documentation
    #
    class CreateScheduledActionRequest < Struct.new(
      :scheduled_action_name,
      :target_action,
      :schedule,
      :role_arn,
      :namespace_name,
      :enabled,
      :scheduled_action_description,
      :start_time,
      :end_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action
    #   The returned `ScheduledAction` object that describes the properties
    #   of a scheduled action.
    #   @return [Types::ScheduledActionResponse]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateScheduledActionResponse AWS API Documentation
    #
    class CreateScheduledActionResponse < Struct.new(
      :scheduled_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace to copy snapshots from.
    #   @return [String]
    #
    # @!attribute [rw] destination_region
    #   The destination Amazon Web Services Region that you want to copy
    #   snapshots to.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_retention_period
    #   The retention period of the snapshots that you copy to the
    #   destination Amazon Web Services Region.
    #   @return [Integer]
    #
    # @!attribute [rw] destination_kms_key_id
    #   The KMS key to use to encrypt your snapshots in the destination
    #   Amazon Web Services Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateSnapshotCopyConfigurationRequest AWS API Documentation
    #
    class CreateSnapshotCopyConfigurationRequest < Struct.new(
      :namespace_name,
      :destination_region,
      :snapshot_retention_period,
      :destination_kms_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_copy_configuration
    #   The snapshot copy configuration object that is returned.
    #   @return [Types::SnapshotCopyConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateSnapshotCopyConfigurationResponse AWS API Documentation
    #
    class CreateSnapshotCopyConfigurationResponse < Struct.new(
      :snapshot_copy_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The namespace to create a snapshot for.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] retention_period
    #   How long to retain the created snapshot.
    #   @return [Integer]
    #
    # @!attribute [rw] tags
    #   An array of [Tag objects][1] to associate with the snapshot.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateSnapshotRequest AWS API Documentation
    #
    class CreateSnapshotRequest < Struct.new(
      :namespace_name,
      :snapshot_name,
      :retention_period,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot
    #   The created snapshot object.
    #   @return [Types::Snapshot]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateSnapshotResponse AWS API Documentation
    #
    class CreateSnapshotResponse < Struct.new(
      :snapshot)
      SENSITIVE = []
      include Aws::Structure
    end

    # The parameters that you can use to configure a [scheduled action][1]
    # to create a snapshot. For more information about creating a scheduled
    # action, see [CreateScheduledAction][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_CreateScheduledAction.html
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace for which you want to configure a
    #   scheduled action to create a snapshot.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name_prefix
    #   A string prefix that is attached to the name of the snapshot created
    #   by the scheduled action. The final name of the snapshot is the
    #   string prefix appended by the date and time of when the snapshot was
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] retention_period
    #   The retention period of the snapshot created by the scheduled
    #   action.
    #   @return [Integer]
    #
    # @!attribute [rw] tags
    #   An array of [Tag objects][1] to associate with the snapshot.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_Tag.html
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateSnapshotScheduleActionParameters AWS API Documentation
    #
    class CreateSnapshotScheduleActionParameters < Struct.new(
      :namespace_name,
      :snapshot_name_prefix,
      :retention_period,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon Redshift Serverless
    #   resource to create the usage limit for.
    #   @return [String]
    #
    # @!attribute [rw] usage_type
    #   The type of Amazon Redshift Serverless usage to create a usage limit
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The limit amount. If time-based, this amount is in Redshift
    #   Processing Units (RPU) consumed per hour. If data-based, this amount
    #   is in terabytes (TB) of data transferred between Regions in
    #   cross-account sharing. The value must be a positive number.
    #   @return [Integer]
    #
    # @!attribute [rw] period
    #   The time period that the amount applies to. A weekly period begins
    #   on Sunday. The default is monthly.
    #   @return [String]
    #
    # @!attribute [rw] breach_action
    #   The action that Amazon Redshift Serverless takes when the limit is
    #   reached. The default is log.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateUsageLimitRequest AWS API Documentation
    #
    class CreateUsageLimitRequest < Struct.new(
      :resource_arn,
      :usage_type,
      :amount,
      :period,
      :breach_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit
    #   The returned usage limit object.
    #   @return [Types::UsageLimit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateUsageLimitResponse AWS API Documentation
    #
    class CreateUsageLimitResponse < Struct.new(
      :usage_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the created workgroup.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace to associate with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] base_capacity
    #   The base data warehouse capacity of the workgroup in Redshift
    #   Processing Units (RPUs).
    #   @return [Integer]
    #
    # @!attribute [rw] enhanced_vpc_routing
    #   The value that specifies whether to turn on enhanced virtual private
    #   cloud (VPC) routing, which forces Amazon Redshift Serverless to
    #   route traffic through your VPC instead of over the internet.
    #   @return [Boolean]
    #
    # @!attribute [rw] config_parameters
    #   An array of parameters to set for advanced control over a database.
    #   The options are `auto_mv`, `datestyle`,
    #   `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    #   `enable_user_activity_logging`, `query_group`, `search_path`,
    #   `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration`
    #   or query monitoring metrics that let you define performance
    #   boundaries. You can either specify individual query monitoring
    #   metrics (such as `max_scan_row_count`, `max_query_execution_time`)
    #   or use `wlm_json_configuration` to define query queues with rules,
    #   but not both. If you're using `wlm_json_configuration`, the maximum
    #   size of `parameterValue` is 8000 characters. For more information
    #   about query monitoring rules and available metrics, see [ Query
    #   monitoring metrics for Amazon Redshift Serverless][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless
    #   @return [Array<Types::ConfigParameter>]
    #
    # @!attribute [rw] security_group_ids
    #   An array of security group IDs to associate with the workgroup.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_ids
    #   An array of VPC subnet IDs to associate with the workgroup.
    #   @return [Array<String>]
    #
    # @!attribute [rw] publicly_accessible
    #   A value that specifies whether the workgroup can be accessed from a
    #   public network.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   A array of tag instances.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] port
    #   The custom port to use when connecting to a workgroup. Valid port
    #   ranges are 5431-5455 and 8191-8215. The default is 5439.
    #   @return [Integer]
    #
    # @!attribute [rw] max_capacity
    #   The maximum data-warehouse capacity Amazon Redshift Serverless uses
    #   to serve queries. The max capacity is specified in RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] price_performance_target
    #   An object that represents the price performance target settings for
    #   the workgroup.
    #   @return [Types::PerformanceTarget]
    #
    # @!attribute [rw] ip_address_type
    #   The IP address type that the workgroup supports. Possible values are
    #   `ipv4` and `dualstack`.
    #   @return [String]
    #
    # @!attribute [rw] track_name
    #   An optional parameter for the name of the track for the workgroup.
    #   If you don't provide a track name, the workgroup is assigned to the
    #   `current` track.
    #   @return [String]
    #
    # @!attribute [rw] extra_compute_for_automatic_optimization
    #   If `true`, allocates additional compute resources for running
    #   automatic optimization operations.
    #
    #   Default: false
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateWorkgroupRequest AWS API Documentation
    #
    class CreateWorkgroupRequest < Struct.new(
      :workgroup_name,
      :namespace_name,
      :base_capacity,
      :enhanced_vpc_routing,
      :config_parameters,
      :security_group_ids,
      :subnet_ids,
      :publicly_accessible,
      :tags,
      :port,
      :max_capacity,
      :price_performance_target,
      :ip_address_type,
      :track_name,
      :extra_compute_for_automatic_optimization)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup
    #   The created workgroup object.
    #   @return [Types::Workgroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/CreateWorkgroupResponse AWS API Documentation
    #
    class CreateWorkgroupResponse < Struct.new(
      :workgroup)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteCustomDomainAssociationRequest AWS API Documentation
    #
    class DeleteCustomDomainAssociationRequest < Struct.new(
      :workgroup_name,
      :custom_domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteCustomDomainAssociationResponse AWS API Documentation
    #
    class DeleteCustomDomainAssociationResponse < Aws::EmptyStructure; end

    # @!attribute [rw] endpoint_name
    #   The name of the VPC endpoint to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteEndpointAccessRequest AWS API Documentation
    #
    class DeleteEndpointAccessRequest < Struct.new(
      :endpoint_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint
    #   The deleted VPC endpoint.
    #   @return [Types::EndpointAccess]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteEndpointAccessResponse AWS API Documentation
    #
    class DeleteEndpointAccessResponse < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace to delete.
    #   @return [String]
    #
    # @!attribute [rw] final_snapshot_name
    #   The name of the snapshot to be created before the namespace is
    #   deleted.
    #   @return [String]
    #
    # @!attribute [rw] final_snapshot_retention_period
    #   How long to retain the final snapshot.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteNamespaceRequest AWS API Documentation
    #
    class DeleteNamespaceRequest < Struct.new(
      :namespace_name,
      :final_snapshot_name,
      :final_snapshot_retention_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace
    #   The deleted namespace object.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteNamespaceResponse AWS API Documentation
    #
    class DeleteNamespaceResponse < Struct.new(
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteResourcePolicyRequest AWS API Documentation
    #
    class DeleteResourcePolicyRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteResourcePolicyResponse AWS API Documentation
    #
    class DeleteResourcePolicyResponse < Aws::EmptyStructure; end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint. Only
    #   `express-default` is supported, and it must be in the same Amazon
    #   Web Services account as the caller. The ARN format is
    #   `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    #   for example
    #   `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    #   @return [String]
    #
    # @!attribute [rw] role_type
    #   The case-sensitive system-defined role to remove the principal from.
    #   Valid values are `sys:superuser`, `sys:operator`, `sys:dba`,
    #   `sys:secadmin`, and `sys:monitor`.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The IAM role or IAM user to remove from the role type. Specify the
    #   ARN used to create the association. The IAM principal doesn't need
    #   to exist when you delete the association.
    #   @return [Types::PrincipalInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteRoleAssociationRequest AWS API Documentation
    #
    class DeleteRoleAssociationRequest < Struct.new(
      :target_arn,
      :role_type,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_type
    #   The system-defined role specified in the request.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal from the request. If the request removed an existing
    #   association, the response includes its resolved unique ID. If no
    #   association existed, the response omits the resolved unique ID.
    #   @return [Types::PrincipalOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteRoleAssociationResponse AWS API Documentation
    #
    class DeleteRoleAssociationResponse < Struct.new(
      :target_arn,
      :role_type,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action_name
    #   The name of the scheduled action to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteScheduledActionRequest AWS API Documentation
    #
    class DeleteScheduledActionRequest < Struct.new(
      :scheduled_action_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action
    #   The deleted scheduled action object.
    #   @return [Types::ScheduledActionResponse]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteScheduledActionResponse AWS API Documentation
    #
    class DeleteScheduledActionResponse < Struct.new(
      :scheduled_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_copy_configuration_id
    #   The ID of the snapshot copy configuration to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteSnapshotCopyConfigurationRequest AWS API Documentation
    #
    class DeleteSnapshotCopyConfigurationRequest < Struct.new(
      :snapshot_copy_configuration_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_copy_configuration
    #   The deleted snapshot copy configuration object.
    #   @return [Types::SnapshotCopyConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteSnapshotCopyConfigurationResponse AWS API Documentation
    #
    class DeleteSnapshotCopyConfigurationResponse < Struct.new(
      :snapshot_copy_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_name
    #   The name of the snapshot to be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteSnapshotRequest AWS API Documentation
    #
    class DeleteSnapshotRequest < Struct.new(
      :snapshot_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot
    #   The deleted snapshot object.
    #   @return [Types::Snapshot]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteSnapshotResponse AWS API Documentation
    #
    class DeleteSnapshotResponse < Struct.new(
      :snapshot)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit_id
    #   The unique identifier of the usage limit to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteUsageLimitRequest AWS API Documentation
    #
    class DeleteUsageLimitRequest < Struct.new(
      :usage_limit_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit
    #   The deleted usage limit object.
    #   @return [Types::UsageLimit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteUsageLimitResponse AWS API Documentation
    #
    class DeleteUsageLimitResponse < Struct.new(
      :usage_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup to be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteWorkgroupRequest AWS API Documentation
    #
    class DeleteWorkgroupRequest < Struct.new(
      :workgroup_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup
    #   The deleted workgroup object.
    #   @return [Types::Workgroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DeleteWorkgroupResponse AWS API Documentation
    #
    class DeleteWorkgroupResponse < Struct.new(
      :workgroup)
      SENSITIVE = []
      include Aws::Structure
    end

    # This exception is thrown when the request was successful, but dry run
    # was enabled so no action was taken.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/DryRunException AWS API Documentation
    #
    class DryRunException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The VPC endpoint object.
    #
    # @!attribute [rw] address
    #   The DNS address of the VPC endpoint.
    #   @return [String]
    #
    # @!attribute [rw] port
    #   The port that Amazon Redshift Serverless listens on.
    #   @return [Integer]
    #
    # @!attribute [rw] vpc_endpoints
    #   An array of `VpcEndpoint` objects.
    #   @return [Array<Types::VpcEndpoint>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Endpoint AWS API Documentation
    #
    class Endpoint < Struct.new(
      :address,
      :port,
      :vpc_endpoints)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Amazon Redshift Serverless VPC endpoint.
    #
    # @!attribute [rw] endpoint_name
    #   The name of the VPC endpoint.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_status
    #   The status of the VPC endpoint.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_create_time
    #   The time that the endpoint was created.
    #   @return [Time]
    #
    # @!attribute [rw] port
    #   The port number on which Amazon Redshift Serverless accepts incoming
    #   connections.
    #   @return [Integer]
    #
    # @!attribute [rw] address
    #   The DNS address of the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The unique identifier of subnets where Amazon Redshift Serverless
    #   choose to deploy the VPC endpoint.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vpc_security_groups
    #   The security groups associated with the endpoint.
    #   @return [Array<Types::VpcSecurityGroupMembership>]
    #
    # @!attribute [rw] vpc_endpoint
    #   The connection endpoint for connecting to Amazon Redshift
    #   Serverless.
    #   @return [Types::VpcEndpoint]
    #
    # @!attribute [rw] endpoint_arn
    #   The Amazon Resource Name (ARN) of the VPC endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/EndpointAccess AWS API Documentation
    #
    class EndpointAccess < Struct.new(
      :endpoint_name,
      :endpoint_status,
      :workgroup_name,
      :endpoint_create_time,
      :port,
      :address,
      :subnet_ids,
      :vpc_security_groups,
      :vpc_endpoint,
      :endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration of Amazon Redshift Serverless with express
    # configuration.
    #
    # @!attribute [rw] workgroup_arn
    #   The Amazon Resource Name (ARN) of the default endpoint, in the form
    #   `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the default endpoint. The value is always
    #   `express-default`.
    #   @return [String]
    #
    # @!attribute [rw] config_parameters
    #   An array of parameters that are set for Amazon Redshift Serverless
    #   with express configuration. The response includes default values for
    #   parameters that you haven't set. Query monitoring rule parameters
    #   such as `max_join_row_count` are not returned when they are not set
    #   or are set to `-1`. The exception is `max_query_execution_time`,
    #   which defaults to `14400`.
    #   @return [Array<Types::ConfigParameter>]
    #
    # @!attribute [rw] max_capacity
    #   The maximum capacity that Amazon Redshift Serverless with express
    #   configuration uses to serve queries, in Redshift Processing Units
    #   (RPUs). The response omits this field when no maximum capacity is
    #   set. In that case, capacity scales up to 512 RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] endpoint
    #   The service-managed regional endpoint that you run queries against,
    #   in the form
    #   `express-default.express.region.redshift-serverless.amazonaws.com`.
    #   The port is always `5439`.
    #   @return [Types::Endpoint]
    #
    # @!attribute [rw] db_name
    #   The name of the database. The value is always `dev`.
    #   @return [String]
    #
    # @!attribute [rw] logging_configuration
    #   The logging configuration of Amazon Redshift Serverless with express
    #   configuration: the audit logs exported to Amazon CloudWatch and the
    #   status of publishing system tables to Amazon S3 Tables.
    #   @return [Types::LoggingConfigurationStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ExpressConfiguration AWS API Documentation
    #
    class ExpressConfiguration < Struct.new(
      :workgroup_arn,
      :workgroup_name,
      :config_parameters,
      :max_capacity,
      :endpoint,
      :db_name,
      :logging_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the state of publishing system tables to Amazon S3 Tables
    # for Amazon Redshift Serverless with express configuration.
    #
    # @!attribute [rw] s3_tables
    #   The system tables currently being published.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_table_namespace
    #   The identifier of the namespace in the S3 table bucket that holds
    #   the published tables.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_granularity
    #   The scope currently in effect: `workgroup` (Amazon Redshift
    #   Serverless with express configuration) or `account` (the Amazon Web
    #   Services account).
    #   @return [String]
    #
    # @!attribute [rw] enabled_all
    #   `true` when every current and future system table is published,
    #   rather than an explicit list of tables.
    #   @return [Boolean]
    #
    # @!attribute [rw] last_ingestion_times
    #   A map of system table name to the time that table last received
    #   data, as an ISO-8601 timestamp. A table that hasn't been ingested
    #   yet is absent from the map. Use it to judge data freshness.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ExpressS3TablePublishStatus AWS API Documentation
    #
    class ExpressS3TablePublishStatus < Struct.new(
      :s3_tables,
      :s3_table_namespace,
      :s3_table_granularity,
      :enabled_all,
      :last_ingestion_times)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] db_name
    #   The name of the database to get temporary authorization to log on
    #   to.
    #
    #   Constraints:
    #
    #   * Must be 1 to 64 alphanumeric characters or hyphens.
    #
    #   * Must contain only uppercase or lowercase letters, numbers,
    #     underscore, plus sign, period (dot), at symbol (@), or hyphen.
    #
    #   * The first character must be a letter.
    #
    #   * Must not contain a colon ( : ) or slash ( / ).
    #
    #   * Cannot be a reserved word. A list of reserved words can be found
    #     in [Reserved Words ][1] in the Amazon Redshift Database Developer
    #     Guide
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html
    #   @return [String]
    #
    # @!attribute [rw] duration_seconds
    #   The number of seconds until the returned temporary password expires.
    #   The minimum is 900 seconds, and the maximum is 3600 seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup. The custom
    #   domain name or the workgroup name must be included in the request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetCredentialsRequest AWS API Documentation
    #
    class GetCredentialsRequest < Struct.new(
      :db_name,
      :duration_seconds,
      :workgroup_name,
      :custom_domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] db_user
    #   A database user name that is authorized to log on to the database
    #   `DbName` using the password `DbPassword`. If the specified `DbUser`
    #   exists in the database, the new user name has the same database
    #   privileges as the the user named in `DbUser`. By default, the user
    #   is added to PUBLIC.
    #   @return [String]
    #
    # @!attribute [rw] db_password
    #   A temporary password that authorizes the user name returned by
    #   `DbUser` to log on to the database `DbName`.
    #   @return [String]
    #
    # @!attribute [rw] expiration
    #   The date and time the password in `DbPassword` expires.
    #   @return [Time]
    #
    # @!attribute [rw] next_refresh_time
    #   The date and time of when the `DbUser` and `DbPassword`
    #   authorization refreshes.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetCredentialsResponse AWS API Documentation
    #
    class GetCredentialsResponse < Struct.new(
      :db_user,
      :db_password,
      :expiration,
      :next_refresh_time)
      SENSITIVE = [:db_user, :db_password]
      include Aws::Structure
    end

    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetCustomDomainAssociationRequest AWS API Documentation
    #
    class GetCustomDomainAssociationRequest < Struct.new(
      :custom_domain_name,
      :workgroup_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_expiry_time
    #   The expiration time for the certificate.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetCustomDomainAssociationResponse AWS API Documentation
    #
    class GetCustomDomainAssociationResponse < Struct.new(
      :custom_domain_name,
      :workgroup_name,
      :custom_domain_certificate_arn,
      :custom_domain_certificate_expiry_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint_name
    #   The name of the VPC endpoint to return information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetEndpointAccessRequest AWS API Documentation
    #
    class GetEndpointAccessRequest < Struct.new(
      :endpoint_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint
    #   The returned VPC endpoint.
    #   @return [Types::EndpointAccess]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetEndpointAccessResponse AWS API Documentation
    #
    class GetEndpointAccessResponse < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetExpressConfigurationRequest AWS API Documentation
    #
    class GetExpressConfigurationRequest < Aws::EmptyStructure; end

    # @!attribute [rw] express_configuration
    #   The configuration of Amazon Redshift Serverless with express
    #   configuration.
    #   @return [Types::ExpressConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetExpressConfigurationResponse AWS API Documentation
    #
    class GetExpressConfigurationResponse < Struct.new(
      :express_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_names
    #   A list of workgroup names for which to generate the Identity Center
    #   authentication token.
    #
    #   Constraints:
    #
    #   * Must contain between 1 and 20 workgroup names.
    #
    #   * Each workgroup name must be a valid Amazon Redshift Serverless
    #     workgroup identifier.
    #
    #   * All specified workgroups must have Identity Center integration
    #     enabled.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetIdentityCenterAuthTokenRequest AWS API Documentation
    #
    class GetIdentityCenterAuthTokenRequest < Struct.new(
      :workgroup_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] token
    #   The Identity Center authentication token that can be used to access
    #   data in the specified workgroups.
    #
    #   This token contains the Identity Center identity information and is
    #   encrypted for secure transmission.
    #   @return [String]
    #
    # @!attribute [rw] expiration_time
    #   The date and time when the Identity Center authentication token
    #   expires.
    #
    #   After this time, a new token must be requested for continued access.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetIdentityCenterAuthTokenResponse AWS API Documentation
    #
    class GetIdentityCenterAuthTokenResponse < Struct.new(
      :token,
      :expiration_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace to retrieve information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetNamespaceRequest AWS API Documentation
    #
    class GetNamespaceRequest < Struct.new(
      :namespace_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace
    #   The returned namespace object.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetNamespaceResponse AWS API Documentation
    #
    class GetNamespaceResponse < Struct.new(
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_point_id
    #   The unique identifier of the recovery point to return information
    #   for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetRecoveryPointRequest AWS API Documentation
    #
    class GetRecoveryPointRequest < Struct.new(
      :recovery_point_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_point
    #   The returned recovery point object.
    #   @return [Types::RecoveryPoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetRecoveryPointResponse AWS API Documentation
    #
    class GetRecoveryPointResponse < Struct.new(
      :recovery_point)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] offering_id
    #   The identifier for the offering..
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetReservationOfferingRequest AWS API Documentation
    #
    class GetReservationOfferingRequest < Struct.new(
      :offering_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservation_offering
    #   The returned reservation offering. The offering determines the
    #   payment schedule for the reservation.
    #   @return [Types::ReservationOffering]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetReservationOfferingResponse AWS API Documentation
    #
    class GetReservationOfferingResponse < Struct.new(
      :reservation_offering)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservation_id
    #   The ID of the reservation to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetReservationRequest AWS API Documentation
    #
    class GetReservationRequest < Struct.new(
      :reservation_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservation
    #   The returned reservation object.
    #   @return [Types::Reservation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetReservationResponse AWS API Documentation
    #
    class GetReservationResponse < Struct.new(
      :reservation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetResourcePolicyRequest AWS API Documentation
    #
    class GetResourcePolicyRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_policy
    #   The returned resource policy.
    #   @return [Types::ResourcePolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetResourcePolicyResponse AWS API Documentation
    #
    class GetResourcePolicyResponse < Struct.new(
      :resource_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action_name
    #   The name of the scheduled action.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetScheduledActionRequest AWS API Documentation
    #
    class GetScheduledActionRequest < Struct.new(
      :scheduled_action_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action
    #   The returned scheduled action object.
    #   @return [Types::ScheduledActionResponse]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetScheduledActionResponse AWS API Documentation
    #
    class GetScheduledActionResponse < Struct.new(
      :scheduled_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_name
    #   The name of the snapshot to return.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services account of a snapshot shared with
    #   another user.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_arn
    #   The Amazon Resource Name (ARN) of the snapshot to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetSnapshotRequest AWS API Documentation
    #
    class GetSnapshotRequest < Struct.new(
      :snapshot_name,
      :owner_account,
      :snapshot_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot
    #   The returned snapshot object.
    #   @return [Types::Snapshot]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetSnapshotResponse AWS API Documentation
    #
    class GetSnapshotResponse < Struct.new(
      :snapshot)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] table_restore_request_id
    #   The ID of the `RestoreTableFromSnapshot` request to return status
    #   for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetTableRestoreStatusRequest AWS API Documentation
    #
    class GetTableRestoreStatusRequest < Struct.new(
      :table_restore_request_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] table_restore_status
    #   The returned `TableRestoreStatus` object that contains information
    #   about the status of your `RestoreTableFromSnapshot` request.
    #   @return [Types::TableRestoreStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetTableRestoreStatusResponse AWS API Documentation
    #
    class GetTableRestoreStatusResponse < Struct.new(
      :table_restore_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] track_name
    #   The name of the track of which its version is fetched.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetTrackRequest AWS API Documentation
    #
    class GetTrackRequest < Struct.new(
      :track_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] track
    #   The version of the specified track.
    #   @return [Types::ServerlessTrack]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetTrackResponse AWS API Documentation
    #
    class GetTrackResponse < Struct.new(
      :track)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit_id
    #   The unique identifier of the usage limit to return information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetUsageLimitRequest AWS API Documentation
    #
    class GetUsageLimitRequest < Struct.new(
      :usage_limit_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit
    #   The returned usage limit object.
    #   @return [Types::UsageLimit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetUsageLimitResponse AWS API Documentation
    #
    class GetUsageLimitResponse < Struct.new(
      :usage_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup to return information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetWorkgroupRequest AWS API Documentation
    #
    class GetWorkgroupRequest < Struct.new(
      :workgroup_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup
    #   The returned workgroup object.
    #   @return [Types::Workgroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/GetWorkgroupResponse AWS API Documentation
    #
    class GetWorkgroupResponse < Struct.new(
      :workgroup)
      SENSITIVE = []
      include Aws::Structure
    end

    # An IAM role or IAM user, identified by its ARN.
    #
    # @!attribute [rw] arn
    #   The ARN of the IAM role or IAM user. The principal must be in the
    #   same account as the caller.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/IamPrincipalInput AWS API Documentation
    #
    class IamPrincipalInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An IAM role or IAM user in a role association.
    #
    # @!attribute [rw] arn
    #   The ARN of the IAM role or IAM user.
    #   @return [String]
    #
    # @!attribute [rw] resolved_unique_id
    #   The unique ID that IAM assigned to the principal. Amazon Redshift
    #   looks up this ID from the principal ARN when it creates the
    #   association. Role IDs begin with `AROA`, and user IDs begin with
    #   `AIDA`. The association is tied to this ID. A deleted and recreated
    #   IAM principal with the same ARN doesn't inherit the previous
    #   principal's association. The response omits this field when an
    #   idempotent `DeleteRoleAssociation` request finds no existing
    #   association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/IamPrincipalOutput AWS API Documentation
    #
    class IamPrincipalOutput < Struct.new(
      :arn,
      :resolved_unique_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The identity configuration of a namespace.
    #
    # @!attribute [rw] identity_federation
    #   The identity federation setting for the namespace, which controls
    #   how a TIP for IAM federated user's login is handled.
    #   @return [Types::IdentityFederationSetting]
    #
    # @!attribute [rw] system_roles_federation
    #   The system roles federation setting for the namespace, which
    #   controls the Amazon Redshift system-defined roles that an identity
    #   provider (IdP) group can grant.
    #   @return [Types::SystemRolesFederationSetting]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/IdentityConfiguration AWS API Documentation
    #
    class IdentityConfiguration < Struct.new(
      :identity_federation,
      :system_roles_federation)
      SENSITIVE = []
      include Aws::Structure
    end

    # The identity federation setting for a namespace, which controls how a
    # TIP for IAM federated user's login is handled, and whether it is
    # inherited from the account.
    #
    # @!attribute [rw] mode
    #   The identity federation mode for the namespace, which determines how
    #   a TIP for IAM federated user's login is handled.
    #
    #   Valid values are:
    #
    #   * `DEFAULT` – Preserves existing IAM role-based access and records
    #     the IAM federated user's subject in [STL\_CONNECTION\_LOG][1]. If
    #     the IAM role has no database user, the federated user logs in as
    #     the database user with the same name, which is created if it
    #     doesn't exist. The login fails if that database user exists but
    #     is not enabled for federation. Does not associate IdP groups with
    #     database roles.
    #
    #   * `FEDERATED` – Logs the IAM federated user in as the database user
    #     with the same name, or creates that user if none exists. Does not
    #     associate IdP groups with database roles.
    #
    #   * `FEDERATED_WITH_GROUPS` – Everything in `FEDERATED`. In addition,
    #     associates each IdP group with the existing database role with the
    #     same name. Associates a group with a system-defined role only if
    #     the system roles federation setting allows it.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/r_STL_CONNECTION_LOG.html
    #   @return [String]
    #
    # @!attribute [rw] inherited
    #   Whether the identity federation mode is inherited from the account.
    #   If `false`, the account-level mode is overridden for this namespace.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/IdentityFederationSetting AWS API Documentation
    #
    class IdentityFederationSetting < Struct.new(
      :mode,
      :inherited)
      SENSITIVE = []
      include Aws::Structure
    end

    # There is an insufficient capacity to perform the action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/InsufficientCapacityException AWS API Documentation
    #
    class InsufficientCapacityException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request processing has failed because of an unknown error,
    # exception or failure.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The provided pagination token is invalid.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/InvalidPaginationException AWS API Documentation
    #
    class InvalidPaginationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # There are no subnets in your VPC with associated IPv6 CIDR blocks. To
    # use dual-stack mode, associate an IPv6 CIDR block with each subnet in
    # your VPC.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Ipv6CidrBlockNotFoundException AWS API Documentation
    #
    class Ipv6CidrBlockNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListCustomDomainAssociationsRequest AWS API Documentation
    #
    class ListCustomDomainAssociationsRequest < Struct.new(
      :next_token,
      :max_results,
      :custom_domain_name,
      :custom_domain_certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] associations
    #   A list of Association objects.
    #   @return [Array<Types::Association>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListCustomDomainAssociationsResponse AWS API Documentation
    #
    class ListCustomDomainAssociationsResponse < Struct.new(
      :next_token,
      :associations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListEndpointAccess` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in following
    #   `ListEndpointAccess` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the VPC endpoint to
    #   return.
    #   @return [String]
    #
    # @!attribute [rw] vpc_id
    #   The unique identifier of the virtual private cloud with access to
    #   Amazon Redshift Serverless.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services account for the Amazon Redshift
    #   Serverless workgroup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListEndpointAccessRequest AWS API Documentation
    #
    class ListEndpointAccessRequest < Struct.new(
      :next_token,
      :max_results,
      :workgroup_name,
      :vpc_id,
      :owner_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] endpoints
    #   The returned VPC endpoints.
    #   @return [Array<Types::EndpointAccess>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListEndpointAccessResponse AWS API Documentation
    #
    class ListEndpointAccessResponse < Struct.new(
      :next_token,
      :endpoints)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_arn
    #   The Amazon Resource Name (ARN) for the managed workgroup in the Glue
    #   Data Catalog.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If your initial ListManagedWorkgroups operation returns a nextToken,
    #   you can include the returned nextToken in following
    #   ListManagedWorkgroups operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use nextToken to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListManagedWorkgroupsRequest AWS API Documentation
    #
    class ListManagedWorkgroupsRequest < Struct.new(
      :source_arn,
      :next_token,
      :max_results)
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
    # @!attribute [rw] managed_workgroups
    #   The returned array of managed workgroups.
    #   @return [Array<Types::ManagedWorkgroupListItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListManagedWorkgroupsResponse AWS API Documentation
    #
    class ListManagedWorkgroupsResponse < Struct.new(
      :next_token,
      :managed_workgroups)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListNamespaces` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in following
    #   `ListNamespaces` operations, which returns results in the next page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListNamespacesRequest AWS API Documentation
    #
    class ListNamespacesRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] namespaces
    #   The list of returned namespaces.
    #   @return [Array<Types::Namespace>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListNamespacesResponse AWS API Documentation
    #
    class ListNamespacesResponse < Struct.new(
      :next_token,
      :namespaces)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListRecoveryPoints` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in following
    #   `ListRecoveryPoints` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] start_time
    #   The time when the recovery point's creation was initiated.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The time when creation of the recovery point finished.
    #   @return [Time]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace to list recovery points for.
    #   @return [String]
    #
    # @!attribute [rw] namespace_arn
    #   The Amazon Resource Name (ARN) of the namespace from which to list
    #   recovery points.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListRecoveryPointsRequest AWS API Documentation
    #
    class ListRecoveryPointsRequest < Struct.new(
      :next_token,
      :max_results,
      :start_time,
      :end_time,
      :namespace_name,
      :namespace_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_points
    #   The returned recovery point objects.
    #   @return [Array<Types::RecoveryPoint>]
    #
    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListRecoveryPointsResponse AWS API Documentation
    #
    class ListRecoveryPointsResponse < Struct.new(
      :recovery_points,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of items to return. (You received this
    #   token from a previous call.)
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListReservationOfferingsRequest AWS API Documentation
    #
    class ListReservationOfferingsRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservation_offerings_list
    #   The returned list of reservation offerings.
    #   @return [Array<Types::ReservationOffering>]
    #
    # @!attribute [rw] next_token
    #   The token to use when requesting the next set of items.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListReservationOfferingsResponse AWS API Documentation
    #
    class ListReservationOfferingsResponse < Struct.new(
      :reservation_offerings_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token for the next set of items to return. (You received this
    #   token from a previous call.)
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return for this call. The call also
    #   returns a token that you can specify in a subsequent call to get the
    #   next set of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListReservationsRequest AWS API Documentation
    #
    class ListReservationsRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reservations_list
    #   The serverless reservations returned by the request.
    #   @return [Array<Types::Reservation>]
    #
    # @!attribute [rw] next_token
    #   The token to use when requesting the next set of items.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListReservationsResponse AWS API Documentation
    #
    class ListReservationsResponse < Struct.new(
      :reservations_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint. Only
    #   `express-default` is supported, and it must be in the same Amazon
    #   Web Services account as the caller. The ARN format is
    #   `arn:aws-partition:redshift-serverless:region:account-id:workgroup/express/express-default`,
    #   for example
    #   `arn:aws:redshift-serverless:us-east-1:111122223333:workgroup/express/express-default`.
    #   @return [String]
    #
    # @!attribute [rw] role_type
    #   The case-sensitive system-defined role to list principals for. Valid
    #   values are `sys:superuser`, `sys:operator`, `sys:dba`,
    #   `sys:secadmin`, and `sys:monitor`. When omitted, returns all
    #   existing role associations for the target, grouped by role type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListRoleAssociationsRequest AWS API Documentation
    #
    class ListRoleAssociationsRequest < Struct.new(
      :target_arn,
      :role_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_arn
    #   The Amazon Resource Name (ARN) of the default endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_associations
    #   The existing role associations, grouped by role type. The list is
    #   empty when no associations match the request.
    #   @return [Array<Types::RoleAssociationEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListRoleAssociationsResponse AWS API Documentation
    #
    class ListRoleAssociationsResponse < Struct.new(
      :target_arn,
      :role_associations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. Use `nextToken` to display the next page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] namespace_name
    #   The name of namespace associated with the scheduled action to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListScheduledActionsRequest AWS API Documentation
    #
    class ListScheduledActionsRequest < Struct.new(
      :next_token,
      :max_results,
      :namespace_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If nextToken is returned, there are more results available. The
    #   value of nextToken is a unique pagination token for each page. Make
    #   the call again using the returned token to retrieve the next page.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_actions
    #   All of the returned scheduled action association objects.
    #   @return [Array<Types::ScheduledActionAssociation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListScheduledActionsResponse AWS API Documentation
    #
    class ListScheduledActionsResponse < Struct.new(
      :next_token,
      :scheduled_actions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The namespace from which to list all snapshot copy configurations.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListSnapshotCopyConfigurationsRequest AWS API Documentation
    #
    class ListSnapshotCopyConfigurationsRequest < Struct.new(
      :namespace_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_copy_configurations
    #   All of the returned snapshot copy configurations.
    #   @return [Array<Types::SnapshotCopyConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListSnapshotCopyConfigurationsResponse AWS API Documentation
    #
    class ListSnapshotCopyConfigurationsResponse < Struct.new(
      :next_token,
      :snapshot_copy_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] namespace_name
    #   The namespace from which to list all snapshots.
    #   @return [String]
    #
    # @!attribute [rw] namespace_arn
    #   The Amazon Resource Name (ARN) of the namespace from which to list
    #   all snapshots.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services account of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The time when the creation of the snapshot was initiated.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The timestamp showing when the snapshot creation finished.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListSnapshotsRequest AWS API Documentation
    #
    class ListSnapshotsRequest < Struct.new(
      :next_token,
      :max_results,
      :namespace_name,
      :namespace_arn,
      :owner_account,
      :start_time,
      :end_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] snapshots
    #   All of the returned snapshot objects.
    #   @return [Array<Types::Snapshot>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListSnapshotsResponse AWS API Documentation
    #
    class ListSnapshotsResponse < Struct.new(
      :next_token,
      :snapshots)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListTableRestoreStatus` operation returns a
    #   nextToken, you can include the returned `nextToken` in following
    #   `ListTableRestoreStatus` operations. This will return results on the
    #   next page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use nextToken to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] namespace_name
    #   The namespace from which to list all of the statuses of
    #   `RestoreTableFromSnapshot` operations .
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The workgroup from which to list all of the statuses of
    #   `RestoreTableFromSnapshot` operations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTableRestoreStatusRequest AWS API Documentation
    #
    class ListTableRestoreStatusRequest < Struct.new(
      :next_token,
      :max_results,
      :namespace_name,
      :workgroup_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListTableRestoreStatus` operation returns a
    #   `nextToken`, you can include the returned `nextToken` in following
    #   `ListTableRestoreStatus` operations. This will returns results on
    #   the next page.
    #   @return [String]
    #
    # @!attribute [rw] table_restore_statuses
    #   The array of returned `TableRestoreStatus` objects.
    #   @return [Array<Types::TableRestoreStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTableRestoreStatusResponse AWS API Documentation
    #
    class ListTableRestoreStatusResponse < Struct.new(
      :next_token,
      :table_restore_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list tags for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   A map of the key-value pairs assigned to the resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial `ListTracksRequest` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in following
    #   `ListTracksRequest` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of response records to return in each call. If
    #   the number of remaining response records exceeds the specified
    #   MaxRecords value, a value is returned in a marker field of the
    #   response. You can retrieve the next set of records by retrying the
    #   command with the returned marker value.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTracksRequest AWS API Documentation
    #
    class ListTracksRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tracks
    #   The returned tracks.
    #   @return [Array<Types::ServerlessTrack>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListTracksResponse AWS API Documentation
    #
    class ListTracksResponse < Struct.new(
      :tracks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) associated with the resource whose
    #   usage limits you want to list.
    #   @return [String]
    #
    # @!attribute [rw] usage_type
    #   The Amazon Redshift Serverless feature whose limits you want to see.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   If your initial `ListUsageLimits` operation returns a `nextToken`,
    #   you can include the returned `nextToken` in following
    #   `ListUsageLimits` operations, which returns results in the next
    #   page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to get the next page of results.
    #   The default is 100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListUsageLimitsRequest AWS API Documentation
    #
    class ListUsageLimitsRequest < Struct.new(
      :resource_arn,
      :usage_type,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limits
    #   An array of returned usage limit objects.
    #   @return [Array<Types::UsageLimit>]
    #
    # @!attribute [rw] next_token
    #   When `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page.
    #   Make the call again using the returned token to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListUsageLimitsResponse AWS API Documentation
    #
    class ListUsageLimitsResponse < Struct.new(
      :usage_limits,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If your initial ListWorkgroups operation returns a `nextToken`, you
    #   can include the returned `nextToken` in following ListNamespaces
    #   operations, which returns results in the next page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   An optional parameter that specifies the maximum number of results
    #   to return. You can use `nextToken` to display the next page of
    #   results.
    #   @return [Integer]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services account for the Amazon Redshift
    #   Serverless workgroup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListWorkgroupsRequest AWS API Documentation
    #
    class ListWorkgroupsRequest < Struct.new(
      :next_token,
      :max_results,
      :owner_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   If `nextToken` is returned, there are more results available. The
    #   value of `nextToken` is a unique pagination token for each page. To
    #   retrieve the next page, make the call again using the returned
    #   token.
    #   @return [String]
    #
    # @!attribute [rw] workgroups
    #   The returned array of workgroups.
    #   @return [Array<Types::Workgroup>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ListWorkgroupsResponse AWS API Documentation
    #
    class ListWorkgroupsResponse < Struct.new(
      :next_token,
      :workgroups)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies a change to the logging configuration of Amazon Redshift
    # Serverless with express configuration. `logDestinationType` selects
    # the destination. When it is `s3table`, the S3 Tables members apply.
    # Omit `logExports` in this case. When it is `cloudwatch` or omitted,
    # `logExports` is required. Omit the S3 Tables members in this case.
    #
    # @!attribute [rw] log_exports
    #   The types of logs to export to Amazon CloudWatch. Available export
    #   types are `userlog`, `connectionlog`, and `useractivitylog`. Specify
    #   an empty list to stop exporting logs. Required when
    #   `logDestinationType` is `cloudwatch` or omitted. Can't be specified
    #   when `logDestinationType` is `s3table`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_destination_type
    #   The destination for the log data. Valid values:
    #
    #   * `cloudwatch` - Exports audit logs to Amazon CloudWatch. This is
    #     the default.
    #
    #   * `s3table` - Publishes system tables to Amazon S3 Tables.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_action
    #   Whether to enable or disable publishing system tables to Amazon S3
    #   Tables. Valid values are `Enable` and `Disable`, and they are
    #   case-sensitive. When omitted, defaults to `Enable`. Valid only when
    #   `logDestinationType` is `s3table`.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_names
    #   The system tables to publish (on enable) or to stop publishing (on
    #   disable). Each value is either a system table view name that begins
    #   with `sys_` or the keyword `all`, in lowercase. Omitting this field,
    #   passing an empty list, or including `all` each select every current
    #   and future system table. Each name must be 1-128 characters, and the
    #   list can contain up to 256 names. Valid only when
    #   `logDestinationType` is `s3table`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_table_kms_key_id
    #   The identifier of the Key Management Service key used to encrypt the
    #   published Amazon S3 Tables data. When omitted, the data is encrypted
    #   with SSE-S3 (Amazon S3 managed keys). Valid only when
    #   `logDestinationType` is `s3table`.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_granularity
    #   The scope of the Amazon S3 Tables destination. Valid only when
    #   `logDestinationType` is `s3table`. Valid values are case-sensitive:
    #
    #   * `workgroup` - Scopes the published tables to Amazon Redshift
    #     Serverless with express configuration. This is the default.
    #
    #   * `account` - Scopes the published tables to the Amazon Web Services
    #     account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/LoggingConfiguration AWS API Documentation
    #
    class LoggingConfiguration < Struct.new(
      :log_exports,
      :log_destination_type,
      :s3_table_action,
      :s3_table_names,
      :s3_table_kms_key_id,
      :s3_table_granularity)
      SENSITIVE = []
      include Aws::Structure
    end

    # The current logging configuration of Amazon Redshift Serverless with
    # express configuration.
    #
    # @!attribute [rw] log_exports
    #   The types of logs exported to Amazon CloudWatch for Amazon Redshift
    #   Serverless with express configuration. An empty list means no logs
    #   are exported.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_table_publish_status
    #   The current status of publishing system tables to Amazon S3 Tables.
    #   This field is present only when publishing to S3 Tables is
    #   configured. An `UpdateExpressConfiguration` response includes it
    #   only when the request enables publishing to S3 Tables. To read the
    #   status after any other update, call `GetExpressConfiguration`.
    #   @return [Types::ExpressS3TablePublishStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/LoggingConfigurationStatus AWS API Documentation
    #
    class LoggingConfigurationStatus < Struct.new(
      :log_exports,
      :s3_table_publish_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A collection of Amazon Redshift compute resources managed by Glue.
    #
    # @!attribute [rw] managed_workgroup_name
    #   The name of the managed workgroup.
    #   @return [String]
    #
    # @!attribute [rw] managed_workgroup_id
    #   The unique identifier of the managed workgroup.
    #   @return [String]
    #
    # @!attribute [rw] source_arn
    #   The Amazon Resource Name (ARN) for the managed workgroup in the Glue
    #   Data Catalog.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the managed workgroup.
    #   @return [String]
    #
    # @!attribute [rw] creation_date
    #   The creation date of the managed workgroup.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ManagedWorkgroupListItem AWS API Documentation
    #
    class ManagedWorkgroupListItem < Struct.new(
      :managed_workgroup_name,
      :managed_workgroup_id,
      :source_arn,
      :status,
      :creation_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # A collection of database objects and users.
    #
    # @!attribute [rw] namespace_arn
    #   The Amazon Resource Name (ARN) associated with a namespace.
    #   @return [String]
    #
    # @!attribute [rw] namespace_id
    #   The unique identifier of a namespace.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace. Must be between 3-64 alphanumeric
    #   characters in lowercase, and it cannot be a reserved word. A list of
    #   reserved words can be found in [Reserved Words][1] in the Amazon
    #   Redshift Database Developer Guide.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/r_pg_keywords.html
    #   @return [String]
    #
    # @!attribute [rw] admin_username
    #   The username of the administrator for the first database created in
    #   the namespace.
    #   @return [String]
    #
    # @!attribute [rw] db_name
    #   The name of the first database created in the namespace.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_id
    #   The ID of the Amazon Web Services Key Management Service key used to
    #   encrypt your data.
    #   @return [String]
    #
    # @!attribute [rw] default_iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to set as a default
    #   in the namespace.
    #   @return [String]
    #
    # @!attribute [rw] iam_roles
    #   A list of IAM roles to associate with the namespace.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_exports
    #   The types of logs the namespace can export. Available export types
    #   are User log, Connection log, and User activity log.
    #   @return [Array<String>]
    #
    # @!attribute [rw] status
    #   The status of the namespace.
    #   @return [String]
    #
    # @!attribute [rw] creation_date
    #   The date of when the namespace was created.
    #   @return [Time]
    #
    # @!attribute [rw] admin_password_secret_arn
    #   The Amazon Resource Name (ARN) for the namespace's admin user
    #   credentials secret.
    #   @return [String]
    #
    # @!attribute [rw] admin_password_secret_kms_key_id
    #   The ID of the Key Management Service (KMS) key used to encrypt and
    #   store the namespace's admin credentials secret.
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_registration_status
    #   The status of the lakehouse registration for the namespace.
    #   Indicates whether the namespace is successfully registered with
    #   Amazon Redshift federated permissions.
    #   @return [String]
    #
    # @!attribute [rw] catalog_arn
    #   The Amazon Resource Name (ARN) of the Glue Data Catalog associated
    #   with the namespace enabled with Amazon Redshift federated
    #   permissions.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_publish_status
    #   The current Amazon S3 Tables log-publishing status for the
    #   namespace. Not returned when S3 Tables publishing has never been
    #   configured for the namespace.
    #   @return [Types::S3TablePublishStatus]
    #
    # @!attribute [rw] identity_configuration
    #   The identity configuration of the namespace.
    #   @return [Types::IdentityConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Namespace AWS API Documentation
    #
    class Namespace < Struct.new(
      :namespace_arn,
      :namespace_id,
      :namespace_name,
      :admin_username,
      :db_name,
      :kms_key_id,
      :default_iam_role_arn,
      :iam_roles,
      :log_exports,
      :status,
      :creation_date,
      :admin_password_secret_arn,
      :admin_password_secret_kms_key_id,
      :lakehouse_registration_status,
      :catalog_arn,
      :s3_table_publish_status,
      :identity_configuration)
      SENSITIVE = [:admin_username]
      include Aws::Structure
    end

    # Contains information about a network interface in an Amazon Redshift
    # Serverless managed VPC endpoint.
    #
    # @!attribute [rw] network_interface_id
    #   The unique identifier of the network interface.
    #   @return [String]
    #
    # @!attribute [rw] subnet_id
    #   The unique identifier of the subnet.
    #   @return [String]
    #
    # @!attribute [rw] private_ip_address
    #   The IPv4 address of the network interface within the subnet.
    #   @return [String]
    #
    # @!attribute [rw] availability_zone
    #   The availability Zone.
    #   @return [String]
    #
    # @!attribute [rw] ipv6_address
    #   The IPv6 address of the network interface within the subnet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/NetworkInterface AWS API Documentation
    #
    class NetworkInterface < Struct.new(
      :network_interface_id,
      :subnet_id,
      :private_ip_address,
      :availability_zone,
      :ipv6_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents the price performance target settings for
    # the workgroup.
    #
    # @!attribute [rw] status
    #   Whether the price performance target is enabled for the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] level
    #   The target price performance level for the workgroup. Valid values
    #   include 1, 25, 50, 75, and 100. These correspond to the price
    #   performance levels LOW\_COST, ECONOMICAL, BALANCED, RESOURCEFUL, and
    #   HIGH\_PERFORMANCE.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/PerformanceTarget AWS API Documentation
    #
    class PerformanceTarget < Struct.new(
      :status,
      :level)
      SENSITIVE = []
      include Aws::Structure
    end

    # An identity principal to associate with or remove from a role type.
    # Only IAM principals are supported.
    #
    # @note PrincipalInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] iam
    #   An IAM role or IAM user.
    #   @return [Types::IamPrincipalInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/PrincipalInput AWS API Documentation
    #
    class PrincipalInput < Struct.new(
      :iam,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Iam < PrincipalInput; end
      class Unknown < PrincipalInput; end
    end

    # An identity principal returned in a role association.
    #
    # @note PrincipalOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PrincipalOutput corresponding to the set member.
    #
    # @!attribute [rw] iam
    #   An IAM role or IAM user.
    #   @return [Types::IamPrincipalOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/PrincipalOutput AWS API Documentation
    #
    class PrincipalOutput < Struct.new(
      :iam,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Iam < PrincipalOutput; end
      class Unknown < PrincipalOutput; end
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the account to create or update a
    #   resource policy for.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The policy to create or update. For example, the following policy
    #   grants a user authorization to restore a snapshot.
    #
    #   `"{"Version": "2012-10-17", "Statement" : [{ "Sid":
    #   "AllowUserRestoreFromSnapshot", "Principal":{"AWS":
    #   ["739247239426"]}, "Action":
    #   ["redshift-serverless:RestoreFromSnapshot"] , "Effect":
    #   "Allow" }]}"`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/PutResourcePolicyRequest AWS API Documentation
    #
    class PutResourcePolicyRequest < Struct.new(
      :resource_arn,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_policy
    #   The policy that was created or updated.
    #   @return [Types::ResourcePolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/PutResourcePolicyResponse AWS API Documentation
    #
    class PutResourcePolicyResponse < Struct.new(
      :resource_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # The automatically created recovery point of a namespace. Recovery
    # points are created every 30 minutes and kept for 24 hours.
    #
    # @!attribute [rw] recovery_point_id
    #   The unique identifier of the recovery point.
    #   @return [String]
    #
    # @!attribute [rw] recovery_point_create_time
    #   The time the recovery point is created.
    #   @return [Time]
    #
    # @!attribute [rw] total_size_in_mega_bytes
    #   The total size of the data in the recovery point in megabytes.
    #   @return [Float]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace the recovery point is associated with.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup the recovery point is associated with.
    #   @return [String]
    #
    # @!attribute [rw] namespace_arn
    #   The Amazon Resource Name (ARN) of the namespace the recovery point
    #   is associated with.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RecoveryPoint AWS API Documentation
    #
    class RecoveryPoint < Struct.new(
      :recovery_point_id,
      :recovery_point_create_time,
      :total_size_in_mega_bytes,
      :namespace_name,
      :workgroup_name,
      :namespace_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents an Amazon Redshift Serverless reservation, which gives you
    # the option to commit to a specified number of Redshift Processing
    # Units (RPUs) for a year at a discount from Serverless on-demand (OD)
    # rates.
    #
    # @!attribute [rw] reservation_id
    #   The identifier that uniquely identifies the serverless reservation.
    #   @return [String]
    #
    # @!attribute [rw] reservation_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies the
    #   serverless reservation.
    #   @return [String]
    #
    # @!attribute [rw] start_date
    #   The start date for the serverless reservation. This is the date you
    #   created the reservation.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   The end date for the serverless reservation. This date is one year
    #   after the start date that you specify.
    #   @return [Time]
    #
    # @!attribute [rw] capacity
    #   The number of Redshift Processing Units (RPUs) to reserve.
    #   @return [Integer]
    #
    # @!attribute [rw] offering
    #   The type of offering for the reservation. The offering class
    #   determines the payment schedule for the reservation.
    #   @return [Types::ReservationOffering]
    #
    # @!attribute [rw] status
    #   The status of the reservation. Possible values include the
    #   following:
    #
    #   * `payment-pending`
    #
    #   * `active`
    #
    #   * `payment-failed`
    #
    #   * `retired`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Reservation AWS API Documentation
    #
    class Reservation < Struct.new(
      :reservation_id,
      :reservation_arn,
      :start_date,
      :end_date,
      :capacity,
      :offering,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The class of offering for the reservation. The offering class
    # determines the payment schedule for the reservation.
    #
    # @!attribute [rw] offering_id
    #   The offering identifier.
    #   @return [String]
    #
    # @!attribute [rw] duration
    #   The duration, in seconds, for which the reservation reserves the
    #   RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] upfront_charge
    #   The up-front price you are charged for the reservation.
    #   @return [Float]
    #
    # @!attribute [rw] hourly_charge
    #   The rate you are charged for each hour the reservation is active.
    #   @return [Float]
    #
    # @!attribute [rw] currency_code
    #   The currency code for the offering.
    #   @return [String]
    #
    # @!attribute [rw] offering_type
    #   Determines the payment schedule for the reservation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ReservationOffering AWS API Documentation
    #
    class ReservationOffering < Struct.new(
      :offering_id,
      :duration,
      :upfront_charge,
      :hourly_charge,
      :currency_code,
      :offering_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resource could not be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_name
    #   The name of the resource that could not be found.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resource policy object. Currently, you can use policies to share
    # snapshots across Amazon Web Services accounts.
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The resource policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ResourcePolicy AWS API Documentation
    #
    class ResourcePolicy < Struct.new(
      :resource_arn,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_point_id
    #   The unique identifier of the recovery point to restore from.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace to restore data into.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup used to restore data.
    #   @return [String]
    #
    # @!attribute [rw] maintain_integration
    #   If `true`, maintain existing data sharing, zero-ETL and S3 event
    #   integrations when restoring. Otherwise, integrations will not be
    #   maintained after the restore operation. Integrations are only
    #   maintained when restored to the same serverless namespace.
    #
    #   Default: true
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreFromRecoveryPointRequest AWS API Documentation
    #
    class RestoreFromRecoveryPointRequest < Struct.new(
      :recovery_point_id,
      :namespace_name,
      :workgroup_name,
      :maintain_integration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recovery_point_id
    #   The unique identifier of the recovery point used for the restore.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   The namespace that data was restored into.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreFromRecoveryPointResponse AWS API Documentation
    #
    class RestoreFromRecoveryPointResponse < Struct.new(
      :recovery_point_id,
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace to restore the snapshot to.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup used to restore the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot to restore from. Must not be specified at
    #   the same time as `snapshotArn`.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_arn
    #   The Amazon Resource Name (ARN) of the snapshot to restore from.
    #   Required if restoring from a provisioned cluster to Amazon Redshift
    #   Serverless. Must not be specified at the same time as
    #   `snapshotName`.
    #
    #   The format of the ARN is
    #   arn:aws:redshift:&lt;region&gt;:&lt;account\_id&gt;:snapshot:&lt;cluster\_identifier&gt;/&lt;snapshot\_identifier&gt;.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The Amazon Web Services account that owns the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] manage_admin_password
    #   If `true`, Amazon Redshift uses Secrets Manager to manage the
    #   restored snapshot's admin credentials. If `MmanageAdminPassword` is
    #   false or not set, Amazon Redshift uses the admin credentials that
    #   the namespace or cluster had at the time the snapshot was taken.
    #   @return [Boolean]
    #
    # @!attribute [rw] admin_password_secret_kms_key_id
    #   The ID of the Key Management Service (KMS) key used to encrypt and
    #   store the namespace's admin credentials secret.
    #   @return [String]
    #
    # @!attribute [rw] maintain_integration
    #   If `true`, maintain existing data sharing, zero-ETL and S3 event
    #   integrations when restoring. Otherwise, integrations will not be
    #   maintained after the restore operation. Integrations are only
    #   maintained when restored to the same serverless namespace.
    #
    #   Default: true
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreFromSnapshotRequest AWS API Documentation
    #
    class RestoreFromSnapshotRequest < Struct.new(
      :namespace_name,
      :workgroup_name,
      :snapshot_name,
      :snapshot_arn,
      :owner_account,
      :manage_admin_password,
      :admin_password_secret_kms_key_id,
      :maintain_integration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_name
    #   The name of the snapshot used to restore the namespace.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services; account of the snapshot that was
    #   restored.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   A collection of database objects and users.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreFromSnapshotResponse AWS API Documentation
    #
    class RestoreFromSnapshotResponse < Struct.new(
      :snapshot_name,
      :owner_account,
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   Namespace of the recovery point to restore from.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The workgroup to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] recovery_point_id
    #   The ID of the recovery point to restore the table from.
    #   @return [String]
    #
    # @!attribute [rw] source_database_name
    #   The name of the source database that contains the table being
    #   restored.
    #   @return [String]
    #
    # @!attribute [rw] source_schema_name
    #   The name of the source schema that contains the table being
    #   restored.
    #   @return [String]
    #
    # @!attribute [rw] source_table_name
    #   The name of the source table being restored.
    #   @return [String]
    #
    # @!attribute [rw] target_database_name
    #   The name of the database to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] target_schema_name
    #   The name of the schema to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] new_table_name
    #   The name of the table to create from the restore operation.
    #   @return [String]
    #
    # @!attribute [rw] activate_case_sensitive_identifier
    #   Indicates whether name identifiers for database, schema, and table
    #   are case sensitive. If true, the names are case sensitive. If false,
    #   the names are not case sensitive. The default is false.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreTableFromRecoveryPointRequest AWS API Documentation
    #
    class RestoreTableFromRecoveryPointRequest < Struct.new(
      :namespace_name,
      :workgroup_name,
      :recovery_point_id,
      :source_database_name,
      :source_schema_name,
      :source_table_name,
      :target_database_name,
      :target_schema_name,
      :new_table_name,
      :activate_case_sensitive_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] table_restore_status
    #   Contains information about a table restore request.
    #   @return [Types::TableRestoreStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreTableFromRecoveryPointResponse AWS API Documentation
    #
    class RestoreTableFromRecoveryPointResponse < Struct.new(
      :table_restore_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The namespace of the snapshot to restore from.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The workgroup to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot to restore the table from.
    #   @return [String]
    #
    # @!attribute [rw] source_database_name
    #   The name of the source database that contains the table being
    #   restored.
    #   @return [String]
    #
    # @!attribute [rw] source_schema_name
    #   The name of the source schema that contains the table being
    #   restored.
    #   @return [String]
    #
    # @!attribute [rw] source_table_name
    #   The name of the source table being restored.
    #   @return [String]
    #
    # @!attribute [rw] target_database_name
    #   The name of the database to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] target_schema_name
    #   The name of the schema to restore the table to.
    #   @return [String]
    #
    # @!attribute [rw] new_table_name
    #   The name of the table to create from the restore operation.
    #   @return [String]
    #
    # @!attribute [rw] activate_case_sensitive_identifier
    #   Indicates whether name identifiers for database, schema, and table
    #   are case sensitive. If true, the names are case sensitive. If false,
    #   the names are not case sensitive. The default is false.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreTableFromSnapshotRequest AWS API Documentation
    #
    class RestoreTableFromSnapshotRequest < Struct.new(
      :namespace_name,
      :workgroup_name,
      :snapshot_name,
      :source_database_name,
      :source_schema_name,
      :source_table_name,
      :target_database_name,
      :target_schema_name,
      :new_table_name,
      :activate_case_sensitive_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] table_restore_status
    #   The TableRestoreStatus object that contains the status of the
    #   restore operation.
    #   @return [Types::TableRestoreStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RestoreTableFromSnapshotResponse AWS API Documentation
    #
    class RestoreTableFromSnapshotResponse < Struct.new(
      :table_restore_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A system-defined role and the principals associated with it.
    #
    # @!attribute [rw] role_type
    #   The system-defined role.
    #   @return [String]
    #
    # @!attribute [rw] principals
    #   The principals associated with the role type.
    #   @return [Array<Types::PrincipalOutput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/RoleAssociationEntry AWS API Documentation
    #
    class RoleAssociationEntry < Struct.new(
      :role_type,
      :principals)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the state of Amazon S3 Tables system-table log publishing
    # for a namespace.
    #
    # @!attribute [rw] s3_tables
    #   The system tables currently being published.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_table_namespace
    #   The identifier of the namespace in the S3 table bucket that holds
    #   the published tables.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_granularity
    #   The scope currently in effect. Values are `namespace` or `account`.
    #   @return [String]
    #
    # @!attribute [rw] enabled_all
    #   `true` when the namespace is enrolled in every current and future
    #   system table rather than an explicit list of tables.
    #   @return [Boolean]
    #
    # @!attribute [rw] last_ingestion_times
    #   A map of system table name to the time that table last received
    #   data, as an ISO-8601 timestamp. A table that has not yet been
    #   ingested is absent from the map. Use it to judge data freshness.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/S3TablePublishStatus AWS API Documentation
    #
    class S3TablePublishStatus < Struct.new(
      :s3_tables,
      :s3_table_namespace,
      :s3_table_granularity,
      :enabled_all,
      :last_ingestion_times)
      SENSITIVE = []
      include Aws::Structure
    end

    # The schedule of when Amazon Redshift Serverless should run the
    # scheduled action.
    #
    # @note Schedule is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Schedule is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Schedule corresponding to the set member.
    #
    # @!attribute [rw] at
    #   The timestamp of when Amazon Redshift Serverless should run the
    #   scheduled action. Timestamp is in UTC. Format of at expression is
    #   `yyyy-mm-ddThh:mm:ss`. For example, `2016-03-04T17:27:00`.
    #   @return [Time]
    #
    # @!attribute [rw] cron
    #   The cron expression to use to schedule a recurring scheduled action.
    #   Schedule invocations must be separated by at least one hour. Times
    #   are in UTC.
    #
    #   Format of cron expressions is `(Minutes Hours Day-of-month Month
    #   Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #   information, see [Cron Expressions][1] in the *Amazon CloudWatch
    #   Events User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Schedule AWS API Documentation
    #
    class Schedule < Struct.new(
      :at,
      :cron,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class At < Schedule; end
      class Cron < Schedule; end
      class Unknown < Schedule; end
    end

    # Contains names of objects associated with a scheduled action.
    #
    # @!attribute [rw] namespace_name
    #   Name of associated Amazon Redshift Serverless namespace.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_action_name
    #   Name of associated scheduled action.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ScheduledActionAssociation AWS API Documentation
    #
    class ScheduledActionAssociation < Struct.new(
      :namespace_name,
      :scheduled_action_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The returned scheduled action object.
    #
    # @!attribute [rw] scheduled_action_name
    #   The name of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] schedule
    #   The schedule for a one-time (at timestamp format) or recurring (cron
    #   format) scheduled action. Schedule invocations must be separated by
    #   at least one hour. Times are in UTC.
    #
    #   * Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #     `2016-03-04T17:27:00`.
    #
    #   * Format of cron expression is `(Minutes Hours Day-of-month Month
    #     Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #     information, see [Cron Expressions][1] in the *Amazon CloudWatch
    #     Events User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions
    #   @return [Types::Schedule]
    #
    # @!attribute [rw] scheduled_action_description
    #   The description of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] next_invocations
    #   An array of timestamps of when the next scheduled actions will
    #   trigger.
    #   @return [Array<Time>]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the IAM role to assume to run the scheduled action. This
    #   IAM role must have permission to run the Amazon Redshift Serverless
    #   API operation in the scheduled action. This IAM role must allow the
    #   Amazon Redshift scheduler to schedule creating snapshots. (Principal
    #   scheduler.redshift.amazonaws.com) to assume permissions on your
    #   behalf. For more information about the IAM role to use with the
    #   Amazon Redshift scheduler, see [Using Identity-Based Policies for
    #   Amazon Redshift][1] in the Amazon Redshift Management Guide
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the scheduled action.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The start time in UTC when the schedule is active. Before this time,
    #   the scheduled action does not trigger.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The end time of
    #   @return [Time]
    #
    # @!attribute [rw] target_action
    #   A JSON format string of the Amazon Redshift Serverless API operation
    #   with input parameters. The following is an example of a target
    #   action.
    #
    #   `"{"CreateSnapshot": {"NamespaceName":
    #   "sampleNamespace","SnapshotName": "sampleSnapshot",
    #   "retentionPeriod": "1"}}"`
    #   @return [Types::TargetAction]
    #
    # @!attribute [rw] namespace_name
    #   The end time in UTC when the schedule is no longer active. After
    #   this time, the scheduled action does not trigger.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_action_uuid
    #   The uuid of the scheduled action.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ScheduledActionResponse AWS API Documentation
    #
    class ScheduledActionResponse < Struct.new(
      :scheduled_action_name,
      :schedule,
      :scheduled_action_description,
      :next_invocations,
      :role_arn,
      :state,
      :start_time,
      :end_time,
      :target_action,
      :namespace_name,
      :scheduled_action_uuid)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines a track that determines which Amazon Redshift version to apply
    # after a new version is released. If the value for `ServerlessTrack` is
    # `current`, the workgroup is updated to the most recently certified
    # release. If the value is `trailing`, the workgroup is updated to the
    # previously certified release.
    #
    # @!attribute [rw] track_name
    #   The name of the track. Valid values are `current` and `trailing`.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_version
    #   The workgroup version number for the workgroup release.
    #   @return [String]
    #
    # @!attribute [rw] update_targets
    #   An array of `UpdateTarget` objects to update with the track.
    #   @return [Array<Types::UpdateTarget>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ServerlessTrack AWS API Documentation
    #
    class ServerlessTrack < Struct.new(
      :track_name,
      :workgroup_version,
      :update_targets)
      SENSITIVE = []
      include Aws::Structure
    end

    # The service limit was exceeded.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A snapshot object that contains databases.
    #
    # @!attribute [rw] namespace_name
    #   The name of the namepsace.
    #   @return [String]
    #
    # @!attribute [rw] namespace_arn
    #   The Amazon Resource Name (ARN) of the namespace the snapshot was
    #   created from.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_create_time
    #   The timestamp of when the snapshot was created.
    #   @return [Time]
    #
    # @!attribute [rw] admin_username
    #   The username of the database within a snapshot.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_id
    #   The unique identifier of the KMS key used to encrypt the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] owner_account
    #   The owner Amazon Web Services; account of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] total_backup_size_in_mega_bytes
    #   The total size, in megabytes, of how big the snapshot is.
    #   @return [Float]
    #
    # @!attribute [rw] actual_incremental_backup_size_in_mega_bytes
    #   The size of the incremental backup in megabytes.
    #   @return [Float]
    #
    # @!attribute [rw] backup_progress_in_mega_bytes
    #   The size in megabytes of the data that has been backed up to a
    #   snapshot.
    #   @return [Float]
    #
    # @!attribute [rw] current_backup_rate_in_mega_bytes_per_second
    #   The rate at which data is backed up into a snapshot in megabytes per
    #   second.
    #   @return [Float]
    #
    # @!attribute [rw] estimated_seconds_to_completion
    #   The estimated amount of seconds until the snapshot completes backup.
    #   @return [Integer]
    #
    # @!attribute [rw] elapsed_time_in_seconds
    #   The amount of time it took to back up data into a snapshot.
    #   @return [Integer]
    #
    # @!attribute [rw] snapshot_retention_period
    #   The period of time, in days, of how long the snapshot is retained.
    #   @return [Integer]
    #
    # @!attribute [rw] snapshot_remaining_days
    #   The amount of days until the snapshot is deleted.
    #   @return [Integer]
    #
    # @!attribute [rw] snapshot_retention_start_time
    #   The timestamp of when data within the snapshot started getting
    #   retained.
    #   @return [Time]
    #
    # @!attribute [rw] snapshot_arn
    #   The Amazon Resource Name (ARN) of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] accounts_with_restore_access
    #   All of the Amazon Web Services accounts that have access to restore
    #   a snapshot to a namespace.
    #   @return [Array<String>]
    #
    # @!attribute [rw] accounts_with_provisioned_restore_access
    #   All of the Amazon Web Services accounts that have access to restore
    #   a snapshot to a provisioned cluster.
    #   @return [Array<String>]
    #
    # @!attribute [rw] admin_password_secret_arn
    #   The Amazon Resource Name (ARN) for the namespace's admin user
    #   credentials secret.
    #   @return [String]
    #
    # @!attribute [rw] admin_password_secret_kms_key_id
    #   The ID of the Key Management Service (KMS) key used to encrypt and
    #   store the namespace's admin credentials secret.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Snapshot AWS API Documentation
    #
    class Snapshot < Struct.new(
      :namespace_name,
      :namespace_arn,
      :snapshot_name,
      :snapshot_create_time,
      :admin_username,
      :status,
      :kms_key_id,
      :owner_account,
      :total_backup_size_in_mega_bytes,
      :actual_incremental_backup_size_in_mega_bytes,
      :backup_progress_in_mega_bytes,
      :current_backup_rate_in_mega_bytes_per_second,
      :estimated_seconds_to_completion,
      :elapsed_time_in_seconds,
      :snapshot_retention_period,
      :snapshot_remaining_days,
      :snapshot_retention_start_time,
      :snapshot_arn,
      :accounts_with_restore_access,
      :accounts_with_provisioned_restore_access,
      :admin_password_secret_arn,
      :admin_password_secret_kms_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The object that you configure to copy snapshots from one namespace to
    # a namespace in another Amazon Web Services Region.
    #
    # @!attribute [rw] snapshot_copy_configuration_id
    #   The ID of the snapshot copy configuration object.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_copy_configuration_arn
    #   The ARN of the snapshot copy configuration object.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the namespace to copy snapshots from in the source
    #   Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] destination_region
    #   The destination Amazon Web Services Region to copy snapshots to.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_retention_period
    #   The retention period of snapshots that are copied to the destination
    #   Amazon Web Services Region.
    #   @return [Integer]
    #
    # @!attribute [rw] destination_kms_key_id
    #   The ID of the KMS key to use to encrypt your snapshots in the
    #   destination Amazon Web Services Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/SnapshotCopyConfiguration AWS API Documentation
    #
    class SnapshotCopyConfiguration < Struct.new(
      :snapshot_copy_configuration_id,
      :snapshot_copy_configuration_arn,
      :namespace_name,
      :destination_region,
      :snapshot_retention_period,
      :destination_kms_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The system roles federation setting for a namespace, which controls
    # the Amazon Redshift system-defined roles that an identity provider
    # (IdP) group can grant to a TIP for IAM federated user with groups, and
    # whether it is inherited from the account.
    #
    # @!attribute [rw] roles
    #   The Amazon Redshift system-defined roles that an IdP group can grant
    #   to a TIP for IAM federated user with groups. An empty list means no
    #   system-defined roles. For the available roles, see [System-defined
    #   roles][1] in the Amazon Redshift Database Developer Guide.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/r_roles-default.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] inherited
    #   Whether the system roles federation setting is inherited from the
    #   account. If `false`, the account-level setting is overridden for
    #   this namespace.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/SystemRolesFederationSetting AWS API Documentation
    #
    class SystemRolesFederationSetting < Struct.new(
      :roles,
      :inherited)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a table restore request.
    #
    # @!attribute [rw] table_restore_request_id
    #   The ID of the RestoreTableFromSnapshot request.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   A value that describes the current state of the table restore
    #   request. Possible values are `SUCCEEDED`, `FAILED`, `CANCELED`,
    #   `PENDING`, and `IN_PROGRESS`.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message that explains the returned status. For example, if the
    #   status of the operation is `FAILED`, the message explains why the
    #   operation failed.
    #   @return [String]
    #
    # @!attribute [rw] request_time
    #   The time that the table restore request was made, in Universal
    #   Coordinated Time (UTC).
    #   @return [Time]
    #
    # @!attribute [rw] namespace_name
    #   The namespace of the table being restored from.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup being restored from.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_name
    #   The name of the snapshot being restored from.
    #   @return [String]
    #
    # @!attribute [rw] progress_in_mega_bytes
    #   The amount of data restored to the new table so far, in megabytes
    #   (MB).
    #   @return [Integer]
    #
    # @!attribute [rw] total_data_in_mega_bytes
    #   The total amount of data to restore to the new table, in megabytes
    #   (MB).
    #   @return [Integer]
    #
    # @!attribute [rw] source_database_name
    #   The name of the source database being restored from.
    #   @return [String]
    #
    # @!attribute [rw] source_schema_name
    #   The name of the source schema being restored from.
    #   @return [String]
    #
    # @!attribute [rw] source_table_name
    #   The name of the source table being restored from.
    #   @return [String]
    #
    # @!attribute [rw] target_database_name
    #   The name of the database to restore to.
    #   @return [String]
    #
    # @!attribute [rw] target_schema_name
    #   The name of the schema to restore to.
    #   @return [String]
    #
    # @!attribute [rw] new_table_name
    #   The name of the table to create from the restore operation.
    #   @return [String]
    #
    # @!attribute [rw] recovery_point_id
    #   The ID of the recovery point being restored from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/TableRestoreStatus AWS API Documentation
    #
    class TableRestoreStatus < Struct.new(
      :table_restore_request_id,
      :status,
      :message,
      :request_time,
      :namespace_name,
      :workgroup_name,
      :snapshot_name,
      :progress_in_mega_bytes,
      :total_data_in_mega_bytes,
      :source_database_name,
      :source_schema_name,
      :source_table_name,
      :target_database_name,
      :target_schema_name,
      :new_table_name,
      :recovery_point_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A map of key-value pairs.
    #
    # @!attribute [rw] key
    #   The key to use in the tag.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Tag AWS API Documentation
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
    #   The map of the key-value pairs used to tag the resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # A JSON format string of the Amazon Redshift Serverless API operation
    # with input parameters. The following is an example of a target action.
    #
    # `"{"CreateSnapshot": {"NamespaceName":
    # "sampleNamespace","SnapshotName": "sampleSnapshot", "retentionPeriod":
    # "1"}}"`
    #
    # @note TargetAction is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TargetAction is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TargetAction corresponding to the set member.
    #
    # @!attribute [rw] create_snapshot
    #   The parameters that you can use to configure a [scheduled action][1]
    #   to create a snapshot. For more information about creating a
    #   scheduled action, see [CreateScheduledAction][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift-serverless/latest/APIReference/API_CreateScheduledAction.html
    #   @return [Types::CreateSnapshotScheduleActionParameters]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/TargetAction AWS API Documentation
    #
    class TargetAction < Struct.new(
      :create_snapshot,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CreateSnapshot < TargetAction; end
      class Unknown < TargetAction; end
    end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] code
    #   @return [String]
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request exceeded the number of tags allowed for a resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_name
    #   The name of the resource that exceeded the number of tags allowed
    #   for a resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/TooManyTagsException AWS API Documentation
    #
    class TooManyTagsException < Struct.new(
      :message,
      :resource_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag or set of tags to remove from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   This is optional.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateCustomDomainAssociationRequest AWS API Documentation
    #
    class UpdateCustomDomainAssociationRequest < Struct.new(
      :workgroup_name,
      :custom_domain_name,
      :custom_domain_certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup associated with the database.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_expiry_time
    #   The expiration time for the certificate.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateCustomDomainAssociationResponse AWS API Documentation
    #
    class UpdateCustomDomainAssociationResponse < Struct.new(
      :custom_domain_name,
      :workgroup_name,
      :custom_domain_certificate_arn,
      :custom_domain_certificate_expiry_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint_name
    #   The name of the VPC endpoint to update.
    #   @return [String]
    #
    # @!attribute [rw] vpc_security_group_ids
    #   The list of VPC security groups associated with the endpoint after
    #   the endpoint is modified.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateEndpointAccessRequest AWS API Documentation
    #
    class UpdateEndpointAccessRequest < Struct.new(
      :endpoint_name,
      :vpc_security_group_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] endpoint
    #   The updated VPC endpoint.
    #   @return [Types::EndpointAccess]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateEndpointAccessResponse AWS API Documentation
    #
    class UpdateEndpointAccessResponse < Struct.new(
      :endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] config_parameters
    #   An array of parameters to set for advanced control over a database.
    #   The update merges with the current parameters: a parameter that you
    #   leave out of the request keeps its current value. You can set the
    #   following parameters:
    #
    #   * `datestyle`, `enable_case_sensitive_identifier`,
    #     `enable_large_strings_opt_in`, `enable_user_activity_logging`,
    #     `query_group`, `search_path`, and `use_fips_ssl`.
    #
    #   * Query monitoring rules. To remove a rule, set its value to `-1`.
    #     Setting `max_query_execution_time` to `-1` also removes its
    #     default limit. The rules and their valid ranges are as follows:
    #
    #     * `max_io_skew` – 0–99
    #
    #     * `max_join_row_count` – 0–999,999,999,999,999
    #
    #     * `max_nested_loop_join_row_count` – 0–999,999,999,999,999
    #
    #     * `max_query_blocks_read` – 0–1,048,575 (1 MB blocks)
    #
    #     * `max_query_execution_time` – 0–86,399 seconds (default `14400`)
    #
    #     * `max_query_queue_time` – 0–86,399 seconds
    #
    #     * `max_query_temp_blocks_to_disk` – 0–319,815,679 (1 MB blocks)
    #
    #     * `max_return_row_count` – 0–999,999,999,999,999
    #
    #     * `max_scan_row_count` – 0–999,999,999,999,999
    #
    #   The following parameters, which Amazon Redshift Serverless supports,
    #   aren't supported on the express configuration:
    #   `wlm_json_configuration`, `require_ssl`, `max_query_cpu_time`,
    #   `max_query_cpu_usage_percent`, and `max_cpu_skew`. TLS is always
    #   required.
    #   @return [Array<Types::ConfigParameter>]
    #
    # @!attribute [rw] max_capacity
    #   The maximum capacity that Amazon Redshift Serverless with express
    #   configuration uses to serve queries, in Redshift Processing Units
    #   (RPUs). Valid values are 64–1024, in multiples of 8. To remove a
    #   previously set maximum capacity, specify `-1`. Without a maximum
    #   capacity, capacity scales up to 512 RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] logging_configuration
    #   The logging configuration to update: either the audit logs exported
    #   to Amazon CloudWatch, or publishing system tables to Amazon S3
    #   Tables. You can change only one of the two in a single request.
    #   @return [Types::LoggingConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateExpressConfigurationRequest AWS API Documentation
    #
    class UpdateExpressConfigurationRequest < Struct.new(
      :config_parameters,
      :max_capacity,
      :logging_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] express_configuration
    #   The updated configuration of Amazon Redshift Serverless with express
    #   configuration.
    #   @return [Types::ExpressConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateExpressConfigurationResponse AWS API Documentation
    #
    class UpdateExpressConfigurationResponse < Struct.new(
      :express_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace whose lakehouse configuration you want to
    #   modify.
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_registration
    #   Specifies whether to register or deregister the namespace with
    #   Amazon Redshift federated permissions. Valid values are `Register`
    #   or `Deregister`.
    #   @return [String]
    #
    # @!attribute [rw] catalog_name
    #   The name of the Glue Data Catalog that will be associated with the
    #   namespace enabled with Amazon Redshift federated permissions.
    #
    #   Pattern: `^[a-z0-9_-]*[a-z]+[a-z0-9_-]*$`
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_idc_registration
    #   Modifies the Amazon Web Services IAM Identity Center trusted
    #   identity propagation on a namespace enabled with Amazon Redshift
    #   federated permissions. Valid values are `Associate` or
    #   `Disassociate`.
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_idc_application_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center
    #   application used for enabling Amazon Web Services IAM Identity
    #   Center trusted identity propagation on a namespace enabled with
    #   Amazon Redshift federated permissions.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   A boolean value that, if `true`, validates the request without
    #   actually updating the lakehouse configuration. Use this to check for
    #   errors before making changes.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateLakehouseConfigurationRequest AWS API Documentation
    #
    class UpdateLakehouseConfigurationRequest < Struct.new(
      :namespace_name,
      :lakehouse_registration,
      :catalog_name,
      :lakehouse_idc_registration,
      :lakehouse_idc_application_arn,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace.
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_idc_application_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center
    #   application used for enabling Amazon Web Services IAM Identity
    #   Center trusted identity propagation.
    #   @return [String]
    #
    # @!attribute [rw] lakehouse_registration_status
    #   The current status of the lakehouse registration. Indicates whether
    #   the namespace is successfully registered with Amazon Redshift
    #   federated permissions.
    #   @return [String]
    #
    # @!attribute [rw] catalog_arn
    #   The Amazon Resource Name (ARN) of the Glue Data Catalog associated
    #   with the lakehouse configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateLakehouseConfigurationResponse AWS API Documentation
    #
    class UpdateLakehouseConfigurationResponse < Struct.new(
      :namespace_name,
      :lakehouse_idc_application_arn,
      :lakehouse_registration_status,
      :catalog_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] namespace_name
    #   The name of the namespace to update. You can't update the name of a
    #   namespace once it is created.
    #   @return [String]
    #
    # @!attribute [rw] admin_user_password
    #   The password of the administrator for the first database created in
    #   the namespace. This parameter must be updated together with
    #   `adminUsername`.
    #
    #   You can't use `adminUserPassword` if `manageAdminPassword` is true.
    #
    #   If your admin user account is locked, this operation also unlocks
    #   your account and resets the failed-login counter. This option is
    #   available only when account lockout security is enabled for the
    #   namespace.
    #   @return [String]
    #
    # @!attribute [rw] admin_username
    #   The username of the administrator for the first database created in
    #   the namespace. This parameter must be updated together with
    #   `adminUserPassword`.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_id
    #   The ID of the Amazon Web Services Key Management Service key used to
    #   encrypt your data.
    #   @return [String]
    #
    # @!attribute [rw] default_iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to set as a default
    #   in the namespace. This parameter must be updated together with
    #   `iamRoles`.
    #   @return [String]
    #
    # @!attribute [rw] iam_roles
    #   A list of IAM roles to associate with the namespace. This parameter
    #   must be updated together with `defaultIamRoleArn`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_exports
    #   The types of logs the namespace can export. The export types are
    #   `userlog`, `connectionlog`, and `useractivitylog`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] manage_admin_password
    #   If `true`, Amazon Redshift uses Secrets Manager to manage the
    #   namespace's admin credentials. You can't use `adminUserPassword`
    #   if `manageAdminPassword` is true. If `manageAdminPassword` is false
    #   or not set, Amazon Redshift uses `adminUserPassword` for the admin
    #   user account's password.
    #   @return [Boolean]
    #
    # @!attribute [rw] admin_password_secret_kms_key_id
    #   The ID of the Key Management Service (KMS) key used to encrypt and
    #   store the namespace's admin credentials secret. You can only use
    #   this parameter if `manageAdminPassword` is true.
    #   @return [String]
    #
    # @!attribute [rw] log_destination_type
    #   The destination for the log data. Valid values are `s3table` and
    #   `cloudwatch`.
    #
    #   Set this to `s3table` to manage Amazon S3 Tables system-table
    #   publishing for the namespace.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_action
    #   Whether to enable or disable Amazon S3 Tables publishing. Valid
    #   values are `Enable` and `Disable`, matched case-insensitively.
    #
    #   When omitted, defaults to `Enable`. Valid only when
    #   `logDestinationType` is `s3table`.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_names
    #   The system tables to publish (on enable) or to stop publishing (on
    #   disable). Each value is either a system table view name that begins
    #   with `sys_` or the keyword `all`.
    #
    #   Omitting this parameter, passing an empty list, or including `all`
    #   each select every current and future system table. Each name must be
    #   1-128 characters, and the list can contain up to 256 names.
    #
    #   Valid only when `logDestinationType` is `s3table`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_table_kms_key_id
    #   The identifier of the Key Management Service key used to encrypt the
    #   published Amazon S3 Tables data. When omitted, the data is encrypted
    #   with SSE-S3 (Amazon S3 managed keys).
    #
    #   Valid only when `logDestinationType` is `s3table`.
    #   @return [String]
    #
    # @!attribute [rw] s3_table_granularity
    #   The scope of the Amazon S3 Tables destination. Valid values are
    #   `namespace` and `account`, matched case-insensitively. `namespace`
    #   scopes the published tables to this namespace; `account` scopes them
    #   to the Amazon Web Services account.
    #
    #   Required when enabling. Omitting this parameter or passing a blank
    #   value fails with `ValidationException`. Valid only when
    #   `logDestinationType` is `s3table`.
    #   @return [String]
    #
    # @!attribute [rw] identity_configuration
    #   The identity configuration for the namespace.
    #   @return [Types::IdentityConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateNamespaceRequest AWS API Documentation
    #
    class UpdateNamespaceRequest < Struct.new(
      :namespace_name,
      :admin_user_password,
      :admin_username,
      :kms_key_id,
      :default_iam_role_arn,
      :iam_roles,
      :log_exports,
      :manage_admin_password,
      :admin_password_secret_kms_key_id,
      :log_destination_type,
      :s3_table_action,
      :s3_table_names,
      :s3_table_kms_key_id,
      :s3_table_granularity,
      :identity_configuration)
      SENSITIVE = [:admin_user_password, :admin_username]
      include Aws::Structure
    end

    # @!attribute [rw] namespace
    #   A list of tag instances.
    #   @return [Types::Namespace]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateNamespaceResponse AWS API Documentation
    #
    class UpdateNamespaceResponse < Struct.new(
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action_name
    #   The name of the scheduled action to update to.
    #   @return [String]
    #
    # @!attribute [rw] target_action
    #   A JSON format string of the Amazon Redshift Serverless API operation
    #   with input parameters. The following is an example of a target
    #   action.
    #
    #   `"{"CreateSnapshot": {"NamespaceName":
    #   "sampleNamespace","SnapshotName": "sampleSnapshot",
    #   "retentionPeriod": "1"}}"`
    #   @return [Types::TargetAction]
    #
    # @!attribute [rw] schedule
    #   The schedule for a one-time (at timestamp format) or recurring (cron
    #   format) scheduled action. Schedule invocations must be separated by
    #   at least one hour. Times are in UTC.
    #
    #   * Format of at timestamp is `yyyy-mm-ddThh:mm:ss`. For example,
    #     `2016-03-04T17:27:00`.
    #
    #   * Format of cron expression is `(Minutes Hours Day-of-month Month
    #     Day-of-week Year)`. For example, `"(0 10 ? * MON *)"`. For more
    #     information, see [Cron Expressions][1] in the *Amazon CloudWatch
    #     Events User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/events/ScheduledEvents.html#CronExpressions
    #   @return [Types::Schedule]
    #
    # @!attribute [rw] role_arn
    #   The ARN of the IAM role to assume to run the scheduled action. This
    #   IAM role must have permission to run the Amazon Redshift Serverless
    #   API operation in the scheduled action. This IAM role must allow the
    #   Amazon Redshift scheduler to schedule creating snapshots (Principal
    #   scheduler.redshift.amazonaws.com) to assume permissions on your
    #   behalf. For more information about the IAM role to use with the
    #   Amazon Redshift scheduler, see [Using Identity-Based Policies for
    #   Amazon Redshift][1] in the Amazon Redshift Management Guide
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/mgmt/redshift-iam-access-control-identity-based.html
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   Specifies whether to enable the scheduled action.
    #   @return [Boolean]
    #
    # @!attribute [rw] scheduled_action_description
    #   The descripion of the scheduled action to update to.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The start time in UTC of the scheduled action to update to.
    #   @return [Time]
    #
    # @!attribute [rw] end_time
    #   The end time in UTC of the scheduled action to update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateScheduledActionRequest AWS API Documentation
    #
    class UpdateScheduledActionRequest < Struct.new(
      :scheduled_action_name,
      :target_action,
      :schedule,
      :role_arn,
      :enabled,
      :scheduled_action_description,
      :start_time,
      :end_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scheduled_action
    #   The ScheduledAction object that was updated.
    #   @return [Types::ScheduledActionResponse]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateScheduledActionResponse AWS API Documentation
    #
    class UpdateScheduledActionResponse < Struct.new(
      :scheduled_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_copy_configuration_id
    #   The ID of the snapshot copy configuration to update.
    #   @return [String]
    #
    # @!attribute [rw] snapshot_retention_period
    #   The new retention period of how long to keep a snapshot in the
    #   destination Amazon Web Services Region.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateSnapshotCopyConfigurationRequest AWS API Documentation
    #
    class UpdateSnapshotCopyConfigurationRequest < Struct.new(
      :snapshot_copy_configuration_id,
      :snapshot_retention_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_copy_configuration
    #   The updated snapshot copy configuration object.
    #   @return [Types::SnapshotCopyConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateSnapshotCopyConfigurationResponse AWS API Documentation
    #
    class UpdateSnapshotCopyConfigurationResponse < Struct.new(
      :snapshot_copy_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot_name
    #   The name of the snapshot.
    #   @return [String]
    #
    # @!attribute [rw] retention_period
    #   The new retention period of the snapshot.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateSnapshotRequest AWS API Documentation
    #
    class UpdateSnapshotRequest < Struct.new(
      :snapshot_name,
      :retention_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] snapshot
    #   The updated snapshot object.
    #   @return [Types::Snapshot]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateSnapshotResponse AWS API Documentation
    #
    class UpdateSnapshotResponse < Struct.new(
      :snapshot)
      SENSITIVE = []
      include Aws::Structure
    end

    # A track that you can switch the current track to.
    #
    # @!attribute [rw] track_name
    #   The name of the new track.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_version
    #   The workgroup version for the new track.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateTarget AWS API Documentation
    #
    class UpdateTarget < Struct.new(
      :track_name,
      :workgroup_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit_id
    #   The identifier of the usage limit to update.
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The new limit amount. If time-based, this amount is in Redshift
    #   Processing Units (RPU) consumed per hour. If data-based, this amount
    #   is in terabytes (TB) of data transferred between Regions in
    #   cross-account sharing. The value must be a positive number.
    #   @return [Integer]
    #
    # @!attribute [rw] breach_action
    #   The new action that Amazon Redshift Serverless takes when the limit
    #   is reached.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateUsageLimitRequest AWS API Documentation
    #
    class UpdateUsageLimitRequest < Struct.new(
      :usage_limit_id,
      :amount,
      :breach_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_limit
    #   The updated usage limit object.
    #   @return [Types::UsageLimit]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateUsageLimitResponse AWS API Documentation
    #
    class UpdateUsageLimitResponse < Struct.new(
      :usage_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup_name
    #   The name of the workgroup to update. You can't update the name of a
    #   workgroup once it is created.
    #   @return [String]
    #
    # @!attribute [rw] base_capacity
    #   The new base data warehouse capacity in Redshift Processing Units
    #   (RPUs).
    #   @return [Integer]
    #
    # @!attribute [rw] enhanced_vpc_routing
    #   The value that specifies whether to turn on enhanced virtual private
    #   cloud (VPC) routing, which forces Amazon Redshift Serverless to
    #   route traffic through your VPC.
    #   @return [Boolean]
    #
    # @!attribute [rw] config_parameters
    #   An array of parameters to set for advanced control over a database.
    #   The options are `auto_mv`, `datestyle`,
    #   `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    #   `enable_user_activity_logging`, `query_group`, `search_path`,
    #   `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration`
    #   or query monitoring metrics that let you define performance
    #   boundaries. You can either specify individual query monitoring
    #   metrics (such as `max_scan_row_count`, `max_query_execution_time`)
    #   or use `wlm_json_configuration` to define query queues with rules,
    #   but not both. If you're using `wlm_json_configuration`, the maximum
    #   size of `parameterValue` is 8000 characters. For more information
    #   about query monitoring rules and available metrics, see [ Query
    #   monitoring metrics for Amazon Redshift Serverless][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless
    #   @return [Array<Types::ConfigParameter>]
    #
    # @!attribute [rw] publicly_accessible
    #   A value that specifies whether the workgroup can be accessible from
    #   a public network.
    #   @return [Boolean]
    #
    # @!attribute [rw] subnet_ids
    #   An array of VPC subnet IDs to associate with the workgroup.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   An array of security group IDs to associate with the workgroup.
    #   @return [Array<String>]
    #
    # @!attribute [rw] port
    #   The custom port to use when connecting to a workgroup. Valid port
    #   ranges are 5431-5455 and 8191-8215. The default is 5439.
    #   @return [Integer]
    #
    # @!attribute [rw] max_capacity
    #   The maximum data-warehouse capacity Amazon Redshift Serverless uses
    #   to serve queries. The max capacity is specified in RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] ip_address_type
    #   The IP address type that the workgroup supports. Possible values are
    #   `ipv4` and `dualstack`.
    #   @return [String]
    #
    # @!attribute [rw] price_performance_target
    #   An object that represents the price performance target settings for
    #   the workgroup.
    #   @return [Types::PerformanceTarget]
    #
    # @!attribute [rw] track_name
    #   An optional parameter for the name of the track for the workgroup.
    #   If you don't provide a track name, the workgroup is assigned to the
    #   `current` track.
    #   @return [String]
    #
    # @!attribute [rw] extra_compute_for_automatic_optimization
    #   If `true`, allocates additional compute resources for running
    #   automatic optimization operations.
    #
    #   Default: false
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateWorkgroupRequest AWS API Documentation
    #
    class UpdateWorkgroupRequest < Struct.new(
      :workgroup_name,
      :base_capacity,
      :enhanced_vpc_routing,
      :config_parameters,
      :publicly_accessible,
      :subnet_ids,
      :security_group_ids,
      :port,
      :max_capacity,
      :ip_address_type,
      :price_performance_target,
      :track_name,
      :extra_compute_for_automatic_optimization)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] workgroup
    #   The updated workgroup object.
    #   @return [Types::Workgroup]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UpdateWorkgroupResponse AWS API Documentation
    #
    class UpdateWorkgroupResponse < Struct.new(
      :workgroup)
      SENSITIVE = []
      include Aws::Structure
    end

    # The usage limit object.
    #
    # @!attribute [rw] usage_limit_id
    #   The identifier of the usage limit.
    #   @return [String]
    #
    # @!attribute [rw] usage_limit_arn
    #   The Amazon Resource Name (ARN) of the resource associated with the
    #   usage limit.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) that identifies the Amazon Redshift
    #   Serverless resource.
    #   @return [String]
    #
    # @!attribute [rw] usage_type
    #   The Amazon Redshift Serverless feature to limit.
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The limit amount. If time-based, this amount is in RPUs consumed per
    #   hour. If data-based, this amount is in terabytes (TB). The value
    #   must be a positive number.
    #   @return [Integer]
    #
    # @!attribute [rw] period
    #   The time period that the amount applies to. A weekly period begins
    #   on Sunday. The default is monthly.
    #   @return [String]
    #
    # @!attribute [rw] breach_action
    #   The action that Amazon Redshift Serverless takes when the limit is
    #   reached.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/UsageLimit AWS API Documentation
    #
    class UsageLimit < Struct.new(
      :usage_limit_id,
      :usage_limit_arn,
      :resource_arn,
      :usage_type,
      :amount,
      :period,
      :breach_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input failed to satisfy the constraints specified by an Amazon Web
    # Services service.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The connection endpoint for connecting to Amazon Redshift Serverless
    # through the proxy.
    #
    # @!attribute [rw] vpc_endpoint_id
    #   The connection endpoint ID for connecting to Amazon Redshift
    #   Serverless.
    #   @return [String]
    #
    # @!attribute [rw] vpc_id
    #   The VPC identifier that the endpoint is associated with.
    #   @return [String]
    #
    # @!attribute [rw] network_interfaces
    #   One or more network interfaces of the endpoint. Also known as an
    #   interface endpoint.
    #   @return [Array<Types::NetworkInterface>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/VpcEndpoint AWS API Documentation
    #
    class VpcEndpoint < Struct.new(
      :vpc_endpoint_id,
      :vpc_id,
      :network_interfaces)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the members of a VPC security group.
    #
    # @!attribute [rw] vpc_security_group_id
    #   The unique identifier of the VPC security group.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the VPC security group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/VpcSecurityGroupMembership AWS API Documentation
    #
    class VpcSecurityGroupMembership < Struct.new(
      :vpc_security_group_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The collection of computing resources from which an endpoint is
    # created.
    #
    # @!attribute [rw] workgroup_id
    #   The unique identifier of the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_arn
    #   The Amazon Resource Name (ARN) that links to the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] workgroup_name
    #   The name of the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The namespace the workgroup is associated with.
    #   @return [String]
    #
    # @!attribute [rw] base_capacity
    #   The base data warehouse capacity of the workgroup in Redshift
    #   Processing Units (RPUs).
    #   @return [Integer]
    #
    # @!attribute [rw] enhanced_vpc_routing
    #   The value that specifies whether to enable enhanced virtual private
    #   cloud (VPC) routing, which forces Amazon Redshift Serverless to
    #   route traffic through your VPC.
    #   @return [Boolean]
    #
    # @!attribute [rw] config_parameters
    #   An array of parameters to set for advanced control over a database.
    #   The options are `auto_mv`, `datestyle`,
    #   `enable_case_sensitive_identifier`, `enable_large_strings_opt_in`,
    #   `enable_user_activity_logging`, `query_group`, `search_path`,
    #   `require_ssl`, `use_fips_ssl`, and either `wlm_json_configuration`
    #   or query monitoring metrics that let you define performance
    #   boundaries. You can either specify individual query monitoring
    #   metrics (such as `max_scan_row_count`, `max_query_execution_time`)
    #   or use `wlm_json_configuration` to define query queues with rules,
    #   but not both. If you're using `wlm_json_configuration`, the maximum
    #   size of `parameterValue` is 8000 characters. For more information
    #   about query monitoring rules and available metrics, see [ Query
    #   monitoring metrics for Amazon Redshift Serverless][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless
    #   @return [Array<Types::ConfigParameter>]
    #
    # @!attribute [rw] security_group_ids
    #   An array of security group IDs to associate with the workgroup.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_ids
    #   An array of subnet IDs the workgroup is associated with.
    #   @return [Array<String>]
    #
    # @!attribute [rw] status
    #   The status of the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] endpoint
    #   The endpoint that is created from the workgroup.
    #   @return [Types::Endpoint]
    #
    # @!attribute [rw] publicly_accessible
    #   A value that specifies whether the workgroup can be accessible from
    #   a public network.
    #   @return [Boolean]
    #
    # @!attribute [rw] creation_date
    #   The creation date of the workgroup.
    #   @return [Time]
    #
    # @!attribute [rw] port
    #   The custom port to use when connecting to a workgroup. Valid port
    #   ranges are 5431-5455 and 8191-8215. The default is 5439.
    #   @return [Integer]
    #
    # @!attribute [rw] custom_domain_name
    #   The custom domain name associated with the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_arn
    #   The custom domain name’s certificate Amazon resource name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] custom_domain_certificate_expiry_time
    #   The expiration time for the certificate.
    #   @return [Time]
    #
    # @!attribute [rw] workgroup_version
    #   The Amazon Redshift Serverless version of your workgroup. For more
    #   information about Amazon Redshift Serverless versions, see[Cluster
    #   versions for Amazon Redshift][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/mgmt/cluster-versions.html
    #   @return [String]
    #
    # @!attribute [rw] patch_version
    #   The patch version of your Amazon Redshift Serverless workgroup. For
    #   more information about patch versions, see [Cluster versions for
    #   Amazon Redshift][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/redshift/latest/mgmt/cluster-versions.html
    #   @return [String]
    #
    # @!attribute [rw] max_capacity
    #   The maximum data-warehouse capacity Amazon Redshift Serverless uses
    #   to serve queries. The max capacity is specified in RPUs.
    #   @return [Integer]
    #
    # @!attribute [rw] cross_account_vpcs
    #   A list of VPCs. Each entry is the unique identifier of a virtual
    #   private cloud with access to Amazon Redshift Serverless. If all of
    #   the VPCs for the grantee are allowed, it shows an asterisk.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ip_address_type
    #   The IP address type that the workgroup supports. Possible values are
    #   `ipv4` and `dualstack`.
    #   @return [String]
    #
    # @!attribute [rw] price_performance_target
    #   An object that represents the price performance target settings for
    #   the workgroup.
    #   @return [Types::PerformanceTarget]
    #
    # @!attribute [rw] track_name
    #   The name of the track for the workgroup.
    #   @return [String]
    #
    # @!attribute [rw] pending_track_name
    #   The name for the track that you want to assign to the workgroup.
    #   When the track changes, the workgroup is switched to the latest
    #   workgroup release available for the track. At this point, the track
    #   name is applied.
    #   @return [String]
    #
    # @!attribute [rw] extra_compute_for_automatic_optimization
    #   A boolean value that, if `true`, indicates that the workgroup
    #   allocates additional compute resources to run automatic optimization
    #   operations.
    #
    #   Default: false
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/redshift-serverless-2021-04-21/Workgroup AWS API Documentation
    #
    class Workgroup < Struct.new(
      :workgroup_id,
      :workgroup_arn,
      :workgroup_name,
      :namespace_name,
      :base_capacity,
      :enhanced_vpc_routing,
      :config_parameters,
      :security_group_ids,
      :subnet_ids,
      :status,
      :endpoint,
      :publicly_accessible,
      :creation_date,
      :port,
      :custom_domain_name,
      :custom_domain_certificate_arn,
      :custom_domain_certificate_expiry_time,
      :workgroup_version,
      :patch_version,
      :max_capacity,
      :cross_account_vpcs,
      :ip_address_type,
      :price_performance_target,
      :track_name,
      :pending_track_name,
      :extra_compute_for_automatic_optimization)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

