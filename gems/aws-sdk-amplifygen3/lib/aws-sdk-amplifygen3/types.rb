# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AmplifyGen3
  module Types

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] commit_sha
    #   The full commit SHA in the forked-repository pull request to accept.
    #   @return [String]
    #
    # @!attribute [rw] pull_request_number
    #   The number of the forked-repository pull request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AcceptForkPullRequestDeploymentRequest AWS API Documentation
    #
    class AcceptForkPullRequestDeploymentRequest < Struct.new(
      :app_name,
      :environment_name,
      :commit_sha,
      :pull_request_number)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] outcome
    #   The outcome of the request. Indicates whether the commit was newly
    #   accepted or had already been accepted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AcceptForkPullRequestDeploymentResponse AWS API Documentation
    #
    class AcceptForkPullRequestDeploymentResponse < Struct.new(
      :outcome)
      SENSITIVE = []
      include Aws::Structure
    end

    # A rule that determines which authenticated users can access
    # deployments that require sign-in.
    #
    # @note AccessControlRule is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AccessControlRule is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AccessControlRule corresponding to the set member.
    #
    # @!attribute [rw] any_authenticated_user
    #   Admits any user who signs in successfully.
    #   @return [Types::Unit]
    #
    # @!attribute [rw] user_claims
    #   Admits users whose token claims match the specified conditions.
    #   @return [Array<Types::AccessRuleCondition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessControlRule AWS API Documentation
    #
    class AccessControlRule < Struct.new(
      :any_authenticated_user,
      :user_claims,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AnyAuthenticatedUser < AccessControlRule; end
      class UserClaims < AccessControlRule; end
      class Unknown < AccessControlRule; end
    end

    # Summary information for an environment's access control
    # configuration.
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The type of identity provider.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope that the access control configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that determines which users are granted access.
    #   @return [Types::AccessControlRule]
    #
    # @!attribute [rw] status
    #   The status of the access control configuration.
    #   @return [String]
    #
    # @!attribute [rw] enabled_at
    #   The time at which access control was enabled for the environment.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessControlSummary AWS API Documentation
    #
    class AccessControlSummary < Struct.new(
      :environment_name,
      :provider_type,
      :scope,
      :rule,
      :status,
      :enabled_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # You do not have sufficient permissions to perform this action.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The access log delivery settings for an environment.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::CloudWatchLogsDeliveryConfig]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::S3DeliveryConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessLogConfig AWS API Documentation
    #
    class AccessLogConfig < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The access log delivery settings to apply to an environment.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::CloudWatchLogsDeliveryConfigRequest]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::S3DeliveryConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessLogConfigRequest AWS API Documentation
    #
    class AccessLogConfigRequest < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # A condition that a user's claims must satisfy to be granted access.
    #
    # @!attribute [rw] key
    #   The name of the user claim to evaluate.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator used to compare the claim value.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value to compare the claim against.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AccessRuleCondition AWS API Documentation
    #
    class AccessRuleCondition < Struct.new(
      :key,
      :operator,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The routing settings for an alias.
    #
    # @!attribute [rw] alias_arn
    #   The Amazon Resource Name (ARN) of the alias.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AliasRouting AWS API Documentation
    #
    class AliasRouting < Struct.new(
      :alias_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for an alias.
    #
    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @!attribute [rw] alias_arn
    #   The Amazon Resource Name (ARN) of the alias.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the alias.
    #   @return [String]
    #
    # @!attribute [rw] url
    #   The URL of the alias.
    #   @return [String]
    #
    # @!attribute [rw] routing_config
    #   The traffic routing configuration.
    #   @return [Array<Types::RoutingConfigEntry>]
    #
    # @!attribute [rw] created_at
    #   The time at which the alias was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the alias was last updated. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AliasSummary AWS API Documentation
    #
    class AliasSummary < Struct.new(
      :alias_name,
      :alias_arn,
      :type,
      :url,
      :routing_config,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about an API key. The summary doesn't include the
    # key value.
    #
    # @!attribute [rw] api_key_id
    #   The ID of the API key.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the API key.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the API key was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the API key was last updated. The value is in
    #   ISO-8601 format. For a key that was never updated, this is the same
    #   as the creation time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ApiKeySummary AWS API Documentation
    #
    class ApiKeySummary < Struct.new(
      :api_key_id,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings for an app, with defaults applied.
    #
    # @!attribute [rw] migrations_directory
    #   The directory that contains the migration files, relative to the
    #   root of the source.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the app's backend. The backend is created
    #   asynchronously, so wait until the status is READY before you deploy.
    #   Absent when the status can't be read. An absent status doesn't
    #   indicate a failure.
    #   @return [String]
    #
    # @!attribute [rw] database_usage
    #   The usage of the backend's databases. Absent when the usage can't
    #   be read.
    #   @return [Types::BackendDatabaseUsage]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppBackend AWS API Documentation
    #
    class AppBackend < Struct.new(
      :migrations_directory,
      :status,
      :database_usage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings for an app. To add a backend with the default
    # settings, specify an empty structure.
    #
    # @!attribute [rw] migrations_directory
    #   The directory that contains the migration files, relative to the
    #   root of the source. The default is migrations. Specify an empty
    #   string to reset to the default.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppBackendRequest AWS API Documentation
    #
    class AppBackendRequest < Struct.new(
      :migrations_directory)
      SENSITIVE = []
      include Aws::Structure
    end

    # The build settings for a Gen 3 app.
    #
    # @!attribute [rw] install_command
    #   The command that installs dependencies during the build.
    #   @return [String]
    #
    # @!attribute [rw] build_command
    #   The command that builds the application.
    #   @return [String]
    #
    # @!attribute [rw] root_directory
    #   The directory in the repository that contains the application
    #   source.
    #   @return [String]
    #
    # @!attribute [rw] output_directory
    #   The directory that contains the build output to deploy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppBuildConfig AWS API Documentation
    #
    class AppBuildConfig < Struct.new(
      :install_command,
      :build_command,
      :root_directory,
      :output_directory)
      SENSITIVE = []
      include Aws::Structure
    end

    # The build settings to apply to a Gen 3 app.
    #
    # @!attribute [rw] install_command
    #   The command that installs dependencies during the build.
    #   @return [String]
    #
    # @!attribute [rw] build_command
    #   The command that builds the application.
    #   @return [String]
    #
    # @!attribute [rw] root_directory
    #   The directory in the repository that contains the application
    #   source.
    #   @return [String]
    #
    # @!attribute [rw] output_directory
    #   The directory that contains the build output to deploy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppBuildConfigRequest AWS API Documentation
    #
    class AppBuildConfigRequest < Struct.new(
      :install_command,
      :build_command,
      :root_directory,
      :output_directory)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitHub source repository settings for a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppGitHubSource AWS API Documentation
    #
    class AppGitHubSource < Struct.new(
      :repository_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitHub source repository settings to apply to a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] production_branch
    #   The name of the production branch. CreateApp uses this only to set
    #   the branch patterns of the Production and Preview environments that
    #   it creates. The app doesn't store it. To change the branches that
    #   an environment tracks, use UpdateEnvironment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppGitHubSourceRequest AWS API Documentation
    #
    class AppGitHubSourceRequest < Struct.new(
      :repository_url,
      :production_branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitLab source repository settings for a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The owner of the repository in the Git provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppGitLabSource AWS API Documentation
    #
    class AppGitLabSource < Struct.new(
      :repository_url,
      :owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitLab source repository settings to apply to a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The owner of the repository in the Git provider.
    #   @return [String]
    #
    # @!attribute [rw] production_branch
    #   The name of the production branch. CreateApp uses this only to set
    #   the branch patterns of the Production and Preview environments that
    #   it creates. The app doesn't store it. To change the branches that
    #   an environment tracks, use UpdateEnvironment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppGitLabSourceRequest AWS API Documentation
    #
    class AppGitLabSourceRequest < Struct.new(
      :repository_url,
      :owner,
      :production_branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # An app whose usage of a per-app limit exceeds the target plan's
    # limit.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the app.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The AWS Region of the app.
    #   @return [String]
    #
    # @!attribute [rw] current
    #   The app's current usage.
    #   @return [Integer]
    #
    # @!attribute [rw] target_limit
    #   The target plan's limit for each app.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppLimit AWS API Documentation
    #
    class AppLimit < Struct.new(
      :arn,
      :region,
      :current,
      :target_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source repository configuration for a Gen 3 app.
    #
    # @note AppSourceConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AppSourceConfig corresponding to the set member.
    #
    # @!attribute [rw] git_hub_source
    #   The GitHub source repository settings.
    #   @return [Types::AppGitHubSource]
    #
    # @!attribute [rw] git_lab_source
    #   The GitLab source repository settings.
    #   @return [Types::AppGitLabSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppSourceConfig AWS API Documentation
    #
    class AppSourceConfig < Struct.new(
      :git_hub_source,
      :git_lab_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitHubSource < AppSourceConfig; end
      class GitLabSource < AppSourceConfig; end
      class Unknown < AppSourceConfig; end
    end

    # The source repository configuration to apply to a Gen 3 app.
    #
    # @note AppSourceConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] git_hub_source
    #   The GitHub source repository settings.
    #   @return [Types::AppGitHubSourceRequest]
    #
    # @!attribute [rw] git_lab_source
    #   The GitLab source repository settings.
    #   @return [Types::AppGitLabSourceRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppSourceConfigRequest AWS API Documentation
    #
    class AppSourceConfigRequest < Struct.new(
      :git_hub_source,
      :git_lab_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitHubSource < AppSourceConfigRequest; end
      class GitLabSource < AppSourceConfigRequest; end
      class Unknown < AppSourceConfigRequest; end
    end

    # Summary information for a Gen 3 app.
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] app_arn
    #   The Amazon Resource Name (ARN) of the app.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the app.
    #   @return [Types::AppSourceConfig]
    #
    # @!attribute [rw] created_at
    #   The time at which the app was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the app was last updated. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppSummary AWS API Documentation
    #
    class AppSummary < Struct.new(
      :app_name,
      :app_arn,
      :source_config,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The build settings to update for a Gen 3 app.
    #
    # @!attribute [rw] install_command
    #   The command that installs dependencies during the build.
    #   @return [String]
    #
    # @!attribute [rw] build_command
    #   The command that builds the application.
    #   @return [String]
    #
    # @!attribute [rw] root_directory
    #   The directory in the repository that contains the application
    #   source.
    #   @return [String]
    #
    # @!attribute [rw] output_directory
    #   The directory that contains the build output to deploy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppUpdateBuildConfigRequest AWS API Documentation
    #
    class AppUpdateBuildConfigRequest < Struct.new(
      :install_command,
      :build_command,
      :root_directory,
      :output_directory)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitHub source repository settings to update for a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppUpdateGitHubSourceRequest AWS API Documentation
    #
    class AppUpdateGitHubSourceRequest < Struct.new(
      :repository_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # The GitLab source repository settings to update for a Gen 3 app.
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The owner of the repository in the Git provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppUpdateGitLabSourceRequest AWS API Documentation
    #
    class AppUpdateGitLabSourceRequest < Struct.new(
      :repository_url,
      :owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source repository configuration to update for a Gen 3 app.
    #
    # @note AppUpdateSourceConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] git_hub_source
    #   The GitHub source repository settings.
    #   @return [Types::AppUpdateGitHubSourceRequest]
    #
    # @!attribute [rw] git_lab_source
    #   The GitLab source repository settings.
    #   @return [Types::AppUpdateGitLabSourceRequest]
    #
    # @!attribute [rw] no_source
    #   Removes the configured source repository.
    #   @return [Types::NoSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppUpdateSourceConfigRequest AWS API Documentation
    #
    class AppUpdateSourceConfigRequest < Struct.new(
      :git_hub_source,
      :git_lab_source,
      :no_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitHubSource < AppUpdateSourceConfigRequest; end
      class GitLabSource < AppUpdateSourceConfigRequest; end
      class NoSource < AppUpdateSourceConfigRequest; end
      class Unknown < AppUpdateSourceConfigRequest; end
    end

    # The web hosting settings to update for a Gen 3 app.
    #
    # @!attribute [rw] build_config
    #   The build settings.
    #   @return [Types::AppUpdateBuildConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppUpdateWebConfigRequest AWS API Documentation
    #
    class AppUpdateWebConfigRequest < Struct.new(
      :build_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The web hosting settings for a Gen 3 app.
    #
    # @!attribute [rw] build_config
    #   The build settings.
    #   @return [Types::AppBuildConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppWebConfig AWS API Documentation
    #
    class AppWebConfig < Struct.new(
      :build_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The web hosting settings to apply to a Gen 3 app.
    #
    # @!attribute [rw] build_config
    #   The build settings.
    #   @return [Types::AppBuildConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/AppWebConfigRequest AWS API Documentation
    #
    class AppWebConfigRequest < Struct.new(
      :build_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The usage across all of a backend's branch databases, including
    # branches that were deleted.
    #
    # @!attribute [rw] last_used_at
    #   The time at which any of the backend's databases was last used,
    #   either by a new connection or by load on an existing connection. An
    #   open idle connection doesn't count as use. The value lags by a few
    #   minutes and is in ISO-8601 format. Absent when it isn't reported.
    #   @return [Time]
    #
    # @!attribute [rw] monthly_backend_capacity_unit_hours
    #   The backend capacity unit hours (BCU-hours) that the backend's
    #   databases used in the current calendar month (UTC), across all
    #   branches. The value is 0 when the databases used none this month,
    #   resets to 0 at 00:00 UTC on the first day of each month, and lags
    #   actual use by about one hour. Only the Basic plan has a per-backend
    #   allowance that this value is compared with.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BackendDatabaseUsage AWS API Documentation
    #
    class BackendDatabaseUsage < Struct.new(
      :last_used_at,
      :monthly_backend_capacity_unit_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Amazon Bedrock integration resource.
    #
    # @!attribute [rw] region_name
    #   The AWS Region of the resource.
    #   @return [String]
    #
    # @!attribute [rw] model_id
    #   The ID of the Amazon Bedrock model.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BedrockConfiguration AWS API Documentation
    #
    class BedrockConfiguration < Struct.new(
      :region_name,
      :model_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend of a branch. Every member except Url is read from the
    # backend each time you call GetBranch. If the backend can't be read,
    # GetBranch fails with a ThrottlingException when the request is
    # throttled, or with a server error otherwise.
    #
    # @!attribute [rw] url
    #   The URL of the branch's backend.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the branch. Absent only when the status
    #   isn't one that this API recognizes.
    #   @return [String]
    #
    # @!attribute [rw] database_config
    #   The database settings that are in effect on the branch's database
    #   cluster. These are the settings that the most recent deployment
    #   applied, or the cluster's defaults if no deployment has set any. A
    #   deployment that changes them completes only after they are applied.
    #   They can differ from the environment's Backend.Database settings,
    #   which take effect at the next deployment. Absent before the branch
    #   has its own database cluster.
    #   @return [Types::BranchDatabaseConfiguration]
    #
    # @!attribute [rw] auth
    #   The authentication settings of the branch's live deployment, as a
    #   JSON document. These can differ from the environment's Backend.Auth
    #   settings, which take effect at the next deployment. Absent when the
    #   live deployment's configuration has no authentication settings, or
    #   when no deployment with backend settings has gone live.
    #   @return [String]
    #
    # @!attribute [rw] database_usage
    #   The latest usage sample of the branch's database. Absent before the
    #   first sample, or for a branch that was created by RestoreBranch.
    #   @return [Types::BranchDatabaseUsage]
    #
    # @!attribute [rw] database_connection
    #   The connection details for the branch's database. Absent when
    #   connections aren't available for the branch, or before the branch
    #   has a database.
    #   @return [Types::BranchDatabaseConnection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BranchBackend AWS API Documentation
    #
    class BranchBackend < Struct.new(
      :url,
      :status,
      :database_config,
      :auth,
      :database_usage,
      :database_connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # The database settings that are in effect on a branch. A member is
    # absent when its value isn't available.
    #
    # @!attribute [rw] max_backend_capacity_units
    #   The maximum number of backend capacity units that the branch's
    #   database can scale to.
    #   @return [Integer]
    #
    # @!attribute [rw] backup_retention_days
    #   The number of days that automated backups are kept.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BranchDatabaseConfiguration AWS API Documentation
    #
    class BranchDatabaseConfiguration < Struct.new(
      :max_backend_capacity_units,
      :backup_retention_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # The connection details for a branch's database. To get the password,
    # generate an authentication token with your own credentials. None of
    # these values is a credential.
    #
    # @!attribute [rw] host
    #   The host name to connect to. Connect to this name, not to an IP
    #   address, because the TLS server name routes the session.
    #   @return [String]
    #
    # @!attribute [rw] port
    #   The port to connect to.
    #   @return [Integer]
    #
    # @!attribute [rw] username
    #   The user name to connect as.
    #   @return [String]
    #
    # @!attribute [rw] database_name
    #   The name of the database to connect to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BranchDatabaseConnection AWS API Documentation
    #
    class BranchDatabaseConnection < Struct.new(
      :host,
      :port,
      :username,
      :database_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The usage of a branch's database, sampled once per sampling window of
    # a few minutes. Sampling stops while the backend is paused. A member is
    # absent when its value isn't reported.
    #
    # @!attribute [rw] storage_bytes
    #   The size of the database, in bytes. The database's storage limit
    #   applies to this size.
    #   @return [Integer]
    #
    # @!attribute [rw] connections
    #   The number of sessions, including idle sessions, that were connected
    #   to the database at the time of SampledAt.
    #   @return [Integer]
    #
    # @!attribute [rw] last_used_at
    #   The end of the most recent sampling window in which the database was
    #   used, either by a new connection or by load on an existing
    #   connection. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] sampled_at
    #   The end of the most recent sampling window in which one of these
    #   values changed. For a branch with steady usage, this time can be old
    #   even though the values are current. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] monthly_backend_capacity_unit_hours
    #   The backend capacity unit hours (BCU-hours) that the branch's
    #   database used in the current calendar month (UTC). This value is the
    #   branch's share of the backend's MonthlyBackendCapacityUnitHours
    #   and is counted the same way. The value is 0 when the database used
    #   none this month, resets to 0 at 00:00 UTC on the first day of each
    #   month, and lags actual use by about one hour. It is absent when the
    #   value can't be read.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BranchDatabaseUsage AWS API Documentation
    #
    class BranchDatabaseUsage < Struct.new(
      :storage_bytes,
      :connections,
      :last_used_at,
      :sampled_at,
      :monthly_backend_capacity_unit_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a branch.
    #
    # @!attribute [rw] branch_name
    #   The name of the branch.
    #   @return [String]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch.
    #   @return [String]
    #
    # @!attribute [rw] git_branch_name
    #   The name of the Git branch that the branch was created for. Present
    #   only for a branch that was created for a Git branch.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the branch was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] source_branch
    #   The branch that this branch was restored from. Present only for a
    #   branch that was created by RestoreBranch.
    #   @return [Types::RestoreSourceBranch]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BranchSummary AWS API Documentation
    #
    class BranchSummary < Struct.new(
      :branch_name,
      :branch_arn,
      :git_branch_name,
      :created_at,
      :source_branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # The build step of a deployment.
    #
    # @!attribute [rw] status
    #   The status of the step.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The time at which the step started.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which the step ended.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/BuildStep AWS API Documentation
    #
    class BuildStep < Struct.new(
      :status,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CancelGradualRolloutRequest AWS API Documentation
    #
    class CancelGradualRolloutRequest < Struct.new(
      :app_name,
      :environment_name,
      :alias_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CancelGradualRolloutResponse AWS API Documentation
    #
    class CancelGradualRolloutResponse < Aws::EmptyStructure; end

    # The Amazon CloudWatch Logs delivery settings for access logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] log_group_arn
    #   The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    #   group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CloudWatchLogsDeliveryConfig AWS API Documentation
    #
    class CloudWatchLogsDeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :log_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon CloudWatch Logs delivery settings to apply for access logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CloudWatchLogsDeliveryConfigRequest AWS API Documentation
    #
    class CloudWatchLogsDeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request conflicts with the current state of the resource.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for an environment that uses a network connector.
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] app_arn
    #   The Amazon Resource Name (ARN) of the app.
    #   @return [String]
    #
    # @!attribute [rw] connection_types
    #   The connection types used by the environment.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ConnectorReferenceSummary AWS API Documentation
    #
    class ConnectorReferenceSummary < Struct.new(
      :environment_name,
      :environment_arn,
      :app_name,
      :app_arn,
      :connection_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source repository configuration for the app.
    #   @return [Types::AppSourceConfigRequest]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the app.
    #   @return [Types::AppWebConfigRequest]
    #
    # @!attribute [rw] backend
    #   The backend settings for the app. Omit this for a frontend-only app.
    #   @return [Types::AppBackendRequest]
    #
    # @!attribute [rw] default_environments_configuration
    #   The settings for the Production and Preview environments that
    #   Amplify creates for the app. Specify one entry for each environment.
    #   @return [Array<Types::DefaultEnvironmentConfiguration>]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateAppRequest AWS API Documentation
    #
    class CreateAppRequest < Struct.new(
      :app_name,
      :source_config,
      :web,
      :backend,
      :default_environments_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_arn
    #   The Amazon Resource Name (ARN) of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateAppResponse AWS API Documentation
    #
    class CreateAppResponse < Struct.new(
      :app_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source to deploy.
    #   @return [Types::DeploymentSourceConfigRequest]
    #
    # @!attribute [rw] description
    #   The description of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch to deploy to. This
    #   applies only to an app with a backend. The branch must belong to the
    #   same app and environment. In the Production environment, it must be
    #   the production branch. If you omit this, Amplify chooses the branch
    #   and creates it if it doesn't exist.
    #   @return [String]
    #
    # @!attribute [rw] publishable_key_action
    #   Specifies what the deployment does with the branch's publishable
    #   key, for an app with a backend. CREATE\_NEW creates a new key that
    #   this deployment and later deployments use. The previous key stays
    #   active until you revoke it with RevokeApiKey. REUSE, the default,
    #   uses the branch's current key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDeploymentRequest AWS API Documentation
    #
    class CreateDeploymentRequest < Struct.new(
      :app_name,
      :environment_name,
      :source_config,
      :description,
      :tags,
      :branch_arn,
      :publishable_key_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_arn
    #   The Amazon Resource Name (ARN) of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the deployment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDeploymentResponse AWS API Documentation
    #
    class CreateDeploymentResponse < Struct.new(
      :deployment_id,
      :deployment_arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] routing
    #   The routing configuration for the domain.
    #   @return [Types::Routing]
    #
    # @!attribute [rw] dns_management_type
    #   How DNS records for the domain are managed.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDomainAssociationRequest AWS API Documentation
    #
    class CreateDomainAssociationRequest < Struct.new(
      :app_name,
      :domain_name,
      :routing,
      :dns_management_type,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_association_arn
    #   The Amazon Resource Name (ARN) of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] dns_records
    #   The DNS records that must be configured for the domain.
    #   @return [Array<Types::DnsRecord>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateDomainAssociationResponse AWS API Documentation
    #
    class CreateDomainAssociationResponse < Struct.new(
      :domain_association_arn,
      :domain_status,
      :dns_records)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_permission_mode
    #   The permission mode for the environment's IAM role.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the environment.
    #   @return [Types::EnvironmentSourceConfigRequest]
    #
    # @!attribute [rw] gradual_rollout_config
    #   The gradual rollout settings for the environment.
    #   @return [Types::GradualRolloutConfig]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the environment.
    #   @return [Types::EnvironmentWebConfigRequest]
    #
    # @!attribute [rw] network_config
    #   The VPC network configuration for the environment.
    #   @return [Types::EnvironmentNetworkConfigRequest]
    #
    # @!attribute [rw] backend
    #   The backend settings for the environment. You can specify this only
    #   when the app has a backend. If you omit this, the default
    #   authentication settings and the plan's default database settings
    #   are used.
    #   @return [Types::EnvironmentBackendConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateEnvironmentRequest AWS API Documentation
    #
    class CreateEnvironmentRequest < Struct.new(
      :app_name,
      :environment_name,
      :environment_role_arn,
      :environment_role_permission_mode,
      :source_config,
      :gradual_rollout_config,
      :tags,
      :web,
      :network_config,
      :backend)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateEnvironmentResponse AWS API Documentation
    #
    class CreateEnvironmentResponse < Struct.new(
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_type_id
    #   The ID of the integration type.
    #   @return [String]
    #
    # @!attribute [rw] resource_configuration
    #   The resource configuration for the integration.
    #   @return [Types::ResourceConfiguration]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::IntegrationEnvironmentVariableInput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConfigurationRequest AWS API Documentation
    #
    class CreateIntegrationConfigurationRequest < Struct.new(
      :integration_name,
      :integration_type_id,
      :resource_configuration,
      :tags,
      :environment_variables)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConfigurationResponse AWS API Documentation
    #
    class CreateIntegrationConfigurationResponse < Struct.new(
      :integration_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration configuration to
    #   connect.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment to connect the
    #   integration to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConnectionRequest AWS API Documentation
    #
    class CreateIntegrationConnectionRequest < Struct.new(
      :integration_arn,
      :environment_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_id
    #   The ID of the integration connection.
    #   @return [String]
    #
    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateIntegrationConnectionResponse AWS API Documentation
    #
    class CreateIntegrationConnectionResponse < Struct.new(
      :connection_id,
      :integration_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The IDs of the subnets for the network connector. The network
    #   connector uses the virtual private cloud (VPC) that the subnets
    #   belong to.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The IDs of the security groups for the network connector.
    #   @return [Array<String>]
    #
    # @!attribute [rw] network_connector_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the network
    #   connector.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateNetworkConnectorRequest AWS API Documentation
    #
    class CreateNetworkConnectorRequest < Struct.new(
      :network_connector_name,
      :subnet_ids,
      :security_group_ids,
      :network_connector_role_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the network connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateNetworkConnectorResponse AWS API Documentation
    #
    class CreateNetworkConnectorResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] zip_upload
    #   The .zip file to upload as the source.
    #   @return [Types::ZipUploadRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateSourceUploadRequest AWS API Documentation
    #
    class CreateSourceUploadRequest < Struct.new(
      :zip_upload)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @!attribute [rw] zip_upload
    #   The upload details, including the presigned URL for uploading the
    #   .zip file.
    #   @return [Types::ZipUpload]
    #
    # @!attribute [rw] upload_expires_at
    #   The time at which the upload expires. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CreateSourceUploadResponse AWS API Documentation
    #
    class CreateSourceUploadResponse < Struct.new(
      :source_upload_id,
      :zip_upload,
      :upload_expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for a custom integration resource that you bring to
    # the integration.
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/CustomConfiguration AWS API Documentation
    #
    class CustomConfiguration < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon CloudWatch Logs delivery settings for database logs.
    # Amplify delivers the logs to a log group that it creates in your
    # account, named
    # /aws/amplifygen3/app-name/environment-name/database-logs.
    #
    # @!attribute [rw] status
    #   Specifies whether database logs are delivered to CloudWatch Logs.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of database log lines that are delivered to
    #   CloudWatch Logs, from 0 to 100. Absent when no rate is stored, in
    #   which case 100% of the lines are delivered.
    #   @return [Integer]
    #
    # @!attribute [rw] log_group_arn
    #   The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    #   group that receives the database logs. Present while delivery is
    #   ENABLED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseCloudWatchLogsDeliveryConfig AWS API Documentation
    #
    class DatabaseCloudWatchLogsDeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :log_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon CloudWatch Logs delivery settings to apply to database
    # logs. Amplify delivers the logs to a log group that it creates in your
    # account, named
    # /aws/amplifygen3/app-name/environment-name/database-logs.
    #
    # @!attribute [rw] status
    #   Specifies whether to deliver database logs to CloudWatch Logs.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of database log lines to deliver to CloudWatch Logs.
    #   When Status is ENABLED, specify a value from 1 to 100. When Status
    #   is DISABLED, omit this or specify 0. If you omit this, the stored
    #   rate is used, or 100 if no rate is stored.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseCloudWatchLogsDeliveryConfigRequest AWS API Documentation
    #
    class DatabaseCloudWatchLogsDeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate)
      SENSITIVE = []
      include Aws::Structure
    end

    # The database settings for an environment. An absent member uses the
    # plan's default.
    #
    # @!attribute [rw] max_backend_capacity_units
    #   The maximum number of backend capacity units that the environment's
    #   database can scale to.
    #   @return [Integer]
    #
    # @!attribute [rw] backup_retention_days
    #   The number of days that automated backups are kept. This is also how
    #   far back the environment's database can be restored.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseConfig AWS API Documentation
    #
    class DatabaseConfig < Struct.new(
      :max_backend_capacity_units,
      :backup_retention_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # The database settings to apply to an environment. A member that you
    # omit uses the plan's default. A value above your plan's limit causes
    # the next deployment to fail.
    #
    # @!attribute [rw] max_backend_capacity_units
    #   The maximum number of backend capacity units that the environment's
    #   database can scale to.
    #   @return [Integer]
    #
    # @!attribute [rw] backup_retention_days
    #   The number of days to keep automated backups. This is also how far
    #   back the environment's database can be restored.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseConfigRequest AWS API Documentation
    #
    class DatabaseConfigRequest < Struct.new(
      :max_backend_capacity_units,
      :backup_retention_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # The delivery settings for an environment's database logs. Database
    # logs contain the error, warning, and migration messages from the
    # databases of every branch of the environment. Each destination has its
    # own status and sampling rate.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::DatabaseCloudWatchLogsDeliveryConfig]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::DatabaseS3DeliveryConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseLogConfig AWS API Documentation
    #
    class DatabaseLogConfig < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The delivery settings to apply to an environment's database logs. If
    # you omit a destination, its stored settings are unchanged. For an
    # environment of an app with a backend, delivery to CloudWatch Logs is
    # enabled at 100% by default, and delivery to Amazon S3 isn't set.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::DatabaseCloudWatchLogsDeliveryConfigRequest]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::DatabaseS3DeliveryConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseLogConfigRequest AWS API Documentation
    #
    class DatabaseLogConfigRequest < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings for database logs. Amplify delivers
    # the logs to an S3 bucket in your account.
    #
    # @!attribute [rw] status
    #   Specifies whether database logs are delivered to Amazon S3.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of database log lines that are delivered to Amazon
    #   S3, from 0 to 100. Absent when no rate is stored, in which case 100%
    #   of the lines are delivered.
    #   @return [Integer]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the S3 bucket that receives the
    #   database logs. The bucket is kept while delivery is DISABLED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseS3DeliveryConfig AWS API Documentation
    #
    class DatabaseS3DeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings to apply to database logs. Amplify
    # delivers the logs to an S3 bucket in your account.
    #
    # @!attribute [rw] status
    #   Specifies whether to deliver database logs to Amazon S3.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of database log lines to deliver to Amazon S3. When
    #   Status is ENABLED, specify a value from 1 to 100. When Status is
    #   DISABLED, omit this or specify 0. If you omit this, the stored rate
    #   is used, or 100 if no rate is stored.
    #   @return [Integer]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the S3 bucket to deliver the
    #   database logs to. Required when Status is ENABLED, unless a bucket
    #   is already stored. If you omit this, the stored bucket is used. If
    #   you specify a different bucket, delivery moves to that bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DatabaseS3DeliveryConfigRequest AWS API Documentation
    #
    class DatabaseS3DeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The settings for one of the environments that Amplify creates with an
    # app.
    #
    # @!attribute [rw] environment_type
    #   The type of the environment that these settings apply to.
    #   @return [String]
    #
    # @!attribute [rw] environment_permissions_config
    #   The IAM role settings for the environment.
    #   @return [Types::EnvironmentPermissionsConfigRequest]
    #
    # @!attribute [rw] environment_network_config
    #   The VPC network configuration for the environment's build and
    #   server-side rendering compute.
    #   @return [Types::EnvironmentNetworkConfigRequest]
    #
    # @!attribute [rw] backend
    #   The backend settings for the environment. You can specify this only
    #   when the app has a backend.
    #   @return [Types::EnvironmentBackendConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DefaultEnvironmentConfiguration AWS API Documentation
    #
    class DefaultEnvironmentConfiguration < Struct.new(
      :environment_type,
      :environment_permissions_config,
      :environment_network_config,
      :backend)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteAliasRequest AWS API Documentation
    #
    class DeleteAliasRequest < Struct.new(
      :app_name,
      :environment_name,
      :alias_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteAliasResponse AWS API Documentation
    #
    class DeleteAliasResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteAppRequest AWS API Documentation
    #
    class DeleteAppRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteAppResponse AWS API Documentation
    #
    class DeleteAppResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBackendFromAppRequest AWS API Documentation
    #
    class DeleteBackendFromAppRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBackendFromAppResponse AWS API Documentation
    #
    class DeleteBackendFromAppResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] branch_name
    #   The name of the branch to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBranchRequest AWS API Documentation
    #
    class DeleteBranchRequest < Struct.new(
      :app_name,
      :environment_name,
      :branch_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteBranchResponse AWS API Documentation
    #
    class DeleteBranchResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDeploymentRequest AWS API Documentation
    #
    class DeleteDeploymentRequest < Struct.new(
      :app_name,
      :environment_name,
      :deployment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDeploymentResponse AWS API Documentation
    #
    class DeleteDeploymentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDomainAssociationRequest AWS API Documentation
    #
    class DeleteDomainAssociationRequest < Struct.new(
      :app_name,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteDomainAssociationResponse AWS API Documentation
    #
    class DeleteDomainAssociationResponse < Struct.new(
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironmentRequest AWS API Documentation
    #
    class DeleteEnvironmentRequest < Struct.new(
      :app_name,
      :environment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironmentResponse AWS API Documentation
    #
    class DeleteEnvironmentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The keys of the environment variables to delete.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironmentVariablesRequest AWS API Documentation
    #
    class DeleteEnvironmentVariablesRequest < Struct.new(
      :app_name,
      :environment_name,
      :keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteEnvironmentVariablesResponse AWS API Documentation
    #
    class DeleteEnvironmentVariablesResponse < Aws::EmptyStructure; end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteGitConnectionRequest AWS API Documentation
    #
    class DeleteGitConnectionRequest < Struct.new(
      :provider,
      :owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIdentityProviderConfigRequest AWS API Documentation
    #
    class DeleteIdentityProviderConfigRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIdentityProviderConfigResponse AWS API Documentation
    #
    class DeleteIdentityProviderConfigResponse < Aws::EmptyStructure; end

    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConfigurationRequest AWS API Documentation
    #
    class DeleteIntegrationConfigurationRequest < Struct.new(
      :integration_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConfigurationResponse AWS API Documentation
    #
    class DeleteIntegrationConfigurationResponse < Aws::EmptyStructure; end

    # @!attribute [rw] connection_id
    #   The ID of the integration connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConnectionRequest AWS API Documentation
    #
    class DeleteIntegrationConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteIntegrationConnectionResponse AWS API Documentation
    #
    class DeleteIntegrationConnectionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteNetworkConnectorRequest AWS API Documentation
    #
    class DeleteNetworkConnectorRequest < Struct.new(
      :network_connector_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the network connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteNetworkConnectorResponse AWS API Documentation
    #
    class DeleteNetworkConnectorResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeleteSourceUploadRequest AWS API Documentation
    #
    class DeleteSourceUploadRequest < Struct.new(
      :source_upload_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The deploy step of a deployment.
    #
    # @!attribute [rw] status
    #   The status of the step.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The time at which the step started.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which the step ended.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeployStep AWS API Documentation
    #
    class DeployStep < Struct.new(
      :status,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings that a deployment captured when it was created.
    #
    # @!attribute [rw] migrations_directory
    #   The directory that contains the migration files, relative to the
    #   root of the source.
    #   @return [String]
    #
    # @!attribute [rw] auth
    #   The authentication settings that the deployment sent to its branch,
    #   as a JSON document, whether or not the deployment succeeded.
    #   @return [String]
    #
    # @!attribute [rw] database
    #   The database settings that the deployment sent to its branch,
    #   whether or not the deployment succeeded.
    #   @return [Types::DatabaseConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentBackend AWS API Documentation
    #
    class DeploymentBackend < Struct.new(
      :migrations_directory,
      :auth,
      :database)
      SENSITIVE = []
      include Aws::Structure
    end

    # The branch that a deployment ran against.
    #
    # @!attribute [rw] branch_name
    #   The name of the branch.
    #   @return [String]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch.
    #   @return [String]
    #
    # @!attribute [rw] backend
    #   The backend settings of the branch when the deployment ran.
    #   @return [Types::DeploymentBranchBackend]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentBranch AWS API Documentation
    #
    class DeploymentBranch < Struct.new(
      :branch_name,
      :branch_arn,
      :backend)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings of a branch when a deployment ran.
    #
    # @!attribute [rw] url
    #   The URL of the branch's backend when the deployment ran.
    #   @return [String]
    #
    # @!attribute [rw] publishable_key_id
    #   The ID of the publishable key that the deployment was built with.
    #   Use this ID with GetApiKey or RevokeApiKey.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentBranchBackend AWS API Documentation
    #
    class DeploymentBranchBackend < Struct.new(
      :url,
      :publishable_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Git source information for a deployment.
    #
    # @!attribute [rw] git_ref
    #   The Git reference to deploy, such as a branch or tag.
    #   @return [String]
    #
    # @!attribute [rw] repository_url
    #   The URL of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] commit_id
    #   The commit ID of the source.
    #   @return [String]
    #
    # @!attribute [rw] commit_message
    #   The commit message of the source.
    #   @return [String]
    #
    # @!attribute [rw] author
    #   The author of the commit.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentGitSource AWS API Documentation
    #
    class DeploymentGitSource < Struct.new(
      :git_ref,
      :repository_url,
      :commit_id,
      :commit_message,
      :author)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Git source information to use for a deployment.
    #
    # @!attribute [rw] git_ref
    #   The Git reference to deploy, such as a branch or tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentGitSourceRequest AWS API Documentation
    #
    class DeploymentGitSourceRequest < Struct.new(
      :git_ref)
      SENSITIVE = []
      include Aws::Structure
    end

    # The manually uploaded source information for a deployment.
    #
    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @!attribute [rw] source_type
    #   The type of source, such as source code or a prebuilt artifact. If
    #   you use PREBUILT\_ARTIFACT, Amplify Gen 3 uploads your source as-is;
    #   however, when you deploy your app, Amplify Gen 3 still optimizes
    #   artifacts for performance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentManualUploadSource AWS API Documentation
    #
    class DeploymentManualUploadSource < Struct.new(
      :source_upload_id,
      :source_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The manually uploaded source information to use for a deployment.
    #
    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @!attribute [rw] source_type
    #   The type of source, such as source code or a prebuilt artifact.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentManualUploadSourceRequest AWS API Documentation
    #
    class DeploymentManualUploadSourceRequest < Struct.new(
      :source_upload_id,
      :source_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source configuration for a deployment.
    #
    # @note DeploymentSourceConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of DeploymentSourceConfig corresponding to the set member.
    #
    # @!attribute [rw] git_source
    #   The Git source information.
    #   @return [Types::DeploymentGitSource]
    #
    # @!attribute [rw] manual_upload_source
    #   The manually uploaded source information.
    #   @return [Types::DeploymentManualUploadSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentSourceConfig AWS API Documentation
    #
    class DeploymentSourceConfig < Struct.new(
      :git_source,
      :manual_upload_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitSource < DeploymentSourceConfig; end
      class ManualUploadSource < DeploymentSourceConfig; end
      class Unknown < DeploymentSourceConfig; end
    end

    # The source configuration to use for a deployment.
    #
    # @note DeploymentSourceConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] git_source
    #   The Git source information.
    #   @return [Types::DeploymentGitSourceRequest]
    #
    # @!attribute [rw] manual_upload_source
    #   The manually uploaded source information.
    #   @return [Types::DeploymentManualUploadSourceRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentSourceConfigRequest AWS API Documentation
    #
    class DeploymentSourceConfigRequest < Struct.new(
      :git_source,
      :manual_upload_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitSource < DeploymentSourceConfigRequest; end
      class ManualUploadSource < DeploymentSourceConfigRequest; end
      class Unknown < DeploymentSourceConfigRequest; end
    end

    # The steps of a deployment. A step that doesn't apply to the
    # deployment is absent. For example, a frontend-only app has no
    # migration step. A step that hasn't run has a status of NOT\_STARTED.
    #
    # @!attribute [rw] build
    #   The build step.
    #   @return [Types::BuildStep]
    #
    # @!attribute [rw] migration
    #   The database migration step.
    #   @return [Types::MigrationStep]
    #
    # @!attribute [rw] deploy
    #   The deploy step.
    #   @return [Types::DeployStep]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentSteps AWS API Documentation
    #
    class DeploymentSteps < Struct.new(
      :build,
      :migration,
      :deploy)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a deployment.
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_arn
    #   The Amazon Resource Name (ARN) of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the deployment.
    #   @return [Types::DeploymentSourceConfig]
    #
    # @!attribute [rw] description
    #   The description of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the deployment was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] started_at
    #   The time at which processing started. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which processing ended. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] expired_at
    #   The time at which the deployment expired. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   A code that identifies the reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] branch_name
    #   The name of the branch that the deployment ran against.
    #   @return [String]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the deployment ran
    #   against.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DeploymentSummary AWS API Documentation
    #
    class DeploymentSummary < Struct.new(
      :app_name,
      :deployment_id,
      :deployment_arn,
      :environment_name,
      :status,
      :source_config,
      :description,
      :domain_name,
      :created_at,
      :started_at,
      :ended_at,
      :expired_at,
      :status_reason,
      :status_reason_code,
      :branch_name,
      :branch_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DisableAccessControlRequest AWS API Documentation
    #
    class DisableAccessControlRequest < Struct.new(
      :app_name,
      :environment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DisableAccessControlResponse AWS API Documentation
    #
    class DisableAccessControlResponse < Aws::EmptyStructure; end

    # A DNS record that must be configured for a domain association.
    #
    # @!attribute [rw] type
    #   The type of the DNS record.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the DNS record.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the DNS record.
    #   @return [String]
    #
    # @!attribute [rw] purpose
    #   The purpose of the DNS record.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DnsRecord AWS API Documentation
    #
    class DnsRecord < Struct.new(
      :type,
      :name,
      :value,
      :purpose)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a domain association, including the app it
    # belongs to.
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] routing
    #   The routing configuration for the domain.
    #   @return [Types::Routing]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DomainAssociationAccountSummary AWS API Documentation
    #
    class DomainAssociationAccountSummary < Struct.new(
      :domain_name,
      :app_name,
      :domain_status,
      :routing)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a domain association.
    #
    # @!attribute [rw] domain_association_arn
    #   The Amazon Resource Name (ARN) of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] routing
    #   The routing configuration for the domain.
    #   @return [Types::Routing]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DomainAssociationSummary AWS API Documentation
    #
    class DomainAssociationSummary < Struct.new(
      :domain_association_arn,
      :domain_name,
      :domain_status,
      :routing)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Amazon Aurora DSQL integration resource.
    #
    # @!attribute [rw] cluster_arn
    #   The Amazon Resource Name (ARN) of the Amazon Aurora DSQL cluster.
    #   @return [String]
    #
    # @!attribute [rw] database_user
    #   The database user to connect as.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/DsqlConfiguration AWS API Documentation
    #
    class DsqlConfiguration < Struct.new(
      :cluster_arn,
      :database_user)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope that the access control configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that determines which users are granted access.
    #   @return [Types::AccessControlRule]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnableAccessControlRequest AWS API Documentation
    #
    class EnableAccessControlRequest < Struct.new(
      :app_name,
      :environment_name,
      :scope,
      :rule,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the access control configuration.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnableAccessControlResponse AWS API Documentation
    #
    class EnableAccessControlResponse < Struct.new(
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # The alias routing settings for an environment.
    #
    # @!attribute [rw] routing_mode
    #   How the environment alias routes traffic to deployments.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentAliasConfig AWS API Documentation
    #
    class EnvironmentAliasConfig < Struct.new(
      :routing_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings for an environment.
    #
    # @!attribute [rw] auth
    #   The authentication settings for the environment's backend, as a
    #   JSON document, from the most recent successful CreateEnvironment or
    #   UpdateEnvironment request. The settings take effect at the next
    #   deployment.
    #   @return [String]
    #
    # @!attribute [rw] database
    #   The database settings for the environment, from the most recent
    #   successful CreateEnvironment or UpdateEnvironment request. The
    #   settings take effect at the next deployment.
    #   @return [Types::DatabaseConfig]
    #
    # @!attribute [rw] database_log_config
    #   The delivery settings for the environment's database logs.
    #   @return [Types::DatabaseLogConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentBackend AWS API Documentation
    #
    class EnvironmentBackend < Struct.new(
      :auth,
      :database,
      :database_log_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings to apply to an environment when you create it.
    # You can specify these only when the app has a backend.
    #
    # @!attribute [rw] auth
    #   The authentication settings for the environment's backend, as a
    #   JSON document. A secret value must be a reference to a
    #   BACKEND-scoped environment variable, in the form $\{env:NAME}. If
    #   you omit this, the default settings are used.
    #   @return [String]
    #
    # @!attribute [rw] database
    #   The database settings for the environment. If you omit this, the
    #   plan's defaults are used. A value above the limit of the account's
    #   plan causes the next deployment to fail, not this request, because
    #   the plan can change between the two.
    #   @return [Types::DatabaseConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentBackendConfigRequest AWS API Documentation
    #
    class EnvironmentBackendConfigRequest < Struct.new(
      :auth,
      :database)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about the backend settings for an environment.
    #
    # @!attribute [rw] database_log_config
    #   The delivery settings for the environment's database logs.
    #   @return [Types::DatabaseLogConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentBackendSummary AWS API Documentation
    #
    class EnvironmentBackendSummary < Struct.new(
      :database_log_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Git source settings for an environment.
    #
    # @!attribute [rw] branch_match_patterns
    #   The branch name patterns that trigger a deployment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] deployment_trigger_events
    #   The Git events that trigger a deployment.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentGitSource AWS API Documentation
    #
    class EnvironmentGitSource < Struct.new(
      :branch_match_patterns,
      :deployment_trigger_events)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Git source settings to apply to an environment.
    #
    # @!attribute [rw] branch_match_patterns
    #   The branch name patterns that trigger a deployment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] deployment_trigger_events
    #   The Git events that trigger a deployment.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentGitSourceRequest AWS API Documentation
    #
    class EnvironmentGitSourceRequest < Struct.new(
      :branch_match_patterns,
      :deployment_trigger_events)
      SENSITIVE = []
      include Aws::Structure
    end

    # The VPC network configuration for an environment.
    #
    # @!attribute [rw] build_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access during builds.
    #   @return [String]
    #
    # @!attribute [rw] compute_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access at runtime.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentNetworkConfig AWS API Documentation
    #
    class EnvironmentNetworkConfig < Struct.new(
      :build_network_connector_arn,
      :compute_network_connector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The VPC network configuration to set for an environment.
    #
    # @!attribute [rw] build_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access during builds.
    #   @return [String]
    #
    # @!attribute [rw] compute_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access at runtime.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentNetworkConfigRequest AWS API Documentation
    #
    class EnvironmentNetworkConfigRequest < Struct.new(
      :build_network_connector_arn,
      :compute_network_connector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IAM role settings for an environment.
    #
    # @!attribute [rw] execution_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #   @return [String]
    #
    # @!attribute [rw] permission_mode
    #   The permission mode for the environment's IAM role. The default is
    #   SCOPED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentPermissionsConfigRequest AWS API Documentation
    #
    class EnvironmentPermissionsConfigRequest < Struct.new(
      :execution_role_arn,
      :permission_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source configuration for an environment.
    #
    # @note EnvironmentSourceConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of EnvironmentSourceConfig corresponding to the set member.
    #
    # @!attribute [rw] git_source
    #   The Git source information.
    #   @return [Types::EnvironmentGitSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentSourceConfig AWS API Documentation
    #
    class EnvironmentSourceConfig < Struct.new(
      :git_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitSource < EnvironmentSourceConfig; end
      class Unknown < EnvironmentSourceConfig; end
    end

    # The source configuration to apply to an environment.
    #
    # @note EnvironmentSourceConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] git_source
    #   The Git source information.
    #   @return [Types::EnvironmentGitSourceRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentSourceConfigRequest AWS API Documentation
    #
    class EnvironmentSourceConfigRequest < Struct.new(
      :git_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitSource < EnvironmentSourceConfigRequest; end
      class Unknown < EnvironmentSourceConfigRequest; end
    end

    # Summary information for an environment.
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the environment.
    #   @return [Types::EnvironmentSourceConfig]
    #
    # @!attribute [rw] waf_log_configs
    #   A list of the environment's AWS WAF log configurations. Omitted
    #   when the environment has no WAF log configuration.
    #   @return [Array<Types::WafLogConfig>]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the environment.
    #   @return [Types::EnvironmentWebConfigSummary]
    #
    # @!attribute [rw] backend
    #   The backend log settings for the environment. Present only when the
    #   app has a backend.
    #   @return [Types::EnvironmentBackendSummary]
    #
    # @!attribute [rw] created_at
    #   The time at which the environment was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the environment was last updated. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentSummary AWS API Documentation
    #
    class EnvironmentSummary < Struct.new(
      :app_name,
      :environment_name,
      :environment_arn,
      :type,
      :source_config,
      :waf_log_configs,
      :web,
      :backend,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The backend settings to update for an environment. If you omit a
    # member, that setting is unchanged.
    #
    # @!attribute [rw] auth
    #   The authentication settings for the environment's backend, as a
    #   JSON document. If you omit this, the stored settings are unchanged.
    #   Specify an empty JSON object (\{}) to reset the settings to the
    #   defaults.
    #   @return [String]
    #
    # @!attribute [rw] database
    #   The database settings for the environment. If you omit this, the
    #   stored settings are unchanged. If you specify this, it replaces the
    #   stored settings, so a member that you omit uses the plan's default.
    #   A value above the limit of the account's plan causes the next
    #   deployment to fail, not this request, because the plan can change
    #   between the two.
    #   @return [Types::DatabaseConfigRequest]
    #
    # @!attribute [rw] database_log_config
    #   The delivery settings for the environment's database logs. If you
    #   omit this, the stored settings are unchanged. You can specify this
    #   only when the app has a backend, unless the request only turns off
    #   delivery destinations.
    #   @return [Types::DatabaseLogConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentUpdateBackendRequest AWS API Documentation
    #
    class EnvironmentUpdateBackendRequest < Struct.new(
      :auth,
      :database,
      :database_log_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The VPC network configuration to update for an environment.
    #
    # @!attribute [rw] build_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access during builds. Set an empty value to remove it.
    #   @return [String]
    #
    # @!attribute [rw] compute_network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector used for VPC
    #   access at runtime. Set an empty value to remove it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentUpdateNetworkConfigRequest AWS API Documentation
    #
    class EnvironmentUpdateNetworkConfigRequest < Struct.new(
      :build_network_connector_arn,
      :compute_network_connector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The source configuration to update for an environment.
    #
    # @note EnvironmentUpdateSourceConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] git_source
    #   The Git source information.
    #   @return [Types::EnvironmentGitSourceRequest]
    #
    # @!attribute [rw] no_source
    #   Removes the configured source repository.
    #   @return [Types::NoSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentUpdateSourceConfigRequest AWS API Documentation
    #
    class EnvironmentUpdateSourceConfigRequest < Struct.new(
      :git_source,
      :no_source,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class GitSource < EnvironmentUpdateSourceConfigRequest; end
      class NoSource < EnvironmentUpdateSourceConfigRequest; end
      class Unknown < EnvironmentUpdateSourceConfigRequest; end
    end

    # The web hosting settings to update for an environment.
    #
    # @!attribute [rw] access_log_config
    #   The access log delivery settings.
    #   @return [Types::AccessLogConfigRequest]
    #
    # @!attribute [rw] environment_alias_config
    #   The alias routing settings for the environment.
    #   @return [Types::EnvironmentAliasConfig]
    #
    # @!attribute [rw] skew_protection_config
    #   The version skew protection settings.
    #   @return [Types::SkewProtectionConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentUpdateWebConfigRequest AWS API Documentation
    #
    class EnvironmentUpdateWebConfigRequest < Struct.new(
      :access_log_config,
      :environment_alias_config,
      :skew_protection_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # An environment variable to set.
    #
    # @!attribute [rw] key
    #   The key of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment.
    #   @return [String]
    #
    # @!attribute [rw] comment
    #   An optional comment describing the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope where the environment variable is available. Valid values
    #   are BUILD, RUNTIME, BACKEND, and ALL. The default is ALL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentVariableInput AWS API Documentation
    #
    class EnvironmentVariableInput < Struct.new(
      :key,
      :value,
      :type,
      :comment,
      :scope)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # An environment variable for an environment.
    #
    # @!attribute [rw] key
    #   The key of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the environment variable. Omitted for secrets.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] comment
    #   An optional comment describing the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] source_integration_arn
    #   The Amazon Resource Name (ARN) of the integration that provides this
    #   environment variable, if any.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope where the environment variable is available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentVariableOutput AWS API Documentation
    #
    class EnvironmentVariableOutput < Struct.new(
      :key,
      :value,
      :type,
      :comment,
      :source_integration_arn,
      :scope)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # The web hosting settings for an environment.
    #
    # @!attribute [rw] access_log_config
    #   The access log delivery settings.
    #   @return [Types::AccessLogConfig]
    #
    # @!attribute [rw] environment_alias_config
    #   The alias routing settings for the environment.
    #   @return [Types::EnvironmentAliasConfig]
    #
    # @!attribute [rw] skew_protection_config
    #   The version skew protection settings.
    #   @return [Types::SkewProtectionConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentWebConfig AWS API Documentation
    #
    class EnvironmentWebConfig < Struct.new(
      :access_log_config,
      :environment_alias_config,
      :skew_protection_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The web hosting settings to apply to an environment.
    #
    # @!attribute [rw] environment_alias_config
    #   The alias routing settings for the environment.
    #   @return [Types::EnvironmentAliasConfig]
    #
    # @!attribute [rw] skew_protection_config
    #   The version skew protection settings.
    #   @return [Types::SkewProtectionConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentWebConfigRequest AWS API Documentation
    #
    class EnvironmentWebConfigRequest < Struct.new(
      :environment_alias_config,
      :skew_protection_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary of the web hosting settings for an environment.
    #
    # @!attribute [rw] access_log_config
    #   The access log delivery settings.
    #   @return [Types::AccessLogConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/EnvironmentWebConfigSummary AWS API Documentation
    #
    class EnvironmentWebConfigSummary < Struct.new(
      :access_log_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # A file in a repository.
    #
    # @!attribute [rw] absolute_path
    #   The path from the root of the repository, for example
    #   src/app/index.ts.
    #   @return [String]
    #
    # @!attribute [rw] relative_path
    #   The name relative to the folder that was listed, for example
    #   index.ts.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/FileReference AWS API Documentation
    #
    class FileReference < Struct.new(
      :absolute_path,
      :relative_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # A folder in a repository.
    #
    # @!attribute [rw] absolute_path
    #   The path from the root of the repository, for example src/app.
    #   @return [String]
    #
    # @!attribute [rw] relative_path
    #   The name relative to the folder that was listed, for example app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/FolderReference AWS API Documentation
    #
    class FolderReference < Struct.new(
      :absolute_path,
      :relative_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAccessControlRequest AWS API Documentation
    #
    class GetAccessControlRequest < Struct.new(
      :app_name,
      :environment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] provider_type
    #   The type of identity provider.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope that the access control configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that determines which users are granted access.
    #   @return [Types::AccessControlRule]
    #
    # @!attribute [rw] status
    #   The status of the access control configuration.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] enabled_at
    #   The time at which access control was enabled for the environment.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the access control configuration was last updated.
    #   The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAccessControlResponse AWS API Documentation
    #
    class GetAccessControlResponse < Struct.new(
      :app_name,
      :environment_name,
      :provider_type,
      :scope,
      :rule,
      :status,
      :status_reason,
      :enabled_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAliasRequest AWS API Documentation
    #
    class GetAliasRequest < Struct.new(
      :app_name,
      :environment_name,
      :alias_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @!attribute [rw] alias_arn
    #   The Amazon Resource Name (ARN) of the alias.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the alias.
    #   @return [String]
    #
    # @!attribute [rw] url
    #   The URL of the alias.
    #   @return [String]
    #
    # @!attribute [rw] routing_config
    #   The traffic routing configuration.
    #   @return [Array<Types::RoutingConfigEntry>]
    #
    # @!attribute [rw] gradual_rollout_config
    #   The gradual rollout settings.
    #   @return [Types::GradualRolloutConfig]
    #
    # @!attribute [rw] gradual_rollout_state
    #   The current state of the gradual rollout.
    #   @return [Types::GradualRolloutState]
    #
    # @!attribute [rw] created_at
    #   The time at which the alias was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the alias was last updated. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAliasResponse AWS API Documentation
    #
    class GetAliasResponse < Struct.new(
      :alias_name,
      :alias_arn,
      :type,
      :url,
      :routing_config,
      :gradual_rollout_config,
      :gradual_rollout_state,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the API key
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] api_key_id
    #   The ID of the API key to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetApiKeyRequest AWS API Documentation
    #
    class GetApiKeyRequest < Struct.new(
      :branch_arn,
      :api_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] api_key
    #   The value of the API key. The key value is a credential. Store it
    #   securely and don't log it.
    #   @return [String]
    #
    # @!attribute [rw] api_key_id
    #   The ID of the API key. Use the ID to identify the key when you list
    #   or revoke keys.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the API key was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The status of the API key.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The time at which the API key was last updated. The value is in
    #   ISO-8601 format. For a key that was never updated, this is the same
    #   as the creation time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetApiKeyResponse AWS API Documentation
    #
    class GetApiKeyResponse < Struct.new(
      :api_key,
      :api_key_id,
      :created_at,
      :status,
      :updated_at)
      SENSITIVE = [:api_key]
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAppRequest AWS API Documentation
    #
    class GetAppRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] app_arn
    #   The Amazon Resource Name (ARN) of the app.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the app.
    #   @return [Types::AppSourceConfig]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the app.
    #   @return [Types::AppWebConfig]
    #
    # @!attribute [rw] backend
    #   The backend settings for the app. Present only when the app has a
    #   backend.
    #   @return [Types::AppBackend]
    #
    # @!attribute [rw] waf_configs
    #   A list of the app's AWS WAF configurations. Omitted when the app
    #   has no web ACL association.
    #   @return [Array<Types::WafConfig>]
    #
    # @!attribute [rw] created_at
    #   The time at which the app was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the app was last updated. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetAppResponse AWS API Documentation
    #
    class GetAppResponse < Struct.new(
      :app_name,
      :app_arn,
      :source_config,
      :web,
      :backend,
      :waf_configs,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] branch_name
    #   The name of the branch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetBranchRequest AWS API Documentation
    #
    class GetBranchRequest < Struct.new(
      :app_name,
      :environment_name,
      :branch_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] branch_name
    #   The name of the branch.
    #   @return [String]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch.
    #   @return [String]
    #
    # @!attribute [rw] git_branch_name
    #   The name of the Git branch that the branch was created for. Present
    #   only for a branch that was created for a Git branch.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the branch was created. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] backend
    #   The backend of the branch. If Amplify can't read the state of the
    #   backend, the request fails.
    #   @return [Types::BranchBackend]
    #
    # @!attribute [rw] source_branch
    #   The branch that this branch was restored from, and the point in time
    #   it was restored to. Present only for a branch that was created by
    #   RestoreBranch.
    #   @return [Types::RestoreSourceBranch]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetBranchResponse AWS API Documentation
    #
    class GetBranchResponse < Struct.new(
      :app_name,
      :environment_name,
      :branch_name,
      :branch_arn,
      :git_branch_name,
      :created_at,
      :backend,
      :source_branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDeploymentRequest AWS API Documentation
    #
    class GetDeploymentRequest < Struct.new(
      :app_name,
      :environment_name,
      :deployment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_arn
    #   The Amazon Resource Name (ARN) of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the deployment.
    #   @return [Types::DeploymentSourceConfig]
    #
    # @!attribute [rw] description
    #   The description of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] aliases
    #   The aliases.
    #   @return [Array<Types::AliasSummary>]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::EnvironmentVariableOutput>]
    #
    # @!attribute [rw] created_at
    #   The time at which the deployment was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] started_at
    #   The time at which processing started. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which processing ended. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] expired_at
    #   The time at which the deployment expired. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   A code that identifies the reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] session_policy
    #   The IAM session policy, as a JSON document, that the app's runtime
    #   was scoped to for this deployment.
    #   @return [String]
    #
    # @!attribute [rw] branch
    #   The branch that the deployment ran against. Present after the
    #   deployment's branch exists.
    #   @return [Types::DeploymentBranch]
    #
    # @!attribute [rw] backend
    #   The backend settings that the deployment captured when it was
    #   created. Present only when the app has a backend.
    #   @return [Types::DeploymentBackend]
    #
    # @!attribute [rw] steps
    #   The steps of the deployment. Each step that applies to the
    #   deployment is present from the time that the deployment is created.
    #   @return [Types::DeploymentSteps]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDeploymentResponse AWS API Documentation
    #
    class GetDeploymentResponse < Struct.new(
      :app_name,
      :deployment_id,
      :deployment_arn,
      :environment_name,
      :source_config,
      :description,
      :status,
      :domain_name,
      :aliases,
      :environment_variables,
      :created_at,
      :started_at,
      :ended_at,
      :expired_at,
      :status_reason,
      :status_reason_code,
      :session_policy,
      :branch,
      :backend,
      :steps)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainAssociationRequest AWS API Documentation
    #
    class GetDomainAssociationRequest < Struct.new(
      :app_name,
      :domain_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_association_arn
    #   The Amazon Resource Name (ARN) of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] routing
    #   The routing configuration for the domain.
    #   @return [Types::Routing]
    #
    # @!attribute [rw] dns_management_type
    #   How DNS records for the domain are managed.
    #   @return [String]
    #
    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   A code that identifies the reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] status_message
    #   A message describing the status.
    #   @return [String]
    #
    # @!attribute [rw] ownership_verification_status
    #   The status of domain ownership verification.
    #   @return [String]
    #
    # @!attribute [rw] certificate_status
    #   The status of the domain's TLS certificate.
    #   @return [String]
    #
    # @!attribute [rw] dns_records
    #   The DNS records that must be configured for the domain.
    #   @return [Array<Types::DnsRecord>]
    #
    # @!attribute [rw] created_at
    #   The time at which the domain association was created. The value is
    #   in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the domain association was last updated. The value
    #   is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainAssociationResponse AWS API Documentation
    #
    class GetDomainAssociationResponse < Struct.new(
      :domain_association_arn,
      :domain_name,
      :app_name,
      :routing,
      :dns_management_type,
      :domain_status,
      :status_reason_code,
      :status_message,
      :ownership_verification_status,
      :certificate_status,
      :dns_records,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The domain name.
    #   @return [String]
    #
    # @!attribute [rw] callback_url
    #   The URL to return to after the registrar setup completes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainConnectUrlRequest AWS API Documentation
    #
    class GetDomainConnectUrlRequest < Struct.new(
      :app_name,
      :domain_name,
      :callback_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   Whether one-click setup is available for the domain's registrar.
    #   @return [String]
    #
    # @!attribute [rw] signed_redirect_url
    #   The signed URL that starts the registrar setup. Present only when
    #   one-click setup is available.
    #   @return [String]
    #
    # @!attribute [rw] provider_id
    #   The identifier of the domain's registrar.
    #   @return [String]
    #
    # @!attribute [rw] provider_display_name
    #   The display name of the domain's registrar.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetDomainConnectUrlResponse AWS API Documentation
    #
    class GetDomainConnectUrlResponse < Struct.new(
      :status,
      :signed_redirect_url,
      :provider_id,
      :provider_display_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironmentRequest AWS API Documentation
    #
    class GetEnvironmentRequest < Struct.new(
      :app_name,
      :environment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_permission_mode
    #   The permission mode for the environment's IAM role.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the environment.
    #   @return [Types::EnvironmentSourceConfig]
    #
    # @!attribute [rw] waf_log_configs
    #   A list of the environment's AWS WAF log configurations. Omitted
    #   when the environment has no WAF log configuration.
    #   @return [Array<Types::WafLogConfig>]
    #
    # @!attribute [rw] gradual_rollout_config
    #   The gradual rollout settings.
    #   @return [Types::GradualRolloutConfig]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the environment.
    #   @return [Types::EnvironmentWebConfig]
    #
    # @!attribute [rw] backend
    #   The backend settings for the environment. Database is present only
    #   when the app has a backend. Auth is present whenever it is stored.
    #   @return [Types::EnvironmentBackend]
    #
    # @!attribute [rw] network_config
    #   The VPC network configuration for the environment.
    #   @return [Types::EnvironmentNetworkConfig]
    #
    # @!attribute [rw] created_at
    #   The time at which the environment was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the environment was last updated. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironmentResponse AWS API Documentation
    #
    class GetEnvironmentResponse < Struct.new(
      :app_name,
      :environment_name,
      :environment_arn,
      :type,
      :environment_role_arn,
      :environment_role_permission_mode,
      :source_config,
      :waf_log_configs,
      :gradual_rollout_config,
      :web,
      :backend,
      :network_config,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironmentsForNetworkConnectorRequest AWS API Documentation
    #
    class GetEnvironmentsForNetworkConnectorRequest < Struct.new(
      :network_connector_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_references
    #   The environments that use the network connector.
    #   @return [Array<Types::ConnectorReferenceSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetEnvironmentsForNetworkConnectorResponse AWS API Documentation
    #
    class GetEnvironmentsForNetworkConnectorResponse < Struct.new(
      :connector_references,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #   @return [String]
    #
    # @!attribute [rw] repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #   @return [String]
    #
    # @!attribute [rw] file_path
    #   The path of the file, relative to the root of the repository, for
    #   example package.json.
    #   @return [String]
    #
    # @!attribute [rw] branch
    #   The name of the branch to read from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFileRequest AWS API Documentation
    #
    class GetFileRequest < Struct.new(
      :provider,
      :owner,
      :repository_name,
      :repository_path,
      :file_path,
      :branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] file_path
    #   The path of the file that was returned.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The contents of the file.
    #   @return [String]
    #
    # @!attribute [rw] sha
    #   The Git object ID (blob SHA) of the file's contents. It changes
    #   whenever the file's contents change.
    #   @return [String]
    #
    # @!attribute [rw] size
    #   The size of the file, in bytes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFileResponse AWS API Documentation
    #
    class GetFileResponse < Struct.new(
      :file_path,
      :content,
      :sha,
      :size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #   @return [String]
    #
    # @!attribute [rw] repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #   @return [String]
    #
    # @!attribute [rw] folder_path
    #   The path of the folder, relative to the root of the repository, for
    #   example src/app. To list the root of the repository, use /.
    #   @return [String]
    #
    # @!attribute [rw] branch
    #   The name of the branch to read from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFolderRequest AWS API Documentation
    #
    class GetFolderRequest < Struct.new(
      :provider,
      :owner,
      :repository_name,
      :repository_path,
      :folder_path,
      :branch)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] folder_path
    #   The path of the folder that was listed.
    #   @return [String]
    #
    # @!attribute [rw] sub_folders
    #   The folders directly inside the folder.
    #   @return [Array<Types::FolderReference>]
    #
    # @!attribute [rw] files
    #   The files directly inside the folder.
    #   @return [Array<Types::FileReference>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetFolderResponse AWS API Documentation
    #
    class GetFolderResponse < Struct.new(
      :folder_path,
      :sub_folders,
      :files)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIdentityProviderConfigRequest AWS API Documentation
    #
    class GetIdentityProviderConfigRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] identity_provider_name
    #   The name of the identity provider.
    #   @return [String]
    #
    # @!attribute [rw] identity_provider_config
    #   The identity provider configuration.
    #   @return [Types::IdentityProviderConfig]
    #
    # @!attribute [rw] status
    #   The status of the identity provider configuration.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the identity provider configuration was created.
    #   The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the identity provider configuration was last
    #   updated. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIdentityProviderConfigResponse AWS API Documentation
    #
    class GetIdentityProviderConfigResponse < Struct.new(
      :app_name,
      :identity_provider_name,
      :identity_provider_config,
      :status,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConfigurationRequest AWS API Documentation
    #
    class GetIntegrationConfigurationRequest < Struct.new(
      :integration_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_type_id
    #   The ID of the integration type.
    #   @return [String]
    #
    # @!attribute [rw] resource_configuration
    #   The resource configuration for the integration.
    #   @return [Types::ResourceConfiguration]
    #
    # @!attribute [rw] created_at
    #   The time at which the integration configuration was created. The
    #   value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the integration configuration was last updated.
    #   The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::IntegrationEnvironmentVariable>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConfigurationResponse AWS API Documentation
    #
    class GetIntegrationConfigurationResponse < Struct.new(
      :integration_name,
      :integration_arn,
      :integration_type_id,
      :resource_configuration,
      :created_at,
      :updated_at,
      :environment_variables)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_id
    #   The ID of the integration connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConnectionRequest AWS API Documentation
    #
    class GetIntegrationConnectionRequest < Struct.new(
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection_id
    #   The ID of the integration connection.
    #   @return [String]
    #
    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the integration connection was created. The value
    #   is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the integration connection was last updated. The
    #   value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetIntegrationConnectionResponse AWS API Documentation
    #
    class GetIntegrationConnectionResponse < Struct.new(
      :connection_id,
      :integration_name,
      :integration_arn,
      :environment_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetNetworkConnectorRequest AWS API Documentation
    #
    class GetNetworkConnectorRequest < Struct.new(
      :network_connector_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The IDs of the subnets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The IDs of the security groups.
    #   @return [Array<String>]
    #
    # @!attribute [rw] network_connector_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the network
    #   connector.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the network connector was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the network connector was last updated. The value
    #   is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetNetworkConnectorResponse AWS API Documentation
    #
    class GetNetworkConnectorResponse < Struct.new(
      :network_connector_name,
      :network_connector_arn,
      :subnet_ids,
      :security_group_ids,
      :network_connector_role_arn,
      :status,
      :status_reason,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the production branch of the
    #   Production environment. Other branches can't be restored.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetRestoreWindowRequest AWS API Documentation
    #
    class GetRestoreWindowRequest < Struct.new(
      :branch_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] earliest_restorable_time
    #   The earliest time that you can restore the production branch to.
    #   Absent when no restore window is available yet.
    #   @return [Time]
    #
    # @!attribute [rw] latest_restorable_time
    #   The latest time that you can restore the production branch to.
    #   Absent when no restore window is available yet.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetRestoreWindowResponse AWS API Documentation
    #
    class GetRestoreWindowResponse < Struct.new(
      :earliest_restorable_time,
      :latest_restorable_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetSourceUploadRequest AWS API Documentation
    #
    class GetSourceUploadRequest < Struct.new(
      :source_upload_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @!attribute [rw] zip_upload
    #   The .zip file upload information.
    #   @return [Types::ZipUpload]
    #
    # @!attribute [rw] created_at
    #   The time at which the source upload was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] upload_expires_at
    #   The time at which the upload expires. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] size_in_bytes
    #   The size of the source upload, in bytes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GetSourceUploadResponse AWS API Documentation
    #
    class GetSourceUploadResponse < Struct.new(
      :source_upload_id,
      :zip_upload,
      :created_at,
      :upload_expires_at,
      :size_in_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A branch of a repository.
    #
    # @!attribute [rw] name
    #   The name of the branch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GitBranchSummary AWS API Documentation
    #
    class GitBranchSummary < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Git connection doesn't exist, or the Git provider no longer
    # accepts its access. For example, the app was uninstalled or access was
    # revoked. Reconnect the Git provider account, and then try again.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GitConnectionDisconnectedException AWS API Documentation
    #
    class GitConnectionDisconnectedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Git provider account that is connected to your AWS account.
    #
    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, this is the user or organization name.
    #
    #   * For GitLab, this is the user name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GitConnectionSummary AWS API Documentation
    #
    class GitConnectionSummary < Struct.new(
      :provider,
      :owner)
      SENSITIVE = []
      include Aws::Structure
    end

    # The settings for a gradual rollout.
    #
    # @note GradualRolloutConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @note GradualRolloutConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of GradualRolloutConfig corresponding to the set member.
    #
    # @!attribute [rw] preset_config
    #   The predefined gradual rollout schedule.
    #   @return [Types::PresetConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GradualRolloutConfig AWS API Documentation
    #
    class GradualRolloutConfig < Struct.new(
      :preset_config,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PresetConfig < GradualRolloutConfig; end
      class Unknown < GradualRolloutConfig; end
    end

    # The current state of a gradual rollout.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] source_routing_config
    #   The traffic routing at the start of the gradual rollout.
    #   @return [Array<Types::RoutingConfigEntry>]
    #
    # @!attribute [rw] target_routing_config
    #   The traffic routing at the end of the gradual rollout.
    #   @return [Array<Types::RoutingConfigEntry>]
    #
    # @!attribute [rw] schedule
    #   The stages of the gradual rollout.
    #   @return [Array<Types::RolloutStage>]
    #
    # @!attribute [rw] current_stage_index
    #   The index of the current gradual rollout stage.
    #   @return [Integer]
    #
    # @!attribute [rw] started_at
    #   The time at which processing started. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which processing ended. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/GradualRolloutState AWS API Documentation
    #
    class GradualRolloutState < Struct.new(
      :status,
      :source_routing_config,
      :target_routing_config,
      :schedule,
      :current_stage_index,
      :started_at,
      :ended_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The IAM Identity Center settings for an identity provider.
    #
    # @!attribute [rw] instance_arn
    #   The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    #   @return [String]
    #
    # @!attribute [rw] group_id
    #   The ID of the IAM Identity Center group that is granted access.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IamIdentityCenterConfig AWS API Documentation
    #
    class IamIdentityCenterConfig < Struct.new(
      :instance_arn,
      :group_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The identity provider configuration for a Gen 3 app.
    #
    # @note IdentityProviderConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of IdentityProviderConfig corresponding to the set member.
    #
    # @!attribute [rw] oidc
    #   The OpenID Connect (OIDC) settings.
    #   @return [Types::OidcConfigOutput]
    #
    # @!attribute [rw] iam_identity_center
    #   The IAM Identity Center settings.
    #   @return [Types::IamIdentityCenterConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IdentityProviderConfig AWS API Documentation
    #
    class IdentityProviderConfig < Struct.new(
      :oidc,
      :iam_identity_center,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Oidc < IdentityProviderConfig; end
      class IamIdentityCenter < IdentityProviderConfig; end
      class Unknown < IdentityProviderConfig; end
    end

    # The identity provider configuration to apply to a Gen 3 app.
    #
    # @note IdentityProviderConfigRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] oidc
    #   The OpenID Connect (OIDC) settings.
    #   @return [Types::OidcConfig]
    #
    # @!attribute [rw] iam_identity_center
    #   The IAM Identity Center settings.
    #   @return [Types::IamIdentityCenterConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IdentityProviderConfigRequest AWS API Documentation
    #
    class IdentityProviderConfigRequest < Struct.new(
      :oidc,
      :iam_identity_center,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Oidc < IdentityProviderConfigRequest; end
      class IamIdentityCenter < IdentityProviderConfigRequest; end
      class Unknown < IdentityProviderConfigRequest; end
    end

    # Summary information for an integration configuration.
    #
    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_type_id
    #   The ID of the integration type.
    #   @return [String]
    #
    # @!attribute [rw] resource_configuration
    #   The resource configuration for the integration.
    #   @return [Types::ResourceConfiguration]
    #
    # @!attribute [rw] created_at
    #   The time at which the integration configuration was created. The
    #   value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the integration configuration was last updated.
    #   The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::IntegrationEnvironmentVariable>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationConfigurationSummary AWS API Documentation
    #
    class IntegrationConfigurationSummary < Struct.new(
      :integration_name,
      :integration_arn,
      :integration_type_id,
      :resource_configuration,
      :created_at,
      :updated_at,
      :environment_variables)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for an integration connection.
    #
    # @!attribute [rw] connection_id
    #   The ID of the integration connection.
    #   @return [String]
    #
    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the integration connection was created. The value
    #   is in ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the integration connection was last updated. The
    #   value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationConnectionSummary AWS API Documentation
    #
    class IntegrationConnectionSummary < Struct.new(
      :connection_id,
      :integration_name,
      :integration_arn,
      :environment_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # An environment variable provided by an integration.
    #
    # @!attribute [rw] key
    #   The key of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] key_override
    #   An alternate key to expose the environment variable under in your
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the environment variable. Omitted for secrets.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment variable.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationEnvironmentVariable AWS API Documentation
    #
    class IntegrationEnvironmentVariable < Struct.new(
      :key,
      :key_override,
      :value,
      :type)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # An environment variable declared by an integration type.
    #
    # @!attribute [rw] key
    #   The key of the environment variable.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationEnvironmentVariableDescriptor AWS API Documentation
    #
    class IntegrationEnvironmentVariableDescriptor < Struct.new(
      :key)
      SENSITIVE = []
      include Aws::Structure
    end

    # An environment variable to set for an integration.
    #
    # @!attribute [rw] key
    #   The key of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] key_override
    #   An alternate key to expose the environment variable under in your
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the environment variable.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the environment variable.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationEnvironmentVariableInput AWS API Documentation
    #
    class IntegrationEnvironmentVariableInput < Struct.new(
      :key,
      :key_override,
      :value,
      :type)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # An available integration type.
    #
    # @!attribute [rw] id
    #   The ID of the integration.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the resource.
    #   @return [String]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::IntegrationEnvironmentVariableDescriptor>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/IntegrationType AWS API Documentation
    #
    class IntegrationType < Struct.new(
      :id,
      :name,
      :environment_variables)
      SENSITIVE = []
      include Aws::Structure
    end

    # An internal error occurred. Retry the request.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before you retry the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAccessControlsRequest AWS API Documentation
    #
    class ListAccessControlsRequest < Struct.new(
      :app_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] access_controls
    #   The access control configurations.
    #   @return [Array<Types::AccessControlSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAccessControlsResponse AWS API Documentation
    #
    class ListAccessControlsResponse < Struct.new(
      :access_controls,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAliasesRequest AWS API Documentation
    #
    class ListAliasesRequest < Struct.new(
      :app_name,
      :environment_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] aliases
    #   The aliases.
    #   @return [Array<Types::AliasSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAliasesResponse AWS API Documentation
    #
    class ListAliasesResponse < Struct.new(
      :aliases,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch to list the API keys
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status to filter by. If you specify a status, the response
    #   includes only the keys that have that status. If you omit this, the
    #   response includes keys in every status.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListApiKeysRequest AWS API Documentation
    #
    class ListApiKeysRequest < Struct.new(
      :branch_arn,
      :status,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] api_keys
    #   The API keys for the branch. Each item includes the key's metadata,
    #   not its value.
    #   @return [Array<Types::ApiKeySummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results.
    #   This value is null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListApiKeysResponse AWS API Documentation
    #
    class ListApiKeysResponse < Struct.new(
      :api_keys,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAppsRequest AWS API Documentation
    #
    class ListAppsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] apps
    #   The Gen 3 apps.
    #   @return [Array<Types::AppSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListAppsResponse AWS API Documentation
    #
    class ListAppsResponse < Struct.new(
      :apps,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListBranchesRequest AWS API Documentation
    #
    class ListBranchesRequest < Struct.new(
      :app_name,
      :environment_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branches
    #   The branches for the environment.
    #   @return [Array<Types::BranchSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results.
    #   This value is null when there are no more results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListBranchesResponse AWS API Documentation
    #
    class ListBranchesResponse < Struct.new(
      :branches,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForAppRequest AWS API Documentation
    #
    class ListDeploymentsForAppRequest < Struct.new(
      :app_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] deployments
    #   The deployments.
    #   @return [Array<Types::DeploymentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForAppResponse AWS API Documentation
    #
    class ListDeploymentsForAppResponse < Struct.new(
      :deployments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForEnvironmentRequest AWS API Documentation
    #
    class ListDeploymentsForEnvironmentRequest < Struct.new(
      :app_name,
      :environment_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] deployments
    #   The deployments.
    #   @return [Array<Types::DeploymentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDeploymentsForEnvironmentResponse AWS API Documentation
    #
    class ListDeploymentsForEnvironmentResponse < Struct.new(
      :deployments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForAccountRequest AWS API Documentation
    #
    class ListDomainAssociationsForAccountRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_associations
    #   The domain associations.
    #   @return [Array<Types::DomainAssociationAccountSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForAccountResponse AWS API Documentation
    #
    class ListDomainAssociationsForAccountResponse < Struct.new(
      :domain_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForAppRequest AWS API Documentation
    #
    class ListDomainAssociationsForAppRequest < Struct.new(
      :app_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_associations
    #   The domain associations.
    #   @return [Array<Types::DomainAssociationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListDomainAssociationsForAppResponse AWS API Documentation
    #
    class ListDomainAssociationsForAppResponse < Struct.new(
      :domain_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironmentVariablesRequest AWS API Documentation
    #
    class ListEnvironmentVariablesRequest < Struct.new(
      :app_name,
      :environment_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::EnvironmentVariableOutput>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironmentVariablesResponse AWS API Documentation
    #
    class ListEnvironmentVariablesResponse < Struct.new(
      :environment_variables,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironmentsRequest AWS API Documentation
    #
    class ListEnvironmentsRequest < Struct.new(
      :app_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environments
    #   The environments.
    #   @return [Array<Types::EnvironmentSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListEnvironmentsResponse AWS API Documentation
    #
    class ListEnvironmentsResponse < Struct.new(
      :environments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository, which is the last segment of
    #   RepositoryPath.
    #   @return [String]
    #
    # @!attribute [rw] repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app. To get this value, call ListRepositories.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitBranchesRequest AWS API Documentation
    #
    class ListGitBranchesRequest < Struct.new(
      :provider,
      :owner,
      :repository_name,
      :repository_path,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branches
    #   The branches of the repository.
    #   @return [Array<Types::GitBranchSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in the next request to get the next page of
    #   results. This value is absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitBranchesResponse AWS API Documentation
    #
    class ListGitBranchesResponse < Struct.new(
      :branches,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitConnectionsRequest AWS API Documentation
    #
    class ListGitConnectionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] git_connections
    #   The connected Git provider accounts.
    #   @return [Array<Types::GitConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in the next request to get the next page of
    #   results. This value is absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListGitConnectionsResponse AWS API Documentation
    #
    class ListGitConnectionsResponse < Struct.new(
      :git_connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConfigurationsRequest AWS API Documentation
    #
    class ListIntegrationConfigurationsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_configurations
    #   The integration configurations.
    #   @return [Array<Types::IntegrationConfigurationSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConfigurationsResponse AWS API Documentation
    #
    class ListIntegrationConfigurationsResponse < Struct.new(
      :integration_configurations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_arn
    #   The Amazon Resource Name (ARN) of the integration.
    #   @return [String]
    #
    # @!attribute [rw] environment_arn
    #   The Amazon Resource Name (ARN) of the environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConnectionsRequest AWS API Documentation
    #
    class ListIntegrationConnectionsRequest < Struct.new(
      :integration_arn,
      :environment_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_connections
    #   The integration connections.
    #   @return [Array<Types::IntegrationConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationConnectionsResponse AWS API Documentation
    #
    class ListIntegrationConnectionsResponse < Struct.new(
      :integration_connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of integration types to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned from a previous request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationTypesRequest AWS API Documentation
    #
    class ListIntegrationTypesRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_types
    #   The available integration types.
    #   @return [Array<Types::IntegrationType>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent on
    #   the last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListIntegrationTypesResponse AWS API Documentation
    #
    class ListIntegrationTypesResponse < Struct.new(
      :integration_types,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status_filter
    #   Filters the results to network connectors with the specified status.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListNetworkConnectorsRequest AWS API Documentation
    #
    class ListNetworkConnectorsRequest < Struct.new(
      :status_filter,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_connectors
    #   The network connectors.
    #   @return [Array<Types::NetworkConnectorSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListNetworkConnectorsResponse AWS API Documentation
    #
    class ListNetworkConnectorsResponse < Struct.new(
      :network_connectors,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] target_plan
    #   The plan to check the account's resources against.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of violations to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token returned from a previous request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListPlanViolationsRequest AWS API Documentation
    #
    class ListPlanViolationsRequest < Struct.new(
      :target_plan,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] violations
    #   The reasons the account's resources do not fit the target plan.
    #   Empty when the account fits the target plan
    #   @return [Array<Types::PlanViolation>]
    #
    # @!attribute [rw] next_token
    #   A pagination token to retrieve the next page of results. Absent on
    #   the last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListPlanViolationsResponse AWS API Documentation
    #
    class ListPlanViolationsResponse < Struct.new(
      :violations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, specify the user or organization name.
    #
    #   * For GitLab, specify the user name.
    #
    #   To get this value, call ListGitConnections.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListRepositoriesRequest AWS API Documentation
    #
    class ListRepositoriesRequest < Struct.new(
      :provider,
      :owner,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repositories
    #   The repositories that the connection can access.
    #   @return [Array<Types::RepositorySummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in the next request to get the next page of
    #   results. This value is absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListRepositoriesResponse AWS API Documentation
    #
    class ListRepositoriesResponse < Struct.new(
      :repositories,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListSourceUploadsRequest AWS API Documentation
    #
    class ListSourceUploadsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_uploads
    #   The source uploads.
    #   @return [Array<Types::SourceUploadSummary>]
    #
    # @!attribute [rw] next_token
    #   The pagination token returned in a previous response, used to
    #   retrieve the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListSourceUploadsResponse AWS API Documentation
    #
    class ListSourceUploadsResponse < Struct.new(
      :source_uploads,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list the tags for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags for the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The database migration step of a deployment. A step with no migrations
    # to apply succeeds with an empty list of applied migrations.
    #
    # @!attribute [rw] status
    #   The status of the step.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   The time at which the step started.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   The time at which the step ended.
    #   @return [Time]
    #
    # @!attribute [rw] applied_migration_names
    #   The names of the migrations that the step applied.
    #   @return [Array<String>]
    #
    # @!attribute [rw] skipped_migration_names
    #   The names of the migrations that the step skipped.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/MigrationStep AWS API Documentation
    #
    class MigrationStep < Struct.new(
      :status,
      :started_at,
      :ended_at,
      :applied_migration_names,
      :skipped_migration_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a network connector.
    #
    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] network_connector_arn
    #   The Amazon Resource Name (ARN) of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/NetworkConnectorSummary AWS API Documentation
    #
    class NetworkConnectorSummary < Struct.new(
      :network_connector_name,
      :network_connector_arn,
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Indicates that no source repository is configured.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/NoSource AWS API Documentation
    #
    class NoSource < Aws::EmptyStructure; end

    # The OpenID Connect (OIDC) settings for an identity provider.
    #
    # @!attribute [rw] issuer_url
    #   The issuer URL for the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   The client ID for the identity provider.
    #   @return [String]
    #
    # @!attribute [rw] client_secret
    #   The client secret for the identity provider.
    #   @return [String]
    #
    # @!attribute [rw] token_type
    #   The type of token used to authorize requests.
    #   @return [String]
    #
    # @!attribute [rw] token_validations
    #   The validations applied to tokens.
    #   @return [Array<String>]
    #
    # @!attribute [rw] authorization_endpoint
    #   The authorization endpoint of the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] token_endpoint
    #   The token endpoint of the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   The OAuth grant type used to obtain tokens.
    #   @return [String]
    #
    # @!attribute [rw] refresh_token_strategy
    #   The strategy used to obtain refresh tokens.
    #   @return [String]
    #
    # @!attribute [rw] authorize_request_params
    #   Additional parameters to include in the authorization request.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] token_request_params
    #   Additional parameters to include in the token request.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/OidcConfig AWS API Documentation
    #
    class OidcConfig < Struct.new(
      :issuer_url,
      :client_id,
      :client_secret,
      :token_type,
      :token_validations,
      :authorization_endpoint,
      :token_endpoint,
      :grant_type,
      :refresh_token_strategy,
      :authorize_request_params,
      :token_request_params)
      SENSITIVE = [:client_secret]
      include Aws::Structure
    end

    # The OpenID Connect (OIDC) settings for an identity provider.
    #
    # @!attribute [rw] issuer_url
    #   The issuer URL for the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] client_id
    #   The client ID for the identity provider.
    #   @return [String]
    #
    # @!attribute [rw] token_type
    #   The type of token used to authorize requests.
    #   @return [String]
    #
    # @!attribute [rw] token_validations
    #   The validations applied to tokens.
    #   @return [Array<String>]
    #
    # @!attribute [rw] authorization_endpoint
    #   The authorization endpoint of the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] token_endpoint
    #   The token endpoint of the OpenID Connect (OIDC) provider.
    #   @return [String]
    #
    # @!attribute [rw] grant_type
    #   The OAuth grant type used to obtain tokens.
    #   @return [String]
    #
    # @!attribute [rw] refresh_token_strategy
    #   The strategy used to obtain refresh tokens.
    #   @return [String]
    #
    # @!attribute [rw] authorize_request_params
    #   Additional parameters to include in the authorization request.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] token_request_params
    #   Additional parameters to include in the token request.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/OidcConfigOutput AWS API Documentation
    #
    class OidcConfigOutput < Struct.new(
      :issuer_url,
      :client_id,
      :token_type,
      :token_validations,
      :authorization_endpoint,
      :token_endpoint,
      :grant_type,
      :refresh_token_strategy,
      :authorize_request_params,
      :token_request_params)
      SENSITIVE = []
      include Aws::Structure
    end

    # One reason an account's resources do not fit a target plan.
    #
    # @!attribute [rw] code
    #   The code that identifies the type of violation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the violation.
    #   @return [String]
    #
    # @!attribute [rw] region_limits
    #   The per-Region breakdown for a limit that the account exceeds under
    #   the target plan.
    #   @return [Array<Types::RegionLimit>]
    #
    # @!attribute [rw] app_limits
    #   The per-app breakdown for a per-app limit that apps exceed under the
    #   target plan.
    #   @return [Array<Types::AppLimit>]
    #
    # @!attribute [rw] resources
    #   The resources the target plan does not support.
    #   @return [Array<Types::ViolationResource>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PlanViolation AWS API Documentation
    #
    class PlanViolation < Struct.new(
      :code,
      :message,
      :region_limits,
      :app_limits,
      :resources)
      SENSITIVE = []
      include Aws::Structure
    end

    # A predefined gradual rollout schedule.
    #
    # @!attribute [rw] preset
    #   The predefined gradual rollout schedule to use.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PresetConfig AWS API Documentation
    #
    class PresetConfig < Struct.new(
      :preset)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::EnvironmentVariableInput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutEnvironmentVariablesRequest AWS API Documentation
    #
    class PutEnvironmentVariablesRequest < Struct.new(
      :app_name,
      :environment_name,
      :environment_variables)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutEnvironmentVariablesResponse AWS API Documentation
    #
    class PutEnvironmentVariablesResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] identity_provider_name
    #   The name of the identity provider.
    #   @return [String]
    #
    # @!attribute [rw] identity_provider_config
    #   The identity provider configuration.
    #   @return [Types::IdentityProviderConfigRequest]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutIdentityProviderConfigRequest AWS API Documentation
    #
    class PutIdentityProviderConfigRequest < Struct.new(
      :app_name,
      :identity_provider_name,
      :identity_provider_config,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the identity provider configuration.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/PutIdentityProviderConfigResponse AWS API Documentation
    #
    class PutIdentityProviderConfigResponse < Struct.new(
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # The redirect settings for a domain.
    #
    # @!attribute [rw] target_url
    #   The URL to redirect requests to.
    #   @return [String]
    #
    # @!attribute [rw] status_code
    #   The HTTP status code to return for the redirect.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RedirectRouting AWS API Documentation
    #
    class RedirectRouting < Struct.new(
      :target_url,
      :status_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # A Region where the account's usage of a limit exceeds the target
    # plan's limit.
    #
    # @!attribute [rw] region
    #   The AWS Region.
    #   @return [String]
    #
    # @!attribute [rw] current
    #   The account's current usage in the Region.
    #   @return [Integer]
    #
    # @!attribute [rw] target_limit
    #   The target plan's limit for the Region.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RegionLimit AWS API Documentation
    #
    class RegionLimit < Struct.new(
      :region,
      :current,
      :target_limit)
      SENSITIVE = []
      include Aws::Structure
    end

    # A repository that a Git connection can access.
    #
    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] owner
    #   The account that the Git connection is for. The value depends on the
    #   provider:
    #
    #   * For GitHub, this is the user or organization name.
    #
    #   * For GitLab, this is the user name.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the repository.
    #   @return [String]
    #
    # @!attribute [rw] default_branch
    #   The repository's default branch, such as main.
    #   @return [String]
    #
    # @!attribute [rw] repository_path
    #   The full path of the repository in the Git provider, for example
    #   my-org/my-app. GitLab paths can include subgroups, for example
    #   my-group/subgroup/my-app.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The time when the repository last changed in the Git provider.
    #   @return [Time]
    #
    # @!attribute [rw] clone_url
    #   The HTTPS URL for cloning the repository with Git.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RepositorySummary AWS API Documentation
    #
    class RepositorySummary < Struct.new(
      :provider,
      :owner,
      :name,
      :default_branch,
      :repository_path,
      :updated_at,
      :clone_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] cache_tags
    #   The cache tags that identify the content to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResetCacheInput AWS API Documentation
    #
    class ResetCacheInput < Struct.new(
      :app_name,
      :environment_name,
      :deployment_id,
      :cache_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResetCacheOutput AWS API Documentation
    #
    class ResetCacheOutput < Aws::EmptyStructure; end

    # The resource configuration for an integration.
    #
    # @note ResourceConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ResourceConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ResourceConfiguration corresponding to the set member.
    #
    # @!attribute [rw] s3
    #   The Amazon S3 integration resource configuration.
    #   @return [Types::S3Configuration]
    #
    # @!attribute [rw] dsql
    #   The Amazon Aurora DSQL integration resource configuration.
    #   @return [Types::DsqlConfiguration]
    #
    # @!attribute [rw] bedrock
    #   The Amazon Bedrock integration resource configuration.
    #   @return [Types::BedrockConfiguration]
    #
    # @!attribute [rw] custom
    #   The custom integration resource configuration.
    #   @return [Types::CustomConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResourceConfiguration AWS API Documentation
    #
    class ResourceConfiguration < Struct.new(
      :s3,
      :dsql,
      :bedrock,
      :custom,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class S3 < ResourceConfiguration; end
      class Dsql < ResourceConfiguration; end
      class Bedrock < ResourceConfiguration; end
      class Custom < ResourceConfiguration; end
      class Unknown < ResourceConfiguration; end
    end

    # The requested resource was not found.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the production branch of the
    #   Production environment. Other branches can't be restored.
    #   @return [String]
    #
    # @!attribute [rw] restore_to_time
    #   The point in time to restore the production branch to. The time must
    #   be within the window that GetRestoreWindow returns and can't be in
    #   the future. Fractions of a second are ignored.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RestoreBranchRequest AWS API Documentation
    #
    class RestoreBranchRequest < Struct.new(
      :branch_arn,
      :restore_to_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the new branch that contains the
    #   restored data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RestoreBranchResponse AWS API Documentation
    #
    class RestoreBranchResponse < Struct.new(
      :branch_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The branch that a restored branch was restored from, and the point in
    # time it was restored to.
    #
    # @!attribute [rw] branch_name
    #   The name of the branch that the data was restored from.
    #   @return [String]
    #
    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the data was
    #   restored from.
    #   @return [String]
    #
    # @!attribute [rw] restore_to_time
    #   The point in time that the data was restored to.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RestoreSourceBranch AWS API Documentation
    #
    class RestoreSourceBranch < Struct.new(
      :branch_name,
      :branch_arn,
      :restore_to_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResumeBackendRequest AWS API Documentation
    #
    class ResumeBackendRequest < Struct.new(
      :app_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the backend after the request. The status is RESUMING,
    #   or PAUSING if a pause is still in progress. In that case, the resume
    #   starts after the pause finishes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ResumeBackendResponse AWS API Documentation
    #
    class ResumeBackendResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] branch_arn
    #   The Amazon Resource Name (ARN) of the branch that the API key
    #   belongs to.
    #   @return [String]
    #
    # @!attribute [rw] api_key_id
    #   The ID of the API key to revoke.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RevokeApiKeyRequest AWS API Documentation
    #
    class RevokeApiKeyRequest < Struct.new(
      :branch_arn,
      :api_key_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] api_key_id
    #   The ID of the API key that was revoked.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the API key after the request. The status is always
    #   INACTIVE.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RevokeApiKeyResponse AWS API Documentation
    #
    class RevokeApiKeyResponse < Struct.new(
      :api_key_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified IAM role cannot be assumed. Verify the role and its
    # trust policy, and try again.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RoleNotAssumableException AWS API Documentation
    #
    class RoleNotAssumableException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A stage in a gradual rollout schedule.
    #
    # @!attribute [rw] weight
    #   The percentage of traffic shifted to the new deployment at this
    #   stage.
    #   @return [Integer]
    #
    # @!attribute [rw] effective_at
    #   The time at which this rollout stage takes effect. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RolloutStage AWS API Documentation
    #
    class RolloutStage < Struct.new(
      :weight,
      :effective_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] client_secret
    #   The new client secret for the identity provider.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RotateIdentityProviderSecretRequest AWS API Documentation
    #
    class RotateIdentityProviderSecretRequest < Struct.new(
      :app_name,
      :client_secret)
      SENSITIVE = [:client_secret]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RotateIdentityProviderSecretResponse AWS API Documentation
    #
    class RotateIdentityProviderSecretResponse < Aws::EmptyStructure; end

    # The routing configuration for a domain.
    #
    # @note Routing is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Routing is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Routing corresponding to the set member.
    #
    # @!attribute [rw] alias
    #   Routes traffic for the domain to an alias.
    #   @return [Types::AliasRouting]
    #
    # @!attribute [rw] redirect
    #   Redirects traffic for the domain to another URL.
    #   @return [Types::RedirectRouting]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/Routing AWS API Documentation
    #
    class Routing < Struct.new(
      :alias,
      :redirect,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Alias < Routing; end
      class Redirect < Routing; end
      class Unknown < Routing; end
    end

    # An entry that maps a portion of traffic to a deployment.
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment that receives the traffic.
    #   @return [String]
    #
    # @!attribute [rw] weight
    #   The percentage of traffic to route to the deployment.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/RoutingConfigEntry AWS API Documentation
    #
    class RoutingConfigEntry < Struct.new(
      :deployment_id,
      :weight)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for an Amazon S3 integration resource.
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/S3Configuration AWS API Documentation
    #
    class S3Configuration < Struct.new(
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings for access logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/S3DeliveryConfig AWS API Documentation
    #
    class S3DeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings to apply for access logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket. If you
    #   specify a different bucket while S3 delivery is enabled, delivery
    #   moves to that bucket. Logs written during the move may be lost.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/S3DeliveryConfigRequest AWS API Documentation
    #
    class S3DeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would exceed a service quota for your account.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The code of the service quota that was exceeded.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The code of the service that the quota belongs to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :quota_code,
      :service_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The version skew protection settings for an environment.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] cookie_max_age_seconds
    #   The maximum age, in seconds, of the version skew protection cookie.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/SkewProtectionConfig AWS API Documentation
    #
    class SkewProtectionConfig < Struct.new(
      :status,
      :cookie_max_age_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information for a source upload.
    #
    # @!attribute [rw] source_upload_id
    #   The ID of the source upload.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the source upload was created. The value is in
    #   ISO-8601 format.
    #   @return [Time]
    #
    # @!attribute [rw] upload_expires_at
    #   The time at which the upload expires. The value is in ISO-8601
    #   format.
    #   @return [Time]
    #
    # @!attribute [rw] size_in_bytes
    #   The size of the source upload, in bytes.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/SourceUploadSummary AWS API Documentation
    #
    class SourceUploadSummary < Struct.new(
      :source_upload_id,
      :created_at,
      :upload_expires_at,
      :size_in_bytes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] provider
    #   The Git provider.
    #   @return [String]
    #
    # @!attribute [rw] redirect_url
    #   The AWS Management Console page to return to after authorization
    #   completes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartAuthorizationFlowRequest AWS API Documentation
    #
    class StartAuthorizationFlowRequest < Struct.new(
      :provider,
      :redirect_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] git_provider_authorization_url
    #   The Git provider page where you sign in and grant access.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartAuthorizationFlowResponse AWS API Documentation
    #
    class StartAuthorizationFlowResponse < Struct.new(
      :git_provider_authorization_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] deployment_id
    #   The ID of the deployment.
    #   @return [String]
    #
    # @!attribute [rw] cache_tags
    #   The cache tags that identify the content to revalidate.
    #   @return [Array<String>]
    #
    # @!attribute [rw] expiration_period_seconds
    #   The period, in seconds, after which the revalidated content expires.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartCacheRevalidationInput AWS API Documentation
    #
    class StartCacheRevalidationInput < Struct.new(
      :app_name,
      :environment_name,
      :deployment_id,
      :cache_tags,
      :expiration_period_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/StartCacheRevalidationOutput AWS API Documentation
    #
    class StartCacheRevalidationOutput < Aws::EmptyStructure; end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add to the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The request was denied because the request rate exceeds the allowed
    # limit.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The code of the service quota that caused the throttling.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The code of the service that the quota belongs to.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before you retry the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :quota_code,
      :service_code,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/Unit AWS API Documentation
    #
    class Unit < Aws::EmptyStructure; end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The scope that the access control configuration applies to.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The rule that determines which users are granted access.
    #   @return [Types::AccessControlRule]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAccessControlRequest AWS API Documentation
    #
    class UpdateAccessControlRequest < Struct.new(
      :app_name,
      :environment_name,
      :scope,
      :rule,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the access control configuration.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAccessControlResponse AWS API Documentation
    #
    class UpdateAccessControlResponse < Struct.new(
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] alias_name
    #   The name of the alias.
    #   @return [String]
    #
    # @!attribute [rw] routing_config
    #   The traffic routing configuration to apply to the alias.
    #   @return [Array<Types::RoutingConfigEntry>]
    #
    # @!attribute [rw] gradual_rollout_config
    #   The gradual rollout settings to apply to the alias.
    #   @return [Types::GradualRolloutConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAliasRoutingRequest AWS API Documentation
    #
    class UpdateAliasRoutingRequest < Struct.new(
      :app_name,
      :environment_name,
      :alias_name,
      :routing_config,
      :gradual_rollout_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] gradual_rollout_state
    #   The current state of the gradual rollout.
    #   @return [Types::GradualRolloutState]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAliasRoutingResponse AWS API Documentation
    #
    class UpdateAliasRoutingResponse < Struct.new(
      :gradual_rollout_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the app.
    #   @return [Types::AppUpdateSourceConfigRequest]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the app.
    #   @return [Types::AppUpdateWebConfigRequest]
    #
    # @!attribute [rw] backend
    #   The backend settings for the app. Specify this to add a backend to
    #   an app that doesn't have one. For an app that already has a
    #   backend, you can change only the migrations directory. Omit this to
    #   leave the backend unchanged.
    #   @return [Types::AppBackendRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAppRequest AWS API Documentation
    #
    class UpdateAppRequest < Struct.new(
      :app_name,
      :source_config,
      :web,
      :backend)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateAppResponse AWS API Documentation
    #
    class UpdateAppResponse < Aws::EmptyStructure; end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name.
    #   @return [String]
    #
    # @!attribute [rw] routing
    #   The routing configuration for the domain.
    #   @return [Types::Routing]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateDomainAssociationRequest AWS API Documentation
    #
    class UpdateDomainAssociationRequest < Struct.new(
      :app_name,
      :domain_name,
      :routing)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_status
    #   The status of the domain association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateDomainAssociationResponse AWS API Documentation
    #
    class UpdateDomainAssociationResponse < Struct.new(
      :domain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_name
    #   The name of the app.
    #   @return [String]
    #
    # @!attribute [rw] environment_name
    #   The name of the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the environment.
    #   @return [String]
    #
    # @!attribute [rw] environment_role_permission_mode
    #   The permission mode for the environment's IAM role.
    #   @return [String]
    #
    # @!attribute [rw] source_config
    #   The source configuration for the environment.
    #   @return [Types::EnvironmentUpdateSourceConfigRequest]
    #
    # @!attribute [rw] waf_log_configs
    #   A list of the environment's AWS WAF log configurations.
    #   @return [Array<Types::WafLogConfigRequest>]
    #
    # @!attribute [rw] gradual_rollout_config
    #   The gradual rollout settings.
    #   @return [Types::GradualRolloutConfig]
    #
    # @!attribute [rw] web
    #   The web hosting settings for the environment.
    #   @return [Types::EnvironmentUpdateWebConfigRequest]
    #
    # @!attribute [rw] backend
    #   The backend settings for the environment. You can specify Auth and
    #   Database only when the app has a backend. An app without a backend
    #   can specify this only to turn off backend log delivery. If you omit
    #   a member, that setting is unchanged.
    #   @return [Types::EnvironmentUpdateBackendRequest]
    #
    # @!attribute [rw] network_config
    #   The VPC network configuration for the environment.
    #   @return [Types::EnvironmentUpdateNetworkConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateEnvironmentRequest AWS API Documentation
    #
    class UpdateEnvironmentRequest < Struct.new(
      :app_name,
      :environment_name,
      :environment_role_arn,
      :environment_role_permission_mode,
      :source_config,
      :waf_log_configs,
      :gradual_rollout_config,
      :web,
      :backend,
      :network_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateEnvironmentResponse AWS API Documentation
    #
    class UpdateEnvironmentResponse < Aws::EmptyStructure; end

    # @!attribute [rw] integration_name
    #   The name of the integration.
    #   @return [String]
    #
    # @!attribute [rw] integration_type_id
    #   The ID of the integration type.
    #   @return [String]
    #
    # @!attribute [rw] resource_configuration
    #   The resource configuration for the integration.
    #   @return [Types::ResourceConfiguration]
    #
    # @!attribute [rw] environment_variables
    #   The environment variables.
    #   @return [Array<Types::IntegrationEnvironmentVariableInput>]
    #
    # @!attribute [rw] remove_environment_variable_keys
    #   The keys of the environment variables to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateIntegrationConfigurationRequest AWS API Documentation
    #
    class UpdateIntegrationConfigurationRequest < Struct.new(
      :integration_name,
      :integration_type_id,
      :resource_configuration,
      :environment_variables,
      :remove_environment_variable_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateIntegrationConfigurationResponse AWS API Documentation
    #
    class UpdateIntegrationConfigurationResponse < Aws::EmptyStructure; end

    # @!attribute [rw] network_connector_name
    #   The name of the network connector.
    #   @return [String]
    #
    # @!attribute [rw] subnet_ids
    #   The IDs of the subnets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The IDs of the security groups.
    #   @return [Array<String>]
    #
    # @!attribute [rw] network_connector_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role for the network
    #   connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateNetworkConnectorRequest AWS API Documentation
    #
    class UpdateNetworkConnectorRequest < Struct.new(
      :network_connector_name,
      :subnet_ids,
      :security_group_ids,
      :network_connector_role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the network connector.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/UpdateNetworkConnectorResponse AWS API Documentation
    #
    class UpdateNetworkConnectorResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request contains invalid parameters or is otherwise malformed.
    #
    # @!attribute [rw] message
    #   A message that describes the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A resource the target plan does not support.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ViolationResource AWS API Documentation
    #
    class ViolationResource < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon CloudWatch Logs delivery settings for AWS WAF logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] scope
    #   The scope that the setting applies to.
    #   @return [String]
    #
    # @!attribute [rw] log_group_arn
    #   The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    #   group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafCloudWatchLogsDeliveryConfig AWS API Documentation
    #
    class WafCloudWatchLogsDeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :scope,
      :log_group_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon CloudWatch Logs delivery settings to apply for AWS WAF
    # logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] scope
    #   The scope that the setting applies to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafCloudWatchLogsDeliveryConfigRequest AWS API Documentation
    #
    class WafCloudWatchLogsDeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # The AWS WAF web ACL association settings for a Gen 3 app.
    #
    # @!attribute [rw] web_acl_arn
    #   The Amazon Resource Name (ARN) of the AWS WAF web ACL.
    #   @return [String]
    #
    # @!attribute [rw] waf_status
    #   The status of the AWS WAF web ACL association.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   A human-readable explanation of the status. Present when WafStatus
    #   is ASSOCIATION\_FAILED or DISASSOCIATION\_FAILED.
    #   @return [String]
    #
    # @!attribute [rw] status_reason_code
    #   A code that identifies the reason for the status. Present when
    #   WafStatus is ASSOCIATION\_FAILED or DISASSOCIATION\_FAILED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafConfig AWS API Documentation
    #
    class WafConfig < Struct.new(
      :web_acl_arn,
      :waf_status,
      :status_reason,
      :status_reason_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The AWS WAF log delivery settings for an environment.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::WafCloudWatchLogsDeliveryConfig]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::WafS3DeliveryConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafLogConfig AWS API Documentation
    #
    class WafLogConfig < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The AWS WAF log delivery settings to apply to an environment.
    #
    # @!attribute [rw] cloud_watch_logs_config
    #   The Amazon CloudWatch Logs delivery settings.
    #   @return [Types::WafCloudWatchLogsDeliveryConfigRequest]
    #
    # @!attribute [rw] s3_config
    #   The Amazon S3 delivery settings.
    #   @return [Types::WafS3DeliveryConfigRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafLogConfigRequest AWS API Documentation
    #
    class WafLogConfigRequest < Struct.new(
      :cloud_watch_logs_config,
      :s3_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings for AWS WAF logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] scope
    #   The scope that the setting applies to.
    #   @return [String]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafS3DeliveryConfig AWS API Documentation
    #
    class WafS3DeliveryConfig < Struct.new(
      :status,
      :sampling_rate,
      :scope,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon S3 delivery settings to apply for AWS WAF logs.
    #
    # @!attribute [rw] status
    #   The status of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sampling_rate
    #   The percentage of requests to log.
    #   @return [Integer]
    #
    # @!attribute [rw] scope
    #   The scope that the setting applies to.
    #   @return [String]
    #
    # @!attribute [rw] bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket. If you
    #   specify a different bucket while S3 delivery is enabled, delivery
    #   moves to that bucket. Logs written during the move may be lost.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/WafS3DeliveryConfigRequest AWS API Documentation
    #
    class WafS3DeliveryConfigRequest < Struct.new(
      :status,
      :sampling_rate,
      :scope,
      :bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The .zip file upload information for a source upload.
    #
    # @!attribute [rw] digest
    #   The digest of the uploaded .zip file.
    #   @return [String]
    #
    # @!attribute [rw] upload_url
    #   The presigned URL to upload the .zip file to.
    #   @return [String]
    #
    # @!attribute [rw] url_expires_at
    #   The time at which the URL expires. The value is in ISO-8601 format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ZipUpload AWS API Documentation
    #
    class ZipUpload < Struct.new(
      :digest,
      :upload_url,
      :url_expires_at)
      SENSITIVE = [:upload_url]
      include Aws::Structure
    end

    # The .zip file upload information to use for a source upload.
    #
    # @!attribute [rw] digest
    #   The digest of the uploaded .zip file.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/amplifygen3-2025-09-18/ZipUploadRequest AWS API Documentation
    #
    class ZipUploadRequest < Struct.new(
      :digest)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

