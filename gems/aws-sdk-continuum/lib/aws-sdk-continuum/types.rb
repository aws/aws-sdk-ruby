# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Continuum
  module Types

    # You don't have permission to perform this action. Verify that your
    # IAM policy includes the required permissions.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A software package implicated by a finding.
    #
    # @!attribute [rw] name
    #   The package name.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The affected version.
    #   @return [String]
    #
    # @!attribute [rw] fixed_in_version
    #   The earliest version that resolves the issue, when one is known.
    #   @return [String]
    #
    # @!attribute [rw] package_manager
    #   The package Manager.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AffectedPackage AWS API Documentation
    #
    class AffectedPackage < Struct.new(
      :name,
      :version,
      :fixed_in_version,
      :package_manager)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the Collector ARN and data-access role to associate with
    # this Environment.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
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
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_data_access_role_arn
    #   The Amazon Resource Name (ARN) of the collector Data Access Role.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AssociateCollectorInput AWS API Documentation
    #
    class AssociateCollectorInput < Struct.new(
      :environment_id,
      :client_token,
      :collector_arn,
      :collector_data_access_role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the Environment and the Collector associated by this request.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] associated_collector
    #   The associated Collector.
    #   @return [Types::AssociatedCollector]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AssociateCollectorOutput AWS API Documentation
    #
    class AssociateCollectorOutput < Struct.new(
      :environment_id,
      :environment_arn,
      :associated_collector)
      SENSITIVE = []
      include Aws::Structure
    end

    # The associated Collector.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AssociatedCollector AWS API Documentation
    #
    class AssociatedCollector < Struct.new(
      :collector_id,
      :collector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The associated Environment.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/AssociatedEnvironment AWS API Documentation
    #
    class AssociatedEnvironment < Struct.new(
      :environment_id,
      :environment_arn,
      :name,
      :status,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for deleting multiple pentests.
    #
    # @!attribute [rw] pentest_ids
    #   List of pentest IDs to delete.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchDeletePentestsInput AWS API Documentation
    #
    class BatchDeletePentestsInput < Struct.new(
      :pentest_ids,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchDeletePentests operation.
    #
    # @!attribute [rw] deleted
    #   List of successfully deleted pentests.
    #   @return [Array<Types::Pentest>]
    #
    # @!attribute [rw] failed
    #   List of pentests that could not be deleted and the reasons for
    #   failure.
    #   @return [Array<Types::DeletePentestFailure>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchDeletePentestsOutput AWS API Documentation
    #
    class BatchDeletePentestsOutput < Struct.new(
      :deleted,
      :failed)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for BatchGetPentestFindings operation.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] finding_ids
    #   List of finding IDs to retrieve.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestFindingsInput AWS API Documentation
    #
    class BatchGetPentestFindingsInput < Struct.new(
      :environment_id,
      :finding_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchGetPentestFindings operation.
    #
    # @!attribute [rw] findings
    #   List of successfully retrieved findings.
    #   @return [Array<Types::PentestFinding>]
    #
    # @!attribute [rw] not_found
    #   List of finding IDs that could not be found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestFindingsOutput AWS API Documentation
    #
    class BatchGetPentestFindingsOutput < Struct.new(
      :findings,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for retrieving multiple tasks by their IDs for a pentest job.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] task_ids
    #   List of task IDs to retrieve.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobTasksInput AWS API Documentation
    #
    class BatchGetPentestJobTasksInput < Struct.new(
      :environment_id,
      :task_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchGetPentestJobTasks operation.
    #
    # @!attribute [rw] tasks
    #   List of successfully retrieved tasks.
    #   @return [Array<Types::PentestTask>]
    #
    # @!attribute [rw] not_found
    #   List of task IDs that could not be found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobTasksOutput AWS API Documentation
    #
    class BatchGetPentestJobTasksOutput < Struct.new(
      :tasks,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for BatchGetPentestJobs operation.
    #
    # @!attribute [rw] pentest_job_ids
    #   List of pentest job IDs to retrieve.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobsInput AWS API Documentation
    #
    class BatchGetPentestJobsInput < Struct.new(
      :pentest_job_ids,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchGetPentestJobs operation.
    #
    # @!attribute [rw] pentest_jobs
    #   List of successfully retrieved pentests jobs.
    #   @return [Array<Types::PentestJob>]
    #
    # @!attribute [rw] not_found
    #   List of pentest job IDs that could not be found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestJobsOutput AWS API Documentation
    #
    class BatchGetPentestJobsOutput < Struct.new(
      :pentest_jobs,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for batch getting pentest threat model runs.
    #
    # @!attribute [rw] pentest_threat_model_run_ids
    #   The list of pentest threat model run identifiers to retrieve.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreatModelRunsInput AWS API Documentation
    #
    class BatchGetPentestThreatModelRunsInput < Struct.new(
      :pentest_threat_model_run_ids,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for batch getting pentest threat model runs.
    #
    # @!attribute [rw] pentest_threat_model_runs
    #   The list of pentest threat model runs that were found.
    #   @return [Array<Types::PentestThreatModelRun>]
    #
    # @!attribute [rw] not_found
    #   The list of pentest threat model run identifiers that were not
    #   found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreatModelRunsOutput AWS API Documentation
    #
    class BatchGetPentestThreatModelRunsOutput < Struct.new(
      :pentest_threat_model_runs,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for batch getting threats.
    #
    # @!attribute [rw] threat_ids
    #   List of threat IDs to retrieve.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreatsInput AWS API Documentation
    #
    class BatchGetPentestThreatsInput < Struct.new(
      :threat_ids,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for batch getting threats.
    #
    # @!attribute [rw] threats
    #   The list of threats that were found.
    #   @return [Array<Types::PentestThreat>]
    #
    # @!attribute [rw] not_found
    #   The list of threat identifiers that were not found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestThreatsOutput AWS API Documentation
    #
    class BatchGetPentestThreatsOutput < Struct.new(
      :threats,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for retrieving multiple pentests by their IDs.
    #
    # @!attribute [rw] pentest_ids
    #   List of pentest IDs to retrieve.
    #   @return [Array<String>]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestsInput AWS API Documentation
    #
    class BatchGetPentestsInput < Struct.new(
      :pentest_ids,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchGetPentests operation.
    #
    # @!attribute [rw] pentests
    #   List of successfully retrieved pentests.
    #   @return [Array<Types::Pentest>]
    #
    # @!attribute [rw] not_found
    #   List of pentest IDs that could not be found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetPentestsOutput AWS API Documentation
    #
    class BatchGetPentestsOutput < Struct.new(
      :pentests,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for batch retrieving target domains.
    #
    # @!attribute [rw] target_domain_ids
    #   List of target domain IDs to retrieve.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetTargetDomainsInput AWS API Documentation
    #
    class BatchGetTargetDomainsInput < Struct.new(
      :target_domain_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the BatchGetTargetDomains operation.
    #
    # @!attribute [rw] target_domains
    #   List of retrieved target domains.
    #   @return [Array<Types::TargetDomain>]
    #
    # @!attribute [rw] not_found
    #   List of target domain IDs that could not be found.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/BatchGetTargetDomainsOutput AWS API Documentation
    #
    class BatchGetTargetDomainsOutput < Struct.new(
      :target_domains,
      :not_found)
      SENSITIVE = []
      include Aws::Structure
    end

    # The code Configuration Details.
    #
    # @!attribute [rw] collector_details
    #   Collector data access configuration returned for an environment.
    #   @return [Types::CollectorDetails]
    #
    # @!attribute [rw] source_configuration
    #   GA source configuration for code and customer-authored context.
    #   @return [Types::EnvironmentSourceConfiguration]
    #
    # @!attribute [rw] environment_configuration
    #   Environment-level operating policy.
    #   @return [Types::EnvironmentConfiguration]
    #
    # @!attribute [rw] latest_scan
    #   The latest Scan.
    #   @return [Types::CodeScanSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CodeConfigurationDetails AWS API Documentation
    #
    class CodeConfigurationDetails < Struct.new(
      :collector_details,
      :source_configuration,
      :environment_configuration,
      :latest_scan)
      SENSITIVE = []
      include Aws::Structure
    end

    # The code Scan Data.
    #
    # @!attribute [rw] scan_run_id
    #   The identifier of the scan Run.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] origin
    #   The origin.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The completed At.
    #   @return [Time]
    #
    # @!attribute [rw] failure_message
    #   The failure Message.
    #   @return [String]
    #
    # @!attribute [rw] failure_stage
    #   The failure Stage.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CodeScanData AWS API Documentation
    #
    class CodeScanData < Struct.new(
      :scan_run_id,
      :status,
      :origin,
      :created_at,
      :completed_at,
      :failure_message,
      :failure_stage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The code Scan Summary.
    #
    # @!attribute [rw] scan_run_id
    #   The identifier of the scan Run.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] origin
    #   The origin.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The completed At.
    #   @return [Time]
    #
    # @!attribute [rw] failure_message
    #   The failure Message.
    #   @return [String]
    #
    # @!attribute [rw] failure_stage
    #   The failure Stage.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CodeScanSummary AWS API Documentation
    #
    class CodeScanSummary < Struct.new(
      :scan_run_id,
      :status,
      :origin,
      :created_at,
      :completed_at,
      :failure_message,
      :failure_stage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The historical code source selected for a finding or issue. This is
    # provenance, not the environment's current configuration. The
    # referenced integration may have been removed.
    #
    # @!attribute [rw] integration_id
    #   The integration that supplied this repository when its source was
    #   pinned.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The provider that supplied this repository.
    #   @return [String]
    #
    # @!attribute [rw] repository
    #   GitHub owner/repo, GitLab full project path, or S3 logical archive
    #   name.
    #   @return [String]
    #
    # @!attribute [rw] workspace_name
    #   The Build workspace directory used in workspace-qualified code
    #   paths.
    #   @return [String]
    #
    # @!attribute [rw] commit_sha
    #   Optional pinned GitHub or GitLab commit captured from the verified
    #   manifest when the finding is pinned or released, then inherited by
    #   its issue. Absent for S3 and for older or backfilled records whose
    #   manifest has expired or did not record a commit. Read operations
    #   never fetch the manifest. The repository can be known even when this
    #   member is absent.
    #   @return [String]
    #
    # @!attribute [rw] branch
    #   Optional pinned GitHub or GitLab branch captured with the finding's
    #   source. Absent for S3 and for older or backfilled records whose
    #   manifest has expired or did not record a branch. Read operations
    #   never fetch the manifest.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CodeSourceRepository AWS API Documentation
    #
    class CodeSourceRepository < Struct.new(
      :integration_id,
      :provider,
      :repository,
      :workspace_name,
      :commit_sha,
      :branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # Collector data access configuration returned for an environment.
    #
    # @!attribute [rw] collector_data_access_role_arn
    #   The Amazon Resource Name (ARN) of the collector Data Access Role.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CollectorDetails AWS API Documentation
    #
    class CollectorDetails < Struct.new(
      :collector_data_access_role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The collector Summary.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CollectorSummary AWS API Documentation
    #
    class CollectorSummary < Struct.new(
      :collector_id,
      :collector_arn,
      :type,
      :status,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single condition: a signal, an operator, and a value. The service
    # checks that the operator and value are valid for the signal when the
    # policy is created or updated.
    #
    # @!attribute [rw] signal
    #   The package attribute that the condition tests.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   How the signal is compared with the value.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value to compare the signal with. Omit it for the PRESENT
    #   operator, which takes no value.
    #   @return [Types::ConditionValue]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/Condition AWS API Documentation
    #
    class Condition < Struct.new(
      :signal,
      :operator,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value of a condition. Specify exactly one member, matching the
    # signal and operator: `packageIdentity` for PACKAGE\_IDENTITY with
    # MATCHES, `severity` for INSPECTOR\_SEVERITY with AT\_LEAST, EQUALS, or
    # NOT\_EQUALS, and `stringSet` for INSPECTOR\_SEVERITY with IN. No
    # signal takes `stringValue`.
    #
    # @note ConditionValue is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ConditionValue is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ConditionValue corresponding to the set member.
    #
    # @!attribute [rw] package_identity
    #   The package to match, for the PACKAGE\_IDENTITY signal.
    #   @return [Types::PackageIdentity]
    #
    # @!attribute [rw] severity
    #   An Amazon Inspector severity, for the INSPECTOR\_SEVERITY signal.
    #   @return [String]
    #
    # @!attribute [rw] string_value
    #   A single string value. No signal accepts it, so a condition that
    #   sets `stringValue` returns `ValidationException`. For one severity,
    #   use `severity`.
    #   @return [String]
    #
    # @!attribute [rw] string_set
    #   A set of up to 20 values, for the IN operator.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ConditionValue AWS API Documentation
    #
    class ConditionValue < Struct.new(
      :package_identity,
      :severity,
      :string_value,
      :string_set,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PackageIdentity < ConditionValue; end
      class Severity < ConditionValue; end
      class StringValue < ConditionValue; end
      class StringSet < ConditionValue; end
      class Unknown < ConditionValue; end
    end

    # The request conflicts with the current state of the resource. Check
    # the state of the resource and try again.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The create Code Configuration.
    #
    # @!attribute [rw] source_configuration
    #   GA source configuration for code and customer-authored context.
    #   @return [Types::EnvironmentSourceConfiguration]
    #
    # @!attribute [rw] environment_configuration
    #   Environment-level operating policy.
    #   @return [Types::EnvironmentConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeConfiguration AWS API Documentation
    #
    class CreateCodeConfiguration < Struct.new(
      :source_configuration,
      :environment_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the environment and the finding document to ingest.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] ocsf_document
    #   The ocsf Document.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeFindingInput AWS API Documentation
    #
    class CreateCodeFindingInput < Struct.new(
      :environment_id,
      :ocsf_document,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the identifier, ARN, title, and initial status of the newly
    # ingested finding.
    #
    # @!attribute [rw] finding_id
    #   The identifier of the finding.
    #   @return [String]
    #
    # @!attribute [rw] finding_arn
    #   The Amazon Resource Name (ARN) of the finding.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of a finding as it moves through Continuum's
    #   processing pipeline. CONFIRMED, DISCARDED, and NOT\_PURSUED are
    #   terminal states. A CONFIRMED finding is associated with an issue,
    #   which owns the subsequent remediation lifecycle. The finding's own
    #   status doesn't change after that.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeFindingOutput AWS API Documentation
    #
    class CreateCodeFindingOutput < Struct.new(
      :finding_id,
      :finding_arn,
      :title,
      :status,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_id
    #   The identifier of the environment.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeScanInput AWS API Documentation
    #
    class CreateCodeScanInput < Struct.new(
      :environment_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scan
    #   The scan.
    #   @return [Types::CodeScanSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCodeScanOutput AWS API Documentation
    #
    class CreateCodeScanOutput < Struct.new(
      :scan)
      SENSITIVE = []
      include Aws::Structure
    end

    # Creates a Collector for the authenticated caller.
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] kubernetes_cluster_role
    #   The kubernetes Cluster Role.
    #   @return [Types::KubernetesClusterRoleConfiguration]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to add to the Collector when it is created.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCollectorInput AWS API Documentation
    #
    class CreateCollectorInput < Struct.new(
      :type,
      :kubernetes_cluster_role,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the identifier and ARN of the newly created Collector.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the Collector.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateCollectorOutput AWS API Documentation
    #
    class CreateCollectorOutput < Struct.new(
      :collector_id,
      :collector_arn,
      :type,
      :status,
      :created_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The create Environment Configuration.
    #
    # @!attribute [rw] code_configuration
    #   The code Configuration.
    #   @return [Types::CreateCodeConfiguration]
    #
    # @!attribute [rw] pentest_configuration
    #   Configuration for pentesting. An empty object is rejected.
    #   @return [Types::PentestConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateEnvironmentConfiguration AWS API Documentation
    #
    class CreateEnvironmentConfiguration < Struct.new(
      :code_configuration,
      :pentest_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the name and type-specific configuration of the new
    # environment. Source and operating-policy settings belong to
    # configuration.codeConfiguration. Pentest settings belong to
    # configuration.pentestConfiguration.
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The configuration.
    #   @return [Types::CreateEnvironmentConfiguration]
    #
    # @!attribute [rw] tags
    #   Tags to add to the environment when it is created.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateEnvironmentInput AWS API Documentation
    #
    class CreateEnvironmentInput < Struct.new(
      :name,
      :configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the identifier and ARN of the newly created environment.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the environment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateEnvironmentOutput AWS API Documentation
    #
    class CreateEnvironmentOutput < Struct.new(
      :environment_id,
      :environment_arn,
      :status,
      :created_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the provider configuration and name for the new integration.
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   Provider-specific configuration. Exactly one union member is set.
    #   @return [Types::ProviderConfiguration]
    #
    # @!attribute [rw] kms_key_id
    #   Identifies a customer managed KMS key. On create, accepts a key ID,
    #   key ARN, alias name, or alias ARN. On read, the service returns the
    #   resolved key ARN.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags on a resource, as a map of tag keys to tag values. A
    #   resource carries at most 50 tags of your own, plus up to 3
    #   `aws:cloudformation:` tags when a CloudFormation stack creates it.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateIntegrationInput AWS API Documentation
    #
    class CreateIntegrationInput < Struct.new(
      :client_token,
      :name,
      :provider_configuration,
      :kms_key_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the original identifier, ARN, and creation time of the new or
    # replayed integration. A replay can refer to an integration that has
    # since been deleted.
    #
    # @!attribute [rw] integration_id
    #   Unique identifier of a Continuum integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   ARN of a Continuum integration, of the form
    #   `arn:{partition}:continuum:{region}:{account}:integrations/{integrationId}`.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_id
    #   Identifies a customer managed KMS key. On create, accepts a key ID,
    #   key ARN, alias name, or alias ARN. On read, the service returns the
    #   resolved key ARN.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags on a resource, as a map of tag keys to tag values. A
    #   resource carries at most 50 tags of your own, plus up to 3
    #   `aws:cloudformation:` tags when a CloudFormation stack creates it.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateIntegrationOutput AWS API Documentation
    #
    class CreateIntegrationOutput < Struct.new(
      :integration_id,
      :integration_arn,
      :created_at,
      :kms_key_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `CreatePackageDecision`.
    #
    # @!attribute [rw] purl
    #   The package URL (purl) of the package version to evaluate, such as
    #   `pkg:npm/lodash@4.17.21`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same parameters returns the original
    #   decision, and the same token with different parameters returns
    #   ValidationException. Requests without a token are rejected with
    #   ValidationException.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePackageDecisionRequest AWS API Documentation
    #
    class CreatePackageDecisionRequest < Struct.new(
      :purl,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `CreatePackageDecision`.
    #
    # @!attribute [rw] decision_id
    #   The ID of the decision. Use it with GetPackageDecision and
    #   ListDecisionEvidence.
    #   @return [String]
    #
    # @!attribute [rw] canonical_purl
    #   The package URL (purl) that was evaluated, as accepted by the
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_action
    #   The result of policy evaluation: DENY when the malicious-package
    #   baseline or a deny rule matched and no policy exception suppressed
    #   it, otherwise ALLOW.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_action
    #   The action to take. It differs from evaluatedAction only when
    #   enforcementMode is AUDIT: evaluatedAction is then DENY and
    #   enforcementAction is ALLOW.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_mode
    #   The strongest enforcement mode among matches that a policy exception
    #   didn't suppress: ENFORCE for the malicious-package baseline or an
    #   enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    #   such match, including when policy exceptions suppressed every match.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the decision was made.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePackageDecisionResponse AWS API Documentation
    #
    class CreatePackageDecisionResponse < Struct.new(
      :decision_id,
      :canonical_purl,
      :evaluated_action,
      :enforcement_action,
      :enforcement_mode,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for creating a new penetration test.
    #
    # @!attribute [rw] title
    #   Title of the penetration test.
    #   @return [String]
    #
    # @!attribute [rw] assets
    #   Assets to be tested during the penetration test.
    #   @return [Types::PentestAssets]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_role
    #   Service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] network_traffic_config
    #   Configuration for network traffic filtering.
    #   @return [Types::PentestNetworkTrafficConfig]
    #
    # @!attribute [rw] code_remediation_strategy
    #   Strategy for code remediation on findings.
    #   @return [String]
    #
    # @!attribute [rw] threat_modeling_strategy
    #   Strategy for threat modeling when the pentest runs.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] disable_managed_skills
    #   List of managed skills to disable for this pentest.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vpc_config
    #   VPC configuration that the security testing environment accesses.
    #   @return [Types::PentestVpcConfig]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePentestInput AWS API Documentation
    #
    class CreatePentestInput < Struct.new(
      :title,
      :assets,
      :exclude_risk_types,
      :service_role,
      :log_config,
      :environment_id,
      :network_traffic_config,
      :code_remediation_strategy,
      :threat_modeling_strategy,
      :clean_up_strategy,
      :disable_managed_skills,
      :vpc_config,
      :max_task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the CreatePentest operation.
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the created pentest.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title of the created pentest.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] assets
    #   Assets to be tested in the created pentest.
    #   @return [Types::PentestAssets]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] service_role
    #   Service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreatePentestOutput AWS API Documentation
    #
    class CreatePentestOutput < Struct.new(
      :pentest_id,
      :title,
      :created_at,
      :updated_at,
      :assets,
      :exclude_risk_types,
      :log_config,
      :service_role,
      :environment_id,
      :clean_up_strategy,
      :max_task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `CreateSupplyChainPolicyException`.
    #
    # @!attribute [rw] exception
    #   The exception to create: the policy and rules it suppresses, the
    #   package it applies to, a justification, and an expiry time.
    #   @return [Types::SupplyChainPolicyException]
    #
    # @!attribute [rw] tags
    #   Tags to add to the policy exception when it's created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same exception returns the exception
    #   it created. The same token with a different exception, or after that
    #   exception was deleted, returns ConflictException. Tags are not
    #   compared, and a repeated create leaves the exception's tags
    #   unchanged.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicyExceptionRequest AWS API Documentation
    #
    class CreateSupplyChainPolicyExceptionRequest < Struct.new(
      :exception,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `CreateSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   Opaque identifier generated by the service.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] exception
    #   The policy exception as stored.
    #   @return [Types::SupplyChainPolicyException]
    #
    # @!attribute [rw] status
    #   Computed from expiresAt at read time.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the policy exception was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy exception was last updated. Equal to createdAt
    #   for a new exception.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the policy exception.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicyExceptionResponse AWS API Documentation
    #
    class CreateSupplyChainPolicyExceptionResponse < Struct.new(
      :id,
      :arn,
      :exception,
      :status,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `CreateSupplyChainPolicy`.
    #
    # @!attribute [rw] policy
    #   The policy to create: its name, description, and rules.
    #   @return [Types::SupplyChainPolicy]
    #
    # @!attribute [rw] tags
    #   Tags to add to the policy when it's created.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token. Generated SDKs fill it automatically. Within one
    #   hour, the same token with the same policy returns the policy it
    #   created. The same token with a different policy, or after that
    #   policy was deleted, returns ConflictException. Tags are not
    #   compared, and a repeated create leaves the policy's tags unchanged.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicyRequest AWS API Documentation
    #
    class CreateSupplyChainPolicyRequest < Struct.new(
      :policy,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `CreateSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   Opaque identifier generated by the service.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The policy as stored.
    #   @return [Types::SupplyChainPolicy]
    #
    # @!attribute [rw] created_at
    #   The time the policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy was last updated. Equal to createdAt for a new
    #   policy.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the policy.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateSupplyChainPolicyResponse AWS API Documentation
    #
    class CreateSupplyChainPolicyResponse < Struct.new(
      :id,
      :arn,
      :policy,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for creating a new target domain.
    #
    # @!attribute [rw] target_domain_name
    #   Domain name of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_method
    #   Verification method for the target domain.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to add to the target domain when it's created.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateTargetDomainInput AWS API Documentation
    #
    class CreateTargetDomainInput < Struct.new(
      :target_domain_name,
      :verification_method,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the CreateTargetDomain operation.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the created target domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the created target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   Current verification status of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Reason for the current target domain verification status.
    #   @return [String]
    #
    # @!attribute [rw] verification_details
    #   Verification details to verify registered target domain.
    #   @return [Types::TargetDomainVerificationDetails]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the target domain was registered.
    #   @return [Time]
    #
    # @!attribute [rw] verified_at
    #   Timestamp when the target domain was last successfully verified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/CreateTargetDomainOutput AWS API Documentation
    #
    class CreateTargetDomainOutput < Struct.new(
      :target_domain_id,
      :domain_name,
      :verification_status,
      :verification_status_reason,
      :verification_details,
      :created_at,
      :verified_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # One item of evidence recorded for a decision. Exactly one member is
    # set.
    #
    # @note DecisionEvidence is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DecisionEvidence corresponding to the set member.
    #
    # @!attribute [rw] mandatory_baseline
    #   The service-managed malicious-package baseline matched the package.
    #   @return [Types::MandatoryBaselineEvidence]
    #
    # @!attribute [rw] policy_rule_match
    #   A rule in one of your policies matched the package.
    #   @return [Types::PolicyRuleMatchEvidence]
    #
    # @!attribute [rw] policy_exception
    #   A policy exception suppressed one or more matching rules.
    #   @return [Types::PolicyExceptionEvidence]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DecisionEvidence AWS API Documentation
    #
    class DecisionEvidence < Struct.new(
      :mandatory_baseline,
      :policy_rule_match,
      :policy_exception,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class MandatoryBaseline < DecisionEvidence; end
      class PolicyRuleMatch < DecisionEvidence; end
      class PolicyException < DecisionEvidence; end
      class Unknown < DecisionEvidence; end
    end

    # Specifies the Collector to delete.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteCollectorInput AWS API Documentation
    #
    class DeleteCollectorInput < Struct.new(
      :collector_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the environment to delete.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteEnvironmentInput AWS API Documentation
    #
    class DeleteEnvironmentInput < Struct.new(
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the integration to delete.
    #
    # @!attribute [rw] integration_id
    #   The identifier of the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteIntegrationInput AWS API Documentation
    #
    class DeleteIntegrationInput < Struct.new(
      :integration_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a failed pentest deletion attempt.
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest that failed to delete.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Reason for the deletion failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeletePentestFailure AWS API Documentation
    #
    class DeletePentestFailure < Struct.new(
      :pentest_id,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `DeleteSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteSupplyChainPolicyExceptionRequest AWS API Documentation
    #
    class DeleteSupplyChainPolicyExceptionRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `DeleteSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteSupplyChainPolicyRequest AWS API Documentation
    #
    class DeleteSupplyChainPolicyRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for deleting a target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteTargetDomainInput AWS API Documentation
    #
    class DeleteTargetDomainInput < Struct.new(
      :target_domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the DeleteTargetDomain operation.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the deleted target domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeleteTargetDomainOutput AWS API Documentation
    #
    class DeleteTargetDomainOutput < Struct.new(
      :target_domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The state of a delivered pull or merge request, as Continuum last read
    # it from GitHub or GitLab. Continuum reads it again each time a scan of
    # the environment is queued.
    #
    # @!attribute [rw] state
    #   Whether the pull or merge request is still open, was merged, or was
    #   closed without being merged.
    #   @return [String]
    #
    # @!attribute [rw] merged_at
    #   When it was merged. Present only when `state` is MERGED and the
    #   provider reported the time.
    #   @return [Time]
    #
    # @!attribute [rw] closed_at
    #   When it was closed, merged or not. Absent while it is open.
    #   @return [Time]
    #
    # @!attribute [rw] checked_at
    #   When Continuum last read it from the provider.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DeliveredChangeRequest AWS API Documentation
    #
    class DeliveredChangeRequest < Struct.new(
      :state,
      :merged_at,
      :closed_at,
      :checked_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The conditions of a rule. All of them must be true for the rule to
    # match.
    #
    # @!attribute [rw] all_of
    #   The conditions, from 1 to 20. All of them must be true for the rule
    #   to match.
    #   @return [Array<Types::Condition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DenyWhen AWS API Documentation
    #
    class DenyWhen < Struct.new(
      :all_of)
      SENSITIVE = []
      include Aws::Structure
    end

    # The destination Target.
    #
    # @note DestinationTarget is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DestinationTarget corresponding to the set member.
    #
    # @!attribute [rw] s3
    #   The s3.
    #   @return [Types::S3Target]
    #
    # @!attribute [rw] github
    #   The github.
    #   @return [Types::GitHubTarget]
    #
    # @!attribute [rw] gitlab
    #   The GitLab project the patch is delivered to, including the merge
    #   request once it is opened.
    #   @return [Types::GitLabTarget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DestinationTarget AWS API Documentation
    #
    class DestinationTarget < Struct.new(
      :s3,
      :github,
      :gitlab,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < DestinationTarget; end
      class Github < DestinationTarget; end
      class Gitlab < DestinationTarget; end
      class Unknown < DestinationTarget; end
    end

    # Specifies the Collector to disassociate from this Environment.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/DisassociateCollectorInput AWS API Documentation
    #
    class DisassociateCollectorInput < Struct.new(
      :environment_id,
      :collector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Environment-level operating policy.
    #
    # @!attribute [rw] network
    #   Network policy for agent execution.
    #   @return [Types::EnvironmentNetworkConfiguration]
    #
    # @!attribute [rw] scan_frequency
    #   The scan Frequency.
    #   @return [String]
    #
    # @!attribute [rw] patch_creation_policy
    #   The patch Creation Policy.
    #   @return [String]
    #
    # @!attribute [rw] focus_mode
    #   Which findings Continuum pursues, by the severity reported when the
    #   finding is created. Defaults to COMPREHENSIVE.
    #   @return [String]
    #
    # @!attribute [rw] issue_budget
    #   Caps the new issues each scan may start. Absent, or maxIssuesPerScan
    #   0, means no cap. A change takes effect at the next scan.
    #   @return [Types::IssueBudget]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentConfiguration AWS API Documentation
    #
    class EnvironmentConfiguration < Struct.new(
      :network,
      :scan_frequency,
      :patch_creation_policy,
      :focus_mode,
      :issue_budget)
      SENSITIVE = []
      include Aws::Structure
    end

    # The environment Configuration Details.
    #
    # @!attribute [rw] code_configuration
    #   The code Configuration.
    #   @return [Types::CodeConfigurationDetails]
    #
    # @!attribute [rw] pentest_configuration
    #   The environment's pentest configuration. Omitted when the
    #   environment has no pentest configuration.
    #   @return [Types::PentestConfigurationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentConfigurationDetails AWS API Documentation
    #
    class EnvironmentConfigurationDetails < Struct.new(
      :code_configuration,
      :pentest_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The environment List Entry.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentListEntry AWS API Documentation
    #
    class EnvironmentListEntry < Struct.new(
      :environment_id,
      :environment_arn,
      :name,
      :status,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Network policy for agent execution.
    #
    # @!attribute [rw] allowed_domains
    #   The allowed Domains.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentNetworkConfiguration AWS API Documentation
    #
    class EnvironmentNetworkConfiguration < Struct.new(
      :allowed_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # One repository selected from a previously-created integration.
    #
    # @!attribute [rw] integration_id
    #   Integration that provides the selected repository.
    #   @return [String]
    #
    # @!attribute [rw] repository
    #   The repository.
    #   @return [String]
    #
    # @!attribute [rw] default_branch
    #   The default Branch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentRepositorySource AWS API Documentation
    #
    class EnvironmentRepositorySource < Struct.new(
      :integration_id,
      :repository,
      :default_branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # An S3 source for one environment, backed by a previously-created S3
    # integration.
    #
    # @!attribute [rw] integration_id
    #   Identifier of an S3 integration in the caller's account. The
    #   integration supplies the bucket, the read role, and the external ID
    #   Continuum uses to read the prefixes.
    #   @return [String]
    #
    # @!attribute [rw] code_prefix
    #   The code Prefix.
    #   @return [String]
    #
    # @!attribute [rw] context_prefix
    #   The context Prefix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentS3IntegrationSource AWS API Documentation
    #
    class EnvironmentS3IntegrationSource < Struct.new(
      :integration_id,
      :code_prefix,
      :context_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # GA source configuration for code and customer-authored context.
    #
    # @!attribute [rw] s3_sources
    #   The s3 Sources.
    #   @return [Array<Types::EnvironmentS3IntegrationSource>]
    #
    # @!attribute [rw] repository_sources
    #   The repository Sources.
    #   @return [Array<Types::EnvironmentRepositorySource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/EnvironmentSourceConfiguration AWS API Documentation
    #
    class EnvironmentSourceConfiguration < Struct.new(
      :s3_sources,
      :repository_sources)
      SENSITIVE = []
      include Aws::Structure
    end

    # One compliance check behind a posture finding.
    #
    # @!attribute [rw] uid
    #   The identifier of the uid.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingComplianceCheck AWS API Documentation
    #
    class FindingComplianceCheck < Struct.new(
      :uid,
      :name,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # A code citation supporting a validation verdict.
    #
    # @!attribute [rw] file
    #   The file.
    #   @return [String]
    #
    # @!attribute [rw] line
    #   The line.
    #   @return [Integer]
    #
    # @!attribute [rw] snippet
    #   The snippet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingEvidence AWS API Documentation
    #
    class FindingEvidence < Struct.new(
      :file,
      :line,
      :snippet)
      SENSITIVE = []
      include Aws::Structure
    end

    # A code location a finding points at.
    #
    # @!attribute [rw] file_path
    #   The file Path.
    #   @return [String]
    #
    # @!attribute [rw] start_line
    #   The start Line.
    #   @return [Integer]
    #
    # @!attribute [rw] end_line
    #   The end Line.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingLocation AWS API Documentation
    #
    class FindingLocation < Struct.new(
      :file_path,
      :start_line,
      :end_line)
      SENSITIVE = []
      include Aws::Structure
    end

    # The compliance posture a finding reports, for the Application Security
    # Posture Finding class. Absent for a vulnerability finding.
    #
    # @!attribute [rw] application
    #   The application.
    #   @return [String]
    #
    # @!attribute [rw] application_uid
    #   The identifier of the application Uid.
    #   @return [String]
    #
    # @!attribute [rw] application_version
    #   The application Version.
    #   @return [String]
    #
    # @!attribute [rw] control
    #   The control.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description.
    #   @return [String]
    #
    # @!attribute [rw] standards
    #   The standards.
    #   @return [Array<String>]
    #
    # @!attribute [rw] requirements
    #   The requirements.
    #   @return [Array<String>]
    #
    # @!attribute [rw] checks
    #   The checks.
    #   @return [Array<Types::FindingComplianceCheck>]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status_id
    #   The identifier of the status.
    #   @return [Integer]
    #
    # @!attribute [rw] remediation
    #   The remediation.
    #   @return [String]
    #
    # @!attribute [rw] remediation_references
    #   The remediation References.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingPosture AWS API Documentation
    #
    class FindingPosture < Struct.new(
      :application,
      :application_uid,
      :application_version,
      :control,
      :description,
      :standards,
      :requirements,
      :checks,
      :status,
      :status_id,
      :remediation,
      :remediation_references)
      SENSITIVE = []
      include Aws::Structure
    end

    # A cloud or application resource a finding concerns.
    #
    # @!attribute [rw] uid
    #   The identifier of the uid.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingResource AWS API Documentation
    #
    class FindingResource < Struct.new(
      :uid,
      :name,
      :type,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a finding returned in list responses. Shares
    # FindingLifecycleFields with the read operations so the list and get
    # projections cannot drift. Carries a lean content subset — fetch the
    # finding for its full contents.
    #
    # @!attribute [rw] finding_id
    #   The identifier of the finding.
    #   @return [String]
    #
    # @!attribute [rw] finding_arn
    #   The Amazon Resource Name (ARN) of the finding.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source.
    #   @return [String]
    #
    # @!attribute [rw] source_finding_id
    #   The identifier of the source Finding.
    #   @return [String]
    #
    # @!attribute [rw] reported_at
    #   The reported At.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The lifecycle status of a finding as it moves through Continuum's
    #   processing pipeline. CONFIRMED, DISCARDED, and NOT\_PURSUED are
    #   terminal states. A CONFIRMED finding is associated with an issue,
    #   which owns the subsequent remediation lifecycle. The finding's own
    #   status doesn't change after that.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] scan_run_id
    #   The identifier of the scan Run.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] discard_reason
    #   Why a finding was not escalated into an issue. Present only when
    #   status is DISCARDED.
    #   @return [String]
    #
    # @!attribute [rw] discard_reasoning
    #   The discard Reasoning.
    #   @return [String]
    #
    # @!attribute [rw] duplicate_of_issue_id
    #   The identifier of the duplicate Of Issue.
    #   @return [String]
    #
    # @!attribute [rw] created_issue_id
    #   The identifier of the created Issue.
    #   @return [String]
    #
    # @!attribute [rw] completed_at
    #   The completed At.
    #   @return [Time]
    #
    # @!attribute [rw] source_repository
    #   The historical repository or archive this item came from. Absent
    #   when source lineage is not yet pinned, or when older records cannot
    #   be resolved. Absence means unknown, not the currently configured
    #   repository. An issue carries its primary finding's source; all
    #   sourced members must have compatible repository provenance.
    #   @return [Types::CodeSourceRepository]
    #
    # @!attribute [rw] type
    #   What kind of finding this is, and who produced it.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   The category.
    #   @return [String]
    #
    # @!attribute [rw] file_path
    #   The file Path.
    #   @return [String]
    #
    # @!attribute [rw] not_pursued_reason
    #   May be present when status is NOT\_PURSUED: why Continuum did not
    #   pursue it. Only findings submitted with CreateCodeFinding are listed
    #   when not pursued, so in practice FOCUS\_MODE.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingSummary AWS API Documentation
    #
    class FindingSummary < Struct.new(
      :finding_id,
      :finding_arn,
      :environment_id,
      :source,
      :source_finding_id,
      :reported_at,
      :status,
      :status_updated_at,
      :created_at,
      :scan_run_id,
      :status_message,
      :discard_reason,
      :discard_reasoning,
      :duplicate_of_issue_id,
      :created_issue_id,
      :completed_at,
      :source_repository,
      :type,
      :title,
      :severity,
      :category,
      :file_path,
      :not_pursued_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # A validator's assessment of a finding. Present only when validation
    # actually ran — absent for finding types that are ingested untested,
    # rather than reporting a verdict Continuum did not reach.
    #
    # @!attribute [rw] verdict
    #   A validator's conclusion about whether a finding is real.
    #   @return [String]
    #
    # @!attribute [rw] blocking_reason
    #   Why a validator rejected a finding. NONE accompanies a true
    #   positive.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Float]
    #
    # @!attribute [rw] rationale
    #   The rationale.
    #   @return [String]
    #
    # @!attribute [rw] severity_adjustment
    #   A validator's severity conclusion. UNCHANGED means the producer's
    #   reported severity stands.
    #   @return [String]
    #
    # @!attribute [rw] mitigating_controls
    #   The mitigating Controls.
    #   @return [Array<String>]
    #
    # @!attribute [rw] preconditions
    #   The preconditions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] evidence
    #   The evidence.
    #   @return [Array<Types::FindingEvidence>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingValidation AWS API Documentation
    #
    class FindingValidation < Struct.new(
      :verdict,
      :blocking_reason,
      :confidence,
      :rationale,
      :severity_adjustment,
      :mitigating_controls,
      :preconditions,
      :evidence)
      SENSITIVE = []
      include Aws::Structure
    end

    # One vulnerability reported by a finding. A customer document may
    # report several; each carries its own identity, locations and
    # remediation.
    #
    # @!attribute [rw] title
    #   The title.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description.
    #   @return [String]
    #
    # @!attribute [rw] cwe_id
    #   The identifier of the cwe.
    #   @return [String]
    #
    # @!attribute [rw] cwe_caption
    #   The cwe Caption.
    #   @return [String]
    #
    # @!attribute [rw] additional_cwe_ids
    #   The additional Cwe Ids.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cve_id
    #   The identifier of the cve.
    #   @return [String]
    #
    # @!attribute [rw] cvss_base_score
    #   The cvss Base Score.
    #   @return [Float]
    #
    # @!attribute [rw] fix_coverage
    #   The fix Coverage.
    #   @return [String]
    #
    # @!attribute [rw] fix_coverage_id
    #   The identifier of the fix Coverage.
    #   @return [Integer]
    #
    # @!attribute [rw] locations
    #   The locations.
    #   @return [Array<Types::FindingLocation>]
    #
    # @!attribute [rw] remediation
    #   The remediation.
    #   @return [String]
    #
    # @!attribute [rw] remediation_references
    #   The remediation References.
    #   @return [Array<String>]
    #
    # @!attribute [rw] code
    #   The code.
    #   @return [String]
    #
    # @!attribute [rw] details
    #   The details.
    #   @return [String]
    #
    # @!attribute [rw] affected_packages
    #   The affected Packages.
    #   @return [Array<Types::AffectedPackage>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FindingVulnerability AWS API Documentation
    #
    class FindingVulnerability < Struct.new(
      :title,
      :description,
      :cwe_id,
      :cwe_caption,
      :additional_cwe_ids,
      :cve_id,
      :cvss_base_score,
      :fix_coverage,
      :fix_coverage_id,
      :locations,
      :remediation,
      :remediation_references,
      :code,
      :details,
      :affected_packages)
      SENSITIVE = []
      include Aws::Structure
    end

    # Validation's verdict for one attack flow.
    #
    # @!attribute [rw] flow_id
    #   The identifier of the flow.
    #   @return [String]
    #
    # @!attribute [rw] verdict
    #   The verdict.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Float]
    #
    # @!attribute [rw] evidence
    #   The evidence.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/FlowVerdict AWS API Documentation
    #
    class FlowVerdict < Struct.new(
      :flow_id,
      :verdict,
      :confidence,
      :evidence)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the finding to retrieve.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] finding_id
    #   The identifier of the finding.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeFindingInput AWS API Documentation
    #
    class GetCodeFindingInput < Struct.new(
      :environment_id,
      :finding_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state and details of the requested finding. Which
    # type-specific members are populated depends on `type`.
    #
    # @!attribute [rw] type
    #   What kind of finding this is, and who produced it.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   The summary.
    #   @return [String]
    #
    # @!attribute [rw] detailed_description
    #   The detailed Description.
    #   @return [String]
    #
    # @!attribute [rw] category
    #   The category.
    #   @return [String]
    #
    # @!attribute [rw] sub_category
    #   The sub Category.
    #   @return [String]
    #
    # @!attribute [rw] cwe_ids
    #   The cwe Ids.
    #   @return [Array<String>]
    #
    # @!attribute [rw] owasp_category
    #   The owasp Category.
    #   @return [String]
    #
    # @!attribute [rw] mitigation
    #   The mitigation.
    #   @return [String]
    #
    # @!attribute [rw] file_path
    #   The file Path.
    #   @return [String]
    #
    # @!attribute [rw] line_number
    #   The line Number.
    #   @return [Integer]
    #
    # @!attribute [rw] cve_id
    #   The identifier of the cve.
    #   @return [String]
    #
    # @!attribute [rw] cvss_base_score
    #   The cvss Base Score.
    #   @return [Float]
    #
    # @!attribute [rw] affected_packages
    #   The affected Packages.
    #   @return [Array<Types::AffectedPackage>]
    #
    # @!attribute [rw] vulnerable_code
    #   The vulnerable Code.
    #   @return [String]
    #
    # @!attribute [rw] relevant_inputs
    #   The relevant Inputs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] steps_to_reproduce
    #   The steps To Reproduce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation
    #   The validator's assessment. Absent when no validation ran.
    #   @return [Types::FindingValidation]
    #
    # @!attribute [rw] end_line
    #   The end Line.
    #   @return [Integer]
    #
    # @!attribute [rw] mitre_techniques
    #   The mitre Techniques.
    #   @return [Array<String>]
    #
    # @!attribute [rw] remediation_references
    #   The remediation References.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ocsf_class
    #   The ocsf Class.
    #   @return [String]
    #
    # @!attribute [rw] ocsf_schema_version
    #   The ocsf Schema Version.
    #   @return [String]
    #
    # @!attribute [rw] product_name
    #   The product Name.
    #   @return [String]
    #
    # @!attribute [rw] product_vendor_name
    #   The product Vendor Name.
    #   @return [String]
    #
    # @!attribute [rw] product_version
    #   The product Version.
    #   @return [String]
    #
    # @!attribute [rw] source_status
    #   The source Status.
    #   @return [String]
    #
    # @!attribute [rw] source_status_id
    #   The identifier of the source Status.
    #   @return [Integer]
    #
    # @!attribute [rw] first_seen_at
    #   The first Seen At.
    #   @return [Time]
    #
    # @!attribute [rw] finding_types
    #   The finding Types.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vulnerabilities
    #   The vulnerabilities.
    #   @return [Array<Types::FindingVulnerability>]
    #
    # @!attribute [rw] resources
    #   The resources.
    #   @return [Array<Types::FindingResource>]
    #
    # @!attribute [rw] posture
    #   The compliance posture, for an Application Security Posture Finding.
    #   Absent for a vulnerability finding.
    #   @return [Types::FindingPosture]
    #
    # @!attribute [rw] finding_id
    #   The identifier of the finding.
    #   @return [String]
    #
    # @!attribute [rw] finding_arn
    #   The Amazon Resource Name (ARN) of the finding.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source.
    #   @return [String]
    #
    # @!attribute [rw] source_finding_id
    #   The identifier of the source Finding.
    #   @return [String]
    #
    # @!attribute [rw] reported_at
    #   The reported At.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The lifecycle status of a finding as it moves through Continuum's
    #   processing pipeline. CONFIRMED, DISCARDED, and NOT\_PURSUED are
    #   terminal states. A CONFIRMED finding is associated with an issue,
    #   which owns the subsequent remediation lifecycle. The finding's own
    #   status doesn't change after that.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] scan_run_id
    #   The identifier of the scan Run.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] discard_reason
    #   Why a finding was not escalated into an issue. Present only when
    #   status is DISCARDED.
    #   @return [String]
    #
    # @!attribute [rw] discard_reasoning
    #   The discard Reasoning.
    #   @return [String]
    #
    # @!attribute [rw] duplicate_of_issue_id
    #   The identifier of the duplicate Of Issue.
    #   @return [String]
    #
    # @!attribute [rw] created_issue_id
    #   The identifier of the created Issue.
    #   @return [String]
    #
    # @!attribute [rw] completed_at
    #   The completed At.
    #   @return [Time]
    #
    # @!attribute [rw] source_repository
    #   The historical repository or archive this item came from. Absent
    #   when source lineage is not yet pinned, or when older records cannot
    #   be resolved. Absence means unknown, not the currently configured
    #   repository. An issue carries its primary finding's source; all
    #   sourced members must have compatible repository provenance.
    #   @return [Types::CodeSourceRepository]
    #
    # @!attribute [rw] not_pursued_reason
    #   May be present when status is NOT\_PURSUED: why Continuum did not
    #   pursue it. Only findings submitted with CreateCodeFinding are
    #   returned when not pursued, so in practice FOCUS\_MODE.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeFindingOutput AWS API Documentation
    #
    class GetCodeFindingOutput < Struct.new(
      :type,
      :title,
      :severity,
      :summary,
      :detailed_description,
      :category,
      :sub_category,
      :cwe_ids,
      :owasp_category,
      :mitigation,
      :file_path,
      :line_number,
      :cve_id,
      :cvss_base_score,
      :affected_packages,
      :vulnerable_code,
      :relevant_inputs,
      :steps_to_reproduce,
      :validation,
      :end_line,
      :mitre_techniques,
      :remediation_references,
      :ocsf_class,
      :ocsf_schema_version,
      :product_name,
      :product_vendor_name,
      :product_version,
      :source_status,
      :source_status_id,
      :first_seen_at,
      :finding_types,
      :vulnerabilities,
      :resources,
      :posture,
      :finding_id,
      :finding_arn,
      :environment_id,
      :source,
      :source_finding_id,
      :reported_at,
      :status,
      :status_updated_at,
      :created_at,
      :scan_run_id,
      :status_message,
      :discard_reason,
      :discard_reasoning,
      :duplicate_of_issue_id,
      :created_issue_id,
      :completed_at,
      :source_repository,
      :not_pursued_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the artifact to retrieve.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] issue_id
    #   The identifier of the issue.
    #   @return [String]
    #
    # @!attribute [rw] artifact_id
    #   The identifier of the artifact.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssueArtifactInput AWS API Documentation
    #
    class GetCodeIssueArtifactInput < Struct.new(
      :environment_id,
      :issue_id,
      :artifact_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the requested artifact and its content.
    #
    # @!attribute [rw] artifact_id
    #   The identifier of the artifact.
    #   @return [String]
    #
    # @!attribute [rw] artifact_type
    #   The artifact Type.
    #   @return [String]
    #
    # @!attribute [rw] media_type
    #   The media Type.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   The projected body of an artifact. The active member is selected by
    #   the artifact's artifactType, and for a type that carries more than
    #   one payload kind by the stored content's own discriminator; `raw`
    #   carries content for types with no defined shape yet and for content
    #   that did not match its shape.
    #   @return [Types::IssueArtifactBody]
    #
    # @!attribute [rw] metadata
    #   The metadata.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] producer
    #   The producer.
    #   @return [Types::IssueArtifactProducerSummary]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssueArtifactOutput AWS API Documentation
    #
    class GetCodeIssueArtifactOutput < Struct.new(
      :artifact_id,
      :artifact_type,
      :media_type,
      :body,
      :metadata,
      :producer,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the issue to retrieve.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] issue_id
    #   The identifier of the issue.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssueInput AWS API Documentation
    #
    class GetCodeIssueInput < Struct.new(
      :environment_id,
      :issue_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state and details of the requested issue.
    #
    # @!attribute [rw] source_repository
    #   The historical repository or archive this item came from. Absent
    #   when source lineage is not yet pinned, or when older records cannot
    #   be resolved. Absence means unknown, not the currently configured
    #   repository. An issue carries its primary finding's source; all
    #   sourced members must have compatible repository provenance.
    #   @return [Types::CodeSourceRepository]
    #
    # @!attribute [rw] issue_id
    #   The identifier of the issue.
    #   @return [String]
    #
    # @!attribute [rw] issue_arn
    #   The Amazon Resource Name (ARN) of the issue.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] synopsis
    #   The synopsis.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Integer]
    #
    # @!attribute [rw] severity_reasoning
    #   The severity Reasoning.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   The summary.
    #   @return [String]
    #
    # @!attribute [rw] finding_ids
    #   The finding Ids.
    #   @return [Array<String>]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] phase
    #   The phase.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The status Reason.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] evidence_availability
    #   The evidence Availability.
    #   @return [String]
    #
    # @!attribute [rw] patch_delivery
    #   The patch Delivery.
    #   @return [Types::IssuePatchDelivery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeIssueOutput AWS API Documentation
    #
    class GetCodeIssueOutput < Struct.new(
      :source_repository,
      :issue_id,
      :issue_arn,
      :name,
      :synopsis,
      :severity,
      :confidence,
      :severity_reasoning,
      :summary,
      :finding_ids,
      :status,
      :phase,
      :status_reason,
      :status_message,
      :status_updated_at,
      :created_at,
      :updated_at,
      :evidence_availability,
      :patch_delivery)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] scan_run_id
    #   The identifier of the scan Run.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeScanInput AWS API Documentation
    #
    class GetCodeScanInput < Struct.new(
      :environment_id,
      :scan_run_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scan
    #   The scan.
    #   @return [Types::CodeScanData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCodeScanOutput AWS API Documentation
    #
    class GetCodeScanOutput < Struct.new(
      :scan)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies the Collector whose inventory is requested.
    #
    # @!attribute [rw] account_id
    #   The identifier of the account.
    #   @return [String]
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollectorDataAccessAuthorizationInput AWS API Documentation
    #
    class GetCollectorDataAccessAuthorizationInput < Struct.new(
      :account_id,
      :collector_id,
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Empty response returned when the authenticated caller is authorized to
    # access the Collector's data.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollectorDataAccessAuthorizationOutput AWS API Documentation
    #
    class GetCollectorDataAccessAuthorizationOutput < Aws::EmptyStructure; end

    # Specifies the Collector to retrieve.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollectorInput AWS API Documentation
    #
    class GetCollectorInput < Struct.new(
      :collector_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state of the Collector.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] config_recorder_arn
    #   The Amazon Resource Name (ARN) of the config Recorder.
    #   @return [String]
    #
    # @!attribute [rw] kubernetes_cluster_role_arn
    #   The Amazon Resource Name (ARN) of the kubernetes Cluster Role.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the Collector.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetCollectorOutput AWS API Documentation
    #
    class GetCollectorOutput < Struct.new(
      :collector_id,
      :collector_arn,
      :type,
      :status,
      :config_recorder_arn,
      :kubernetes_cluster_role_arn,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the environment to retrieve.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetEnvironmentInput AWS API Documentation
    #
    class GetEnvironmentInput < Struct.new(
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state and configuration of the requested
    # environment.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] configuration
    #   The configuration.
    #   @return [Types::EnvironmentConfigurationDetails]
    #
    # @!attribute [rw] tags
    #   The tags on the environment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetEnvironmentOutput AWS API Documentation
    #
    class GetEnvironmentOutput < Struct.new(
      :environment_id,
      :environment_arn,
      :name,
      :status,
      :status_message,
      :status_updated_at,
      :created_at,
      :updated_at,
      :configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the integration to retrieve.
    #
    # @!attribute [rw] integration_id
    #   The identifier of the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetIntegrationInput AWS API Documentation
    #
    class GetIntegrationInput < Struct.new(
      :integration_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata for the requested integration.
    #
    # @!attribute [rw] integration_id
    #   The identifier of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] integration_type
    #   The immutable provider type for the integration.
    #   @return [String]
    #
    # @!attribute [rw] provider_details
    #   Provider-specific details for an integration. Only one member will
    #   be present.
    #   @return [Types::ProviderDetails]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_id
    #   Identifies a customer managed KMS key. On create, accepts a key ID,
    #   key ARN, alias name, or alias ARN. On read, the service returns the
    #   resolved key ARN.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags on a resource, as a map of tag keys to tag values. A
    #   resource carries at most 50 tags of your own, plus up to 3
    #   `aws:cloudformation:` tags when a CloudFormation stack creates it.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetIntegrationOutput AWS API Documentation
    #
    class GetIntegrationOutput < Struct.new(
      :integration_id,
      :integration_arn,
      :name,
      :integration_type,
      :provider_details,
      :created_at,
      :updated_at,
      :kms_key_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetPackageDecision`.
    #
    # @!attribute [rw] decision_id
    #   The ID of the decision, as returned by CreatePackageDecision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetPackageDecisionRequest AWS API Documentation
    #
    class GetPackageDecisionRequest < Struct.new(
      :decision_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `GetPackageDecision`.
    #
    # @!attribute [rw] decision_id
    #   The ID of the decision.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_at
    #   The time the package was evaluated. Policy exceptions are applied
    #   based on this time.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The time the decision was recorded.
    #   @return [Time]
    #
    # @!attribute [rw] canonical_purl
    #   The package URL (purl) that was evaluated, as accepted by the
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_action
    #   The result of policy evaluation: DENY when the malicious-package
    #   baseline or a deny rule matched and no policy exception suppressed
    #   it, otherwise ALLOW.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_action
    #   The action the caller was told to take. It differs from
    #   evaluatedAction only when enforcementMode is AUDIT.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_mode
    #   The strongest enforcement mode among matches that a policy exception
    #   didn't suppress: ENFORCE for the malicious-package baseline or an
    #   enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    #   such match, including when policy exceptions suppressed every match.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the decision was made.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetPackageDecisionResponse AWS API Documentation
    #
    class GetPackageDecisionResponse < Struct.new(
      :decision_id,
      :evaluated_at,
      :completed_at,
      :canonical_purl,
      :evaluated_action,
      :enforcement_action,
      :enforcement_mode,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the resource.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetResourcePolicyInput AWS API Documentation
    #
    class GetResourcePolicyInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the resource policy.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The policy.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The identifier of the revision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetResourcePolicyOutput AWS API Documentation
    #
    class GetResourcePolicyOutput < Struct.new(
      :arn,
      :policy,
      :revision_id)
      SENSITIVE = [:policy]
      include Aws::Structure
    end

    # Input for `GetSupplyChainManagedPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the service-managed policy. ListSupplyChainPolicies
    #   returns the IDs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainManagedPolicyRequest AWS API Documentation
    #
    class GetSupplyChainManagedPolicyRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `GetSupplyChainManagedPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the service-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the service-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   The AWS service that manages the policy, as a service principal.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The name, description, and rules of the policy.
    #   @return [Types::SupplyChainPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainManagedPolicyResponse AWS API Documentation
    #
    class GetSupplyChainManagedPolicyResponse < Struct.new(
      :id,
      :arn,
      :managed_by,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicyExceptionRequest AWS API Documentation
    #
    class GetSupplyChainPolicyExceptionRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `GetSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] exception
    #   The definition of the policy exception.
    #   @return [Types::SupplyChainPolicyException]
    #
    # @!attribute [rw] status
    #   Computed from expiresAt at read time.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the policy exception was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy exception was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the policy exception.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicyExceptionResponse AWS API Documentation
    #
    class GetSupplyChainPolicyExceptionResponse < Struct.new(
      :id,
      :arn,
      :exception,
      :status,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicyRequest AWS API Documentation
    #
    class GetSupplyChainPolicyRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `GetSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the policy.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The name, description, and rules of the policy.
    #   @return [Types::SupplyChainPolicy]
    #
    # @!attribute [rw] created_at
    #   The time the policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags on the policy.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetSupplyChainPolicyResponse AWS API Documentation
    #
    class GetSupplyChainPolicyResponse < Struct.new(
      :id,
      :arn,
      :policy,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `GetVulnerability`.
    #
    # @!attribute [rw] vulnerability_id
    #   The vulnerability ID, such as CVE-2024-1234 or an ID from
    #   MandatoryBaselineEvidence.vulnerabilityIds.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetVulnerabilityRequest AWS API Documentation
    #
    class GetVulnerabilityRequest < Struct.new(
      :vulnerability_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `GetVulnerability`.
    #
    # @!attribute [rw] id
    #   The vulnerability ID.
    #   @return [String]
    #
    # @!attribute [rw] malicious
    #   Whether Amazon Inspector classifies this vulnerability as malicious.
    #   @return [Boolean]
    #
    # @!attribute [rw] severity
    #   Amazon Inspector's severity rating.
    #   @return [String]
    #
    # @!attribute [rw] analysis_state
    #   Amazon Inspector's analysis state.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] cwes
    #   The CWE numbers of the weaknesses behind the vulnerability.
    #   @return [Array<Integer>]
    #
    # @!attribute [rw] advisory_urls
    #   URLs of advisories that describe the vulnerability.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GetVulnerabilityResponse AWS API Documentation
    #
    class GetVulnerabilityResponse < Struct.new(
      :id,
      :malicious,
      :severity,
      :analysis_state,
      :description,
      :cwes,
      :advisory_urls)
      SENSITIVE = []
      include Aws::Structure
    end

    # Write-only OAuth credentials used to authorize a GitHub.com
    # integration. Not stored or returned after creation.
    #
    # @!attribute [rw] authorization_code
    #   OAuth authorization code returned by GitHub after the user
    #   authorizes the application.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   Opaque `state` echoed back by GitHub in its OAuth callback. Must
    #   match the state that StartIntegrationAuthorization returned to the
    #   same AWS account; the authorization request must have sent that
    #   call's codeChallenge. The state can be redeemed once.
    #   @return [String]
    #
    # @!attribute [rw] redirect_url
    #   Optional redirect URL used to obtain the authorization code. Must
    #   match one of the redirect URLs registered on the GitHub App. If
    #   omitted, the App's default redirect URL is used. Not stored or
    #   returned.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitHubAuthorizationConfiguration AWS API Documentation
    #
    class GitHubAuthorizationConfiguration < Struct.new(
      :authorization_code,
      :state,
      :redirect_url)
      SENSITIVE = [:authorization_code, :state, :redirect_url]
      include Aws::Structure
    end

    # Configuration for a GitHub.com integration. Authorize it with either
    # an OAuth authorization code or an organization owner's access token.
    #
    # @!attribute [rw] authorization
    #   OAuth authorization used to establish the integration. Optional when
    #   `accessToken` is set. Set exactly one of `authorization` and
    #   `accessToken`. Not returned on read operations.
    #   @return [Types::GitHubAuthorizationConfiguration]
    #
    # @!attribute [rw] organization_name
    #   Optional name of the GitHub organization to associate with the
    #   integration. If omitted, the integration is associated with the
    #   authenticated user's personal account.
    #   @return [String]
    #
    # @!attribute [rw] access_token
    #   A GitHub access token used to establish the integration in place of
    #   `authorization`. Set exactly one of `authorization` and
    #   `accessToken`. Requires `organizationName`. Write-only; not stored
    #   or returned after creation.
    #
    #   Use a fine-grained personal access token that an owner of the GitHub
    #   organization created, with read access to Organization
    #   Administration. The Continuum GitHub App must be installed on the
    #   organization.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitHubConfiguration AWS API Documentation
    #
    class GitHubConfiguration < Struct.new(
      :authorization,
      :organization_name,
      :access_token)
      SENSITIVE = [:access_token]
      include Aws::Structure
    end

    # Details for a GitHub.com integration.
    #
    # @!attribute [rw] organization_name
    #   The name of the GitHub organization associated with the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitHubDetails AWS API Documentation
    #
    class GitHubDetails < Struct.new(
      :organization_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The git Hub Target.
    #
    # @!attribute [rw] owner
    #   The owner.
    #   @return [String]
    #
    # @!attribute [rw] repository
    #   The repository.
    #   @return [String]
    #
    # @!attribute [rw] pull_request_number
    #   The pull Request Number.
    #   @return [Integer]
    #
    # @!attribute [rw] head_sha
    #   The head Sha.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitHubTarget AWS API Documentation
    #
    class GitHubTarget < Struct.new(
      :owner,
      :repository,
      :pull_request_number,
      :head_sha)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for a GitLab integration using a pasted access token.
    #
    # @!attribute [rw] instance_url
    #   HTTPS base URL of the GitLab instance (gitlab.com or self-managed).
    #   @return [String]
    #
    # @!attribute [rw] target_type
    #   Whether the integration targets a group or a single project.
    #   @return [String]
    #
    # @!attribute [rw] target_path
    #   Group or project path the integration targets.
    #   @return [String]
    #
    # @!attribute [rw] access_token
    #   GitLab access token. Write-only; not stored or returned after
    #   creation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitLabConfiguration AWS API Documentation
    #
    class GitLabConfiguration < Struct.new(
      :instance_url,
      :target_type,
      :target_path,
      :access_token)
      SENSITIVE = [:access_token]
      include Aws::Structure
    end

    # Details for a GitLab integration.
    #
    # @!attribute [rw] instance_url
    #   The HTTPS base URL of the GitLab instance.
    #   @return [String]
    #
    # @!attribute [rw] target_type
    #   Whether the integration targets a group or a single project.
    #   @return [String]
    #
    # @!attribute [rw] target_path
    #   The group or project path the integration targets.
    #   @return [String]
    #
    # @!attribute [rw] token_rotation
    #   How the integration's access token is rotated. AUTOMATIC only when
    #   the pasted token had the self-rotate scope and rotation was opted in
    #   at installation time.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The expiry of the stored access token, for non-rotating tokens only.
    #   A rotated token's original expiry is stale, so this is omitted when
    #   tokenRotation is AUTOMATIC.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitLabDetails AWS API Documentation
    #
    class GitLabDetails < Struct.new(
      :instance_url,
      :target_type,
      :target_path,
      :token_rotation,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitLab project a patch is delivered to, and the merge request that
    # carries it once opened.
    #
    # @!attribute [rw] project_path
    #   The project's full path (for example `group/subgroup/project`) as
    #   the Build recorded it.
    #   @return [String]
    #
    # @!attribute [rw] merge_request_number
    #   Project-scoped merge request number assigned by GitLab (the `!N` it
    #   shows; its API calls it the IID).
    #   @return [Integer]
    #
    # @!attribute [rw] merge_request_uri
    #   Canonical HTTPS URL returned by GitLab for the opened merge request.
    #   Absent until publication has returned a merge request.
    #   @return [String]
    #
    # @!attribute [rw] head_sha
    #   The head commit SHA of the merge request. Absent until the merge
    #   request is opened.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/GitLabTarget AWS API Documentation
    #
    class GitLabTarget < Struct.new(
      :project_path,
      :merge_request_number,
      :merge_request_uri,
      :head_sha)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of an integration returned in list responses.
    #
    # @!attribute [rw] integration_id
    #   The identifier of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] integration_type
    #   The immutable provider type for the integration.
    #   @return [String]
    #
    # @!attribute [rw] provider_details
    #   Provider-specific details for an integration. Only one member will
    #   be present.
    #   @return [Types::ProviderDetails]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] kms_key_id
    #   ARN of the customer managed KMS key, if the integration was created
    #   with one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IntegrationSummary AWS API Documentation
    #
    class IntegrationSummary < Struct.new(
      :integration_id,
      :integration_arn,
      :name,
      :integration_type,
      :provider_details,
      :created_at,
      :updated_at,
      :kms_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An unexpected error occurred on the server. Try the request again.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The projected body of an artifact. The active member is selected by
    # the artifact's artifactType, and for a type that carries more than
    # one payload kind by the stored content's own discriminator; `raw`
    # carries content for types with no defined shape yet and for content
    # that did not match its shape.
    #
    # @note IssueArtifactBody is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IssueArtifactBody corresponding to the set member.
    #
    # @!attribute [rw] validation_evidence
    #   Projected content for a VALIDATION\_EVIDENCE artifact: the
    #   validation agent's durable proof of exploitability.
    #   @return [Types::ValidationEvidenceBody]
    #
    # @!attribute [rw] prevalidation_signals
    #   Projected content for an EVIDENCE artifact carrying
    #   prioritization's prevalidation signals.
    #   @return [Types::PrevalidationSignalsBody]
    #
    # @!attribute [rw] remediation_proposal
    #   Projected content for a REMEDIATION\_PROPOSAL artifact: the patch
    #   the remediation agent produced, with the descriptors needed to apply
    #   and verify it.
    #   @return [Types::RemediationProposalBody]
    #
    # @!attribute [rw] patch
    #   Projected content for a PATCH artifact: the remediation patch for
    #   one repository, with the descriptors needed to verify and apply it
    #   and the state of its delivery to the customer's own bucket or
    #   repository.
    #   @return [Types::PatchBody]
    #
    # @!attribute [rw] raw
    #   The raw.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssueArtifactBody AWS API Documentation
    #
    class IssueArtifactBody < Struct.new(
      :validation_evidence,
      :prevalidation_signals,
      :remediation_proposal,
      :patch,
      :raw,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ValidationEvidence < IssueArtifactBody; end
      class PrevalidationSignals < IssueArtifactBody; end
      class RemediationProposal < IssueArtifactBody; end
      class Patch < IssueArtifactBody; end
      class Raw < IssueArtifactBody; end
      class Unknown < IssueArtifactBody; end
    end

    # A summary of an artifact returned in list responses.
    #
    # @!attribute [rw] artifact_id
    #   The identifier of the artifact.
    #   @return [String]
    #
    # @!attribute [rw] artifact_type
    #   The artifact Type.
    #   @return [String]
    #
    # @!attribute [rw] media_type
    #   The media Type.
    #   @return [String]
    #
    # @!attribute [rw] producer
    #   The producer.
    #   @return [Types::IssueArtifactProducerSummary]
    #
    # @!attribute [rw] content_size_bytes
    #   The content Size Bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssueArtifactItem AWS API Documentation
    #
    class IssueArtifactItem < Struct.new(
      :artifact_id,
      :artifact_type,
      :media_type,
      :producer,
      :content_size_bytes,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The issue Artifact Producer Summary.
    #
    # @!attribute [rw] agent
    #   The agent.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssueArtifactProducerSummary AWS API Documentation
    #
    class IssueArtifactProducerSummary < Struct.new(
      :agent)
      SENSITIVE = []
      include Aws::Structure
    end

    # Per-scan cap on new issues. When a scan produces more pursued findings
    # than the cap, Continuum starts issues for the highest-ranked findings
    # (severity, then CVSS base score) after the scan completes, and records
    # the rest as NOT\_PURSUED with notPursuedReason ISSUE\_BUDGET. Like
    # scan-produced findings not pursued because of the focus mode, those
    # findings are retained by the service but are not returned by
    # GetCodeFinding or ListCodeFindings. The cap applies only to findings a
    # scan produces, never to findings submitted with CreateCodeFinding. 0
    # removes the cap. The cap in force when a scan starts applies to that
    # scan; a change takes effect at the next scan.
    #
    # @!attribute [rw] max_issues_per_scan
    #   Maximum new issues per scan, 1 to 1000. 0 removes the cap.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssueBudget AWS API Documentation
    #
    class IssueBudget < Struct.new(
      :max_issues_per_scan)
      SENSITIVE = []
      include Aws::Structure
    end

    # The issue Patch Delivery.
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] patch_count
    #   The patch Count.
    #   @return [Integer]
    #
    # @!attribute [rw] succeeded_count
    #   The succeeded Count.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_count
    #   The failed Count.
    #   @return [Integer]
    #
    # @!attribute [rw] failure_reasons
    #   The failure Reasons.
    #   @return [Array<String>]
    #
    # @!attribute [rw] skipped_reasons
    #   Distinct modeled reasons of the skipped deliveries, in ascending
    #   order. Absent when no skipped delivery has a reason.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssuePatchDelivery AWS API Documentation
    #
    class IssuePatchDelivery < Struct.new(
      :status,
      :patch_count,
      :succeeded_count,
      :failed_count,
      :failure_reasons,
      :skipped_reasons)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of an issue returned in list responses.
    #
    # @!attribute [rw] source_repository
    #   The historical repository or archive this item came from. Absent
    #   when source lineage is not yet pinned, or when older records cannot
    #   be resolved. Absence means unknown, not the currently configured
    #   repository. An issue carries its primary finding's source; all
    #   sourced members must have compatible repository provenance.
    #   @return [Types::CodeSourceRepository]
    #
    # @!attribute [rw] issue_id
    #   The identifier of the issue.
    #   @return [String]
    #
    # @!attribute [rw] issue_arn
    #   The Amazon Resource Name (ARN) of the issue.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] phase
    #   The phase.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The status Reason.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/IssueSummary AWS API Documentation
    #
    class IssueSummary < Struct.new(
      :source_repository,
      :issue_id,
      :issue_arn,
      :name,
      :severity,
      :confidence,
      :status,
      :phase,
      :status_reason,
      :status_message,
      :status_updated_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The kubernetes Cluster Role Configuration.
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the role.
    #   @return [String]
    #
    # @!attribute [rw] external_id
    #   The identifier of the external.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/KubernetesClusterRoleConfiguration AWS API Documentation
    #
    class KubernetesClusterRoleConfiguration < Struct.new(
      :role_arn,
      :external_id)
      SENSITIVE = [:external_id]
      include Aws::Structure
    end

    # The kubernetes Cluster Role Update.
    #
    # @note KubernetesClusterRoleUpdate is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] set
    #   The set.
    #   @return [Types::KubernetesClusterRoleConfiguration]
    #
    # @!attribute [rw] remove
    #   The remove.
    #   @return [Types::RemoveKubernetesClusterRole]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/KubernetesClusterRoleUpdate AWS API Documentation
    #
    class KubernetesClusterRoleUpdate < Struct.new(
      :set,
      :remove,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Set < KubernetesClusterRoleUpdate; end
      class Remove < KubernetesClusterRoleUpdate; end
      class Unknown < KubernetesClusterRoleUpdate; end
    end

    # Specifies the Environment whose Collector associations to list.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of associated Collectors to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token returned by a prior request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedCollectorsInput AWS API Documentation
    #
    class ListAssociatedCollectorsInput < Struct.new(
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains one page of the Collectors associated with the requested
    # Environment.
    #
    # @!attribute [rw] associated_collectors
    #   The associated Collectors.
    #   @return [Array<Types::AssociatedCollector>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page, if present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedCollectorsOutput AWS API Documentation
    #
    class ListAssociatedCollectorsOutput < Struct.new(
      :associated_collectors,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the Collector whose Environment associations to list.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of Environment associations to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token returned by a prior request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedEnvironmentsInput AWS API Documentation
    #
    class ListAssociatedEnvironmentsInput < Struct.new(
      :collector_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains one page of Environment summaries associated with the
    # requested Collector.
    #
    # @!attribute [rw] associated_environments
    #   The associated Environments.
    #   @return [Array<Types::AssociatedEnvironment>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page, if present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListAssociatedEnvironmentsOutput AWS API Documentation
    #
    class ListAssociatedEnvironmentsOutput < Struct.new(
      :associated_environments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the environment and pagination parameters for listing
    # findings.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeFindingsInput AWS API Documentation
    #
    class ListCodeFindingsInput < Struct.new(
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the list of finding summaries and an optional pagination
    # token.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::FindingSummary>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeFindingsOutput AWS API Documentation
    #
    class ListCodeFindingsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the issue, optional filter, and pagination parameters for
    # listing artifacts.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] issue_id
    #   The identifier of the issue.
    #   @return [String]
    #
    # @!attribute [rw] artifact_type
    #   The artifact Type.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssueArtifactsInput AWS API Documentation
    #
    class ListCodeIssueArtifactsInput < Struct.new(
      :environment_id,
      :issue_id,
      :artifact_type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the list of artifact summaries and an optional pagination
    # token.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::IssueArtifactItem>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssueArtifactsOutput AWS API Documentation
    #
    class ListCodeIssueArtifactsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the environment and pagination parameters for listing
    # issues.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssuesInput AWS API Documentation
    #
    class ListCodeIssuesInput < Struct.new(
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the list of issue summaries and an optional pagination token.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::IssueSummary>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeIssuesOutput AWS API Documentation
    #
    class ListCodeIssuesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of scans to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token returned by a prior request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeScansInput AWS API Documentation
    #
    class ListCodeScansInput < Struct.new(
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] scans
    #   The scans.
    #   @return [Array<Types::CodeScanSummary>]
    #
    # @!attribute [rw] next_token
    #   Pagination token for the next page, if present.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCodeScansOutput AWS API Documentation
    #
    class ListCodeScansOutput < Struct.new(
      :scans,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies no request parameters. The target account is derived
    # exclusively from the authenticated calling context.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCollectorsInput AWS API Documentation
    #
    class ListCollectorsInput < Aws::EmptyStructure; end

    # Contains summaries of the caller account's Collectors.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::CollectorSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListCollectorsOutput AWS API Documentation
    #
    class ListCollectorsOutput < Struct.new(
      :items)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `ListDecisionEvidence`.
    #
    # @!attribute [rw] decision_id
    #   The ID of the decision, as returned by CreatePackageDecision.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of evidence items to return, from 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to get the next page of
    #   evidence.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListDecisionEvidenceRequest AWS API Documentation
    #
    class ListDecisionEvidenceRequest < Struct.new(
      :decision_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `ListDecisionEvidence`.
    #
    # @!attribute [rw] evidence
    #   The evidence recorded for the decision.
    #   @return [Array<Types::DecisionEvidence>]
    #
    # @!attribute [rw] next_token
    #   The token to pass in the next call to get the next page of evidence.
    #   Absent when there is no more evidence.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListDecisionEvidenceResponse AWS API Documentation
    #
    class ListDecisionEvidenceResponse < Struct.new(
      :evidence,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies pagination parameters for listing environments.
    #
    # Response-filtering justification: filtering is intentionally omitted
    # because every current consumer needs the canonical complete,
    # account-scoped environment inventory, and no useful selective
    # server-side query use case is defined. Environment ID already has the
    # GetEnvironment lookup operation, and status, name, or timestamp
    # filtering is not needed by any current workflow. Adding speculative
    # filters would require unsupported access patterns and ambiguous
    # semantics without reducing data returned for existing consumers. If a
    # concrete indexed query use case is introduced later, its filter values
    # must be bound to pagination tokens so a token cannot be replayed
    # against a different query. The formal API standards decision is
    # recorded in the package-root BR\_EXCEPTIONS.md file.
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call. Set to null for the
    #   first request; use the returned token for subsequent calls.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListEnvironmentsInput AWS API Documentation
    #
    class ListEnvironmentsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains environment metadata and an optional pagination token.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::EnvironmentListEntry>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListEnvironmentsOutput AWS API Documentation
    #
    class ListEnvironmentsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies pagination parameters for listing integrations.
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call. Must be
    #   between 1 and 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call, used to retrieve the
    #   next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListIntegrationsInput AWS API Documentation
    #
    class ListIntegrationsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the list of integration summaries and an optional pagination
    # token.
    #
    # @!attribute [rw] items
    #   The items.
    #   @return [Array<Types::IntegrationSummary>]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned by a previous call, used to retrieve the
    #   next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListIntegrationsOutput AWS API Documentation
    #
    class ListIntegrationsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `ListPackageDecisions`.
    #
    # @!attribute [rw] completed_after
    #   Only return decisions completed at or after this time.
    #   @return [Time]
    #
    # @!attribute [rw] completed_before
    #   Only return decisions completed before this time.
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of decisions to return, from 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to get the next page of
    #   decisions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPackageDecisionsRequest AWS API Documentation
    #
    class ListPackageDecisionsRequest < Struct.new(
      :completed_after,
      :completed_before,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `ListPackageDecisions`.
    #
    # @!attribute [rw] decisions
    #   The decisions, newest first.
    #   @return [Array<Types::PackageDecisionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to pass in the next call to get the next page of
    #   decisions. Absent when there are no more decisions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPackageDecisionsResponse AWS API Documentation
    #
    class ListPackageDecisionsResponse < Struct.new(
      :decisions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for the ListPentestActorMessages operation.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   ID of the pentest the actor belongs to.
    #   @return [String]
    #
    # @!attribute [rw] actor_identifier
    #   Identifier of the actor whose messages to list (case-insensitive).
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of messages to return in a single request.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestActorMessagesInput AWS API Documentation
    #
    class ListPentestActorMessagesInput < Struct.new(
      :environment_id,
      :pentest_id,
      :actor_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentestActorMessages operation.
    #
    # @!attribute [rw] messages
    #   Messages received for the actor, most recent first.
    #   @return [Array<Types::PentestActorMessage>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestActorMessagesOutput AWS API Documentation
    #
    class ListPentestActorMessagesOutput < Struct.new(
      :messages,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListPentestDiscoveredEndpoints operation.
    #
    # @!attribute [rw] max_results
    #   Maximum number of discovered endpoints to return in a single request
    #   (default: 50).
    #   @return [Integer]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job ID for which to retrieve discovered
    #   endpoints.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] prefix
    #   Optional URI prefix filter to narrow down results.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestDiscoveredEndpointsInput AWS API Documentation
    #
    class ListPentestDiscoveredEndpointsInput < Struct.new(
      :max_results,
      :pentest_job_id,
      :environment_id,
      :prefix,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentestDiscoveredEndpoints operation.
    #
    # @!attribute [rw] discovered_endpoints
    #   List of discovered endpoints for the pentest job.
    #   @return [Array<Types::PentestDiscoveredEndpoint>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestDiscoveredEndpointsOutput AWS API Documentation
    #
    class ListPentestDiscoveredEndpointsOutput < Struct.new(
      :discovered_endpoints,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListPentestFindings operation with filtering support.
    #
    # @!attribute [rw] max_results
    #   Maximum number of findings to return in a single request (default:
    #   50).
    #   @return [Integer]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job to list findings for.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] risk_level
    #   Filter findings by risk level.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Filter findings by status.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   Filter findings by confidence level.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Filter findings by name (case-insensitive substring search).
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Filter findings by risk type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestFindingsInput AWS API Documentation
    #
    class ListPentestFindingsInput < Struct.new(
      :max_results,
      :pentest_job_id,
      :environment_id,
      :next_token,
      :risk_level,
      :status,
      :confidence,
      :name,
      :risk_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentestFindings operation.
    #
    # @!attribute [rw] findings_summaries
    #   List of finding summaries matching the filter criteria.
    #   @return [Array<Types::PentestFindingSummary>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestFindingsOutput AWS API Documentation
    #
    class ListPentestFindingsOutput < Struct.new(
      :findings_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the Environment whose integrated resources to list, and
    # optional filters by integration and resource type.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] integration_id
    #   Filter integrated resources by a specific integration.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Filter integrated resources by resource type.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token to use for paginating results that are returned in the
    #   response. Set the value of this parameter to null for the first
    #   request. For subsequent calls, use the nextToken value returned from
    #   the previous request.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestIntegratedResourcesInput AWS API Documentation
    #
    class ListPentestIntegratedResourcesInput < Struct.new(
      :environment_id,
      :integration_id,
      :resource_type,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a page of integrated resource summaries.
    #
    # @!attribute [rw] integrated_resource_summaries
    #   The list of integrated resource summaries.
    #   @return [Array<Types::PentestIntegratedResourceSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestIntegratedResourcesOutput AWS API Documentation
    #
    class ListPentestIntegratedResourcesOutput < Struct.new(
      :integrated_resource_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for listing tasks associated with a specific pentest job.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of tasks to return in a single request.
    #   @return [Integer]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job whose tasks to list.
    #   @return [String]
    #
    # @!attribute [rw] step_name
    #   Filter tasks by step name.
    #   @return [String]
    #
    # @!attribute [rw] category_name
    #   Filter tasks by category name.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobTasksInput AWS API Documentation
    #
    class ListPentestJobTasksInput < Struct.new(
      :environment_id,
      :max_results,
      :pentest_job_id,
      :step_name,
      :category_name,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentestJobTasks operation.
    #
    # @!attribute [rw] task_summaries
    #   List of task summaries associated with the specified pentest job.
    #   @return [Array<Types::PentestTaskSummary>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobTasksOutput AWS API Documentation
    #
    class ListPentestJobTasksOutput < Struct.new(
      :task_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListPentestJobs operation.
    #
    # @!attribute [rw] max_results
    #   Maximum number of pentest jobs to return in a single request.
    #   @return [Integer]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest for which to retrieve associated jobs.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] job_type
    #   Optional filter that returns only pentest jobs of the given type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobsInput AWS API Documentation
    #
    class ListPentestJobsInput < Struct.new(
      :max_results,
      :pentest_id,
      :environment_id,
      :next_token,
      :job_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentestJobs operation.
    #
    # @!attribute [rw] pentest_job_summaries
    #   List of pentest job summaries associated with the pentest.
    #   @return [Array<Types::PentestJobSummary>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestJobsOutput AWS API Documentation
    #
    class ListPentestJobsOutput < Struct.new(
      :pentest_job_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for listing pentest threat model runs.
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent pentest whose threat model runs to list.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token to use for paginating results that are returned in the
    #   response. Set the value of this parameter to null for the first
    #   request. For subsequent calls, use the nextToken value returned from
    #   the previous request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreatModelRunsInput AWS API Documentation
    #
    class ListPentestThreatModelRunsInput < Struct.new(
      :pentest_id,
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for listing pentest threat model runs.
    #
    # @!attribute [rw] pentest_threat_model_run_summaries
    #   The list of pentest threat model run summaries.
    #   @return [Array<Types::PentestThreatModelRunSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreatModelRunsOutput AWS API Documentation
    #
    class ListPentestThreatModelRunsOutput < Struct.new(
      :pentest_threat_model_run_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for listing threats.
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   Identifier of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Pagination token.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of threats to return.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreatsInput AWS API Documentation
    #
    class ListPentestThreatsInput < Struct.new(
      :pentest_threat_model_run_id,
      :environment_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for listing threats.
    #
    # @!attribute [rw] threats
    #   The list of threat summaries.
    #   @return [Array<Types::PentestThreatSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to use to retrieve the next page of results. This value is
    #   null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestThreatsOutput AWS API Documentation
    #
    class ListPentestThreatsOutput < Struct.new(
      :threats,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for listing pentests with optional filtering.
    #
    # @!attribute [rw] max_results
    #   Maximum number of pentests to return in a single request.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestsInput AWS API Documentation
    #
    class ListPentestsInput < Struct.new(
      :max_results,
      :next_token,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListPentests operation.
    #
    # @!attribute [rw] pentest_summaries
    #   The list of pentest summaries.
    #   @return [Array<Types::PentestSummary>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListPentestsOutput AWS API Documentation
    #
    class ListPentestsOutput < Struct.new(
      :pentest_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `ListSupplyChainPolicies`.
    #
    # @!attribute [rw] policy_type
    #   Filters the response by policy ownership. When omitted, both
    #   customer-managed and service-managed policies are returned.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of policies to return, from 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to get the next page of
    #   policies.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPoliciesRequest AWS API Documentation
    #
    class ListSupplyChainPoliciesRequest < Struct.new(
      :policy_type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `ListSupplyChainPolicies`.
    #
    # @!attribute [rw] policies
    #   The policies, one entry per policy.
    #   @return [Array<Types::PolicyListEntry>]
    #
    # @!attribute [rw] next_token
    #   The token to pass in the next call to get the next page of policies.
    #   Absent when there are no more policies.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPoliciesResponse AWS API Documentation
    #
    class ListSupplyChainPoliciesResponse < Struct.new(
      :policies,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `ListSupplyChainPolicyExceptions`.
    #
    # @!attribute [rw] max_results
    #   The maximum number of policy exceptions to return, from 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to get the next page of
    #   policy exceptions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPolicyExceptionsRequest AWS API Documentation
    #
    class ListSupplyChainPolicyExceptionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `ListSupplyChainPolicyExceptions`.
    #
    # @!attribute [rw] exceptions
    #   The policy exceptions.
    #   @return [Array<Types::PolicyExceptionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to pass in the next call to get the next page of policy
    #   exceptions. Absent when there are no more policy exceptions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListSupplyChainPolicyExceptionsResponse AWS API Documentation
    #
    class ListSupplyChainPolicyExceptionsResponse < Struct.new(
      :exceptions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource whose tags to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags on the resource, as a map of tag keys to tag values.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for listing target domains.
    #
    # @!attribute [rw] next_token
    #   Token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of target domains to return.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTargetDomainsInput AWS API Documentation
    #
    class ListTargetDomainsInput < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the ListTargetDomains operation.
    #
    # @!attribute [rw] target_domain_summaries
    #   List of target domain summaries.
    #   @return [Array<Types::TargetDomainSummary>]
    #
    # @!attribute [rw] next_token
    #   Token for next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ListTargetDomainsOutput AWS API Documentation
    #
    class ListTargetDomainsOutput < Struct.new(
      :target_domain_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata for a read-only policy managed by an AWS service.
    #
    # @!attribute [rw] id
    #   The ID of the service-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_type
    #   Identifies this entry as a service-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the service-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   The AWS service that manages the policy, as a service principal.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ManagedPolicySummary AWS API Documentation
    #
    class ManagedPolicySummary < Struct.new(
      :id,
      :policy_type,
      :arn,
      :managed_by,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Evidence that the service-managed malicious-package baseline matched
    # the package.
    #
    # @!attribute [rw] baseline_arn
    #   The ARN of the service-managed policy that matched.
    #   @return [String]
    #
    # @!attribute [rw] vulnerability_ids
    #   The vulnerability IDs that Amazon Inspector associated with the
    #   package at evaluation time, returned unchanged. The list doesn't
    #   say which ID caused the malicious verdict. Pass any of them to
    #   GetVulnerability.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/MandatoryBaselineEvidence AWS API Documentation
    #
    class MandatoryBaselineEvidence < Struct.new(
      :baseline_arn,
      :vulnerability_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # A package decision returned by ListPackageDecisions.
    #
    # @!attribute [rw] decision_id
    #   The ID of the decision.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_at
    #   The time the package was evaluated. Policy exceptions are applied
    #   based on this time.
    #   @return [Time]
    #
    # @!attribute [rw] completed_at
    #   The time the decision was recorded.
    #   @return [Time]
    #
    # @!attribute [rw] canonical_purl
    #   The package URL (purl) that was evaluated, as accepted by the
    #   service.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_action
    #   The result of policy evaluation: DENY when the malicious-package
    #   baseline or a deny rule matched and no policy exception suppressed
    #   it, otherwise ALLOW.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_action
    #   The action the caller was told to take. It differs from
    #   evaluatedAction only when enforcementMode is AUDIT.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_mode
    #   The strongest enforcement mode among matches that a policy exception
    #   didn't suppress: ENFORCE for the malicious-package baseline or an
    #   enforced rule, AUDIT for an audit-mode rule. NONE when there is no
    #   such match, including when policy exceptions suppressed every match.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the decision was made.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PackageDecisionSummary AWS API Documentation
    #
    class PackageDecisionSummary < Struct.new(
      :decision_id,
      :evaluated_at,
      :completed_at,
      :canonical_purl,
      :evaluated_action,
      :enforcement_action,
      :enforcement_mode,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies a package or a set of versions of a package. The ecosystem
    # and name are required; the version members narrow the match when
    # present. Omitting both version members matches every version.
    #
    # @!attribute [rw] ecosystem
    #   The package ecosystem, such as `npm` or `pypi`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The package name, as used in its ecosystem.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   Exact version. Mutually exclusive with versionRange, validated
    #   server-side.
    #   @return [String]
    #
    # @!attribute [rw] version_range
    #   A version range as one or more comparisons separated by commas, such
    #   as `>=1.0, <2.0`. Each comparison is `=`, `>`, `>=`, `<`, or `<=`
    #   followed by a version in the ecosystem's own format. Ecosystem
    #   shorthands such as `^1.0` or `~=1.2` aren't accepted. Mutually
    #   exclusive with version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PackageIdentity AWS API Documentation
    #
    class PackageIdentity < Struct.new(
      :ecosystem,
      :name,
      :version,
      :version_range)
      SENSITIVE = []
      include Aws::Structure
    end

    # Projected content for a PATCH artifact: the remediation patch for one
    # repository, with the descriptors needed to verify and apply it and the
    # state of its delivery to the customer's own bucket or repository.
    #
    # @!attribute [rw] patch
    #   The patch.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository Name.
    #   @return [String]
    #
    # @!attribute [rw] patch_sha_256
    #   The patch Sha256.
    #   @return [String]
    #
    # @!attribute [rw] size_bytes
    #   The size Bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] delivery
    #   Delivery of a patch to a destination the customer owns: an object in
    #   the environment's source bucket or a pull request in the source
    #   repository.
    #   @return [Types::PatchDelivery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PatchBody AWS API Documentation
    #
    class PatchBody < Struct.new(
      :patch,
      :format,
      :repository_name,
      :patch_sha_256,
      :size_bytes,
      :delivery)
      SENSITIVE = []
      include Aws::Structure
    end

    # Delivery of a patch to a destination the customer owns: an object in
    # the environment's source bucket or a pull request in the source
    # repository.
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   The target.
    #   @return [Types::DestinationTarget]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] change_request
    #   The pull request (GitHub) or merge request (GitLab) this patch was
    #   delivered as, as Continuum last read it from the provider. Absent
    #   until Continuum first reads it, and for deliveries that are not a
    #   pull or merge request.
    #   @return [Types::DeliveredChangeRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PatchDelivery AWS API Documentation
    #
    class PatchDelivery < Struct.new(
      :status,
      :target,
      :updated_at,
      :change_request)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a penetration test configuration and execution details.
    #
    # @!attribute [rw] pentest_id
    #   Unique identifier for the pentest.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title or name of the penetration test.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] assets
    #   Collection of assets to be tested or used during the penetration
    #   test.
    #   @return [Types::PentestAssets]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_role
    #   Service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] vpc_config
    #   VPC configuration that the security testing environment accesses.
    #   @return [Types::PentestVpcConfig]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] network_traffic_config
    #   Configuration for network traffic filtering.
    #   @return [Types::PentestNetworkTrafficConfig]
    #
    # @!attribute [rw] code_remediation_strategy
    #   Strategy for code remediation on findings.
    #   @return [String]
    #
    # @!attribute [rw] threat_modeling_strategy
    #   Strategy for threat modeling when the pentest runs.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] disable_managed_skills
    #   List of managed skills to disable for this pentest.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable hours for jobs created from this pentest.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/Pentest AWS API Documentation
    #
    class Pentest < Struct.new(
      :pentest_id,
      :title,
      :created_at,
      :updated_at,
      :assets,
      :exclude_risk_types,
      :service_role,
      :log_config,
      :vpc_config,
      :environment_id,
      :network_traffic_config,
      :code_remediation_strategy,
      :threat_modeling_strategy,
      :clean_up_strategy,
      :disable_managed_skills,
      :max_task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents an entity that interacts with the system during security
    # testing.
    #
    # @!attribute [rw] identifier
    #   Unique identifier for the actor (case-insensitive).
    #   @return [String]
    #
    # @!attribute [rw] uris
    #   List of URIs accessible with the actor's credentials.
    #   @return [Array<String>]
    #
    # @!attribute [rw] authentication
    #   Authentication information used by the actor to access resources.
    #   @return [Types::PentestAuthentication]
    #
    # @!attribute [rw] description
    #   Additional description or details about the actor.
    #   @return [String]
    #
    # @!attribute [rw] enable_email_mfa
    #   Whether email-based MFA is enabled for this actor.
    #   @return [Boolean]
    #
    # @!attribute [rw] mfa_forwarding_address
    #   Server-generated email address that receives this actor's MFA
    #   codes, by forwarding or by direct sign-up on the target application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestActor AWS API Documentation
    #
    class PentestActor < Struct.new(
      :identifier,
      :uris,
      :authentication,
      :description,
      :enable_email_mfa,
      :mfa_forwarding_address)
      SENSITIVE = [:mfa_forwarding_address]
      include Aws::Structure
    end

    # An MFA message received for an actor on a delivery channel.
    #
    # @!attribute [rw] sender
    #   Address the message was sent from: an email address, or an E.164
    #   phone number for SMS.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   Subject line of the message; present for email, absent for channels
    #   without a subject.
    #   @return [String]
    #
    # @!attribute [rw] body
    #   Plain-text body of the message, containing the MFA code or
    #   verification link.
    #   @return [String]
    #
    # @!attribute [rw] received_at
    #   Time the message was received.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestActorMessage AWS API Documentation
    #
    class PentestActorMessage < Struct.new(
      :sender,
      :subject,
      :body,
      :received_at)
      SENSITIVE = [:sender, :subject, :body]
      include Aws::Structure
    end

    # Collection of assets to be tested or used during a penetration test.
    #
    # @!attribute [rw] endpoints
    #   List of web application endpoints to test.
    #   @return [Array<Types::PentestEndpoint>]
    #
    # @!attribute [rw] actors
    #   List of actors that interact with the system.
    #   @return [Array<Types::PentestActor>]
    #
    # @!attribute [rw] documents
    #   List of documents providing context for testing.
    #   @return [Array<Types::PentestDocumentInfo>]
    #
    # @!attribute [rw] source_code
    #   List of source code repositories for static analysis.
    #   @return [Array<Types::PentestSourceCodeRepository>]
    #
    # @!attribute [rw] integrated_repositories
    #   List of integrated code repositories.
    #   @return [Array<Types::PentestIntegratedRepository>]
    #
    # @!attribute [rw] trusted_ca_certificates
    #   Trust anchors for validating target endpoint TLS certificates, for
    #   endpoints served by a private/internal CA, an intermediate CA, or a
    #   self-signed certificate.
    #   @return [Array<Types::PentestTrustedCaCertificate>]
    #
    # @!attribute [rw] client_certificates
    #   Client certificates for mTLS authentication to target hosts.
    #   @return [Array<Types::PentestClientCertificate>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestAssets AWS API Documentation
    #
    class PentestAssets < Struct.new(
      :endpoints,
      :actors,
      :documents,
      :source_code,
      :integrated_repositories,
      :trusted_ca_certificates,
      :client_certificates)
      SENSITIVE = [:trusted_ca_certificates]
      include Aws::Structure
    end

    # Authentication information used to access protected resources.
    #
    # @!attribute [rw] provider_type
    #   Provider type for the authentication credentials.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Authentication credential value or reference.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestAuthentication AWS API Documentation
    #
    class PentestAuthentication < Struct.new(
      :provider_type,
      :value)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # AWS resource configuration.
    #
    # @!attribute [rw] vpcs
    #   VPC configurations.
    #   @return [Array<Types::PentestVpc>]
    #
    # @!attribute [rw] log_groups
    #   CloudWatch log group ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] s3_buckets
    #   S3 bucket ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] secret_arns
    #   SecretsManager secret ARNs used to store tester credentials for
    #   pentests.
    #   @return [Array<String>]
    #
    # @!attribute [rw] lambda_function_arns
    #   Lambda function ARNs used to retrieve tester credentials for
    #   pentests.
    #   @return [Array<String>]
    #
    # @!attribute [rw] iam_roles
    #   IAM role ARNs. The caller must have `iam:PassRole` permission for
    #   every role supplied.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestAwsResources AWS API Documentation
    #
    class PentestAwsResources < Struct.new(
      :vpcs,
      :log_groups,
      :s3_buckets,
      :secret_arns,
      :lambda_function_arns,
      :iam_roles)
      SENSITIVE = []
      include Aws::Structure
    end

    # Source of a trusted CA certificate. Exactly one member must be set.
    #
    # @note PentestCaCertificateSource is a union - when making an API calls you must set exactly one of the members.
    #
    # @note PentestCaCertificateSource is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PentestCaCertificateSource corresponding to the set member.
    #
    # @!attribute [rw] inline_pem
    #   PEM-encoded X.509 certificate supplied inline.
    #   @return [String]
    #
    # @!attribute [rw] s3_location
    #   S3 location URI string of a customer-staged certificate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCaCertificateSource AWS API Documentation
    #
    class PentestCaCertificateSource < Struct.new(
      :inline_pem,
      :s3_location,
      :unknown)
      SENSITIVE = [:inline_pem]
      include Aws::Structure
      include Aws::Structure::Union

      class InlinePem < PentestCaCertificateSource; end
      class S3Location < PentestCaCertificateSource; end
      class Unknown < PentestCaCertificateSource; end
    end

    # Represents a category classification for tasks.
    #
    # @!attribute [rw] name
    #   Name of the category.
    #   @return [String]
    #
    # @!attribute [rw] is_primary
    #   Whether this is the primary category for the task.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCategory AWS API Documentation
    #
    class PentestCategory < Struct.new(
      :name,
      :is_primary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Client certificate for mTLS authentication to target hosts.
    #
    # @!attribute [rw] name
    #   Customer-chosen name for this client certificate, used in error
    #   messages.
    #   @return [String]
    #
    # @!attribute [rw] secret_arn
    #   Secrets Manager ARN containing the certificate and private key.
    #   @return [String]
    #
    # @!attribute [rw] origins
    #   Origins (scheme + host + optional port) this certificate applies to.
    #   Paths are rejected. Matched to assets.endpoints by hostname. One
    #   cert per hostname.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestClientCertificate AWS API Documentation
    #
    class PentestClientCertificate < Struct.new(
      :name,
      :secret_arn,
      :origins)
      SENSITIVE = []
      include Aws::Structure
    end

    # Reference to logs stored in CloudWatch.
    #
    # @!attribute [rw] log_group
    #   Name of the CloudWatch log group.
    #   @return [String]
    #
    # @!attribute [rw] log_stream
    #   Name of the CloudWatch log stream.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCloudWatchLog AWS API Documentation
    #
    class PentestCloudWatchLog < Struct.new(
      :log_group,
      :log_stream)
      SENSITIVE = []
      include Aws::Structure
    end

    # Code remediation task for a finding.
    #
    # @!attribute [rw] status
    #   Code remediation task status.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Reason of the code remediation task status.
    #   @return [String]
    #
    # @!attribute [rw] task_details
    #   Code remediation task details.
    #   @return [Array<Types::PentestCodeRemediationTaskDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCodeRemediationTask AWS API Documentation
    #
    class PentestCodeRemediationTask < Struct.new(
      :status,
      :status_reason,
      :task_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Code remediation details for a single repository.
    #
    # @!attribute [rw] repo_name
    #   The name of an associated repository where the remediation was
    #   applied.
    #   @return [String]
    #
    # @!attribute [rw] code_diff_link
    #   The link to the code diff for the remediation.
    #   @return [String]
    #
    # @!attribute [rw] pull_request_link
    #   The link to the pull request created for the remediation.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Status of the code remediation job for this repository.
    #   @return [String]
    #
    # @!attribute [rw] status_code
    #   Code that classifies the code remediation job status.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Reason for the code remediation job status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCodeRemediationTaskDetails AWS API Documentation
    #
    class PentestCodeRemediationTaskDetails < Struct.new(
      :repo_name,
      :code_diff_link,
      :pull_request_link,
      :status,
      :status_code,
      :status_reason)
      SENSITIVE = [:code_diff_link]
      include Aws::Structure
    end

    # Pentest settings stored for an environment. Returned only when the
    # environment has a pentest configuration.
    #
    # @!attribute [rw] aws_resources
    #   AWS resource configurations.
    #   @return [Types::PentestAwsResources]
    #
    # @!attribute [rw] target_domain_ids
    #   List of target domain IDs that can be used in pentests.
    #   @return [Array<String>]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the pentest configuration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestConfigurationDetails AWS API Documentation
    #
    class PentestConfigurationDetails < Struct.new(
      :aws_resources,
      :target_domain_ids,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Pentest settings for an environment. Every member is optional. On
    # `UpdateEnvironment`, an empty object removes the environment's
    # pentest configuration, and each member that is set replaces the stored
    # member while unset members keep their stored values. On
    # `CreateEnvironment`, an empty object is rejected.
    #
    # @!attribute [rw] aws_resources
    #   AWS resource configurations.
    #   @return [Types::PentestAwsResources]
    #
    # @!attribute [rw] target_domain_ids
    #   List of target domain IDs that can be used in pentests. Each ID
    #   names a target domain in the caller's account, with the ARN
    #   `arn:{partition}:continuum:{region}:{account}:pentest-target-domain/{targetDomainId}`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestConfigurationInput AWS API Documentation
    #
    class PentestConfigurationInput < Struct.new(
      :aws_resources,
      :target_domain_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Custom headers to be set for network requests.
    #
    # @!attribute [rw] name
    #   Name of header to set value for.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Value to set for header.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestCustomHeader AWS API Documentation
    #
    class PentestCustomHeader < Struct.new(
      :name,
      :value)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # Represents a discovered endpoint during pentest execution.
    #
    # @!attribute [rw] uri
    #   The URI of the discovered endpoint.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job that discovered this endpoint.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   Identifier of the task that discovered this endpoint.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] evidence
    #   Optional evidence or additional information about the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   Operation or action associated with the endpoint.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Additional description of the endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestDiscoveredEndpoint AWS API Documentation
    #
    class PentestDiscoveredEndpoint < Struct.new(
      :uri,
      :pentest_job_id,
      :task_id,
      :environment_id,
      :evidence,
      :operation,
      :description)
      SENSITIVE = [:evidence]
      include Aws::Structure
    end

    # Information about a document relevant to security testing.
    #
    # @!attribute [rw] s3_location
    #   S3 storage location of the document.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestDocumentInfo AWS API Documentation
    #
    class PentestDocumentInfo < Struct.new(
      :s3_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a web application endpoint to be tested.
    #
    # @!attribute [rw] uri
    #   URI of the endpoint to test.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestEndpoint AWS API Documentation
    #
    class PentestEndpoint < Struct.new(
      :uri)
      SENSITIVE = []
      include Aws::Structure
    end

    # Error information regarding the pentest job.
    #
    # @!attribute [rw] code
    #   Pentest job failure error code.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Pentest job failure error message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestErrorInformation AWS API Documentation
    #
    class PentestErrorInformation < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Additional context about a pentest or task execution.
    #
    # @!attribute [rw] context_type
    #   The category of context.
    #   @return [String]
    #
    # @!attribute [rw] context
    #   Context associated with a pentest or task execution.
    #   @return [String]
    #
    # @!attribute [rw] timestamp
    #   Timestamp associated with a pentest or task execution.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestExecutionContext AWS API Documentation
    #
    class PentestExecutionContext < Struct.new(
      :context_type,
      :context,
      :timestamp)
      SENSITIVE = [:context]
      include Aws::Structure
    end

    # Represents a security vulnerability or issue discovered during
    # testing.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] finding_id
    #   Unique identifier for the finding.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job ID.
    #   @return [String]
    #
    # @!attribute [rw] task_id
    #   Identifier of the associated task.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name or title of the finding.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Detailed description of the security vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the finding.
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Type of security risk identified.
    #   @return [String]
    #
    # @!attribute [rw] risk_level
    #   Severity level of the identified risk.
    #   @return [String]
    #
    # @!attribute [rw] risk_score
    #   Risk score associated with the finding.
    #   @return [String]
    #
    # @!attribute [rw] reasoning
    #   Justification for the assigned risk score.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   Confidence level of the finding.
    #   @return [String]
    #
    # @!attribute [rw] attack_script
    #   Proof-of-concept code demonstrating the vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] code_remediation_task
    #   Code Remediation Task.
    #   @return [Types::PentestCodeRemediationTask]
    #
    # @!attribute [rw] last_updated_by
    #   Identifier of the task or agent that last updated this finding.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the finding was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the finding was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] remediation_code
    #   Suggested code changes to fix the vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] customer_note
    #   Optional customer note for the finding.
    #   @return [String]
    #
    # @!attribute [rw] verification_script
    #   Verification script metadata for reproducing the finding.
    #   @return [Types::PentestVerificationScript]
    #
    # @!attribute [rw] validation_status
    #   Sandbox validation status of the finding.
    #   @return [String]
    #
    # @!attribute [rw] alignment_rationale
    #   Summary of automatic adjustments applied to this finding based on
    #   learned preferences. Not yet set for pentest findings: the pentest
    #   runtime does not send it when it stores the finding.
    #   @return [String]
    #
    # @!attribute [rw] original_finding_id
    #   Identifier of the original finding that this revalidation finding is
    #   linked to.
    #   @return [String]
    #
    # @!attribute [rw] revalidation_job_ids
    #   Identifier of the revalidation jobs that retested this finding.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestFinding AWS API Documentation
    #
    class PentestFinding < Struct.new(
      :environment_id,
      :finding_id,
      :pentest_id,
      :pentest_job_id,
      :task_id,
      :name,
      :description,
      :status,
      :risk_type,
      :risk_level,
      :risk_score,
      :reasoning,
      :confidence,
      :attack_script,
      :code_remediation_task,
      :last_updated_by,
      :created_at,
      :updated_at,
      :remediation_code,
      :customer_note,
      :verification_script,
      :validation_status,
      :alignment_rationale,
      :original_finding_id,
      :revalidation_job_ids)
      SENSITIVE = [:description, :reasoning, :attack_script, :remediation_code, :customer_note, :alignment_rationale]
      include Aws::Structure
    end

    # Summary information for a security finding.
    #
    # @!attribute [rw] finding_id
    #   Unique identifier for the finding.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment the finding is in.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job ID.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Name or title of the finding.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the finding.
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Type of security risk identified.
    #   @return [String]
    #
    # @!attribute [rw] risk_level
    #   Severity level of the identified risk.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   Confidence level of the finding.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the finding was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the finding was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] validation_status
    #   Sandbox validation status of the finding.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestFindingSummary AWS API Documentation
    #
    class PentestFindingSummary < Struct.new(
      :finding_id,
      :environment_id,
      :pentest_id,
      :pentest_job_id,
      :name,
      :status,
      :risk_type,
      :risk_level,
      :confidence,
      :created_at,
      :updated_at,
      :validation_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata about an integrated GitHub repository.
    #
    # @!attribute [rw] name
    #   Name of the resource, such as the repository name.
    #   @return [String]
    #
    # @!attribute [rw] provider_resource_id
    #   Unique resource identifier from the vendor
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   Owner of the repository.
    #   @return [String]
    #
    # @!attribute [rw] reference
    #   Reference branch e.g. main.
    #   @return [String]
    #
    # @!attribute [rw] instance_url
    #   Base URL of the self-hosted GitHub Enterprise Server instance
    #   hosting this repository. Absent for GitHub.com.
    #   @return [String]
    #
    # @!attribute [rw] access_type
    #   Access / Visibility Type of the integrated resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitHubRepositoryMetadata AWS API Documentation
    #
    class PentestGitHubRepositoryMetadata < Struct.new(
      :name,
      :provider_resource_id,
      :owner,
      :reference,
      :instance_url,
      :access_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A GitHub repository to integrate as a resource.
    #
    # @!attribute [rw] name
    #   Name of the resource, such as the repository name.
    #   @return [String]
    #
    # @!attribute [rw] provider_resource_id
    #   Unique resource identifier from the vendor
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   Owner of the repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitHubRepositoryResource AWS API Documentation
    #
    class PentestGitHubRepositoryResource < Struct.new(
      :name,
      :provider_resource_id,
      :owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # Capabilities for GitHub repositories.
    #
    # @!attribute [rw] remediate_code
    #   Create pull requests with automated fixes.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitHubResourceCapabilities AWS API Documentation
    #
    class PentestGitHubResourceCapabilities < Struct.new(
      :remediate_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata about an integrated GitLab project.
    #
    # @!attribute [rw] name
    #   Name of the resource, such as the project name.
    #   @return [String]
    #
    # @!attribute [rw] provider_resource_id
    #   Unique resource identifier from the vendor
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   Namespace (group or user path) that owns the project.
    #   @return [String]
    #
    # @!attribute [rw] reference
    #   Reference branch e.g. main.
    #   @return [String]
    #
    # @!attribute [rw] instance_url
    #   Base URL of the self-managed GitLab instance hosting this project.
    #   Absent for GitLab.com.
    #   @return [String]
    #
    # @!attribute [rw] access_type
    #   Access / Visibility Type of the integrated resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitLabRepositoryMetadata AWS API Documentation
    #
    class PentestGitLabRepositoryMetadata < Struct.new(
      :name,
      :provider_resource_id,
      :namespace,
      :reference,
      :instance_url,
      :access_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A GitLab project to integrate as a resource.
    #
    # @!attribute [rw] name
    #   Name of the resource, such as the project name.
    #   @return [String]
    #
    # @!attribute [rw] provider_resource_id
    #   Unique resource identifier from the vendor
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   Namespace (group or user path) that owns the project.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitLabRepositoryResource AWS API Documentation
    #
    class PentestGitLabRepositoryResource < Struct.new(
      :name,
      :provider_resource_id,
      :namespace)
      SENSITIVE = []
      include Aws::Structure
    end

    # Capabilities for GitLab repositories.
    #
    # @!attribute [rw] remediate_code
    #   Create merge requests with automated fixes.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestGitLabResourceCapabilities AWS API Documentation
    #
    class PentestGitLabResourceCapabilities < Struct.new(
      :remediate_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an integrated repository.
    #
    # @!attribute [rw] integration_id
    #   Integration identifier.
    #   @return [String]
    #
    # @!attribute [rw] provider_resource_id
    #   External provider resource identifier, e.g., Github repository
    #   identifier.
    #   @return [String]
    #
    # @!attribute [rw] branch
    #   An optional override for the repository branch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestIntegratedRepository AWS API Documentation
    #
    class PentestIntegratedRepository < Struct.new(
      :integration_id,
      :provider_resource_id,
      :branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # A resource from a third-party provider. Set exactly one member, for
    # the provider of the resource.
    #
    # @note PentestIntegratedResource is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] github_repository
    #   The GitHub repository resource information.
    #   @return [Types::PentestGitHubRepositoryResource]
    #
    # @!attribute [rw] gitlab_repository
    #   The GitLab repository resource information.
    #   @return [Types::PentestGitLabRepositoryResource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestIntegratedResource AWS API Documentation
    #
    class PentestIntegratedResource < Struct.new(
      :github_repository,
      :gitlab_repository,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GithubRepository < PentestIntegratedResource; end
      class GitlabRepository < PentestIntegratedResource; end
      class Unknown < PentestIntegratedResource; end
    end

    # A resource to integrate, with the capabilities to enable for it.
    #
    # @!attribute [rw] resource
    #   Configuration of the resource.
    #   @return [Types::PentestIntegratedResource]
    #
    # @!attribute [rw] capabilities
    #   Provider-specific capabilities for the resource.
    #   @return [Types::PentestProviderResourceCapabilities]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestIntegratedResourceInputItem AWS API Documentation
    #
    class PentestIntegratedResourceInputItem < Struct.new(
      :resource,
      :capabilities)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provider-specific metadata about an integrated resource. Exactly one
    # member is set.
    #
    # @note PentestIntegratedResourceMetadata is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PentestIntegratedResourceMetadata corresponding to the set member.
    #
    # @!attribute [rw] github_repository
    #   The GitHub repository metadata.
    #   @return [Types::PentestGitHubRepositoryMetadata]
    #
    # @!attribute [rw] gitlab_repository
    #   The GitLab repository metadata.
    #   @return [Types::PentestGitLabRepositoryMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestIntegratedResourceMetadata AWS API Documentation
    #
    class PentestIntegratedResourceMetadata < Struct.new(
      :github_repository,
      :gitlab_repository,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GithubRepository < PentestIntegratedResourceMetadata; end
      class GitlabRepository < PentestIntegratedResourceMetadata; end
      class Unknown < PentestIntegratedResourceMetadata; end
    end

    # Summary information about an integrated resource.
    #
    # @!attribute [rw] integration_id
    #   The unique identifier of the integration that provides access to the
    #   resource.
    #   @return [String]
    #
    # @!attribute [rw] resource
    #   The metadata for the integrated resource.
    #   @return [Types::PentestIntegratedResourceMetadata]
    #
    # @!attribute [rw] capabilities
    #   The capabilities enabled for the integrated resource.
    #   @return [Types::PentestProviderResourceCapabilities]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestIntegratedResourceSummary AWS API Documentation
    #
    class PentestIntegratedResourceSummary < Struct.new(
      :integration_id,
      :resource,
      :capabilities)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a pentest job.
    #
    # @!attribute [rw] endpoints
    #   List of web application endpoints to test.
    #   @return [Array<Types::PentestEndpoint>]
    #
    # @!attribute [rw] actors
    #   List of actors that interact with the system.
    #   @return [Array<Types::PentestActor>]
    #
    # @!attribute [rw] documents
    #   List of documents providing context for testing.
    #   @return [Array<Types::PentestDocumentInfo>]
    #
    # @!attribute [rw] source_code
    #   List of source code repositories for static analysis.
    #   @return [Array<Types::PentestSourceCodeRepository>]
    #
    # @!attribute [rw] execution_context
    #   A list of execution context messages associated with the pentest
    #   job.
    #   @return [Array<Types::PentestExecutionContext>]
    #
    # @!attribute [rw] trusted_ca_certificates
    #   Trust anchors for validating target endpoint TLS certificates, for
    #   endpoints served by a private/internal CA, an intermediate CA, or a
    #   self-signed certificate.
    #   @return [Array<Types::PentestTrustedCaCertificate>]
    #
    # @!attribute [rw] client_certificates
    #   Client certificates for mTLS authentication to target hosts.
    #   @return [Array<Types::PentestClientCertificate>]
    #
    # @!attribute [rw] steps
    #   List of execution steps for the pentest job.
    #   @return [Array<Types::PentestStep>]
    #
    # @!attribute [rw] pentest_job_id
    #   Unique identifier of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest job was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] title
    #   Title or name of the penetration test.
    #   @return [String]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest job.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_role
    #   Service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest job logs are
    #   stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] vpc_config
    #   VPC configuration that the security testing environment accesses.
    #   @return [Types::PentestVpcConfig]
    #
    # @!attribute [rw] network_traffic_config
    #   Configuration for network traffic filtering.
    #   @return [Types::PentestNetworkTrafficConfig]
    #
    # @!attribute [rw] overview
    #   Overview or description of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] error_information
    #   Error information regarding the pentest job.
    #   @return [Types::PentestErrorInformation]
    #
    # @!attribute [rw] integrated_repositories
    #   List of integrated code repositories.
    #   @return [Array<Types::PentestIntegratedRepository>]
    #
    # @!attribute [rw] code_remediation_strategy
    #   Strategy for code remediation on findings.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable hours for the pentest job.
    #   @return [Float]
    #
    # @!attribute [rw] disable_managed_skills
    #   List of managed skills to disable for this pentest job.
    #   @return [Array<String>]
    #
    # @!attribute [rw] job_type
    #   Type of pentest job execution (FULL or REVALIDATION). Defaults to
    #   FULL.
    #   @return [String]
    #
    # @!attribute [rw] selected_finding_ids
    #   List of finding IDs to revalidate. Required when jobType is
    #   REVALIDATION.
    #   @return [Array<String>]
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   Identifier of the threat model run this pentest job triggered.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestJob AWS API Documentation
    #
    class PentestJob < Struct.new(
      :endpoints,
      :actors,
      :documents,
      :source_code,
      :execution_context,
      :trusted_ca_certificates,
      :client_certificates,
      :steps,
      :pentest_job_id,
      :pentest_id,
      :status,
      :created_at,
      :updated_at,
      :title,
      :exclude_risk_types,
      :service_role,
      :log_config,
      :vpc_config,
      :network_traffic_config,
      :overview,
      :error_information,
      :integrated_repositories,
      :code_remediation_strategy,
      :clean_up_strategy,
      :max_task_hours,
      :disable_managed_skills,
      :job_type,
      :selected_finding_ids,
      :pentest_threat_model_run_id)
      SENSITIVE = [:trusted_ca_certificates, :overview]
      include Aws::Structure
    end

    # Summary information for a pentest job.
    #
    # @!attribute [rw] pentest_job_id
    #   Unique identifier of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title or name of the penetration test.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest job was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] job_type
    #   Type of pentest job execution.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestJobSummary AWS API Documentation
    #
    class PentestJobSummary < Struct.new(
      :pentest_job_id,
      :pentest_id,
      :title,
      :status,
      :created_at,
      :updated_at,
      :job_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Location information for execution logs.
    #
    # @!attribute [rw] log_type
    #   Type of log storage.
    #   @return [String]
    #
    # @!attribute [rw] cloud_watch_log
    #   CloudWatch log information if logs are stored in CloudWatch.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestLogLocation AWS API Documentation
    #
    class PentestLogLocation < Struct.new(
      :log_type,
      :cloud_watch_log)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for network traffic filtering.
    #
    # @!attribute [rw] rules
    #   The list of network traffic rules that control which URLs are
    #   allowed or denied during testing.
    #   @return [Array<Types::PentestNetworkTrafficRule>]
    #
    # @!attribute [rw] custom_headers
    #   The list of custom HTTP headers to include in network traffic during
    #   testing.
    #   @return [Array<Types::PentestCustomHeader>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestNetworkTrafficConfig AWS API Documentation
    #
    class PentestNetworkTrafficConfig < Struct.new(
      :rules,
      :custom_headers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Network traffic filtering rules.
    #
    # @!attribute [rw] effect
    #   Action to take when the rule matches.
    #   @return [String]
    #
    # @!attribute [rw] pattern
    #   Pattern to match against.
    #   @return [String]
    #
    # @!attribute [rw] network_traffic_rule_type
    #   Type of network traffic rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestNetworkTrafficRule AWS API Documentation
    #
    class PentestNetworkTrafficRule < Struct.new(
      :effect,
      :pattern,
      :network_traffic_rule_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provider-specific capabilities for integrated resources.
    #
    # @note PentestProviderResourceCapabilities is a union - when making an API calls you must set exactly one of the members.
    #
    # @note PentestProviderResourceCapabilities is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PentestProviderResourceCapabilities corresponding to the set member.
    #
    # @!attribute [rw] github
    #   The capabilities of a GitHub repository.
    #   @return [Types::PentestGitHubResourceCapabilities]
    #
    # @!attribute [rw] gitlab
    #   The capabilities of a GitLab project.
    #   @return [Types::PentestGitLabResourceCapabilities]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestProviderResourceCapabilities AWS API Documentation
    #
    class PentestProviderResourceCapabilities < Struct.new(
      :github,
      :gitlab,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Github < PentestProviderResourceCapabilities; end
      class Gitlab < PentestProviderResourceCapabilities; end
      class Unknown < PentestProviderResourceCapabilities; end
    end

    # Information about a source code repository for static analysis.
    #
    # @!attribute [rw] s3_location
    #   S3 storage location of the repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestSourceCodeRepository AWS API Documentation
    #
    class PentestSourceCodeRepository < Struct.new(
      :s3_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a single step in pentest job execution.
    #
    # @!attribute [rw] name
    #   Name of the execution step.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the step.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the step was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the step was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestStep AWS API Documentation
    #
    class PentestStep < Struct.new(
      :name,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a penetration test.
    #
    # @!attribute [rw] pentest_id
    #   Unique identifier for the pentest.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment the pentest is in.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title or name of the penetration test.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestSummary AWS API Documentation
    #
    class PentestSummary < Struct.new(
      :pentest_id,
      :environment_id,
      :title,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a specific security testing task within a penetration test.
    #
    # @!attribute [rw] categories
    #   List of categories associated with this task.
    #   @return [Array<Types::PentestCategory>]
    #
    # @!attribute [rw] task_id
    #   Unique identifier for the task.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job that ran this task.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title or name of the task.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Detailed description of the task's purpose and scope.
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Type of security risk this task is designed to test.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the task was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] execution_status
    #   Current status of the task execution.
    #   @return [String]
    #
    # @!attribute [rw] logs_location
    #   Location of execution logs for auditing and review.
    #   @return [Types::PentestLogLocation]
    #
    # @!attribute [rw] task_hours
    #   Active work hours for the task.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestTask AWS API Documentation
    #
    class PentestTask < Struct.new(
      :categories,
      :task_id,
      :environment_id,
      :pentest_id,
      :pentest_job_id,
      :title,
      :description,
      :risk_type,
      :created_at,
      :updated_at,
      :execution_status,
      :logs_location,
      :task_hours)
      SENSITIVE = [:description]
      include Aws::Structure
    end

    # Summary information for a security testing task.
    #
    # @!attribute [rw] task_id
    #   Unique identifier for the task.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the parent penetration test.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job that ran this task.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title or name of the task.
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Type of security risk this task is designed to test.
    #   @return [String]
    #
    # @!attribute [rw] execution_status
    #   Current status of the task execution.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the task was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the task was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] task_hours
    #   Active work hours for the task.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestTaskSummary AWS API Documentation
    #
    class PentestTaskSummary < Struct.new(
      :task_id,
      :pentest_id,
      :pentest_job_id,
      :environment_id,
      :title,
      :risk_type,
      :execution_status,
      :created_at,
      :updated_at,
      :task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # A threat identified by a pentest threat model run.
    #
    # @!attribute [rw] threat_id
    #   The unique identifier of the threat.
    #   @return [String]
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   The unique identifier of the pentest threat model run that produced
    #   the threat.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A short title summarizing the threat.
    #   @return [String]
    #
    # @!attribute [rw] statement
    #   The natural-language threat statement.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the threat.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the threat.
    #   @return [String]
    #
    # @!attribute [rw] threat_source
    #   The actor or origin of the threat.
    #   @return [String]
    #
    # @!attribute [rw] prerequisites
    #   The conditions required for the threat to be exploitable.
    #   @return [String]
    #
    # @!attribute [rw] threat_action
    #   What the threat source can do.
    #   @return [String]
    #
    # @!attribute [rw] threat_impact
    #   The direct consequence of the threat action.
    #   @return [String]
    #
    # @!attribute [rw] impacted_assets
    #   The specific assets affected by the threat.
    #   @return [Array<String>]
    #
    # @!attribute [rw] anchor
    #   The data flow diagram element this threat is anchored to.
    #   @return [Types::PentestThreatAnchorShape]
    #
    # @!attribute [rw] evidence
    #   The source code files supporting the threat.
    #   @return [Array<Types::PentestThreatEvidenceShape>]
    #
    # @!attribute [rw] stride
    #   The STRIDE categories applicable to this threat.
    #   @return [Array<String>]
    #
    # @!attribute [rw] recommendation
    #   The recommended mitigation guidance for this threat.
    #   @return [String]
    #
    # @!attribute [rw] created_by
    #   Whether a customer or the service created the threat.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time the threat was created, in UTC format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time the threat was last updated, in UTC format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreat AWS API Documentation
    #
    class PentestThreat < Struct.new(
      :threat_id,
      :pentest_threat_model_run_id,
      :title,
      :statement,
      :severity,
      :status,
      :threat_source,
      :prerequisites,
      :threat_action,
      :threat_impact,
      :impacted_assets,
      :anchor,
      :evidence,
      :stride,
      :recommendation,
      :created_by,
      :created_at,
      :updated_at)
      SENSITIVE = [:statement, :threat_source, :prerequisites, :threat_action, :threat_impact, :impacted_assets, :recommendation]
      include Aws::Structure
    end

    # The data flow diagram element that a threat is anchored to.
    #
    # @!attribute [rw] kind
    #   The kind of data flow diagram element.
    #   @return [String]
    #
    # @!attribute [rw] id
    #   The identifier of the data flow diagram element.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreatAnchorShape AWS API Documentation
    #
    class PentestThreatAnchorShape < Struct.new(
      :kind,
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A source code file that supports a threat.
    #
    # @!attribute [rw] package_id
    #   The package identifier containing the evidence file.
    #   @return [String]
    #
    # @!attribute [rw] path
    #   A short statement citing the files that support the threat.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreatEvidenceShape AWS API Documentation
    #
    class PentestThreatEvidenceShape < Struct.new(
      :package_id,
      :path)
      SENSITIVE = [:path]
      include Aws::Structure
    end

    # A pentest threat model run, which identifies the threats to the
    # application under test.
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   The unique identifier of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   The unique identifier of the pentest that the threat model run
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment the threat model run is in.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time the pentest threat model run was created, in UTC
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time the pentest threat model run was last updated, in
    #   UTC format.
    #   @return [Time]
    #
    # @!attribute [rw] execution_start_time
    #   The date and time the pentest threat model run execution started, in
    #   UTC format.
    #   @return [Time]
    #
    # @!attribute [rw] execution_end_time
    #   The date and time the pentest threat model run execution ended, in
    #   UTC format.
    #   @return [Time]
    #
    # @!attribute [rw] source_code
    #   List of source code repositories for threat modeling.
    #   @return [Array<Types::PentestSourceCodeRepository>]
    #
    # @!attribute [rw] integrated_repositories
    #   List of integrated code repositories for threat modeling.
    #   @return [Array<Types::PentestIntegratedRepository>]
    #
    # @!attribute [rw] documents
    #   List of documents used for threat modeling.
    #   @return [Array<Types::PentestDocumentInfo>]
    #
    # @!attribute [rw] error_information
    #   Details of why the pentest threat model run ended without
    #   completing.
    #   @return [Types::PentestErrorInformation]
    #
    # @!attribute [rw] system_overview
    #   System overview generated during threat modeling.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreatModelRun AWS API Documentation
    #
    class PentestThreatModelRun < Struct.new(
      :pentest_threat_model_run_id,
      :pentest_id,
      :environment_id,
      :title,
      :status,
      :created_at,
      :updated_at,
      :execution_start_time,
      :execution_end_time,
      :source_code,
      :integrated_repositories,
      :documents,
      :error_information,
      :system_overview)
      SENSITIVE = [:system_overview]
      include Aws::Structure
    end

    # Summary information about a pentest threat model run.
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   The unique identifier of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   The unique identifier of the pentest that the threat model run
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment the threat model run is in.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time the pentest threat model run was created, in UTC
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time the pentest threat model run was last updated, in
    #   UTC format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreatModelRunSummary AWS API Documentation
    #
    class PentestThreatModelRunSummary < Struct.new(
      :pentest_threat_model_run_id,
      :pentest_id,
      :environment_id,
      :title,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a threat.
    #
    # @!attribute [rw] threat_id
    #   The unique identifier of the threat.
    #   @return [String]
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   The unique identifier of the pentest threat model run that produced
    #   the threat.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A short title summarizing the threat.
    #   @return [String]
    #
    # @!attribute [rw] statement
    #   The natural-language threat statement.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   The severity of the threat.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the threat.
    #   @return [String]
    #
    # @!attribute [rw] stride
    #   The STRIDE categories applicable to this threat.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_by
    #   Whether a customer or the service created the threat.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time the threat was created, in UTC format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The date and time the threat was last updated, in UTC format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestThreatSummary AWS API Documentation
    #
    class PentestThreatSummary < Struct.new(
      :threat_id,
      :pentest_threat_model_run_id,
      :title,
      :statement,
      :severity,
      :status,
      :stride,
      :created_by,
      :created_at,
      :updated_at)
      SENSITIVE = [:statement]
      include Aws::Structure
    end

    # Trust anchor used when validating a target endpoint's TLS
    # certificate.
    #
    # @!attribute [rw] source
    #   Where to read the certificate from.
    #   @return [Types::PentestCaCertificateSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestTrustedCaCertificate AWS API Documentation
    #
    class PentestTrustedCaCertificate < Struct.new(
      :source)
      SENSITIVE = []
      include Aws::Structure
    end

    # Verification script metadata for reproducing a finding.
    #
    # @!attribute [rw] script_type
    #   Type of script: python or bash.
    #   @return [String]
    #
    # @!attribute [rw] script_url
    #   Script URL.
    #   @return [String]
    #
    # @!attribute [rw] instructions
    #   Instructions for running the script.
    #   @return [String]
    #
    # @!attribute [rw] env_vars
    #   Environment variables required to run the script (redacted values).
    #   @return [Array<Types::PentestVerificationScriptEnvVar>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestVerificationScript AWS API Documentation
    #
    class PentestVerificationScript < Struct.new(
      :script_type,
      :script_url,
      :instructions,
      :env_vars)
      SENSITIVE = [:script_url, :instructions]
      include Aws::Structure
    end

    # Environment variable for a verification script.
    #
    # @!attribute [rw] name
    #   Environment variable name.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Environment variable value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestVerificationScriptEnvVar AWS API Documentation
    #
    class PentestVerificationScriptEnvVar < Struct.new(
      :name,
      :value)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # Customer VPC configuration that the security testing environment
    # accesses.
    #
    # @!attribute [rw] vpc_arn
    #   ARN of the customer VPC.
    #   @return [String]
    #
    # @!attribute [rw] security_group_arns
    #   List of security group ARNs in the customer VPC.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_arns
    #   List of subnet ARNs in the customer VPC.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestVpc AWS API Documentation
    #
    class PentestVpc < Struct.new(
      :vpc_arn,
      :security_group_arns,
      :subnet_arns)
      SENSITIVE = []
      include Aws::Structure
    end

    # Customer VPC configuration that the security testing environment
    # accesses.
    #
    # @!attribute [rw] vpc_arn
    #   ARN of the customer VPC.
    #   @return [String]
    #
    # @!attribute [rw] security_group_arns
    #   List of security group ARNs in the customer VPC.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_arns
    #   List of subnet ARNs in the customer VPC.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PentestVpcConfig AWS API Documentation
    #
    class PentestVpcConfig < Struct.new(
      :vpc_arn,
      :security_group_arns,
      :subnet_arns)
      SENSITIVE = []
      include Aws::Structure
    end

    # Validation's result for one finding within a multi-finding bundle.
    #
    # @!attribute [rw] finding_id
    #   The identifier of the finding.
    #   @return [String]
    #
    # @!attribute [rw] exploitable
    #   The exploitable.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Float]
    #
    # @!attribute [rw] flow_verdicts
    #   The flow Verdicts.
    #   @return [Array<Types::FlowVerdict>]
    #
    # @!attribute [rw] reasoning_chain
    #   The reasoning Chain.
    #   @return [Array<Types::ReasoningStep>]
    #
    # @!attribute [rw] exploit_artifact
    #   A concrete exploit payload and the effect validation observed from
    #   it.
    #   @return [Types::ValidationExploitArtifact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PerFindingResult AWS API Documentation
    #
    class PerFindingResult < Struct.new(
      :finding_id,
      :exploitable,
      :confidence,
      :flow_verdicts,
      :reasoning_chain,
      :exploit_artifact)
      SENSITIVE = []
      include Aws::Structure
    end

    # Evidence that a policy exception applied to the decision.
    #
    # @!attribute [rw] exception_arn
    #   The ARN of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] policy_arn
    #   The ARN of the policy that the exception applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule_ids
    #   The IDs of the rules that the exception suppressed.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PolicyExceptionEvidence AWS API Documentation
    #
    class PolicyExceptionEvidence < Struct.new(
      :exception_arn,
      :policy_arn,
      :rule_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata returned by ListSupplyChainPolicyExceptions. Use
    # GetSupplyChainPolicyException to retrieve package scope and
    # justification.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] policy_arn
    #   The ARN of the policy that the exception applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule_ids
    #   The IDs of the rules that the exception suppresses.
    #   @return [Array<String>]
    #
    # @!attribute [rw] status
    #   Computed from expiresAt at read time.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time the policy exception expires.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The time the policy exception was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy exception was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PolicyExceptionSummary AWS API Documentation
    #
    class PolicyExceptionSummary < Struct.new(
      :id,
      :arn,
      :name,
      :policy_arn,
      :rule_ids,
      :status,
      :expires_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # One customer-owned or service-managed policy returned by the list
    # operation.
    #
    # @note PolicyListEntry is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PolicyListEntry corresponding to the set member.
    #
    # @!attribute [rw] policy
    #   A customer-managed policy.
    #   @return [Types::PolicySummary]
    #
    # @!attribute [rw] managed_policy
    #   A service-managed policy.
    #   @return [Types::ManagedPolicySummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PolicyListEntry AWS API Documentation
    #
    class PolicyListEntry < Struct.new(
      :policy,
      :managed_policy,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Policy < PolicyListEntry; end
      class ManagedPolicy < PolicyListEntry; end
      class Unknown < PolicyListEntry; end
    end

    # Evidence that a rule in one of your policies matched the package.
    #
    # @!attribute [rw] policy_arn
    #   The ARN of the policy.
    #   @return [String]
    #
    # @!attribute [rw] rule_id
    #   The ID of the rule that matched.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_mode
    #   The enforcement mode of the rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PolicyRuleMatchEvidence AWS API Documentation
    #
    class PolicyRuleMatchEvidence < Struct.new(
      :policy_arn,
      :rule_id,
      :enforcement_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata returned by ListSupplyChainPolicies. Use GetSupplyChainPolicy
    # to retrieve rules and description.
    #
    # @!attribute [rw] id
    #   The ID of the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_type
    #   Identifies this entry as a customer-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The display name of the policy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the policy was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PolicySummary AWS API Documentation
    #
    class PolicySummary < Struct.new(
      :id,
      :policy_type,
      :arn,
      :name,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # One producer's conclusion about one subject on one scoring dimension.
    #
    # @!attribute [rw] subject_ref
    #   The subject Ref.
    #   @return [String]
    #
    # @!attribute [rw] dimension
    #   The dimension.
    #   @return [String]
    #
    # @!attribute [rw] signal_strength
    #   The signal Strength.
    #   @return [String]
    #
    # @!attribute [rw] conclusion
    #   The conclusion.
    #   @return [String]
    #
    # @!attribute [rw] producer_id
    #   The identifier of the producer.
    #   @return [String]
    #
    # @!attribute [rw] producer_version
    #   The producer Version.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Float]
    #
    # @!attribute [rw] confidence_reasoning
    #   A producer's structured rationale for a signal's confidence.
    #   @return [Types::SignalConfidenceReasoning]
    #
    # @!attribute [rw] computed
    #   Deterministic values the producer computed from its assessment, as
    #   distinct from the assessment itself.
    #   @return [Types::SignalComputation]
    #
    # @!attribute [rw] preconditions
    #   The four preconditions a likelihood signal assessed.
    #   @return [Types::SignalPreconditions]
    #
    # @!attribute [rw] impact_dimensions
    #   The three impact dimensions an impact signal assessed. The computed
    #   impact band is derived from attackerGains and blastRadius, then
    #   shifted by targetValue.
    #   @return [Types::SignalImpactDimensions]
    #
    # @!attribute [rw] exploitability
    #   What validation established about exploitability, as summarized onto
    #   the scoring signal derived from it.
    #   @return [Types::SignalExploitability]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PrevalidationSignal AWS API Documentation
    #
    class PrevalidationSignal < Struct.new(
      :subject_ref,
      :dimension,
      :signal_strength,
      :conclusion,
      :producer_id,
      :producer_version,
      :confidence,
      :confidence_reasoning,
      :computed,
      :preconditions,
      :impact_dimensions,
      :exploitability)
      SENSITIVE = []
      include Aws::Structure
    end

    # Projected content for an EVIDENCE artifact carrying prioritization's
    # prevalidation signals.
    #
    # @!attribute [rw] produced_by
    #   The produced By.
    #   @return [String]
    #
    # @!attribute [rw] signals
    #   The signals.
    #   @return [Array<Types::PrevalidationSignal>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PrevalidationSignalsBody AWS API Documentation
    #
    class PrevalidationSignalsBody < Struct.new(
      :produced_by,
      :signals)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provider-specific configuration for a Continuum integration. Exactly
    # one member is set.
    #
    # @note ProviderConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] github
    #   Configuration for a GitHub.com integration. Authorize it with either
    #   an OAuth authorization code or an organization owner's access
    #   token.
    #   @return [Types::GitHubConfiguration]
    #
    # @!attribute [rw] gitlab
    #   Configuration for a GitLab integration using a pasted access token.
    #   @return [Types::GitLabConfiguration]
    #
    # @!attribute [rw] s3
    #   Configuration for a customer-managed S3 integration.
    #   @return [Types::S3Configuration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ProviderConfiguration AWS API Documentation
    #
    class ProviderConfiguration < Struct.new(
      :github,
      :gitlab,
      :s3,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Github < ProviderConfiguration; end
      class Gitlab < ProviderConfiguration; end
      class S3 < ProviderConfiguration; end
      class Unknown < ProviderConfiguration; end
    end

    # Provider-specific details for an integration. Only one member will be
    # present.
    #
    # @note ProviderDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ProviderDetails corresponding to the set member.
    #
    # @!attribute [rw] github
    #   Details for a GitHub.com integration.
    #   @return [Types::GitHubDetails]
    #
    # @!attribute [rw] gitlab
    #   Details for a GitLab integration.
    #   @return [Types::GitLabDetails]
    #
    # @!attribute [rw] s3
    #   Public details for a customer-managed S3 integration. The sensitive
    #   external ID is intentionally omitted.
    #   @return [Types::S3Details]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ProviderDetails AWS API Documentation
    #
    class ProviderDetails < Struct.new(
      :github,
      :gitlab,
      :s3,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Github < ProviderDetails; end
      class Gitlab < ProviderDetails; end
      class S3 < ProviderDetails; end
      class Unknown < ProviderDetails; end
    end

    # Specifies the resource and its new policy.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The resource policy document to attach.
    #
    #   The following example policy allows the specified AWS account (the
    #   environment account) to call
    #   `continuum:GetCollectorDataAccessAuthorization` on the collector
    #   identified by the resource ARN. This authorizes cross-account
    #   collector data access.
    #   @return [String]
    #
    # @!attribute [rw] expected_revision_id
    #   The identifier of the expected Revision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PutResourcePolicyInput AWS API Documentation
    #
    class PutResourcePolicyInput < Struct.new(
      :arn,
      :policy,
      :expected_revision_id)
      SENSITIVE = [:policy]
      include Aws::Structure
    end

    # Contains the stored resource policy.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The policy.
    #   @return [String]
    #
    # @!attribute [rw] revision_id
    #   The identifier of the revision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/PutResourcePolicyOutput AWS API Documentation
    #
    class PutResourcePolicyOutput < Struct.new(
      :arn,
      :policy,
      :revision_id)
      SENSITIVE = [:policy]
      include Aws::Structure
    end

    # One step in the validation agent's reasoning chain.
    #
    # @!attribute [rw] step
    #   The step.
    #   @return [Integer]
    #
    # @!attribute [rw] claim
    #   The claim.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   The confidence.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ReasoningStep AWS API Documentation
    #
    class ReasoningStep < Struct.new(
      :step,
      :claim,
      :source,
      :confidence)
      SENSITIVE = []
      include Aws::Structure
    end

    # Projected content for a REMEDIATION\_PROPOSAL artifact: the patch the
    # remediation agent produced, with the descriptors needed to apply and
    # verify it.
    #
    # @!attribute [rw] patch
    #   The patch.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format.
    #   @return [String]
    #
    # @!attribute [rw] filename
    #   The filename.
    #   @return [String]
    #
    # @!attribute [rw] patch_sha_256
    #   The patch Sha256.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/RemediationProposalBody AWS API Documentation
    #
    class RemediationProposalBody < Struct.new(
      :patch,
      :format,
      :filename,
      :patch_sha_256)
      SENSITIVE = []
      include Aws::Structure
    end

    # The remove Kubernetes Cluster Role.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/RemoveKubernetesClusterRole AWS API Documentation
    #
    class RemoveKubernetesClusterRole < Aws::EmptyStructure; end

    # The resource you requested doesn't exist. Check the identifier and
    # try again.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single deny rule. The rule matches a package when all of its
    # conditions are true. When several rules match, the strongest
    # enforcement mode wins.
    #
    # @!attribute [rw] rule_id
    #   The identifier of the rule, unique within the policy. Policy
    #   exceptions and decision evidence refer to rules by this ID.
    #   @return [String]
    #
    # @!attribute [rw] enforcement_mode
    #   What happens when the rule matches. ENFORCE denies the package.
    #   AUDIT records the match and allows the package.
    #   @return [String]
    #
    # @!attribute [rw] deny_when
    #   The conditions that must all be true for the rule to match.
    #   @return [Types::DenyWhen]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/Rule AWS API Documentation
    #
    class Rule < Struct.new(
      :rule_id,
      :enforcement_mode,
      :deny_when)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for a customer-managed S3 integration.
    #
    # @!attribute [rw] bucket
    #   The bucket.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the role.
    #   @return [String]
    #
    # @!attribute [rw] external_id
    #   The identifier of the external.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/S3Configuration AWS API Documentation
    #
    class S3Configuration < Struct.new(
      :bucket,
      :role_arn,
      :external_id)
      SENSITIVE = [:external_id]
      include Aws::Structure
    end

    # Public details for a customer-managed S3 integration. The sensitive
    # external ID is intentionally omitted.
    #
    # @!attribute [rw] bucket
    #   The bucket.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the role.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/S3Details AWS API Documentation
    #
    class S3Details < Struct.new(
      :bucket,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The s3 Target.
    #
    # @!attribute [rw] bucket
    #   The bucket.
    #   @return [String]
    #
    # @!attribute [rw] key
    #   The key.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/S3Target AWS API Documentation
    #
    class S3Target < Struct.new(
      :bucket,
      :key,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would exceed a service quota. Request a quota increase or
    # reduce your usage, then try again.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   Code identifying the quota that would be exceeded.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Code identifying the service that owns the quota.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :quota_code,
      :service_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The assessed access-level precondition with the basis behind it.
    #
    # @!attribute [rw] value
    #   The value.
    #   @return [String]
    #
    # @!attribute [rw] basis
    #   The basis.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason.
    #   @return [String]
    #
    # @!attribute [rw] missing_info
    #   The missing Info.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalAccessPrecondition AWS API Documentation
    #
    class SignalAccessPrecondition < Struct.new(
      :value,
      :basis,
      :reason,
      :missing_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # The assessed attacker-gains dimension with the basis behind it.
    #
    # @!attribute [rw] value
    #   The value.
    #   @return [String]
    #
    # @!attribute [rw] basis
    #   The basis.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason.
    #   @return [String]
    #
    # @!attribute [rw] missing_info
    #   The missing Info.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalAttackerGainsDimension AWS API Documentation
    #
    class SignalAttackerGainsDimension < Struct.new(
      :value,
      :basis,
      :reason,
      :missing_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # The assessed blast-radius dimension with the basis behind it.
    #
    # @!attribute [rw] value
    #   The value.
    #   @return [String]
    #
    # @!attribute [rw] basis
    #   The basis.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason.
    #   @return [String]
    #
    # @!attribute [rw] missing_info
    #   The missing Info.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalBlastRadiusDimension AWS API Documentation
    #
    class SignalBlastRadiusDimension < Struct.new(
      :value,
      :basis,
      :reason,
      :missing_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # Deterministic values the producer computed from its assessment, as
    # distinct from the assessment itself.
    #
    # @!attribute [rw] likelihood_band
    #   The likelihood Band.
    #   @return [String]
    #
    # @!attribute [rw] impact_band
    #   The impact Band.
    #   @return [String]
    #
    # @!attribute [rw] barriers
    #   The barriers.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalComputation AWS API Documentation
    #
    class SignalComputation < Struct.new(
      :likelihood_band,
      :impact_band,
      :barriers)
      SENSITIVE = []
      include Aws::Structure
    end

    # A producer's structured rationale for a signal's confidence.
    #
    # @!attribute [rw] summary
    #   The summary.
    #   @return [String]
    #
    # @!attribute [rw] factors
    #   The factors.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalConfidenceReasoning AWS API Documentation
    #
    class SignalConfidenceReasoning < Struct.new(
      :summary,
      :factors)
      SENSITIVE = []
      include Aws::Structure
    end

    # What validation established about exploitability, as summarized onto
    # the scoring signal derived from it.
    #
    # @!attribute [rw] verdict
    #   The verdict.
    #   @return [String]
    #
    # @!attribute [rw] reached_crown_jewels
    #   The reached Crown Jewels.
    #   @return [Boolean]
    #
    # @!attribute [rw] highest_layer_reached
    #   The highest Layer Reached.
    #   @return [Integer]
    #
    # @!attribute [rw] confidence_tier
    #   The confidence Tier.
    #   @return [String]
    #
    # @!attribute [rw] scriptable
    #   The scriptable.
    #   @return [Boolean]
    #
    # @!attribute [rw] source_validation_artifact_id
    #   The identifier of the source Validation Artifact.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalExploitability AWS API Documentation
    #
    class SignalExploitability < Struct.new(
      :verdict,
      :reached_crown_jewels,
      :highest_layer_reached,
      :confidence_tier,
      :scriptable,
      :source_validation_artifact_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The three impact dimensions an impact signal assessed. The computed
    # impact band is derived from attackerGains and blastRadius, then
    # shifted by targetValue.
    #
    # @!attribute [rw] attacker_gains
    #   The assessed attacker-gains dimension with the basis behind it.
    #   @return [Types::SignalAttackerGainsDimension]
    #
    # @!attribute [rw] blast_radius
    #   The assessed blast-radius dimension with the basis behind it.
    #   @return [Types::SignalBlastRadiusDimension]
    #
    # @!attribute [rw] target_value
    #   The assessed target-value dimension with the basis behind it.
    #   @return [Types::SignalTargetValueDimension]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalImpactDimensions AWS API Documentation
    #
    class SignalImpactDimensions < Struct.new(
      :attacker_gains,
      :blast_radius,
      :target_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # One assessed precondition with the basis behind it.
    #
    # @!attribute [rw] value
    #   The value.
    #   @return [Boolean]
    #
    # @!attribute [rw] basis
    #   The basis.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason.
    #   @return [String]
    #
    # @!attribute [rw] missing_info
    #   The missing Info.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalPrecondition AWS API Documentation
    #
    class SignalPrecondition < Struct.new(
      :value,
      :basis,
      :reason,
      :missing_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # The four preconditions a likelihood signal assessed.
    #
    # @!attribute [rw] reachable_from_attacker
    #   One assessed precondition with the basis behind it.
    #   @return [Types::SignalPrecondition]
    #
    # @!attribute [rw] configuration_needed
    #   One assessed precondition with the basis behind it.
    #   @return [Types::SignalPrecondition]
    #
    # @!attribute [rw] access_level
    #   The assessed access-level precondition with the basis behind it.
    #   @return [Types::SignalAccessPrecondition]
    #
    # @!attribute [rw] user_interaction_required
    #   One assessed precondition with the basis behind it.
    #   @return [Types::SignalPrecondition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalPreconditions AWS API Documentation
    #
    class SignalPreconditions < Struct.new(
      :reachable_from_attacker,
      :configuration_needed,
      :access_level,
      :user_interaction_required)
      SENSITIVE = []
      include Aws::Structure
    end

    # The assessed target-value dimension with the basis behind it.
    #
    # @!attribute [rw] value
    #   The value.
    #   @return [String]
    #
    # @!attribute [rw] basis
    #   The basis.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason.
    #   @return [String]
    #
    # @!attribute [rw] missing_info
    #   The missing Info.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SignalTargetValueDimension AWS API Documentation
    #
    class SignalTargetValueDimension < Struct.new(
      :value,
      :basis,
      :reason,
      :missing_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the provider to authorize and, optionally, the name the new
    # integration will use.
    #
    # @!attribute [rw] provider_type
    #   Provider to authorize.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartIntegrationAuthorizationInput AWS API Documentation
    #
    class StartIntegrationAuthorizationInput < Struct.new(
      :provider_type,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the values to send to the provider's authorization endpoint.
    #
    # @!attribute [rw] state
    #   An opaque OAuth `state` value that binds the authorization callback
    #   to the request that started it.
    #   @return [String]
    #
    # @!attribute [rw] code_challenge
    #   PKCE code challenge to send as the OAuth `code_challenge` parameter.
    #   @return [String]
    #
    # @!attribute [rw] code_challenge_method
    #   The code Challenge Method.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   Time after which CreateIntegration no longer accepts this
    #   authorization. Uses the same date-time wire format as every other
    #   Continuum integration timestamp.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartIntegrationAuthorizationOutput AWS API Documentation
    #
    class StartIntegrationAuthorizationOutput < Struct.new(
      :state,
      :code_challenge,
      :code_challenge_method,
      :expires_at)
      SENSITIVE = [:state]
      include Aws::Structure
    end

    # Input for the StartPentestCodeRemediation operation.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job to start code remediation for.
    #   @return [String]
    #
    # @!attribute [rw] finding_ids
    #   Identifiers of the findings to start code remediation for.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestCodeRemediationInput AWS API Documentation
    #
    class StartPentestCodeRemediationInput < Struct.new(
      :environment_id,
      :pentest_job_id,
      :finding_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the StartPentestCodeRemediation operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestCodeRemediationOutput AWS API Documentation
    #
    class StartPentestCodeRemediationOutput < Aws::EmptyStructure; end

    # Input for starting the execution of a pentest.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest to execute.
    #   @return [String]
    #
    # @!attribute [rw] job_type
    #   Type of job execution. Defaults to FULL if not specified.
    #   @return [String]
    #
    # @!attribute [rw] selected_finding_ids
    #   List of finding IDs to revalidate. Required when jobType is
    #   REVALIDATION.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestJobInput AWS API Documentation
    #
    class StartPentestJobInput < Struct.new(
      :environment_id,
      :pentest_id,
      :job_type,
      :selected_finding_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the StartPentestJob operation.
    #
    # @!attribute [rw] title
    #   Title of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest job was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest job was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] pentest_id
    #   Unique identifier of the pentest.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Unique identifier of the pentest job.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestJobOutput AWS API Documentation
    #
    class StartPentestJobOutput < Struct.new(
      :title,
      :status,
      :created_at,
      :updated_at,
      :pentest_id,
      :pentest_job_id,
      :environment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for starting a pentest threat model run.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest to generate a threat model run for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestThreatModelRunInput AWS API Documentation
    #
    class StartPentestThreatModelRunInput < Struct.new(
      :environment_id,
      :pentest_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the StartPentestThreatModelRun operation.
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   Unique identifier of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Current status of the pentest threat model run.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest threat model run was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest threat model run was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StartPentestThreatModelRunOutput AWS API Documentation
    #
    class StartPentestThreatModelRunOutput < Struct.new(
      :pentest_threat_model_run_id,
      :pentest_id,
      :environment_id,
      :title,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for stopping the execution of a pentest.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_job_id
    #   Identifier of the pentest job to stop.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestJobInput AWS API Documentation
    #
    class StopPentestJobInput < Struct.new(
      :environment_id,
      :pentest_job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the StopPentestJob operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestJobOutput AWS API Documentation
    #
    class StopPentestJobOutput < Aws::EmptyStructure; end

    # Input for stopping a pentest threat model run.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] pentest_threat_model_run_id
    #   Unique identifier of the pentest threat model run to stop.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestThreatModelRunInput AWS API Documentation
    #
    class StopPentestThreatModelRunInput < Struct.new(
      :environment_id,
      :pentest_threat_model_run_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the StopPentestThreatModelRun operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/StopPentestThreatModelRunOutput AWS API Documentation
    #
    class StopPentestThreatModelRunOutput < Aws::EmptyStructure; end

    # A deny-only policy owned by one account in one Region. A policy holds
    # up to five rules, and each rule is evaluated on its own. A package is
    # denied when an ENFORCE rule matches it and no active policy exception
    # suppresses that rule.
    #
    # @!attribute [rw] name
    #   The display name of the policy.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the policy.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   The deny rules of the policy, from 1 to 5.
    #   @return [Array<Types::Rule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SupplyChainPolicy AWS API Documentation
    #
    class SupplyChainPolicy < Struct.new(
      :name,
      :description,
      :rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # Temporarily suppresses specific rules of exactly one referenced
    # customer or service-managed policy. An exception never produces an
    # allow decision.
    #
    # @!attribute [rw] name
    #   Customer-chosen display name.
    #   @return [String]
    #
    # @!attribute [rw] policy_arn
    #   The ARN of the policy that the exception applies to, either a
    #   customer-managed or a service-managed policy in the same account and
    #   Region.
    #   @return [String]
    #
    # @!attribute [rw] rule_ids
    #   The IDs of the rules in that policy to suppress.
    #   @return [Array<String>]
    #
    # @!attribute [rw] package
    #   The package that the exception applies to. Rules are suppressed only
    #   for packages that match this identity.
    #   @return [Types::PackageIdentity]
    #
    # @!attribute [rw] justification
    #   Why the exception is needed.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   Must be in the future and no later than 365 days after the exception
    #   was originally created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/SupplyChainPolicyException AWS API Documentation
    #
    class SupplyChainPolicyException < Struct.new(
      :name,
      :policy_arn,
      :rule_ids,
      :package,
      :justification,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add, as a map of tag keys to tag values.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # Represents an target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the target domain was registered.
    #   @return [Time]
    #
    # @!attribute [rw] verified_at
    #   Timestamp when the target domain was last successfully verified.
    #   @return [Time]
    #
    # @!attribute [rw] verification_status
    #   Current verification status of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Reason for the current target domain verification status.
    #   @return [String]
    #
    # @!attribute [rw] verification_details
    #   Verification details to verify registered target domain.
    #   @return [Types::TargetDomainVerificationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TargetDomain AWS API Documentation
    #
    class TargetDomain < Struct.new(
      :target_domain_id,
      :domain_name,
      :created_at,
      :verified_at,
      :verification_status,
      :verification_status_reason,
      :verification_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents dns txt verification details.
    #
    # @!attribute [rw] token
    #   Token used to verify domain ownership.
    #   @return [String]
    #
    # @!attribute [rw] dns_record_name
    #   Record name to be added in DNS for target domain.
    #   @return [String]
    #
    # @!attribute [rw] dns_record_type
    #   Type of record to be added in DNS for target domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TargetDomainDnsVerification AWS API Documentation
    #
    class TargetDomainDnsVerification < Struct.new(
      :token,
      :dns_record_name,
      :dns_record_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents http route verification details.
    #
    # @!attribute [rw] token
    #   Token used to verify domain ownership.
    #   @return [String]
    #
    # @!attribute [rw] route_path
    #   Route path where verification token should be placed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TargetDomainHttpVerification AWS API Documentation
    #
    class TargetDomainHttpVerification < Struct.new(
      :token,
      :route_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   Current verification status of the registered target domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TargetDomainSummary AWS API Documentation
    #
    class TargetDomainSummary < Struct.new(
      :target_domain_id,
      :domain_name,
      :verification_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Verification details to verify registered target domain.
    #
    # @!attribute [rw] method
    #   Type of domain ownership verification method.
    #   @return [String]
    #
    # @!attribute [rw] dns_txt
    #   Represents dns txt verification details.
    #   @return [Types::TargetDomainDnsVerification]
    #
    # @!attribute [rw] http_route
    #   Represents http route verification details.
    #   @return [Types::TargetDomainHttpVerification]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/TargetDomainVerificationDetails AWS API Documentation
    #
    class TargetDomainVerificationDetails < Struct.new(
      :method,
      :dns_txt,
      :http_route)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   Description of the throttling error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource to untag.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # The update Code Configuration.
    #
    # @!attribute [rw] source_configuration
    #   GA source configuration for code and customer-authored context.
    #   @return [Types::EnvironmentSourceConfiguration]
    #
    # @!attribute [rw] environment_configuration
    #   Environment-level operating policy.
    #   @return [Types::EnvironmentConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateCodeConfiguration AWS API Documentation
    #
    class UpdateCodeConfiguration < Struct.new(
      :source_configuration,
      :environment_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the mutable Collector properties. At least one property must
    # be supplied. k8ClusterRole models an atomic set-or-remove mutation, so
    # roleArn and externalId are replaced or removed together.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] kubernetes_cluster_role
    #   The kubernetes Cluster Role.
    #   @return [Types::KubernetesClusterRoleUpdate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateCollectorInput AWS API Documentation
    #
    class UpdateCollectorInput < Struct.new(
      :collector_id,
      :name,
      :kubernetes_cluster_role)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state of the updated Collector.
    #
    # @!attribute [rw] collector_id
    #   The identifier of the collector.
    #   @return [String]
    #
    # @!attribute [rw] collector_arn
    #   The Amazon Resource Name (ARN) of the collector.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] config_recorder_arn
    #   The Amazon Resource Name (ARN) of the config Recorder.
    #   @return [String]
    #
    # @!attribute [rw] kubernetes_cluster_role_arn
    #   The Amazon Resource Name (ARN) of the kubernetes Cluster Role.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateCollectorOutput AWS API Documentation
    #
    class UpdateCollectorOutput < Struct.new(
      :collector_id,
      :collector_arn,
      :type,
      :status,
      :config_recorder_arn,
      :kubernetes_cluster_role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The update Environment Configuration.
    #
    # @!attribute [rw] code_configuration
    #   The code Configuration.
    #   @return [Types::UpdateCodeConfiguration]
    #
    # @!attribute [rw] pentest_configuration
    #   Changes to the pentest configuration. Omission or null preserves it.
    #   An empty object, or an object whose members are all null, removes
    #   it. Each member that is set replaces the stored member; unset
    #   members keep their stored values.
    #   @return [Types::PentestConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateEnvironmentConfiguration AWS API Documentation
    #
    class UpdateEnvironmentConfiguration < Struct.new(
      :code_configuration,
      :pentest_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the mutable environment properties. Supply a name, a change
    # under configuration.codeConfiguration, or
    # configuration.pentestConfiguration. Its sourceConfiguration.s3Sources
    # and sourceConfiguration.repositorySources replace the S3 source and
    # repository selections. Its environmentConfiguration has patch
    # semantics: omitted members preserve stored values, scanFrequency
    # updates scan cadence, and network, patchCreationPolicy and focusMode
    # replace the corresponding policies. A focusMode change applies only to
    # findings created after it; findings created before it are unaffected.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The configuration.
    #   @return [Types::UpdateEnvironmentConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateEnvironmentInput AWS API Documentation
    #
    class UpdateEnvironmentInput < Struct.new(
      :environment_id,
      :name,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state of the updated environment. Use
    # GetEnvironment to read its source and environment configuration.
    #
    # @!attribute [rw] environment_id
    #   The identifier of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   The status Message.
    #   @return [String]
    #
    # @!attribute [rw] status_updated_at
    #   The status Updated At.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] configuration
    #   The configuration.
    #   @return [Types::EnvironmentConfigurationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateEnvironmentOutput AWS API Documentation
    #
    class UpdateEnvironmentOutput < Struct.new(
      :environment_id,
      :environment_arn,
      :name,
      :status,
      :status_message,
      :status_updated_at,
      :created_at,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the S3 integration and the credentials to validate and save.
    #
    # @!attribute [rw] integration_id
    #   The identifier of the integration.
    #   @return [String]
    #
    # @!attribute [rw] provider_configuration
    #   Provider-specific changes to apply. The union member must match the
    #   integration's provider type, and only S3 integrations can be
    #   updated.
    #   @return [Types::UpdateProviderConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateIntegrationInput AWS API Documentation
    #
    class UpdateIntegrationInput < Struct.new(
      :integration_id,
      :provider_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current state of the updated S3 integration. The
    # sensitive external ID is omitted.
    #
    # @!attribute [rw] integration_id
    #   Unique identifier of a Continuum integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   ARN of a Continuum integration, of the form
    #   `arn:{partition}:continuum:{region}:{account}:integrations/{integrationId}`.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] integration_type
    #   The immutable provider type for the integration.
    #   @return [String]
    #
    # @!attribute [rw] provider_details
    #   Provider-specific details for an integration. Only one member will
    #   be present.
    #   @return [Types::ProviderDetails]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the resource was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the resource was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateIntegrationOutput AWS API Documentation
    #
    class UpdateIntegrationOutput < Struct.new(
      :integration_id,
      :integration_arn,
      :name,
      :integration_type,
      :provider_details,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for updating an existing security finding.
    #
    # @!attribute [rw] finding_id
    #   Identifier of the finding to update.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] risk_level
    #   Updated severity level of the identified risk.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Updated status of the finding.
    #   @return [String]
    #
    # @!attribute [rw] customer_note
    #   Optional customer note for the finding.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Updated name or title of the finding.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Updated description of the security vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] risk_type
    #   Updated type of security risk identified.
    #   @return [String]
    #
    # @!attribute [rw] risk_score
    #   Updated risk score associated with the finding.
    #   @return [String]
    #
    # @!attribute [rw] attack_script
    #   Updated proof-of-concept code demonstrating the vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] reasoning
    #   Updated justification or evidence for the assigned risk score.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestFindingInput AWS API Documentation
    #
    class UpdatePentestFindingInput < Struct.new(
      :finding_id,
      :environment_id,
      :risk_level,
      :status,
      :customer_note,
      :name,
      :description,
      :risk_type,
      :risk_score,
      :attack_script,
      :reasoning)
      SENSITIVE = [:customer_note, :description, :attack_script, :reasoning]
      include Aws::Structure
    end

    # Output for the UpdatePentestFinding operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestFindingOutput AWS API Documentation
    #
    class UpdatePentestFindingOutput < Aws::EmptyStructure; end

    # Input for updating an existing penetration test.
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the pentest to update.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   New title for the pentest.
    #   @return [String]
    #
    # @!attribute [rw] assets
    #   Updated assets to be tested.
    #   @return [Types::PentestAssets]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_role
    #   Updated service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] network_traffic_config
    #   Configuration for network traffic filtering.
    #   @return [Types::PentestNetworkTrafficConfig]
    #
    # @!attribute [rw] code_remediation_strategy
    #   Strategy for code remediation on findings.
    #   @return [String]
    #
    # @!attribute [rw] threat_modeling_strategy
    #   Strategy for threat modeling when the pentest runs.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] disable_managed_skills
    #   List of managed skills to disable for this pentest.
    #   @return [Array<String>]
    #
    # @!attribute [rw] vpc_config
    #   VPC configuration that the security testing environment accesses.
    #   @return [Types::PentestVpcConfig]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestInput AWS API Documentation
    #
    class UpdatePentestInput < Struct.new(
      :pentest_id,
      :title,
      :assets,
      :exclude_risk_types,
      :service_role,
      :log_config,
      :environment_id,
      :network_traffic_config,
      :code_remediation_strategy,
      :threat_modeling_strategy,
      :clean_up_strategy,
      :disable_managed_skills,
      :vpc_config,
      :max_task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the Environment, the integration, and the resources to
    # integrate.
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] integration_id
    #   ID of the integration.
    #   @return [String]
    #
    # @!attribute [rw] items
    #   List of integrated resources.
    #   @return [Array<Types::PentestIntegratedResourceInputItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestIntegratedResourcesInput AWS API Documentation
    #
    class UpdatePentestIntegratedResourcesInput < Struct.new(
      :environment_id,
      :integration_id,
      :items)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains no data. A successful response means that the integrated
    # resources were updated.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestIntegratedResourcesOutput AWS API Documentation
    #
    class UpdatePentestIntegratedResourcesOutput < Aws::EmptyStructure; end

    # Output for the UpdatePentest operation.
    #
    # @!attribute [rw] pentest_id
    #   Identifier of the updated pentest.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   Title of the updated pentest.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the pentest was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the pentest was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] assets
    #   Assets to be tested in the updated pentest.
    #   @return [Types::PentestAssets]
    #
    # @!attribute [rw] exclude_risk_types
    #   A list of risk types excluded from the pentest execution.
    #   @return [Array<String>]
    #
    # @!attribute [rw] log_config
    #   CloudWatch log group and stream prefix where pentest execution logs
    #   are stored.
    #   @return [Types::PentestCloudWatchLog]
    #
    # @!attribute [rw] environment_id
    #   ID of the Continuum Environment.
    #   @return [String]
    #
    # @!attribute [rw] service_role
    #   Service role ARN for accessing customer resources.
    #   @return [String]
    #
    # @!attribute [rw] clean_up_strategy
    #   Strategy for cleaning up resources after pentest job completion.
    #   @return [String]
    #
    # @!attribute [rw] max_task_hours
    #   Max billable agent-hours for jobs created from this pentest.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdatePentestOutput AWS API Documentation
    #
    class UpdatePentestOutput < Struct.new(
      :pentest_id,
      :title,
      :created_at,
      :updated_at,
      :assets,
      :exclude_risk_types,
      :log_config,
      :environment_id,
      :service_role,
      :clean_up_strategy,
      :max_task_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # The update Provider Configuration.
    #
    # @note UpdateProviderConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] s3
    #   Replacement credentials for a customer-managed S3 integration. The
    #   bucket cannot be changed.
    #   @return [Types::UpdateS3Configuration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateProviderConfiguration AWS API Documentation
    #
    class UpdateProviderConfiguration < Struct.new(
      :s3,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < UpdateProviderConfiguration; end
      class Unknown < UpdateProviderConfiguration; end
    end

    # Replacement credentials for a customer-managed S3 integration. The
    # bucket cannot be changed.
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the role.
    #   @return [String]
    #
    # @!attribute [rw] external_id
    #   The identifier of the external.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateS3Configuration AWS API Documentation
    #
    class UpdateS3Configuration < Struct.new(
      :role_arn,
      :external_id)
      SENSITIVE = [:external_id]
      include Aws::Structure
    end

    # Input for `UpdateSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception to update.
    #   @return [String]
    #
    # @!attribute [rw] exception
    #   The updated policy exception. The name and policyArn must match the
    #   existing exception.
    #   @return [Types::SupplyChainPolicyException]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicyExceptionRequest AWS API Documentation
    #
    class UpdateSupplyChainPolicyExceptionRequest < Struct.new(
      :id,
      :exception)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `UpdateSupplyChainPolicyException`.
    #
    # @!attribute [rw] id
    #   The ID of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy exception.
    #   @return [String]
    #
    # @!attribute [rw] exception
    #   The policy exception as stored after the update.
    #   @return [Types::SupplyChainPolicyException]
    #
    # @!attribute [rw] status
    #   Computed from expiresAt at read time.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the policy exception was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time of this update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicyExceptionResponse AWS API Documentation
    #
    class UpdateSupplyChainPolicyExceptionResponse < Struct.new(
      :id,
      :arn,
      :exception,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for `UpdateSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the policy to update.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The updated policy. The name must match the existing name, and the
    #   rules must include every existing rule ID.
    #   @return [Types::SupplyChainPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicyRequest AWS API Documentation
    #
    class UpdateSupplyChainPolicyRequest < Struct.new(
      :id,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for `UpdateSupplyChainPolicy`.
    #
    # @!attribute [rw] id
    #   The ID of the policy.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The policy as stored after the update.
    #   @return [Types::SupplyChainPolicy]
    #
    # @!attribute [rw] created_at
    #   The time the policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time of this update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateSupplyChainPolicyResponse AWS API Documentation
    #
    class UpdateSupplyChainPolicyResponse < Struct.new(
      :id,
      :arn,
      :policy,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for updating a target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the created target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_method
    #   Verification method for the target domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateTargetDomainInput AWS API Documentation
    #
    class UpdateTargetDomainInput < Struct.new(
      :target_domain_id,
      :verification_method)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for the UpdateTargetDomain operation.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   Current verification status of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Reason for the current target domain verification status.
    #   @return [String]
    #
    # @!attribute [rw] verification_details
    #   Verification details to verify registered target domain.
    #   @return [Types::TargetDomainVerificationDetails]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the target domain was registered.
    #   @return [Time]
    #
    # @!attribute [rw] verified_at
    #   Timestamp when the target domain was last successfully verified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/UpdateTargetDomainOutput AWS API Documentation
    #
    class UpdateTargetDomainOutput < Struct.new(
      :target_domain_id,
      :domain_name,
      :verification_status,
      :verification_status_reason,
      :verification_details,
      :created_at,
      :verified_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Projected content for a VALIDATION\_EVIDENCE artifact: the validation
    # agent's durable proof of exploitability.
    #
    # @!attribute [rw] exploitable
    #   The exploitable.
    #   @return [String]
    #
    # @!attribute [rw] terminal_status
    #   The terminal Status.
    #   @return [String]
    #
    # @!attribute [rw] flow_verdicts
    #   The flow Verdicts.
    #   @return [Array<Types::FlowVerdict>]
    #
    # @!attribute [rw] attack_flows_confirmed
    #   The attack Flows Confirmed.
    #   @return [Array<String>]
    #
    # @!attribute [rw] exploit_artifact
    #   A concrete exploit payload and the effect validation observed from
    #   it.
    #   @return [Types::ValidationExploitArtifact]
    #
    # @!attribute [rw] executed_proof
    #   Proof of exploitability the validation agent produced by executing
    #   code against the repository under test, with the output that
    #   execution produced.
    #   @return [Types::ValidationExecutedProof]
    #
    # @!attribute [rw] source_analysis
    #   Proof of exploitability the validation agent produced by reading the
    #   repository's source, with nothing built or run. Further members,
    #   such as diagram and references, can be added later as optional
    #   details.
    #   @return [Types::ValidationSourceAnalysis]
    #
    # @!attribute [rw] per_finding_results
    #   The per Finding Results.
    #   @return [Array<Types::PerFindingResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationEvidenceBody AWS API Documentation
    #
    class ValidationEvidenceBody < Struct.new(
      :exploitable,
      :terminal_status,
      :flow_verdicts,
      :attack_flows_confirmed,
      :exploit_artifact,
      :executed_proof,
      :source_analysis,
      :per_finding_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request isn't valid. Check the request parameters and try again.
    #
    # @!attribute [rw] message
    #   Error description.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   The fields that failed validation, if the failure is about specific
    #   fields.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # A field that failed validation.
    #
    # @!attribute [rw] path
    #   The path to the field that failed validation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   Why the field failed validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :path,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Proof of exploitability the validation agent produced by executing
    # code against the repository under test, with the output that execution
    # produced.
    #
    # @!attribute [rw] code
    #   The code.
    #   @return [Types::ValidationProofCode]
    #
    # @!attribute [rw] output
    #   The output.
    #   @return [Types::ValidationProofOutput]
    #
    # @!attribute [rw] observed_effect
    #   The observed Effect.
    #   @return [String]
    #
    # @!attribute [rw] setting
    #   Agent-declared real boundary, conditions and substitutions. Absent:
    #   not recorded.
    #   @return [Types::ValidationProofSetting]
    #
    # @!attribute [rw] result_materials
    #   Runtime before/after states of paths declared before the gate. Empty
    #   means none declared. Absent: result materials were not recorded.
    #   @return [Array<Types::ValidationProofResultMaterial>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationExecutedProof AWS API Documentation
    #
    class ValidationExecutedProof < Struct.new(
      :code,
      :output,
      :observed_effect,
      :setting,
      :result_materials)
      SENSITIVE = []
      include Aws::Structure
    end

    # A concrete exploit payload and the effect validation observed from it.
    #
    # @!attribute [rw] payload
    #   The payload.
    #   @return [String]
    #
    # @!attribute [rw] target_url
    #   The target Url.
    #   @return [String]
    #
    # @!attribute [rw] http_method
    #   The http Method.
    #   @return [String]
    #
    # @!attribute [rw] headers
    #   The headers.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] response_status
    #   The response Status.
    #   @return [Integer]
    #
    # @!attribute [rw] response_snippet
    #   The response Snippet.
    #   @return [String]
    #
    # @!attribute [rw] effect
    #   The effect.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationExploitArtifact AWS API Documentation
    #
    class ValidationExploitArtifact < Struct.new(
      :payload,
      :target_url,
      :http_method,
      :headers,
      :response_status,
      :response_snippet,
      :effect)
      SENSITIVE = []
      include Aws::Structure
    end

    # The validation Proof Code.
    #
    # @!attribute [rw] proof_code
    #   The proof Code.
    #   @return [Array<Types::ValidationProofMaterial>]
    #
    # @!attribute [rw] command
    #   Exact command the existing gate ran. Absent: invocation was not
    #   recorded.
    #   @return [String]
    #
    # @!attribute [rw] working_directory
    #   Repository-relative gate directory; a single dot means root. Absent:
    #   not recorded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationProofCode AWS API Documentation
    #
    class ValidationProofCode < Struct.new(
      :proof_code,
      :command,
      :working_directory)
      SENSITIVE = []
      include Aws::Structure
    end

    # The validation Proof Material.
    #
    # @!attribute [rw] content
    #   The content.
    #   @return [String]
    #
    # @!attribute [rw] path
    #   Where the file lived, relative to the validation workspace root,
    #   e.g. ".scanner/harness/ctxmod.py". Absent on command-only entries
    #   or when not recorded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationProofMaterial AWS API Documentation
    #
    class ValidationProofMaterial < Struct.new(
      :content,
      :path)
      SENSITIVE = []
      include Aws::Structure
    end

    # The validation Proof Output.
    #
    # @!attribute [rw] console_output
    #   The console Output.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationProofOutput AWS API Documentation
    #
    class ValidationProofOutput < Struct.new(
      :console_output)
      SENSITIVE = []
      include Aws::Structure
    end

    # One predeclared result path, read by the runtime around the existing
    # gate.
    #
    # @!attribute [rw] path
    #   Canonical workspace-relative path or sandbox /tmp/... path.
    #   @return [String]
    #
    # @!attribute [rw] change
    #   Computed by comparing runtime reads, never selected by the agent.
    #   @return [String]
    #
    # @!attribute [rw] before
    #   Present iff the result existed before the gate. Empty text is a real
    #   zero-byte file. MODIFIED and DELETED require it. UNCHANGED has both
    #   contents present and equal, or both absent.
    #   @return [String]
    #
    # @!attribute [rw] after
    #   Present iff the result existed after the gate. Empty text is a real
    #   zero-byte file. CREATED and MODIFIED require it. UNCHANGED has both
    #   contents present and equal, or both absent.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationProofResultMaterial AWS API Documentation
    #
    class ValidationProofResultMaterial < Struct.new(
      :path,
      :change,
      :before,
      :after)
      SENSITIVE = []
      include Aws::Structure
    end

    # Agent-declared boundary, prerequisites and substitutions, not verified
    # inventory.
    #
    # @!attribute [rw] test_boundary
    #   What was exercised for real. Plain text, including literal technical
    #   expressions.
    #   @return [String]
    #
    # @!attribute [rw] conditions
    #   Preconditions the agent declared. Empty means none declared.
    #   @return [Array<String>]
    #
    # @!attribute [rw] substitutions
    #   Mocks or substitutes the agent declared. Empty means none declared.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationProofSetting AWS API Documentation
    #
    class ValidationProofSetting < Struct.new(
      :test_boundary,
      :conditions,
      :substitutions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Proof of exploitability the validation agent produced by reading the
    # repository's source, with nothing built or run. Further members, such
    # as diagram and references, can be added later as optional details.
    #
    # @!attribute [rw] summary
    #   The summary.
    #   @return [String]
    #
    # @!attribute [rw] inferred_effect
    #   The inferred Effect.
    #   @return [String]
    #
    # @!attribute [rw] diagram
    #   Mermaid flowchart of the entry-to-sink path. Absent: none produced.
    #   @return [String]
    #
    # @!attribute [rw] references
    #   Exact source lines cited by diagram nodes. Absent: none retained.
    #   @return [Array<Types::ValidationSourceReference>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationSourceAnalysis AWS API Documentation
    #
    class ValidationSourceAnalysis < Struct.new(
      :summary,
      :inferred_effect,
      :diagram,
      :references)
      SENSITIVE = []
      include Aws::Structure
    end

    # Source lines retained by the runtime, apart from secret redaction.
    #
    # @!attribute [rw] node_id
    #   The diagram node supported by these lines.
    #   @return [String]
    #
    # @!attribute [rw] path
    #   File relative to the validation workspace root.
    #   @return [String]
    #
    # @!attribute [rw] start_line
    #   First line, one-based and inclusive.
    #   @return [Integer]
    #
    # @!attribute [rw] end_line
    #   Last line, inclusive. Absent means one line.
    #   @return [Integer]
    #
    # @!attribute [rw] excerpt
    #   Exact source text read by the runtime, apart from secret redaction.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/ValidationSourceReference AWS API Documentation
    #
    class ValidationSourceReference < Struct.new(
      :node_id,
      :path,
      :start_line,
      :end_line,
      :excerpt)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for verifying ownership for a registered target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/VerifyTargetDomainInput AWS API Documentation
    #
    class VerifyTargetDomainInput < Struct.new(
      :target_domain_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for verifying ownership for a registered target domain.
    #
    # @!attribute [rw] target_domain_id
    #   Unique identifier of the target domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Name of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   Timestamp when the target domain was registered.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   Timestamp when the target domain was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] verified_at
    #   Timestamp when the target domain was last successfully verified.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   Current verification status of the registered target domain.
    #   @return [String]
    #
    # @!attribute [rw] verification_status_reason
    #   Reason for the current target domain verification status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/continuum-2022-07-26/VerifyTargetDomainOutput AWS API Documentation
    #
    class VerifyTargetDomainOutput < Struct.new(
      :target_domain_id,
      :domain_name,
      :created_at,
      :updated_at,
      :verified_at,
      :status,
      :verification_status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

