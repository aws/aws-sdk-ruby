# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AppStream
  module Types

    # Describes an interface VPC endpoint (interface endpoint) that lets you
    # create a private connection between the virtual private cloud (VPC)
    # that you specify and WorkSpaces Applications. When you specify an
    # interface endpoint for a stack, users of the stack can connect to
    # WorkSpaces Applications only through that endpoint. When you specify
    # an interface endpoint for an image builder, administrators can connect
    # to the image builder only through that endpoint.
    #
    # @!attribute [rw] endpoint_type
    #   The type of interface endpoint.
    #   @return [String]
    #
    # @!attribute [rw] vpce_id
    #   The identifier (ID) of the VPC in which the interface endpoint is
    #   used.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AccessEndpoint AWS API Documentation
    #
    class AccessEndpoint < Struct.new(
      :endpoint_type,
      :vpce_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The collection of license usage records.
    #
    # @!attribute [rw] user_arn
    #   The ARN of the user who used the license-included application.
    #   @return [String]
    #
    # @!attribute [rw] billing_period
    #   The billing period for the license usage record.
    #   @return [String]
    #
    # @!attribute [rw] owner_aws_account_id
    #   The account ID of the owner of the license.
    #   @return [String]
    #
    # @!attribute [rw] subscription_first_used_date
    #   The date and time when the license was first used.
    #   @return [Time]
    #
    # @!attribute [rw] subscription_last_used_date
    #   The date and time when the license was last used.
    #   @return [Time]
    #
    # @!attribute [rw] license_type
    #   The type of license (for example, Microsoft Office).
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The ID of the user who used the license-included application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AdminAppLicenseUsageRecord AWS API Documentation
    #
    class AdminAppLicenseUsageRecord < Struct.new(
      :user_arn,
      :billing_period,
      :owner_aws_account_id,
      :subscription_first_used_date,
      :subscription_last_used_date,
      :license_type,
      :user_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for agent access on a stack. Agent access enables AI
    # agents to interact with desktop applications during streaming
    # sessions.
    #
    # @!attribute [rw] settings
    #   The list of agent access settings that define permissions for each
    #   agent action. You must specify at least one setting, and at least
    #   one agent action must be enabled.
    #   @return [Array<Types::AgentAccessSetting>]
    #
    # @!attribute [rw] s3_bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    #   screenshots and Replay Session artifacts are stored. Required when
    #   ScreenshotsUploadEnabled or ReplaySessionEnabled is true.
    #   @return [String]
    #
    # @!attribute [rw] screenshots_upload_enabled
    #   Indicates whether screenshot uploads to Amazon S3 are enabled for
    #   agent sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] replay_session_enabled
    #   Indicates whether Replay Session is enabled for agent sessions.
    #   WorkSpaces Applications delivers a video combining session
    #   screenshots, a transcript, and a report for each session. Requires
    #   the COMPUTER\_VISION agent action.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the customer managed symmetric
    #   encryption KMS key that encrypts Replay Session artifacts while
    #   WorkSpaces Applications processes them. The key must be in the same
    #   Region as the stack, and ReplaySessionEnabled must be true.
    #   @return [String]
    #
    # @!attribute [rw] screen_resolution
    #   The screen resolution for the agent streaming environment.
    #   @return [String]
    #
    # @!attribute [rw] screen_image_format
    #   The image format for agent screen captures.
    #   @return [String]
    #
    # @!attribute [rw] user_control_mode
    #   The user control mode for agent sessions. This setting determines
    #   how users can interact with agent sessions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AgentAccessConfig AWS API Documentation
    #
    class AgentAccessConfig < Struct.new(
      :settings,
      :s3_bucket_arn,
      :screenshots_upload_enabled,
      :replay_session_enabled,
      :kms_key_arn,
      :screen_resolution,
      :screen_image_format,
      :user_control_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for updating agent access on a stack. This type
    # supports partial updates, so you only need to specify the fields you
    # want to change.
    #
    # @!attribute [rw] settings
    #   The list of agent access settings that define permissions for each
    #   agent action. The merged settings must have at least one agent
    #   action enabled.
    #   @return [Array<Types::AgentAccessSetting>]
    #
    # @!attribute [rw] s3_bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    #   screenshots and Replay Session artifacts are stored.
    #   @return [String]
    #
    # @!attribute [rw] screenshots_upload_enabled
    #   Indicates whether screenshot uploads to Amazon S3 are enabled for
    #   agent sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] replay_session_enabled
    #   Indicates whether Replay Session is enabled for agent sessions.
    #   Setting this attribute to false also removes the KmsKeyArn value
    #   from the stack.
    #   @return [Boolean]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the customer managed symmetric
    #   encryption KMS key that encrypts Replay Session artifacts while
    #   WorkSpaces Applications processes them. To remove the key, use
    #   AttributesToDelete with the AGENT\_ACCESS\_CONFIG\_KMS\_KEY\_ARN
    #   value.
    #   @return [String]
    #
    # @!attribute [rw] screen_resolution
    #   The screen resolution for the agent streaming environment.
    #   @return [String]
    #
    # @!attribute [rw] screen_image_format
    #   The image format for agent screen captures.
    #   @return [String]
    #
    # @!attribute [rw] user_control_mode
    #   The user control mode for agent sessions. This setting determines
    #   how users can interact with agent sessions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AgentAccessConfigForUpdate AWS API Documentation
    #
    class AgentAccessConfigForUpdate < Struct.new(
      :settings,
      :s3_bucket_arn,
      :screenshots_upload_enabled,
      :replay_session_enabled,
      :kms_key_arn,
      :screen_resolution,
      :screen_image_format,
      :user_control_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # A permission setting for an agent action. Each setting specifies an
    # agent action and whether it is enabled or disabled.
    #
    # @!attribute [rw] agent_action
    #   The agent action to configure. Valid values are COMPUTER\_VISION,
    #   COMPUTER\_INPUT, and FORWARD\_MCP\_TOOLS. If you enable
    #   COMPUTER\_INPUT, you must also enable COMPUTER\_VISION.
    #   @return [String]
    #
    # @!attribute [rw] permission
    #   Whether the agent action is enabled or disabled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AgentAccessSetting AWS API Documentation
    #
    class AgentAccessSetting < Struct.new(
      :agent_action,
      :permission)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an app block.
    #
    # App blocks are a WorkSpaces Applications resource that stores the
    # details about the virtual hard disk in an S3 bucket. It also stores
    # the setup script with details about how to mount the virtual hard
    # disk. The virtual hard disk includes the application binaries and
    # other files necessary to launch your applications. Multiple
    # applications can be assigned to a single app block.
    #
    # This is only supported for Elastic fleets.
    #
    # @!attribute [rw] name
    #   The name of the app block.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the app block.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the app block.
    #   @return [String]
    #
    # @!attribute [rw] source_s3_location
    #   The source S3 location of the app block.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] setup_script_details
    #   The setup script details of the app block.
    #
    #   This only applies to app blocks with PackagingType `CUSTOM`.
    #   @return [Types::ScriptDetails]
    #
    # @!attribute [rw] created_time
    #   The created time of the app block.
    #   @return [Time]
    #
    # @!attribute [rw] post_setup_script_details
    #   The post setup script details of the app block.
    #
    #   This only applies to app blocks with PackagingType `APPSTREAM2`.
    #   @return [Types::ScriptDetails]
    #
    # @!attribute [rw] packaging_type
    #   The packaging type of the app block.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the app block.
    #
    #   An app block with WorkSpaces Applications packaging will be in the
    #   `INACTIVE` state if no application package (VHD) is assigned to it.
    #   After an application package (VHD) is created by an app block
    #   builder for an app block, it becomes `ACTIVE`.
    #
    #   Custom app blocks are always in the `ACTIVE` state and no action is
    #   required to use them.
    #   @return [String]
    #
    # @!attribute [rw] app_block_errors
    #   The errors of the app block.
    #   @return [Array<Types::ErrorDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AppBlock AWS API Documentation
    #
    class AppBlock < Struct.new(
      :name,
      :arn,
      :description,
      :display_name,
      :source_s3_location,
      :setup_script_details,
      :created_time,
      :post_setup_script_details,
      :packaging_type,
      :state,
      :app_block_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an app block builder.
    #
    # @!attribute [rw] arn
    #   The ARN of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the app block builder.
    #
    #   `WINDOWS_SERVER_2019` is the only valid value.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Indicates whether default internet access is enabled for the app
    #   block builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] iam_role_arn
    #   The ARN of the IAM role that is applied to the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the app block builder.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] state
    #   The state of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] created_time
    #   The creation time of the app block builder.
    #   @return [Time]
    #
    # @!attribute [rw] app_block_builder_errors
    #   The app block builder errors.
    #   @return [Array<Types::ResourceError>]
    #
    # @!attribute [rw] state_change_reason
    #   The state change reason.
    #   @return [Types::AppBlockBuilderStateChangeReason]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Administrators can connect to the app block builder only through the
    #   specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] disable_imdsv1
    #   Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    #   disabled for the app block builder.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AppBlockBuilder AWS API Documentation
    #
    class AppBlockBuilder < Struct.new(
      :arn,
      :name,
      :display_name,
      :description,
      :platform,
      :instance_type,
      :enable_default_internet_access,
      :iam_role_arn,
      :vpc_config,
      :state,
      :created_time,
      :app_block_builder_errors,
      :state_change_reason,
      :access_endpoints,
      :disable_imdsv1)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an association between an app block builder and app block.
    #
    # @!attribute [rw] app_block_arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] app_block_builder_name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AppBlockBuilderAppBlockAssociation AWS API Documentation
    #
    class AppBlockBuilderAppBlockAssociation < Struct.new(
      :app_block_arn,
      :app_block_builder_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the reason why the last app block builder state change
    # occurred.
    #
    # @!attribute [rw] code
    #   The state change reason code.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The state change reason message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AppBlockBuilderStateChangeReason AWS API Documentation
    #
    class AppBlockBuilderStateChangeReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an application in the application catalog.
    #
    # @!attribute [rw] name
    #   The name of the application.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The application name to display.
    #   @return [String]
    #
    # @!attribute [rw] icon_url
    #   The URL for the application icon. This URL might be time-limited.
    #   @return [String]
    #
    # @!attribute [rw] launch_path
    #   The path to the application executable in the instance.
    #   @return [String]
    #
    # @!attribute [rw] launch_parameters
    #   The arguments that are passed to the application at launch.
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   If there is a problem, the application can be disabled after image
    #   creation.
    #   @return [Boolean]
    #
    # @!attribute [rw] metadata
    #   Additional attributes that describe the application.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] working_directory
    #   The working directory for the application.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the application.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the application.
    #   @return [String]
    #
    # @!attribute [rw] app_block_arn
    #   The app block ARN of the application.
    #   @return [String]
    #
    # @!attribute [rw] icon_s3_location
    #   The S3 location of the application icon.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] platforms
    #   The platforms on which the application can run.
    #   @return [Array<String>]
    #
    # @!attribute [rw] instance_families
    #   The instance families for the application.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_time
    #   The time at which the application was created within the app block.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Application AWS API Documentation
    #
    class Application < Struct.new(
      :name,
      :display_name,
      :icon_url,
      :launch_path,
      :launch_parameters,
      :enabled,
      :metadata,
      :working_directory,
      :description,
      :arn,
      :app_block_arn,
      :icon_s3_location,
      :platforms,
      :instance_families,
      :created_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for an application in the imported image's application
    # catalog. This structure defines how applications appear and launch for
    # users.
    #
    # @!attribute [rw] name
    #   The name of the application. This is a required field that must be
    #   unique within the application catalog and between 1-100 characters,
    #   matching the pattern ^\[a-zA-Z0-9\]\[a-zA-Z0-9\_.-\]\{0,99}$.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name shown to users for this application. This field is
    #   optional and can be 0-100 characters, matching the pattern
    #   ^\[a-zA-Z0-9\]\[a-zA-Z0-9\_. -\]\{0,99}$.
    #   @return [String]
    #
    # @!attribute [rw] absolute_app_path
    #   The absolute path to the executable file that launches the
    #   application. This is a required field that can be 1-32767 characters
    #   to support Windows extended file paths. Use escaped file path
    #   strings like
    #   "C:\\\\\\\\Windows\\\\\\\\System32\\\\\\\\notepad.exe".
    #   @return [String]
    #
    # @!attribute [rw] absolute_icon_path
    #   The absolute path to the icon file for the application. This field
    #   is optional and can be 1-32767 characters. If not provided, the icon
    #   is derived from the executable. Use PNG images with proper
    #   transparency for the best user experience.
    #   @return [String]
    #
    # @!attribute [rw] absolute_manifest_path
    #   The absolute path to the prewarm manifest file for this application.
    #   This field is optional and only applicable when using
    #   application-specific manifests. The path can be 1-32767 characters
    #   and should point to a text file containing file paths to prewarm.
    #   @return [String]
    #
    # @!attribute [rw] working_directory
    #   The working directory to use when launching the application. This
    #   field is optional and can be 0-32767 characters. Use escaped file
    #   path strings like
    #   "C:\\\\\\\\Path\\\\\\\\To\\\\\\\\Working\\\\\\\\Directory".
    #   @return [String]
    #
    # @!attribute [rw] launch_parameters
    #   The launch parameters to pass to the application executable. This
    #   field is optional and can be 0-1024 characters. Use escaped strings
    #   with the full list of required parameters, such as PowerShell script
    #   paths or command-line arguments.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ApplicationConfig AWS API Documentation
    #
    class ApplicationConfig < Struct.new(
      :name,
      :display_name,
      :absolute_app_path,
      :absolute_icon_path,
      :absolute_manifest_path,
      :working_directory,
      :launch_parameters)
      SENSITIVE = [:absolute_app_path, :absolute_icon_path, :absolute_manifest_path, :working_directory, :launch_parameters]
      include Aws::Structure
    end

    # Describes the application fleet association.
    #
    # @!attribute [rw] fleet_name
    #   The name of the fleet associated with the application.
    #   @return [String]
    #
    # @!attribute [rw] application_arn
    #   The ARN of the application associated with the fleet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ApplicationFleetAssociation AWS API Documentation
    #
    class ApplicationFleetAssociation < Struct.new(
      :fleet_name,
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The persistent application settings for users of a stack.
    #
    # @!attribute [rw] enabled
    #   Enables or disables persistent application settings for users during
    #   their streaming sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] settings_group
    #   The path prefix for the S3 bucket where users’ persistent
    #   application settings are stored. You can allow the same persistent
    #   application settings to be used across multiple stacks by specifying
    #   the same settings group for each stack.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ApplicationSettings AWS API Documentation
    #
    class ApplicationSettings < Struct.new(
      :enabled,
      :settings_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the persistent application settings for users of a stack.
    #
    # @!attribute [rw] enabled
    #   Specifies whether persistent application settings are enabled for
    #   users during their streaming sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] settings_group
    #   The path prefix for the S3 bucket where users’ persistent
    #   application settings are stored.
    #   @return [String]
    #
    # @!attribute [rw] s3_bucket_name
    #   The S3 bucket where users’ persistent application settings are
    #   stored. When persistent application settings are enabled for the
    #   first time for an account in an AWS Region, an S3 bucket is created.
    #   The bucket is unique to the AWS account and the Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ApplicationSettingsResponse AWS API Documentation
    #
    class ApplicationSettingsResponse < Struct.new(
      :enabled,
      :settings_group,
      :s3_bucket_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] app_block_builder_name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateAppBlockBuilderAppBlockRequest AWS API Documentation
    #
    class AssociateAppBlockBuilderAppBlockRequest < Struct.new(
      :app_block_arn,
      :app_block_builder_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder_app_block_association
    #   The list of app block builders associated with app blocks.
    #   @return [Types::AppBlockBuilderAppBlockAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateAppBlockBuilderAppBlockResult AWS API Documentation
    #
    class AssociateAppBlockBuilderAppBlockResult < Struct.new(
      :app_block_builder_app_block_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] application_arn
    #   The ARN of the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateApplicationFleetRequest AWS API Documentation
    #
    class AssociateApplicationFleetRequest < Struct.new(
      :fleet_name,
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_fleet_association
    #   If fleet name is specified, this returns the list of applications
    #   that are associated to it. If application ARN is specified, this
    #   returns the list of fleets to which it is associated.
    #   @return [Types::ApplicationFleetAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateApplicationFleetResult AWS API Documentation
    #
    class AssociateApplicationFleetResult < Struct.new(
      :application_fleet_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] entitlement_name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] application_identifier
    #   The identifier of the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateApplicationToEntitlementRequest AWS API Documentation
    #
    class AssociateApplicationToEntitlementRequest < Struct.new(
      :stack_name,
      :entitlement_name,
      :application_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateApplicationToEntitlementResult AWS API Documentation
    #
    class AssociateApplicationToEntitlementResult < Aws::EmptyStructure; end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateFleetRequest AWS API Documentation
    #
    class AssociateFleetRequest < Struct.new(
      :fleet_name,
      :stack_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateFleetResult AWS API Documentation
    #
    class AssociateFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] image_builder_name
    #   The name of the target image builder instance.
    #   @return [String]
    #
    # @!attribute [rw] software_names
    #   The list of license included applications to associate with the
    #   image builder.
    #
    #   Possible values include the following:
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_64Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_64Bit
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateSoftwareToImageBuilderRequest AWS API Documentation
    #
    class AssociateSoftwareToImageBuilderRequest < Struct.new(
      :image_builder_name,
      :software_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/AssociateSoftwareToImageBuilderResult AWS API Documentation
    #
    class AssociateSoftwareToImageBuilderResult < Aws::EmptyStructure; end

    # @!attribute [rw] user_stack_associations
    #   The list of UserStackAssociation objects.
    #   @return [Array<Types::UserStackAssociation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/BatchAssociateUserStackRequest AWS API Documentation
    #
    class BatchAssociateUserStackRequest < Struct.new(
      :user_stack_associations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] errors
    #   The list of UserStackAssociationError objects.
    #   @return [Array<Types::UserStackAssociationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/BatchAssociateUserStackResult AWS API Documentation
    #
    class BatchAssociateUserStackResult < Struct.new(
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] user_stack_associations
    #   The list of UserStackAssociation objects.
    #   @return [Array<Types::UserStackAssociation>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/BatchDisassociateUserStackRequest AWS API Documentation
    #
    class BatchDisassociateUserStackRequest < Struct.new(
      :user_stack_associations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] errors
    #   The list of UserStackAssociationError objects.
    #   @return [Array<Types::UserStackAssociationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/BatchDisassociateUserStackResult AWS API Documentation
    #
    class BatchDisassociateUserStackResult < Struct.new(
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # The certificate-based authentication properties used to authenticate
    # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    # domain-joined streaming instances. Fallback is turned on by default
    # when certificate-based authentication is **Enabled** . Fallback allows
    # users to log in using their AD domain password if certificate-based
    # authentication is unsuccessful, or to unlock a desktop lock screen.
    # **Enabled\_no\_directory\_login\_fallback** enables certificate-based
    # authentication, but does not allow users to log in using their AD
    # domain password. Users will be disconnected to re-authenticate using
    # certificates.
    #
    # @!attribute [rw] status
    #   The status of the certificate-based authentication properties.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority_arn
    #   The ARN of the AWS Certificate Manager Private CA resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CertificateBasedAuthProperties AWS API Documentation
    #
    class CertificateBasedAuthProperties < Struct.new(
      :status,
      :certificate_authority_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the capacity for a fleet.
    #
    # @!attribute [rw] desired_instances
    #   The desired number of streaming instances.
    #   @return [Integer]
    #
    # @!attribute [rw] desired_sessions
    #   The desired number of user sessions for a multi-session fleet. This
    #   is not allowed for single-session fleets.
    #
    #   When you create a fleet, you must set either the DesiredSessions or
    #   DesiredInstances attribute, based on the type of fleet you create.
    #   You can’t define both attributes or leave both attributes blank.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ComputeCapacity AWS API Documentation
    #
    class ComputeCapacity < Struct.new(
      :desired_instances,
      :desired_sessions)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the capacity status for a fleet.
    #
    # @!attribute [rw] desired
    #   The desired number of streaming instances.
    #   @return [Integer]
    #
    # @!attribute [rw] running
    #   The total number of simultaneous streaming instances that are
    #   running.
    #   @return [Integer]
    #
    # @!attribute [rw] in_use
    #   The number of instances in use for streaming.
    #   @return [Integer]
    #
    # @!attribute [rw] available
    #   The number of currently available instances that can be used to
    #   stream sessions.
    #   @return [Integer]
    #
    # @!attribute [rw] desired_user_sessions
    #   The total number of sessions slots that are either running or
    #   pending. This represents the total number of concurrent streaming
    #   sessions your fleet can support in a steady state.
    #
    #   DesiredUserSessionCapacity = ActualUserSessionCapacity +
    #   PendingUserSessionCapacity
    #
    #   This only applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] available_user_sessions
    #   The number of idle session slots currently available for user
    #   sessions.
    #
    #   AvailableUserSessionCapacity = ActualUserSessionCapacity -
    #   ActiveUserSessions
    #
    #   This only applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] active_user_sessions
    #   The number of user sessions currently being used for streaming
    #   sessions. This only applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] actual_user_sessions
    #   The total number of session slots that are available for streaming
    #   or are currently streaming.
    #
    #   ActualUserSessionCapacity = AvailableUserSessionCapacity +
    #   ActiveUserSessions
    #
    #   This only applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] draining
    #   The number of instances in drain mode. This only applies to
    #   multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] drain_mode_active_user_sessions
    #   The number of active user sessions on instances in drain mode. This
    #   only applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] drain_mode_unused_user_sessions
    #   The number of unused session slots on instances in drain mode that
    #   cannot be used for user session provisioning. This only applies to
    #   multi-session fleets.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ComputeCapacityStatus AWS API Documentation
    #
    class ComputeCapacityStatus < Struct.new(
      :desired,
      :running,
      :in_use,
      :available,
      :desired_user_sessions,
      :available_user_sessions,
      :active_user_sessions,
      :actual_user_sessions,
      :draining,
      :drain_mode_active_user_sessions,
      :drain_mode_unused_user_sessions)
      SENSITIVE = []
      include Aws::Structure
    end

    # An API error occurred. Wait a few minutes and try again.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ConcurrentModificationException AWS API Documentation
    #
    class ConcurrentModificationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for bidirectional URL redirection between the streaming
    # session and the local client. Use HostToClient to redirect URLs from
    # the remote desktop to the local browser.
    #
    # @!attribute [rw] host_to_client
    #   Configuration for redirecting URLs from the remote desktop to the
    #   local client browser.
    #   @return [Types::UrlRedirectionConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ContentRedirection AWS API Documentation
    #
    class ContentRedirection < Struct.new(
      :host_to_client)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] source_image_name
    #   The name of the image to copy.
    #   @return [String]
    #
    # @!attribute [rw] destination_image_name
    #   The name that the image will have when it is copied to the
    #   destination.
    #   @return [String]
    #
    # @!attribute [rw] destination_region
    #   The destination region to which the image will be copied. This
    #   parameter is required, even if you are copying an image within the
    #   same region.
    #   @return [String]
    #
    # @!attribute [rw] destination_image_description
    #   The description that the image will have when it is copied to the
    #   destination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CopyImageRequest AWS API Documentation
    #
    class CopyImageRequest < Struct.new(
      :source_image_name,
      :destination_image_name,
      :destination_region,
      :destination_image_description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] destination_image_name
    #   The name of the destination image.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CopyImageResponse AWS API Documentation
    #
    class CopyImageResponse < Struct.new(
      :destination_image_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The unique name for the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the app block builder. A tag is a
    #   key-value pair, and the value is optional. For example,
    #   Environment=Test. If you do not specify a value, Environment=.
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #
    #   For more information, see [Tagging Your Resources][1] in the *Amazon
    #   WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] platform
    #   The platform of the app block builder.
    #
    #   `WINDOWS_SERVER_2019` is the only valid value.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching the app block builder. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the app block builder.
    #
    #   App block builders require that you specify at least two subnets in
    #   different availability zones.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the app block
    #   builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to apply to the app
    #   block builder. To assume a role, the app block builder calls the AWS
    #   Security Token Service (STS) `AssumeRole` API operation and passes
    #   the ARN of the role to use. The operation creates a new session with
    #   temporary credentials. WorkSpaces Applications retrieves the
    #   temporary credentials and creates the **appstream\_machine\_role**
    #   credential profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Administrators can connect to the app block builder only through the
    #   specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] disable_imdsv1
    #   Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    #   and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    #   <note markdown="1"> Starting July 8, 2026, app block builders default to IMDSv2 only
    #   when this parameter is not explicitly set. To retain IMDSv1 access,
    #   explicitly set this parameter to false.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockBuilderRequest AWS API Documentation
    #
    class CreateAppBlockBuilderRequest < Struct.new(
      :name,
      :description,
      :display_name,
      :tags,
      :platform,
      :instance_type,
      :vpc_config,
      :enable_default_internet_access,
      :iam_role_arn,
      :access_endpoints,
      :disable_imdsv1)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder
    #   The app block builder.
    #   @return [Types::AppBlockBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockBuilderResult AWS API Documentation
    #
    class CreateAppBlockBuilderResult < Struct.new(
      :app_block_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder_name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] validity
    #   The time that the streaming URL will be valid, in seconds. Specify a
    #   value between 1 and 604800 seconds. The default is 3600 seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockBuilderStreamingURLRequest AWS API Documentation
    #
    class CreateAppBlockBuilderStreamingURLRequest < Struct.new(
      :app_block_builder_name,
      :validity)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] streaming_url
    #   The URL to start the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] expires
    #   The elapsed time, in seconds after the Unix epoch, when this URL
    #   expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockBuilderStreamingURLResult AWS API Documentation
    #
    class CreateAppBlockBuilderStreamingURLResult < Struct.new(
      :streaming_url,
      :expires)
      SENSITIVE = [:streaming_url]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the app block.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the app block.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the app block. This is not displayed to the
    #   user.
    #   @return [String]
    #
    # @!attribute [rw] source_s3_location
    #   The source S3 location of the app block.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] setup_script_details
    #   The setup script details of the app block. This must be provided for
    #   the `CUSTOM` PackagingType.
    #   @return [Types::ScriptDetails]
    #
    # @!attribute [rw] tags
    #   The tags assigned to the app block.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] post_setup_script_details
    #   The post setup script details of the app block. This can only be
    #   provided for the `APPSTREAM2` PackagingType.
    #   @return [Types::ScriptDetails]
    #
    # @!attribute [rw] packaging_type
    #   The packaging type of the app block.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockRequest AWS API Documentation
    #
    class CreateAppBlockRequest < Struct.new(
      :name,
      :description,
      :display_name,
      :source_s3_location,
      :setup_script_details,
      :tags,
      :post_setup_script_details,
      :packaging_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block
    #   The app block.
    #   @return [Types::AppBlock]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateAppBlockResult AWS API Documentation
    #
    class CreateAppBlockResult < Struct.new(
      :app_block)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the application. This name is visible to users when
    #   display name is not specified.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the application. This name is visible to users
    #   in the application catalog.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the application.
    #   @return [String]
    #
    # @!attribute [rw] icon_s3_location
    #   The location in S3 of the application icon.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] launch_path
    #   The launch path of the application.
    #   @return [String]
    #
    # @!attribute [rw] working_directory
    #   The working directory of the application.
    #   @return [String]
    #
    # @!attribute [rw] launch_parameters
    #   The launch parameters of the application.
    #   @return [String]
    #
    # @!attribute [rw] platforms
    #   The platforms the application supports. WINDOWS\_SERVER\_2019,
    #   AMAZON\_LINUX2 and UBUNTU\_PRO\_2404 are supported for Elastic
    #   fleets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] instance_families
    #   The instance families the application supports. Valid values are
    #   GENERAL\_PURPOSE and GRAPHICS\_G4.
    #   @return [Array<String>]
    #
    # @!attribute [rw] app_block_arn
    #   The app block ARN to which the application should be associated
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags assigned to the application.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateApplicationRequest AWS API Documentation
    #
    class CreateApplicationRequest < Struct.new(
      :name,
      :display_name,
      :description,
      :icon_s3_location,
      :launch_path,
      :working_directory,
      :launch_parameters,
      :platforms,
      :instance_families,
      :app_block_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application
    #   The application.
    #   @return [Types::Application]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateApplicationResult AWS API Documentation
    #
    class CreateApplicationResult < Struct.new(
      :application)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_name
    #   The fully qualified name of the directory (for example,
    #   corp.example.com).
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_distinguished_names
    #   The distinguished names of the organizational units for computer
    #   accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_account_credentials
    #   The credentials for the service account used by the fleet or image
    #   builder to connect to the directory.
    #   @return [Types::ServiceAccountCredentials]
    #
    # @!attribute [rw] certificate_based_auth_properties
    #   The certificate-based authentication properties used to authenticate
    #   SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    #   domain-joined streaming instances. Fallback is turned on by default
    #   when certificate-based authentication is **Enabled** . Fallback
    #   allows users to log in using their AD domain password if
    #   certificate-based authentication is unsuccessful, or to unlock a
    #   desktop lock screen. **Enabled\_no\_directory\_login\_fallback**
    #   enables certificate-based authentication, but does not allow users
    #   to log in using their AD domain password. Users will be disconnected
    #   to re-authenticate using certificates.
    #   @return [Types::CertificateBasedAuthProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateDirectoryConfigRequest AWS API Documentation
    #
    class CreateDirectoryConfigRequest < Struct.new(
      :directory_name,
      :organizational_unit_distinguished_names,
      :service_account_credentials,
      :certificate_based_auth_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_config
    #   Information about the directory configuration.
    #   @return [Types::DirectoryConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateDirectoryConfigResult AWS API Documentation
    #
    class CreateDirectoryConfigResult < Struct.new(
      :directory_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] app_visibility
    #   Specifies whether all or selected apps are entitled.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attributes of the entitlement.
    #   @return [Array<Types::EntitlementAttribute>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateEntitlementRequest AWS API Documentation
    #
    class CreateEntitlementRequest < Struct.new(
      :name,
      :stack_name,
      :description,
      :app_visibility,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] entitlement
    #   The entitlement.
    #   @return [Types::Entitlement]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateEntitlementResult AWS API Documentation
    #
    class CreateEntitlementResult < Struct.new(
      :entitlement)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_name
    #   The name of the WorkSpaces Applications image to export. The image
    #   must be in an available state and owned by your account.
    #   @return [String]
    #
    # @!attribute [rw] ami_name
    #   The name for the exported EC2 AMI. This is a required field that
    #   must be unique within your account and region.
    #   @return [String]
    #
    # @!attribute [rw] iam_role_arn
    #   The ARN of the IAM role that allows WorkSpaces Applications to
    #   create the AMI. The role must have permissions to copy images,
    #   describe images, and create tags, with a trust relationship allowing
    #   appstream.amazonaws.com to assume the role.
    #   @return [String]
    #
    # @!attribute [rw] tag_specifications
    #   The tags to apply to the exported AMI. These tags help you organize
    #   and manage your EC2 AMIs.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] ami_description
    #   An optional description for the exported AMI. This description will
    #   be applied to the resulting EC2 AMI.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateExportImageTaskRequest AWS API Documentation
    #
    class CreateExportImageTaskRequest < Struct.new(
      :image_name,
      :ami_name,
      :iam_role_arn,
      :tag_specifications,
      :ami_description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] export_image_task
    #   Information about the export image task that was created, including
    #   the task ID and initial state.
    #   @return [Types::ExportImageTask]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateExportImageTaskResult AWS API Documentation
    #
    class CreateExportImageTaskResult < Struct.new(
      :export_image_task)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A unique name for the fleet.
    #   @return [String]
    #
    # @!attribute [rw] image_name
    #   The name of the image used to create the fleet.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN of the public, private, or shared image to use.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching fleet instances. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #
    #   * stream.compute.large
    #
    #   * stream.compute.xlarge
    #
    #   * stream.compute.2xlarge
    #
    #   * stream.compute.4xlarge
    #
    #   * stream.compute.8xlarge
    #
    #   * stream.memory.large
    #
    #   * stream.memory.xlarge
    #
    #   * stream.memory.2xlarge
    #
    #   * stream.memory.4xlarge
    #
    #   * stream.memory.8xlarge
    #
    #   * stream.memory.z1d.large
    #
    #   * stream.memory.z1d.xlarge
    #
    #   * stream.memory.z1d.2xlarge
    #
    #   * stream.memory.z1d.3xlarge
    #
    #   * stream.memory.z1d.6xlarge
    #
    #   * stream.memory.z1d.12xlarge
    #
    #   * stream.graphics.g4dn.xlarge
    #
    #   * stream.graphics.g4dn.2xlarge
    #
    #   * stream.graphics.g4dn.4xlarge
    #
    #   * stream.graphics.g4dn.8xlarge
    #
    #   * stream.graphics.g4dn.12xlarge
    #
    #   * stream.graphics.g4dn.16xlarge
    #
    #   * stream.graphics.g5.xlarge
    #
    #   * stream.graphics.g5.2xlarge
    #
    #   * stream.graphics.g5.4xlarge
    #
    #   * stream.graphics.g5.8xlarge
    #
    #   * stream.graphics.g5.12xlarge
    #
    #   * stream.graphics.g5.16xlarge
    #
    #   * stream.graphics.g5.24xlarge
    #
    #   * stream.graphics.g6.xlarge
    #
    #   * stream.graphics.g6.2xlarge
    #
    #   * stream.graphics.g6.4xlarge
    #
    #   * stream.graphics.g6.8xlarge
    #
    #   * stream.graphics.g6.16xlarge
    #
    #   * stream.graphics.g6.12xlarge
    #
    #   * stream.graphics.g6.24xlarge
    #
    #   * stream.graphics.gr6.4xlarge
    #
    #   * stream.graphics.gr6.8xlarge
    #
    #   * stream.graphics.g6f.large
    #
    #   * stream.graphics.g6f.xlarge
    #
    #   * stream.graphics.g6f.2xlarge
    #
    #   * stream.graphics.g6f.4xlarge
    #
    #   * stream.graphics.gr6f.4xlarge
    #
    #   * stream.graphics.g7.2xlarge
    #
    #   * stream.graphics.g7.4xlarge
    #
    #   * stream.graphics.g7.8xlarge
    #
    #   * stream.graphics.g7.12xlarge
    #
    #   * stream.graphics.g7.24xlarge
    #
    #   * stream.graphics.g7.48xlarge
    #
    #   The following instance types are available for Elastic fleets:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #   @return [String]
    #
    # @!attribute [rw] fleet_type
    #   The fleet type.
    #
    #   ALWAYS\_ON
    #
    #   : Provides users with instant-on access to their apps. You are
    #     charged for all running instances in your fleet, even if no users
    #     are streaming apps.
    #
    #   ON\_DEMAND
    #
    #   : Provide users with access to applications after they connect,
    #     which takes one to two minutes. You are charged for instance
    #     streaming when users are connected and a small hourly fee for
    #     instances that are not streaming apps.
    #   @return [String]
    #
    # @!attribute [rw] compute_capacity
    #   The desired capacity for the fleet. This is not allowed for Elastic
    #   fleets. For Elastic fleets, specify MaxConcurrentSessions instead.
    #   @return [Types::ComputeCapacity]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the fleet. This is required for Elastic
    #   fleets, but not required for other fleet types. Elastic fleets
    #   require that you specify at least two subnets in different
    #   availability zones.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] max_user_duration_in_seconds
    #   The maximum amount of time that a streaming session can remain
    #   active, in seconds. If users are still connected to a streaming
    #   instance five minutes before this limit is reached, they are
    #   prompted to save any open documents before being disconnected. After
    #   this time elapses, the instance is terminated and replaced by a new
    #   instance.
    #
    #   Specify a value between 600 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] disconnect_timeout_in_seconds
    #   The amount of time that a streaming session remains active after
    #   users disconnect. If users try to reconnect to the streaming session
    #   after a disconnection or network interruption within this time
    #   interval, they are connected to their previous session. Otherwise,
    #   they are connected to a new session with a new streaming instance.
    #
    #   Specify a value between 60 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The fleet name to display.
    #   @return [String]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] domain_join_info
    #   The name of the directory and organizational unit (OU) to use to
    #   join the fleet to a Microsoft Active Directory domain. This is not
    #   allowed for Elastic fleets.
    #   @return [Types::DomainJoinInfo]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the fleet. A tag is a key-value pair, and
    #   the value is optional. For example, Environment=Test. If you do not
    #   specify a value, Environment=.
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #
    #   For more information, see [Tagging Your Resources][1] in the *Amazon
    #   WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] idle_disconnect_timeout_in_seconds
    #   The amount of time that users can be idle (inactive) before they are
    #   disconnected from their streaming session and the
    #   `DisconnectTimeoutInSeconds` time interval begins. Users are
    #   notified before they are disconnected due to inactivity. If they try
    #   to reconnect to the streaming session before the time interval
    #   specified in `DisconnectTimeoutInSeconds` elapses, they are
    #   connected to their previous session. Users are considered idle when
    #   they stop providing keyboard or mouse input during their streaming
    #   session. File uploads and downloads, audio in, audio out, and pixels
    #   changing do not qualify as user activity. If users continue to be
    #   idle after the time interval in `IdleDisconnectTimeoutInSeconds`
    #   elapses, they are disconnected.
    #
    #   To prevent users from being disconnected due to inactivity, specify
    #   a value of 0. Otherwise, specify a value between 60 and 36000. The
    #   default value is 0.
    #
    #   <note markdown="1"> If you enable this feature, we recommend that you specify a value
    #   that corresponds exactly to a whole number of minutes (for example,
    #   60, 120, and 180). If you don't do this, the value is rounded to
    #   the nearest minute. For example, if you specify a value of 70, users
    #   are disconnected after 1 minute of inactivity. If you specify a
    #   value that is at the midpoint between two different minutes, the
    #   value is rounded up. For example, if you specify a value of 90,
    #   users are disconnected after 2 minutes of inactivity.
    #
    #    </note>
    #   @return [Integer]
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to apply to the
    #   fleet. To assume a role, a fleet instance calls the AWS Security
    #   Token Service (STS) `AssumeRole` API operation and passes the ARN of
    #   the role to use. The operation creates a new session with temporary
    #   credentials. WorkSpaces Applications retrieves the temporary
    #   credentials and creates the **appstream\_machine\_role** credential
    #   profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] stream_view
    #   The WorkSpaces Applications view that is displayed to your users
    #   when they stream from the fleet. When `APP` is specified, only the
    #   windows of applications opened by users display. When `DESKTOP` is
    #   specified, the standard desktop that is provided by the operating
    #   system displays.
    #
    #   The default value is `APP`.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The fleet platform. WINDOWS\_SERVER\_2019, AMAZON\_LINUX2 and
    #   UBUNTU\_PRO\_2404 are supported for Elastic fleets.
    #   @return [String]
    #
    # @!attribute [rw] max_concurrent_sessions
    #   The maximum concurrent sessions of the Elastic fleet. This is
    #   required for Elastic fleets, and not allowed for other fleet types.
    #   @return [Integer]
    #
    # @!attribute [rw] usb_device_filter_strings
    #   The USB device filter strings that specify which USB devices a user
    #   can redirect to the fleet streaming session, when using the Windows
    #   native client. This is allowed but not required for Elastic fleets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] session_script_s3_location
    #   The S3 location of the session scripts configuration zip file. This
    #   only applies to Elastic fleets.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] max_sessions_per_instance
    #   The maximum number of user sessions on an instance. This only
    #   applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] disable_imdsv1
    #   Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    #   and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    #   <note markdown="1"> Starting July 8, 2026, resources default to IMDSv2 only when this
    #   parameter is not explicitly set, if the fleet uses a compatible
    #   image or is an elastic fleet. A compatible image uses a base image
    #   or managed image update released on or after January 16, 2024.
    #   Elastic fleets always use compatible base images. To retain IMDSv1
    #   access, explicitly set this parameter to false.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @!attribute [rw] root_volume_config
    #   The configuration for the root volume of fleet instances. Use this
    #   to customize storage capacity from 200 GB up to 500 GB based on your
    #   application requirements.
    #   @return [Types::VolumeConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateFleetRequest AWS API Documentation
    #
    class CreateFleetRequest < Struct.new(
      :name,
      :image_name,
      :image_arn,
      :instance_type,
      :fleet_type,
      :compute_capacity,
      :vpc_config,
      :max_user_duration_in_seconds,
      :disconnect_timeout_in_seconds,
      :description,
      :display_name,
      :enable_default_internet_access,
      :domain_join_info,
      :tags,
      :idle_disconnect_timeout_in_seconds,
      :iam_role_arn,
      :stream_view,
      :platform,
      :max_concurrent_sessions,
      :usb_device_filter_strings,
      :session_script_s3_location,
      :max_sessions_per_instance,
      :disable_imdsv1,
      :root_volume_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleet
    #   Information about the fleet.
    #   @return [Types::Fleet]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateFleetResult AWS API Documentation
    #
    class CreateFleetResult < Struct.new(
      :fleet)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A unique name for the image builder.
    #   @return [String]
    #
    # @!attribute [rw] image_name
    #   The name of the image used to create the image builder.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN of the public, private, or shared image to use.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching the image builder. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.compute.large
    #
    #   * stream.compute.xlarge
    #
    #   * stream.compute.2xlarge
    #
    #   * stream.compute.4xlarge
    #
    #   * stream.compute.8xlarge
    #
    #   * stream.memory.large
    #
    #   * stream.memory.xlarge
    #
    #   * stream.memory.2xlarge
    #
    #   * stream.memory.4xlarge
    #
    #   * stream.memory.8xlarge
    #
    #   * stream.memory.z1d.large
    #
    #   * stream.memory.z1d.xlarge
    #
    #   * stream.memory.z1d.2xlarge
    #
    #   * stream.memory.z1d.3xlarge
    #
    #   * stream.memory.z1d.6xlarge
    #
    #   * stream.memory.z1d.12xlarge
    #
    #   * stream.graphics.g4dn.xlarge
    #
    #   * stream.graphics.g4dn.2xlarge
    #
    #   * stream.graphics.g4dn.4xlarge
    #
    #   * stream.graphics.g4dn.8xlarge
    #
    #   * stream.graphics.g4dn.12xlarge
    #
    #   * stream.graphics.g4dn.16xlarge
    #
    #   * stream.graphics.g5.xlarge
    #
    #   * stream.graphics.g5.2xlarge
    #
    #   * stream.graphics.g5.4xlarge
    #
    #   * stream.graphics.g5.8xlarge
    #
    #   * stream.graphics.g5.16xlarge
    #
    #   * stream.graphics.g5.12xlarge
    #
    #   * stream.graphics.g5.24xlarge
    #
    #   * stream.graphics.g6.xlarge
    #
    #   * stream.graphics.g6.2xlarge
    #
    #   * stream.graphics.g6.4xlarge
    #
    #   * stream.graphics.g6.8xlarge
    #
    #   * stream.graphics.g6.16xlarge
    #
    #   * stream.graphics.g6.12xlarge
    #
    #   * stream.graphics.g6.24xlarge
    #
    #   * stream.graphics.gr6.4xlarge
    #
    #   * stream.graphics.gr6.8xlarge
    #
    #   * stream.graphics.g6f.large
    #
    #   * stream.graphics.g6f.xlarge
    #
    #   * stream.graphics.g6f.2xlarge
    #
    #   * stream.graphics.g6f.4xlarge
    #
    #   * stream.graphics.gr6f.4xlarge
    #
    #   * stream.graphics.g7.2xlarge
    #
    #   * stream.graphics.g7.4xlarge
    #
    #   * stream.graphics.g7.8xlarge
    #
    #   * stream.graphics.g7.12xlarge
    #
    #   * stream.graphics.g7.24xlarge
    #
    #   * stream.graphics.g7.48xlarge
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The image builder name to display.
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the image builder. You can specify only
    #   one subnet.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to apply to the image
    #   builder. To assume a role, the image builder calls the AWS Security
    #   Token Service (STS) `AssumeRole` API operation and passes the ARN of
    #   the role to use. The operation creates a new session with temporary
    #   credentials. WorkSpaces Applications retrieves the temporary
    #   credentials and creates the **appstream\_machine\_role** credential
    #   profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the image builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] domain_join_info
    #   The name of the directory and organizational unit (OU) to use to
    #   join the image builder to a Microsoft Active Directory domain.
    #   @return [Types::DomainJoinInfo]
    #
    # @!attribute [rw] appstream_agent_version
    #   The version of the WorkSpaces Applications agent to use for this
    #   image builder. To use the latest version of the WorkSpaces
    #   Applications agent, specify \[LATEST\].
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the image builder. A tag is a key-value
    #   pair, and the value is optional. For example, Environment=Test. If
    #   you do not specify a value, Environment=.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   For more information about tags, see [Tagging Your Resources][1] in
    #   the *Amazon WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Administrators can connect to the image builder only through the
    #   specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] root_volume_config
    #   The configuration for the root volume of the image builder. Use this
    #   to customize storage capacity from 200 GB up to 500 GB based on your
    #   application installation requirements.
    #   @return [Types::VolumeConfig]
    #
    # @!attribute [rw] disable_imdsv1
    #   Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    #   and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    #   <note markdown="1"> Starting July 8, 2026, resources created with compatible images
    #   default to IMDSv2 only when this parameter is not explicitly set. A
    #   compatible image uses a base image or managed image update released
    #   on or after January 16, 2024. To retain IMDSv1 access, explicitly
    #   set this parameter to false.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @!attribute [rw] softwares_to_install
    #   The list of license included applications to install on the image
    #   builder during creation.
    #
    #   Possible values include the following:
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_64Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_64Bit
    #   @return [Array<String>]
    #
    # @!attribute [rw] softwares_to_uninstall
    #   The list of license included applications to uninstall from the
    #   image builder during creation.
    #
    #   Possible values include the following:
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_64Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_64Bit
    #   @return [Array<String>]
    #
    # @!attribute [rw] agent_access_config
    #   The configuration for agent access on the image builder. If
    #   specified, agent access is enabled for the image builder.
    #   @return [Types::ImageBuilderAgentAccessConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImageBuilderRequest AWS API Documentation
    #
    class CreateImageBuilderRequest < Struct.new(
      :name,
      :image_name,
      :image_arn,
      :instance_type,
      :description,
      :display_name,
      :vpc_config,
      :iam_role_arn,
      :enable_default_internet_access,
      :domain_join_info,
      :appstream_agent_version,
      :tags,
      :access_endpoints,
      :root_volume_config,
      :disable_imdsv1,
      :softwares_to_install,
      :softwares_to_uninstall,
      :agent_access_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder
    #   Information about the image builder.
    #   @return [Types::ImageBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImageBuilderResult AWS API Documentation
    #
    class CreateImageBuilderResult < Struct.new(
      :image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] validity
    #   The time that the streaming URL will be valid, in seconds. Specify a
    #   value between 1 and 604800 seconds. The default is 3600 seconds.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImageBuilderStreamingURLRequest AWS API Documentation
    #
    class CreateImageBuilderStreamingURLRequest < Struct.new(
      :name,
      :validity)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] streaming_url
    #   The URL to start the WorkSpaces Applications streaming session.
    #   @return [String]
    #
    # @!attribute [rw] expires
    #   The elapsed time, in seconds after the Unix epoch, when this URL
    #   expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImageBuilderStreamingURLResult AWS API Documentation
    #
    class CreateImageBuilderStreamingURLResult < Struct.new(
      :streaming_url,
      :expires)
      SENSITIVE = [:streaming_url]
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   A unique name for the imported image. The name must be between 1 and
    #   100 characters and can contain letters, numbers, underscores,
    #   periods, and hyphens.
    #   @return [String]
    #
    # @!attribute [rw] source_ami_id
    #   The ID of the EC2 AMI to import.
    #   @return [String]
    #
    # @!attribute [rw] workspace_image_id
    #   The ID of the Workspaces Image to import.
    #   @return [String]
    #
    # @!attribute [rw] iam_role_arn
    #   The ARN of the IAM role that allows WorkSpaces Applications to
    #   access your AMI. The role must have permissions to modify image
    #   attributes and describe images, with a trust relationship allowing
    #   appstream.amazonaws.com to assume the role.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An optional description for the imported image. The description must
    #   match approved regex patterns and can be up to 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   An optional display name for the imported image. The display name
    #   must match approved regex patterns and can be up to 100 characters.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the imported image. Tags help you organize and
    #   manage your WorkSpaces Applications resources.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] runtime_validation_config
    #   Configuration for runtime validation of the imported image. When
    #   specified, WorkSpaces Applications provisions an instance to test
    #   streaming functionality, which helps ensure the image is suitable
    #   for use.
    #   @return [Types::RuntimeValidationConfig]
    #
    # @!attribute [rw] agent_software_version
    #   The version of the WorkSpaces Applications agent to use for the
    #   imported image. Choose CURRENT\_LATEST to use the agent version
    #   available at the time of import, or ALWAYS\_LATEST to automatically
    #   update to the latest agent version when new versions are released.
    #   @return [String]
    #
    # @!attribute [rw] app_catalog_config
    #   Configuration for the application catalog of the imported image.
    #   This allows you to specify applications available for streaming,
    #   including their paths, icons, and launch parameters. This field
    #   contains sensitive data.
    #   @return [Array<Types::ApplicationConfig>]
    #
    # @!attribute [rw] dry_run
    #   When set to true, performs validation checks without actually
    #   creating the imported image. Use this to verify your configuration
    #   before executing the actual import operation.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImportedImageRequest AWS API Documentation
    #
    class CreateImportedImageRequest < Struct.new(
      :name,
      :source_ami_id,
      :workspace_image_id,
      :iam_role_arn,
      :description,
      :display_name,
      :tags,
      :runtime_validation_config,
      :agent_software_version,
      :app_catalog_config,
      :dry_run)
      SENSITIVE = [:app_catalog_config]
      include Aws::Structure
    end

    # @!attribute [rw] image
    #   Information about the image.
    #   @return [Types::Image]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateImportedImageResult AWS API Documentation
    #
    class CreateImportedImageResult < Struct.new(
      :image)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The stack name to display.
    #   @return [String]
    #
    # @!attribute [rw] storage_connectors
    #   The storage connectors to enable.
    #   @return [Array<Types::StorageConnector>]
    #
    # @!attribute [rw] redirect_url
    #   The URL that users are redirected to after their streaming session
    #   ends.
    #   @return [String]
    #
    # @!attribute [rw] feedback_url
    #   The URL that users are redirected to after they click the Send
    #   Feedback link. If no URL is specified, no Send Feedback link is
    #   displayed.
    #   @return [String]
    #
    # @!attribute [rw] user_settings
    #   The actions that are enabled or disabled for users during their
    #   streaming sessions. By default, these actions are enabled.
    #   @return [Array<Types::UserSetting>]
    #
    # @!attribute [rw] application_settings
    #   The persistent application settings for users of a stack. When these
    #   settings are enabled, changes that users make to applications and
    #   Windows settings are automatically saved after each session and
    #   applied to the next session.
    #   @return [Types::ApplicationSettings]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the stack. A tag is a key-value pair, and
    #   the value is optional. For example, Environment=Test. If you do not
    #   specify a value, Environment=.
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #
    #   For more information about tags, see [Tagging Your Resources][1] in
    #   the *Amazon WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Users of the stack can connect to WorkSpaces Applications only
    #   through the specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] embed_host_domains
    #   The domains where WorkSpaces Applications streaming sessions can be
    #   embedded in an iframe. You must approve the domains that you want to
    #   host embedded WorkSpaces Applications streaming sessions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] streaming_experience_settings
    #   The streaming protocol you want your stack to prefer. This can be
    #   UDP or TCP. Currently, UDP is only supported in the Windows native
    #   client.
    #   @return [Types::StreamingExperienceSettings]
    #
    # @!attribute [rw] content_redirection
    #   Configuration for bidirectional URL redirection between the
    #   streaming session and the local client. Use HostToClient to redirect
    #   URLs from the remote desktop to the local browser.
    #   @return [Types::ContentRedirection]
    #
    # @!attribute [rw] web_authn_redirection
    #   Configuration for WebAuthn redirection between the streaming session
    #   and the user's local device. Use ProcessCompatibilityList to
    #   specify which processes can use WebAuthn redirection on Windows
    #   fleets.
    #   @return [Types::WebAuthnRedirection]
    #
    # @!attribute [rw] agent_access_config
    #   The configuration for agent access on the stack. If specified, agent
    #   access is enabled for the stack.
    #   @return [Types::AgentAccessConfig]
    #
    # @!attribute [rw] storage_connector_authentication
    #   Specifies whether users' cloud storage authentication persists
    #   across streaming sessions. When you specify FORCE\_REAUTHENTICATION,
    #   WorkSpaces Applications removes the stored authentication for the
    #   stack's OneDrive and Google Drive connectors when a user's session
    #   ends. The user links their cloud storage again on their next
    #   session. The default is REUSE\_CREDENTIALS.
    #   @return [String]
    #
    # @!attribute [rw] network_optimizer_configuration
    #   The network optimization configuration for the stack. If you omit
    #   this parameter, the AWS default applies. The AWS default is
    #   currently disabled.
    #   @return [Types::NetworkOptimizerConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateStackRequest AWS API Documentation
    #
    class CreateStackRequest < Struct.new(
      :name,
      :description,
      :display_name,
      :storage_connectors,
      :redirect_url,
      :feedback_url,
      :user_settings,
      :application_settings,
      :tags,
      :access_endpoints,
      :embed_host_domains,
      :streaming_experience_settings,
      :content_redirection,
      :web_authn_redirection,
      :agent_access_config,
      :storage_connector_authentication,
      :network_optimizer_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack
    #   Information about the stack.
    #   @return [Types::Stack]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateStackResult AWS API Documentation
    #
    class CreateStackResult < Struct.new(
      :stack)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The identifier of the user.
    #   @return [String]
    #
    # @!attribute [rw] application_id
    #   The name of the application to launch after the session starts. This
    #   is the name that you specified as **Name** in the Image Assistant.
    #   If your fleet is enabled for the **Desktop** stream view, you can
    #   also choose to launch directly to the operating system desktop. To
    #   do so, specify **Desktop**.
    #   @return [String]
    #
    # @!attribute [rw] validity
    #   The time that the streaming URL will be valid, in seconds. Specify a
    #   value between 1 and 604800 seconds. The default is 60 seconds.
    #   @return [Integer]
    #
    # @!attribute [rw] session_context
    #   The session context. For more information, see [Session Context][1]
    #   in the *Amazon WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/managing-stacks-fleets.html#managing-stacks-fleets-parameters
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateStreamingURLRequest AWS API Documentation
    #
    class CreateStreamingURLRequest < Struct.new(
      :stack_name,
      :fleet_name,
      :user_id,
      :application_id,
      :validity,
      :session_context)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] streaming_url
    #   The URL to start the WorkSpaces Applications streaming session.
    #   @return [String]
    #
    # @!attribute [rw] expires
    #   The elapsed time, in seconds after the Unix epoch, when this URL
    #   expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateStreamingURLResult AWS API Documentation
    #
    class CreateStreamingURLResult < Struct.new(
      :streaming_url,
      :expires)
      SENSITIVE = [:streaming_url]
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack for the theme.
    #   @return [String]
    #
    # @!attribute [rw] footer_links
    #   The links that are displayed in the footer of the streaming
    #   application catalog page. These links are helpful resources for
    #   users, such as the organization's IT support and product marketing
    #   sites.
    #   @return [Array<Types::ThemeFooterLink>]
    #
    # @!attribute [rw] title_text
    #   The title that is displayed at the top of the browser tab during
    #   users' application streaming sessions.
    #   @return [String]
    #
    # @!attribute [rw] theme_styling
    #   The color theme that is applied to website links, text, and buttons.
    #   These colors are also applied as accents in the background for the
    #   streaming application catalog page.
    #   @return [String]
    #
    # @!attribute [rw] organization_logo_s3_location
    #   The organization logo that appears on the streaming application
    #   catalog page.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] favicon_s3_location
    #   The S3 location of the favicon. The favicon enables users to
    #   recognize their application streaming site in a browser full of tabs
    #   or bookmarks. It is displayed at the top of the browser tab for the
    #   application streaming site during users' streaming sessions.
    #   @return [Types::S3Location]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateThemeForStackRequest AWS API Documentation
    #
    class CreateThemeForStackRequest < Struct.new(
      :stack_name,
      :footer_links,
      :title_text,
      :theme_styling,
      :organization_logo_s3_location,
      :favicon_s3_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] theme
    #   The theme object that contains the metadata of the custom branding.
    #   @return [Types::Theme]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateThemeForStackResult AWS API Documentation
    #
    class CreateThemeForStackResult < Struct.new(
      :theme)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] existing_image_name
    #   The name of the image to update.
    #   @return [String]
    #
    # @!attribute [rw] new_image_name
    #   The name of the new image. The name must be unique within the AWS
    #   account and Region.
    #   @return [String]
    #
    # @!attribute [rw] new_image_description
    #   The description to display for the new image.
    #   @return [String]
    #
    # @!attribute [rw] new_image_display_name
    #   The name to display for the new image.
    #   @return [String]
    #
    # @!attribute [rw] new_image_tags
    #   The tags to associate with the new image. A tag is a key-value pair,
    #   and the value is optional. For example, Environment=Test. If you do
    #   not specify a value, Environment=.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   For more information about tags, see [Tagging Your Resources][1] in
    #   the *Amazon WorkSpaces Applications Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/tagging-basic.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] dry_run
    #   Indicates whether to display the status of image update availability
    #   before WorkSpaces Applications initiates the process of creating a
    #   new updated image. If this value is set to `true`, WorkSpaces
    #   Applications displays whether image updates are available. If this
    #   value is set to `false`, WorkSpaces Applications initiates the
    #   process of creating a new updated image without displaying whether
    #   image updates are available.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUpdatedImageRequest AWS API Documentation
    #
    class CreateUpdatedImageRequest < Struct.new(
      :existing_image_name,
      :new_image_name,
      :new_image_description,
      :new_image_display_name,
      :new_image_tags,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image
    #   Information about the image.
    #   @return [Types::Image]
    #
    # @!attribute [rw] can_update_image
    #   Indicates whether a new image can be created.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUpdatedImageResult AWS API Documentation
    #
    class CreateUpdatedImageResult < Struct.new(
      :image,
      :can_update_image)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUsageReportSubscriptionRequest AWS API Documentation
    #
    class CreateUsageReportSubscriptionRequest < Aws::EmptyStructure; end

    # @!attribute [rw] s3_bucket_name
    #   The Amazon S3 bucket where generated reports are stored.
    #
    #   If you enabled on-instance session scripts and Amazon S3 logging for
    #   your session script configuration, WorkSpaces Applications created
    #   an S3 bucket to store the script output. The bucket is unique to
    #   your account and Region. When you enable usage reporting in this
    #   case, WorkSpaces Applications uses the same bucket to store your
    #   usage reports. If you haven't already enabled on-instance session
    #   scripts, when you enable usage reports, WorkSpaces Applications
    #   creates a new S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] schedule
    #   The schedule for generating usage reports.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUsageReportSubscriptionResult AWS API Documentation
    #
    class CreateUsageReportSubscriptionResult < Struct.new(
      :s3_bucket_name,
      :schedule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] user_name
    #   The email address of the user.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive. During login, if they
    #   specify an email address that doesn't use the same capitalization
    #   as the email address specified when their user pool account was
    #   created, a "user does not exist" error message displays.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] message_action
    #   The action to take for the welcome email that is sent to a user
    #   after the user is created in the user pool. If you specify SUPPRESS,
    #   no email is sent. If you specify RESEND, do not specify the first
    #   name or last name of the user. If the value is null, the email is
    #   sent.
    #
    #   <note markdown="1"> The temporary password in the welcome email is valid for only 7
    #   days. If users don’t set their passwords within 7 days, you must
    #   send them a new welcome email.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] first_name
    #   The first name, or given name, of the user.
    #   @return [String]
    #
    # @!attribute [rw] last_name
    #   The last name, or surname, of the user.
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user. You must specify USERPOOL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUserRequest AWS API Documentation
    #
    class CreateUserRequest < Struct.new(
      :user_name,
      :message_action,
      :first_name,
      :last_name,
      :authentication_type)
      SENSITIVE = [:user_name, :first_name, :last_name]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/CreateUserResult AWS API Documentation
    #
    class CreateUserResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteAppBlockBuilderRequest AWS API Documentation
    #
    class DeleteAppBlockBuilderRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteAppBlockBuilderResult AWS API Documentation
    #
    class DeleteAppBlockBuilderResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the app block.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteAppBlockRequest AWS API Documentation
    #
    class DeleteAppBlockRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteAppBlockResult AWS API Documentation
    #
    class DeleteAppBlockResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteApplicationRequest AWS API Documentation
    #
    class DeleteApplicationRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteApplicationResult AWS API Documentation
    #
    class DeleteApplicationResult < Aws::EmptyStructure; end

    # @!attribute [rw] directory_name
    #   The name of the directory configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteDirectoryConfigRequest AWS API Documentation
    #
    class DeleteDirectoryConfigRequest < Struct.new(
      :directory_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteDirectoryConfigResult AWS API Documentation
    #
    class DeleteDirectoryConfigResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteEntitlementRequest AWS API Documentation
    #
    class DeleteEntitlementRequest < Struct.new(
      :name,
      :stack_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteEntitlementResult AWS API Documentation
    #
    class DeleteEntitlementResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the fleet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteFleetRequest AWS API Documentation
    #
    class DeleteFleetRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteFleetResult AWS API Documentation
    #
    class DeleteFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImageBuilderRequest AWS API Documentation
    #
    class DeleteImageBuilderRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder
    #   Information about the image builder.
    #   @return [Types::ImageBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImageBuilderResult AWS API Documentation
    #
    class DeleteImageBuilderResult < Struct.new(
      :image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the private image.
    #   @return [String]
    #
    # @!attribute [rw] shared_account_id
    #   The 12-digit identifier of the AWS account for which to delete image
    #   permissions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImagePermissionsRequest AWS API Documentation
    #
    class DeleteImagePermissionsRequest < Struct.new(
      :name,
      :shared_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImagePermissionsResult AWS API Documentation
    #
    class DeleteImagePermissionsResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the image.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImageRequest AWS API Documentation
    #
    class DeleteImageRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image
    #   Information about the image.
    #   @return [Types::Image]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteImageResult AWS API Documentation
    #
    class DeleteImageResult < Struct.new(
      :image)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the stack.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteStackRequest AWS API Documentation
    #
    class DeleteStackRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteStackResult AWS API Documentation
    #
    class DeleteStackResult < Aws::EmptyStructure; end

    # @!attribute [rw] stack_name
    #   The name of the stack for the theme.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteThemeForStackRequest AWS API Documentation
    #
    class DeleteThemeForStackRequest < Struct.new(
      :stack_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteThemeForStackResult AWS API Documentation
    #
    class DeleteThemeForStackResult < Aws::EmptyStructure; end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteUsageReportSubscriptionRequest AWS API Documentation
    #
    class DeleteUsageReportSubscriptionRequest < Aws::EmptyStructure; end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteUsageReportSubscriptionResult AWS API Documentation
    #
    class DeleteUsageReportSubscriptionResult < Aws::EmptyStructure; end

    # @!attribute [rw] user_name
    #   The email address of the user.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user. You must specify USERPOOL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteUserRequest AWS API Documentation
    #
    class DeleteUserRequest < Struct.new(
      :user_name,
      :authentication_type)
      SENSITIVE = [:user_name]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DeleteUserResult AWS API Documentation
    #
    class DeleteUserResult < Aws::EmptyStructure; end

    # @!attribute [rw] app_block_arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] app_block_builder_name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlockBuilderAppBlockAssociationsRequest AWS API Documentation
    #
    class DescribeAppBlockBuilderAppBlockAssociationsRequest < Struct.new(
      :app_block_arn,
      :app_block_builder_name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder_app_block_associations
    #   This list of app block builders associated with app blocks.
    #   @return [Array<Types::AppBlockBuilderAppBlockAssociation>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlockBuilderAppBlockAssociationsResult AWS API Documentation
    #
    class DescribeAppBlockBuilderAppBlockAssociationsResult < Struct.new(
      :app_block_builder_app_block_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The names of the app block builders.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results. The maximum value is 25.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlockBuildersRequest AWS API Documentation
    #
    class DescribeAppBlockBuildersRequest < Struct.new(
      :names,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builders
    #   The list that describes one or more app block builders.
    #   @return [Array<Types::AppBlockBuilder>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlockBuildersResult AWS API Documentation
    #
    class DescribeAppBlockBuildersResult < Struct.new(
      :app_block_builders,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arns
    #   The ARNs of the app blocks.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlocksRequest AWS API Documentation
    #
    class DescribeAppBlocksRequest < Struct.new(
      :arns,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_blocks
    #   The app blocks in the list.
    #   @return [Array<Types::AppBlock>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppBlocksResult AWS API Documentation
    #
    class DescribeAppBlocksResult < Struct.new(
      :app_blocks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] billing_period
    #   Billing period for the usage record.
    #
    #   Specify the value in *yyyy-mm* format. For example, for August 2025,
    #   use *2025-08*.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Token for pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppLicenseUsageRequest AWS API Documentation
    #
    class DescribeAppLicenseUsageRequest < Struct.new(
      :billing_period,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_license_usages
    #   Collection of license usage records.
    #   @return [Array<Types::AdminAppLicenseUsageRecord>]
    #
    # @!attribute [rw] next_token
    #   Token for pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeAppLicenseUsageResult AWS API Documentation
    #
    class DescribeAppLicenseUsageResult < Struct.new(
      :app_license_usages,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] application_arn
    #   The ARN of the application.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeApplicationFleetAssociationsRequest AWS API Documentation
    #
    class DescribeApplicationFleetAssociationsRequest < Struct.new(
      :fleet_name,
      :application_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application_fleet_associations
    #   The application fleet associations in the list.
    #   @return [Array<Types::ApplicationFleetAssociation>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeApplicationFleetAssociationsResult AWS API Documentation
    #
    class DescribeApplicationFleetAssociationsResult < Struct.new(
      :application_fleet_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arns
    #   The ARNs for the applications.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeApplicationsRequest AWS API Documentation
    #
    class DescribeApplicationsRequest < Struct.new(
      :arns,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] applications
    #   The applications in the list.
    #   @return [Array<Types::Application>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeApplicationsResult AWS API Documentation
    #
    class DescribeApplicationsResult < Struct.new(
      :applications,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_names
    #   The directory names.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeDirectoryConfigsRequest AWS API Documentation
    #
    class DescribeDirectoryConfigsRequest < Struct.new(
      :directory_names,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_configs
    #   Information about the directory configurations. Note that although
    #   the response syntax in this topic includes the account password,
    #   this password is not returned in the actual response.
    #   @return [Array<Types::DirectoryConfig>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeDirectoryConfigsResult AWS API Documentation
    #
    class DescribeDirectoryConfigsResult < Struct.new(
      :directory_configs,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeEntitlementsRequest AWS API Documentation
    #
    class DescribeEntitlementsRequest < Struct.new(
      :name,
      :stack_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] entitlements
    #   The entitlements.
    #   @return [Array<Types::Entitlement>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeEntitlementsResult AWS API Documentation
    #
    class DescribeEntitlementsResult < Struct.new(
      :entitlements,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The names of the fleets to describe.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeFleetsRequest AWS API Documentation
    #
    class DescribeFleetsRequest < Struct.new(
      :names,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleets
    #   Information about the fleets.
    #   @return [Array<Types::Fleet>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeFleetsResult AWS API Documentation
    #
    class DescribeFleetsResult < Struct.new(
      :fleets,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The names of the image builders to describe.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImageBuildersRequest AWS API Documentation
    #
    class DescribeImageBuildersRequest < Struct.new(
      :names,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builders
    #   Information about the image builders.
    #   @return [Array<Types::ImageBuilder>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImageBuildersResult AWS API Documentation
    #
    class DescribeImageBuildersResult < Struct.new(
      :image_builders,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the private image for which to describe permissions. The
    #   image must be one that you own.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] shared_aws_account_ids
    #   The 12-digit identifier of one or more AWS accounts with which the
    #   image is shared.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImagePermissionsRequest AWS API Documentation
    #
    class DescribeImagePermissionsRequest < Struct.new(
      :name,
      :max_results,
      :shared_aws_account_ids,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the private image.
    #   @return [String]
    #
    # @!attribute [rw] shared_image_permissions_list
    #   The permissions for a private image that you own.
    #   @return [Array<Types::SharedImagePermissions>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImagePermissionsResult AWS API Documentation
    #
    class DescribeImagePermissionsResult < Struct.new(
      :name,
      :shared_image_permissions_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The names of the public or private images to describe.
    #   @return [Array<String>]
    #
    # @!attribute [rw] arns
    #   The ARNs of the public, private, and shared images to describe.
    #   @return [Array<String>]
    #
    # @!attribute [rw] type
    #   The type of image (public, private, or shared) to describe.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImagesRequest AWS API Documentation
    #
    class DescribeImagesRequest < Struct.new(
      :names,
      :arns,
      :type,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] images
    #   Information about the images.
    #   @return [Array<Types::Image>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeImagesResult AWS API Documentation
    #
    class DescribeImagesResult < Struct.new(
      :images,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack. This value is case-sensitive.
    #   @return [String]
    #
    # @!attribute [rw] fleet_name
    #   The name of the fleet. This value is case-sensitive.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The user identifier (ID). If you specify a user ID, you must also
    #   specify the authentication type.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @!attribute [rw] limit
    #   The size of each page of results. The default value is 20 and the
    #   maximum value is 50.
    #   @return [Integer]
    #
    # @!attribute [rw] authentication_type
    #   The authentication method. Specify `API` for a user authenticated
    #   using a streaming URL or `SAML` for a SAML federated user. The
    #   default is to authenticate users using a streaming URL.
    #   @return [String]
    #
    # @!attribute [rw] instance_id
    #   The identifier for the instance hosting the session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeSessionsRequest AWS API Documentation
    #
    class DescribeSessionsRequest < Struct.new(
      :stack_name,
      :fleet_name,
      :user_id,
      :next_token,
      :limit,
      :authentication_type,
      :instance_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sessions
    #   Information about the streaming sessions.
    #   @return [Array<Types::Session>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeSessionsResult AWS API Documentation
    #
    class DescribeSessionsResult < Struct.new(
      :sessions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] associated_resource
    #   The ARN of the resource to describe software associations. Possible
    #   resources are Image and ImageBuilder.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeSoftwareAssociationsRequest AWS API Documentation
    #
    class DescribeSoftwareAssociationsRequest < Struct.new(
      :associated_resource,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] associated_resource
    #   The ARN of the resource to describe software associations.
    #   @return [String]
    #
    # @!attribute [rw] software_associations
    #   Collection of license included applications association details
    #   including:
    #
    #   * License included application name and version information
    #
    #   * Deployment status (SoftwareDeploymentStatus enum)
    #
    #   * Error details for failed deployments
    #
    #   * Association timestamps
    #   @return [Array<Types::SoftwareAssociations>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeSoftwareAssociationsResult AWS API Documentation
    #
    class DescribeSoftwareAssociationsResult < Struct.new(
      :associated_resource,
      :software_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The names of the stacks to describe.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeStacksRequest AWS API Documentation
    #
    class DescribeStacksRequest < Struct.new(
      :names,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stacks
    #   Information about the stacks.
    #   @return [Array<Types::Stack>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeStacksResult AWS API Documentation
    #
    class DescribeStacksResult < Struct.new(
      :stacks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack for the theme.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeThemeForStackRequest AWS API Documentation
    #
    class DescribeThemeForStackRequest < Struct.new(
      :stack_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] theme
    #   The theme object that contains the metadata of the custom branding.
    #   @return [Types::Theme]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeThemeForStackResult AWS API Documentation
    #
    class DescribeThemeForStackResult < Struct.new(
      :theme)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUsageReportSubscriptionsRequest AWS API Documentation
    #
    class DescribeUsageReportSubscriptionsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usage_report_subscriptions
    #   Information about the usage report subscription.
    #   @return [Array<Types::UsageReportSubscription>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUsageReportSubscriptionsResult AWS API Documentation
    #
    class DescribeUsageReportSubscriptionsResult < Struct.new(
      :usage_report_subscriptions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack that is associated with the user.
    #   @return [String]
    #
    # @!attribute [rw] user_name
    #   The email address of the user who is associated with the stack.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user who is associated with the
    #   stack. You must specify USERPOOL.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUserStackAssociationsRequest AWS API Documentation
    #
    class DescribeUserStackAssociationsRequest < Struct.new(
      :stack_name,
      :user_name,
      :authentication_type,
      :max_results,
      :next_token)
      SENSITIVE = [:user_name]
      include Aws::Structure
    end

    # @!attribute [rw] user_stack_associations
    #   The UserStackAssociation objects.
    #   @return [Array<Types::UserStackAssociation>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUserStackAssociationsResult AWS API Documentation
    #
    class DescribeUserStackAssociationsResult < Struct.new(
      :user_stack_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] authentication_type
    #   The authentication type for the users in the user pool to describe.
    #   You must specify USERPOOL.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUsersRequest AWS API Documentation
    #
    class DescribeUsersRequest < Struct.new(
      :authentication_type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] users
    #   Information about users in the user pool.
    #   @return [Array<Types::User>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DescribeUsersResult AWS API Documentation
    #
    class DescribeUsersResult < Struct.new(
      :users,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the configuration information required to join fleets and
    # image builders to Microsoft Active Directory domains.
    #
    # @!attribute [rw] directory_name
    #   The fully qualified name of the directory (for example,
    #   corp.example.com).
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_distinguished_names
    #   The distinguished names of the organizational units for computer
    #   accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_account_credentials
    #   The credentials for the service account used by the fleet or image
    #   builder to connect to the directory.
    #   @return [Types::ServiceAccountCredentials]
    #
    # @!attribute [rw] created_time
    #   The time the directory configuration was created.
    #   @return [Time]
    #
    # @!attribute [rw] certificate_based_auth_properties
    #   The certificate-based authentication properties used to authenticate
    #   SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    #   domain-joined streaming instances. Fallback is turned on by default
    #   when certificate-based authentication is **Enabled** . Fallback
    #   allows users to log in using their AD domain password if
    #   certificate-based authentication is unsuccessful, or to unlock a
    #   desktop lock screen. **Enabled\_no\_directory\_login\_fallback**
    #   enables certificate-based authentication, but does not allow users
    #   to log in using their AD domain password. Users will be disconnected
    #   to re-authenticate using certificates.
    #   @return [Types::CertificateBasedAuthProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DirectoryConfig AWS API Documentation
    #
    class DirectoryConfig < Struct.new(
      :directory_name,
      :organizational_unit_distinguished_names,
      :service_account_credentials,
      :created_time,
      :certificate_based_auth_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] user_name
    #   The email address of the user.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user. You must specify USERPOOL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisableUserRequest AWS API Documentation
    #
    class DisableUserRequest < Struct.new(
      :user_name,
      :authentication_type)
      SENSITIVE = [:user_name]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisableUserResult AWS API Documentation
    #
    class DisableUserResult < Aws::EmptyStructure; end

    # @!attribute [rw] app_block_arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] app_block_builder_name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateAppBlockBuilderAppBlockRequest AWS API Documentation
    #
    class DisassociateAppBlockBuilderAppBlockRequest < Struct.new(
      :app_block_arn,
      :app_block_builder_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateAppBlockBuilderAppBlockResult AWS API Documentation
    #
    class DisassociateAppBlockBuilderAppBlockResult < Aws::EmptyStructure; end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] application_arn
    #   The ARN of the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateApplicationFleetRequest AWS API Documentation
    #
    class DisassociateApplicationFleetRequest < Struct.new(
      :fleet_name,
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateApplicationFleetResult AWS API Documentation
    #
    class DisassociateApplicationFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] entitlement_name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] application_identifier
    #   The identifier of the application to remove from the entitlement.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateApplicationFromEntitlementRequest AWS API Documentation
    #
    class DisassociateApplicationFromEntitlementRequest < Struct.new(
      :stack_name,
      :entitlement_name,
      :application_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateApplicationFromEntitlementResult AWS API Documentation
    #
    class DisassociateApplicationFromEntitlementResult < Aws::EmptyStructure; end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateFleetRequest AWS API Documentation
    #
    class DisassociateFleetRequest < Struct.new(
      :fleet_name,
      :stack_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateFleetResult AWS API Documentation
    #
    class DisassociateFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] image_builder_name
    #   The name of the target image builder instance.
    #   @return [String]
    #
    # @!attribute [rw] software_names
    #   The list of license included applications to disassociate from the
    #   image builder.
    #
    #   Possible values include the following:
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_64Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_64Bit
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateSoftwareFromImageBuilderRequest AWS API Documentation
    #
    class DisassociateSoftwareFromImageBuilderRequest < Struct.new(
      :image_builder_name,
      :software_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DisassociateSoftwareFromImageBuilderResult AWS API Documentation
    #
    class DisassociateSoftwareFromImageBuilderResult < Aws::EmptyStructure; end

    # Describes the configuration information required to join fleets and
    # image builders to Microsoft Active Directory domains.
    #
    # @!attribute [rw] directory_name
    #   The fully qualified name of the directory (for example,
    #   corp.example.com).
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_distinguished_name
    #   The distinguished name of the organizational unit for computer
    #   accounts.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DomainJoinInfo AWS API Documentation
    #
    class DomainJoinInfo < Struct.new(
      :directory_name,
      :organizational_unit_distinguished_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_id
    #   The identifier of the streaming session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DrainSessionInstanceRequest AWS API Documentation
    #
    class DrainSessionInstanceRequest < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DrainSessionInstanceResult AWS API Documentation
    #
    class DrainSessionInstanceResult < Aws::EmptyStructure; end

    # The exception that is thrown when a dry run operation is requested.
    # This indicates that the validation checks have been performed
    # successfully, but no actual resources were created or modified.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/DryRunOperationException AWS API Documentation
    #
    class DryRunOperationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] user_name
    #   The email address of the user.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive. During login, if they
    #   specify an email address that doesn't use the same capitalization
    #   as the email address specified when their user pool account was
    #   created, a "user does not exist" error message displays.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user. You must specify USERPOOL.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EnableUserRequest AWS API Documentation
    #
    class EnableUserRequest < Struct.new(
      :user_name,
      :authentication_type)
      SENSITIVE = [:user_name]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EnableUserResult AWS API Documentation
    #
    class EnableUserResult < Aws::EmptyStructure; end

    # The application associated to an entitlement. Access is controlled
    # based on user attributes.
    #
    # @!attribute [rw] application_identifier
    #   The identifier of the application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EntitledApplication AWS API Documentation
    #
    class EntitledApplication < Struct.new(
      :application_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies an entitlement. Entitlements control access to specific
    # applications within a stack, based on user attributes. Entitlements
    # apply to SAML 2.0 federated user identities. WorkSpaces Applications
    # user pool and streaming URL users are entitled to all applications in
    # a stack. Entitlements don't apply to the desktop stream view
    # application, or to applications managed by a dynamic app provider
    # using the Dynamic Application Framework.
    #
    # @!attribute [rw] name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] app_visibility
    #   Specifies whether all or selected apps are entitled.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attributes of the entitlement.
    #   @return [Array<Types::EntitlementAttribute>]
    #
    # @!attribute [rw] created_time
    #   The time when the entitlement was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modified_time
    #   The time when the entitlement was last modified.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Entitlement AWS API Documentation
    #
    class Entitlement < Struct.new(
      :name,
      :stack_name,
      :description,
      :app_visibility,
      :attributes,
      :created_time,
      :last_modified_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The entitlement already exists.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EntitlementAlreadyExistsException AWS API Documentation
    #
    class EntitlementAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An attribute associated with an entitlement. Application entitlements
    # work by matching a supported SAML 2.0 attribute name to a value when a
    # user identity federates to a WorkSpaces Applications SAML application.
    #
    # @!attribute [rw] name
    #   A supported AWS IAM SAML `PrincipalTag` attribute that is matched to
    #   the associated value when a user identity federates into a
    #   WorkSpaces Applications SAML application.
    #
    #   The following are valid values:
    #
    #   * roles
    #
    #   * department
    #
    #   * organization
    #
    #   * groups
    #
    #   * title
    #
    #   * costCenter
    #
    #   * userType
    #   @return [String]
    #
    # @!attribute [rw] value
    #   A value that is matched to a supported SAML attribute name when a
    #   user identity federates into a WorkSpaces Applications SAML
    #   application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EntitlementAttribute AWS API Documentation
    #
    class EntitlementAttribute < Struct.new(
      :name,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The entitlement can't be found.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/EntitlementNotFoundException AWS API Documentation
    #
    class EntitlementNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The error details.
    #
    # @!attribute [rw] error_code
    #   The error code.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ErrorDetails AWS API Documentation
    #
    class ErrorDetails < Struct.new(
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] session_id
    #   The identifier of the streaming session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ExpireSessionRequest AWS API Documentation
    #
    class ExpireSessionRequest < Struct.new(
      :session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ExpireSessionResult AWS API Documentation
    #
    class ExpireSessionResult < Aws::EmptyStructure; end

    # Information about an export image task, including its current state,
    # timestamps, and any error details.
    #
    # @!attribute [rw] task_id
    #   The unique identifier for the export image task. Use this ID to
    #   track the task's progress and retrieve its details.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN of the WorkSpaces Applications image being exported.
    #   @return [String]
    #
    # @!attribute [rw] ami_name
    #   The name of the EC2 AMI that will be created by this export task.
    #   @return [String]
    #
    # @!attribute [rw] created_date
    #   The date and time when the export image task was created.
    #   @return [Time]
    #
    # @!attribute [rw] ami_description
    #   The description that will be applied to the exported EC2 AMI.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The current state of the export image task, such as PENDING,
    #   RUNNING, COMPLETED, or FAILED.
    #   @return [String]
    #
    # @!attribute [rw] ami_id
    #   The ID of the EC2 AMI that was created by this export task. This
    #   field is only populated when the task completes successfully.
    #   @return [String]
    #
    # @!attribute [rw] tag_specifications
    #   The tags that will be applied to the exported EC2 AMI.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] error_details
    #   Details about any errors that occurred during the export process.
    #   This field is only populated when the task fails.
    #   @return [Array<Types::ErrorDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ExportImageTask AWS API Documentation
    #
    class ExportImageTask < Struct.new(
      :task_id,
      :image_arn,
      :ami_name,
      :created_date,
      :ami_description,
      :state,
      :ami_id,
      :tag_specifications,
      :error_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter for narrowing down the results when listing export image
    # tasks. Filters allow you to specify criteria such as task state or
    # creation date.
    #
    # @!attribute [rw] name
    #   The name of the filter. Valid filter names depend on the operation
    #   being performed.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values for the filter. Multiple values can be specified for a
    #   single filter name.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Filter AWS API Documentation
    #
    class Filter < Struct.new(
      :name,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a fleet.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) for the fleet.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The fleet name to display.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] image_name
    #   The name of the image used to create the fleet.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN for the public, private, or shared image.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching fleet instances. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.compute.large
    #
    #   * stream.compute.xlarge
    #
    #   * stream.compute.2xlarge
    #
    #   * stream.compute.4xlarge
    #
    #   * stream.compute.8xlarge
    #
    #   * stream.memory.large
    #
    #   * stream.memory.xlarge
    #
    #   * stream.memory.2xlarge
    #
    #   * stream.memory.4xlarge
    #
    #   * stream.memory.8xlarge
    #
    #   * stream.memory.z1d.large
    #
    #   * stream.memory.z1d.xlarge
    #
    #   * stream.memory.z1d.2xlarge
    #
    #   * stream.memory.z1d.3xlarge
    #
    #   * stream.memory.z1d.6xlarge
    #
    #   * stream.memory.z1d.12xlarge
    #
    #   * stream.graphics.g4dn.xlarge
    #
    #   * stream.graphics.g4dn.2xlarge
    #
    #   * stream.graphics.g4dn.4xlarge
    #
    #   * stream.graphics.g4dn.8xlarge
    #
    #   * stream.graphics.g4dn.12xlarge
    #
    #   * stream.graphics.g4dn.16xlarge
    #
    #   * stream.graphics.g5.xlarge
    #
    #   * stream.graphics.g5.2xlarge
    #
    #   * stream.graphics.g5.4xlarge
    #
    #   * stream.graphics.g5.8xlarge
    #
    #   * stream.graphics.g5.16xlarge
    #
    #   * stream.graphics.g5.12xlarge
    #
    #   * stream.graphics.g5.24xlarge
    #
    #   * stream.graphics.g6.xlarge
    #
    #   * stream.graphics.g6.2xlarge
    #
    #   * stream.graphics.g6.4xlarge
    #
    #   * stream.graphics.g6.8xlarge
    #
    #   * stream.graphics.g6.16xlarge
    #
    #   * stream.graphics.g6.12xlarge
    #
    #   * stream.graphics.g6.24xlarge
    #
    #   * stream.graphics.gr6.4xlarge
    #
    #   * stream.graphics.gr6.8xlarge
    #
    #   * stream.graphics.g6f.large
    #
    #   * stream.graphics.g6f.xlarge
    #
    #   * stream.graphics.g6f.2xlarge
    #
    #   * stream.graphics.g6f.4xlarge
    #
    #   * stream.graphics.gr6f.4xlarge
    #
    #   * stream.graphics.g7.2xlarge
    #
    #   * stream.graphics.g7.4xlarge
    #
    #   * stream.graphics.g7.8xlarge
    #
    #   * stream.graphics.g7.12xlarge
    #
    #   * stream.graphics.g7.24xlarge
    #
    #   * stream.graphics.g7.48xlarge
    #   @return [String]
    #
    # @!attribute [rw] fleet_type
    #   The fleet type.
    #
    #   ALWAYS\_ON
    #
    #   : Provides users with instant-on access to their apps. You are
    #     charged for all running instances in your fleet, even if no users
    #     are streaming apps.
    #
    #   ON\_DEMAND
    #
    #   : Provide users with access to applications after they connect,
    #     which takes one to two minutes. You are charged for instance
    #     streaming when users are connected and a small hourly fee for
    #     instances that are not streaming apps.
    #   @return [String]
    #
    # @!attribute [rw] compute_capacity_status
    #   The capacity status for the fleet.
    #   @return [Types::ComputeCapacityStatus]
    #
    # @!attribute [rw] max_user_duration_in_seconds
    #   The maximum amount of time that a streaming session can remain
    #   active, in seconds. If users are still connected to a streaming
    #   instance five minutes before this limit is reached, they are
    #   prompted to save any open documents before being disconnected. After
    #   this time elapses, the instance is terminated and replaced by a new
    #   instance.
    #
    #   Specify a value between 600 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] disconnect_timeout_in_seconds
    #   The amount of time that a streaming session remains active after
    #   users disconnect. If they try to reconnect to the streaming session
    #   after a disconnection or network interruption within this time
    #   interval, they are connected to their previous session. Otherwise,
    #   they are connected to a new session with a new streaming instance.
    #
    #   Specify a value between 60 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] state
    #   The current state for the fleet.
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the fleet.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] created_time
    #   The time the fleet was created.
    #   @return [Time]
    #
    # @!attribute [rw] fleet_errors
    #   The fleet errors.
    #   @return [Array<Types::FleetError>]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Indicates whether default internet access is enabled for the fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] domain_join_info
    #   The name of the directory and organizational unit (OU) to use to
    #   join the fleet to a Microsoft Active Directory domain.
    #   @return [Types::DomainJoinInfo]
    #
    # @!attribute [rw] idle_disconnect_timeout_in_seconds
    #   The amount of time that users can be idle (inactive) before they are
    #   disconnected from their streaming session and the
    #   `DisconnectTimeoutInSeconds` time interval begins. Users are
    #   notified before they are disconnected due to inactivity. If users
    #   try to reconnect to the streaming session before the time interval
    #   specified in `DisconnectTimeoutInSeconds` elapses, they are
    #   connected to their previous session. Users are considered idle when
    #   they stop providing keyboard or mouse input during their streaming
    #   session. File uploads and downloads, audio in, audio out, and pixels
    #   changing do not qualify as user activity. If users continue to be
    #   idle after the time interval in `IdleDisconnectTimeoutInSeconds`
    #   elapses, they are disconnected.
    #
    #   To prevent users from being disconnected due to inactivity, specify
    #   a value of 0. Otherwise, specify a value between 60 and 36000. The
    #   default value is 0.
    #
    #   <note markdown="1"> If you enable this feature, we recommend that you specify a value
    #   that corresponds exactly to a whole number of minutes (for example,
    #   60, 120, and 180). If you don't do this, the value is rounded to
    #   the nearest minute. For example, if you specify a value of 70, users
    #   are disconnected after 1 minute of inactivity. If you specify a
    #   value that is at the midpoint between two different minutes, the
    #   value is rounded up. For example, if you specify a value of 90,
    #   users are disconnected after 2 minutes of inactivity.
    #
    #    </note>
    #   @return [Integer]
    #
    # @!attribute [rw] iam_role_arn
    #   The ARN of the IAM role that is applied to the fleet. To assume a
    #   role, the fleet instance calls the AWS Security Token Service (STS)
    #   `AssumeRole` API operation and passes the ARN of the role to use.
    #   The operation creates a new session with temporary credentials.
    #   WorkSpaces Applications retrieves the temporary credentials and
    #   creates the **appstream\_machine\_role** credential profile on the
    #   instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] stream_view
    #   The WorkSpaces Applications view that is displayed to your users
    #   when they stream from the fleet. When `APP` is specified, only the
    #   windows of applications opened by users display. When `DESKTOP` is
    #   specified, the standard desktop that is provided by the operating
    #   system displays.
    #
    #   The default value is `APP`.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] max_concurrent_sessions
    #   The maximum number of concurrent sessions for the fleet.
    #   @return [Integer]
    #
    # @!attribute [rw] usb_device_filter_strings
    #   The USB device filter strings associated with the fleet.
    #   @return [Array<String>]
    #
    # @!attribute [rw] session_script_s3_location
    #   The S3 location of the session scripts configuration zip file. This
    #   only applies to Elastic fleets.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] max_sessions_per_instance
    #   The maximum number of user sessions on an instance. This only
    #   applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] disable_imdsv1
    #   Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    #   disabled for the fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] root_volume_config
    #   The current configuration of the root volume for fleet instances,
    #   including the storage size in GB.
    #   @return [Types::VolumeConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Fleet AWS API Documentation
    #
    class Fleet < Struct.new(
      :arn,
      :name,
      :display_name,
      :description,
      :image_name,
      :image_arn,
      :instance_type,
      :fleet_type,
      :compute_capacity_status,
      :max_user_duration_in_seconds,
      :disconnect_timeout_in_seconds,
      :state,
      :vpc_config,
      :created_time,
      :fleet_errors,
      :enable_default_internet_access,
      :domain_join_info,
      :idle_disconnect_timeout_in_seconds,
      :iam_role_arn,
      :stream_view,
      :platform,
      :max_concurrent_sessions,
      :usb_device_filter_strings,
      :session_script_s3_location,
      :max_sessions_per_instance,
      :disable_imdsv1,
      :root_volume_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a fleet error.
    #
    # @!attribute [rw] error_code
    #   The error code.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/FleetError AWS API Documentation
    #
    class FleetError < Struct.new(
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] task_id
    #   The unique identifier of the export image task to retrieve
    #   information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/GetExportImageTaskRequest AWS API Documentation
    #
    class GetExportImageTaskRequest < Struct.new(
      :task_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] export_image_task
    #   Information about the export image task, including its current
    #   state, created date, and any error details.
    #   @return [Types::ExportImageTask]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/GetExportImageTaskResult AWS API Documentation
    #
    class GetExportImageTaskResult < Struct.new(
      :export_image_task)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an image.
    #
    # @!attribute [rw] name
    #   The name of the image.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the image.
    #   @return [String]
    #
    # @!attribute [rw] base_image_arn
    #   The ARN of the image from which this image was created.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The image name to display.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The image starts in the `PENDING` state. If image creation succeeds,
    #   the state is `AVAILABLE`. If image creation fails, the state is
    #   `FAILED`.
    #   @return [String]
    #
    # @!attribute [rw] visibility
    #   Indicates whether the image is public or private.
    #   @return [String]
    #
    # @!attribute [rw] image_builder_supported
    #   Indicates whether an image builder can be launched from this image.
    #   @return [Boolean]
    #
    # @!attribute [rw] image_builder_name
    #   The name of the image builder that was used to create the private
    #   image. If the image is shared, copied, or updated by using Managed
    #   Image Updates, this value is null.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The operating system platform of the image.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] state_change_reason
    #   The reason why the last state change occurred.
    #   @return [Types::ImageStateChangeReason]
    #
    # @!attribute [rw] applications
    #   The applications associated with the image.
    #   @return [Array<Types::Application>]
    #
    # @!attribute [rw] created_time
    #   The time the image was created.
    #   @return [Time]
    #
    # @!attribute [rw] public_base_image_released_date
    #   The release date of the public base image. For private images, this
    #   date is the release date of the base image from which the image was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] appstream_agent_version
    #   The version of the WorkSpaces Applications agent to use for
    #   instances that are launched from this image.
    #   @return [String]
    #
    # @!attribute [rw] image_permissions
    #   The permissions to provide to the destination AWS account for the
    #   specified image.
    #   @return [Types::ImagePermissions]
    #
    # @!attribute [rw] root_volume_config
    #   The configuration of the root volume for the image, including the
    #   storage size in GB.
    #   @return [Types::VolumeConfig]
    #
    # @!attribute [rw] image_errors
    #   Describes the errors that are returned when a new image can't be
    #   created.
    #   @return [Array<Types::ResourceError>]
    #
    # @!attribute [rw] latest_appstream_agent_version
    #   Indicates whether the image is using the latest WorkSpaces
    #   Applications agent version or not.
    #   @return [String]
    #
    # @!attribute [rw] supported_instance_families
    #   The supported instances families that determine which image a
    #   customer can use when the customer launches a fleet or image
    #   builder. The following instances families are supported:
    #
    #   * General Purpose
    #
    #   * Compute Optimized
    #
    #   * Memory Optimized
    #
    #   * Graphics G4
    #
    #   * Graphics G5
    #
    #   * Graphics G6
    #   @return [Array<String>]
    #
    # @!attribute [rw] dynamic_app_providers_enabled
    #   Indicates whether dynamic app providers are enabled within an
    #   WorkSpaces Applications image or not.
    #   @return [String]
    #
    # @!attribute [rw] image_shared_with_others
    #   Indicates whether the image is shared with another account ID.
    #   @return [String]
    #
    # @!attribute [rw] image_type
    #   The type of the image. Images created through AMI import have type
    #   "custom", while WorkSpaces Applications provided images have type
    #   "native". Custom images support additional instance types
    #   including GeneralPurpose, MemoryOptimized, ComputeOptimized, and
    #   Accelerated instance families.
    #   @return [String]
    #
    # @!attribute [rw] image_software_metadata
    #   The software metadata associated with the image.
    #   @return [Types::ImageSoftwareMetadata]
    #
    # @!attribute [rw] managed_software_included
    #   Indicates whether the image includes license-included applications.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Image AWS API Documentation
    #
    class Image < Struct.new(
      :name,
      :arn,
      :base_image_arn,
      :display_name,
      :state,
      :visibility,
      :image_builder_supported,
      :image_builder_name,
      :platform,
      :description,
      :state_change_reason,
      :applications,
      :created_time,
      :public_base_image_released_date,
      :appstream_agent_version,
      :image_permissions,
      :root_volume_config,
      :image_errors,
      :latest_appstream_agent_version,
      :supported_instance_families,
      :dynamic_app_providers_enabled,
      :image_shared_with_others,
      :image_type,
      :image_software_metadata,
      :managed_software_included)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a virtual machine that is used to create an image.
    #
    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN for the image builder.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN of the image from which this builder was created.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The image builder name to display.
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration of the image builder.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] instance_type
    #   The instance type for the image builder. The following instance
    #   types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.compute.large
    #
    #   * stream.compute.xlarge
    #
    #   * stream.compute.2xlarge
    #
    #   * stream.compute.4xlarge
    #
    #   * stream.compute.8xlarge
    #
    #   * stream.memory.large
    #
    #   * stream.memory.xlarge
    #
    #   * stream.memory.2xlarge
    #
    #   * stream.memory.4xlarge
    #
    #   * stream.memory.8xlarge
    #
    #   * stream.memory.z1d.large
    #
    #   * stream.memory.z1d.xlarge
    #
    #   * stream.memory.z1d.2xlarge
    #
    #   * stream.memory.z1d.3xlarge
    #
    #   * stream.memory.z1d.6xlarge
    #
    #   * stream.memory.z1d.12xlarge
    #
    #   * stream.graphics.g4dn.xlarge
    #
    #   * stream.graphics.g4dn.2xlarge
    #
    #   * stream.graphics.g4dn.4xlarge
    #
    #   * stream.graphics.g4dn.8xlarge
    #
    #   * stream.graphics.g4dn.12xlarge
    #
    #   * stream.graphics.g4dn.16xlarge
    #
    #   * stream.graphics.g5.xlarge
    #
    #   * stream.graphics.g5.2xlarge
    #
    #   * stream.graphics.g5.4xlarge
    #
    #   * stream.graphics.g5.8xlarge
    #
    #   * stream.graphics.g5.16xlarge
    #
    #   * stream.graphics.g5.12xlarge
    #
    #   * stream.graphics.g5.24xlarge
    #
    #   * stream.graphics.g6.xlarge
    #
    #   * stream.graphics.g6.2xlarge
    #
    #   * stream.graphics.g6.4xlarge
    #
    #   * stream.graphics.g6.8xlarge
    #
    #   * stream.graphics.g6.16xlarge
    #
    #   * stream.graphics.g6.12xlarge
    #
    #   * stream.graphics.g6.24xlarge
    #
    #   * stream.graphics.gr6.4xlarge
    #
    #   * stream.graphics.gr6.8xlarge
    #
    #   * stream.graphics.g6f.large
    #
    #   * stream.graphics.g6f.xlarge
    #
    #   * stream.graphics.g6f.2xlarge
    #
    #   * stream.graphics.g6f.4xlarge
    #
    #   * stream.graphics.gr6f.4xlarge
    #
    #   * stream.graphics.g7.2xlarge
    #
    #   * stream.graphics.g7.4xlarge
    #
    #   * stream.graphics.g7.8xlarge
    #
    #   * stream.graphics.g7.12xlarge
    #
    #   * stream.graphics.g7.24xlarge
    #
    #   * stream.graphics.g7.48xlarge
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The operating system platform of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] iam_role_arn
    #   The ARN of the IAM role that is applied to the image builder. To
    #   assume a role, the image builder calls the AWS Security Token
    #   Service (STS) `AssumeRole` API operation and passes the ARN of the
    #   role to use. The operation creates a new session with temporary
    #   credentials. WorkSpaces Applications retrieves the temporary
    #   credentials and creates the **appstream\_machine\_role** credential
    #   profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] state_change_reason
    #   The reason why the last state change occurred.
    #   @return [Types::ImageBuilderStateChangeReason]
    #
    # @!attribute [rw] created_time
    #   The time stamp when the image builder was created.
    #   @return [Time]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the image builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] domain_join_info
    #   The name of the directory and organizational unit (OU) to use to
    #   join the image builder to a Microsoft Active Directory domain.
    #   @return [Types::DomainJoinInfo]
    #
    # @!attribute [rw] network_access_configuration
    #   The network details for the image builder.
    #   @return [Types::NetworkAccessConfiguration]
    #
    # @!attribute [rw] image_builder_errors
    #   The image builder errors.
    #   @return [Array<Types::ResourceError>]
    #
    # @!attribute [rw] appstream_agent_version
    #   The version of the WorkSpaces Applications agent that is currently
    #   being used by the image builder.
    #   @return [String]
    #
    # @!attribute [rw] access_endpoints
    #   The list of virtual private cloud (VPC) interface endpoint objects.
    #   Administrators can connect to the image builder only through the
    #   specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] root_volume_config
    #   The current configuration of the root volume for the image builder,
    #   including the storage size in GB.
    #   @return [Types::VolumeConfig]
    #
    # @!attribute [rw] disable_imdsv1
    #   Indicates whether Instance Metadata Service Version 1 (IMDSv1) is
    #   disabled for the image builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] latest_appstream_agent_version
    #   Indicates whether the image builder is using the latest WorkSpaces
    #   Applications agent version or not.
    #   @return [String]
    #
    # @!attribute [rw] agent_access_config
    #   The agent access configuration of the image builder, if agent access
    #   is enabled.
    #   @return [Types::ImageBuilderAgentAccessConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageBuilder AWS API Documentation
    #
    class ImageBuilder < Struct.new(
      :name,
      :arn,
      :image_arn,
      :description,
      :display_name,
      :vpc_config,
      :instance_type,
      :platform,
      :iam_role_arn,
      :state,
      :state_change_reason,
      :created_time,
      :enable_default_internet_access,
      :domain_join_info,
      :network_access_configuration,
      :image_builder_errors,
      :appstream_agent_version,
      :access_endpoints,
      :root_volume_config,
      :disable_imdsv1,
      :latest_appstream_agent_version,
      :agent_access_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for agent access on an image builder. Agent access
    # enables AI agents to interact with desktop applications during
    # streaming sessions to the image builder.
    #
    # @!attribute [rw] settings
    #   The list of agent access settings that define permissions for each
    #   agent action. You must specify at least one setting, and at least
    #   one agent action must be enabled.
    #   @return [Array<Types::AgentAccessSetting>]
    #
    # @!attribute [rw] s3_bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    #   screenshots are stored. Required when ScreenshotsUploadEnabled is
    #   true.
    #   @return [String]
    #
    # @!attribute [rw] screenshots_upload_enabled
    #   Specifies whether screenshot uploads to Amazon S3 are enabled for
    #   agent sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] screen_resolution
    #   The screen resolution for the agent streaming environment.
    #
    #   * W\_1280xH\_720 - 1280 x 720 pixels.
    #
    #   ^
    #   @return [String]
    #
    # @!attribute [rw] screen_image_format
    #   The image format for agent screen captures.
    #
    #   * PNG - PNG format.
    #
    #   * JPEG - JPEG format.
    #   @return [String]
    #
    # @!attribute [rw] user_control_mode
    #   The user control mode for agent sessions. This setting determines
    #   how users can interact with agent sessions.
    #
    #   * VIEW\_ONLY - Users can view and observe agent actions as they
    #     happen.
    #
    #   * VIEW\_STOP - Users can view agent actions and stop the agent if
    #     needed.
    #
    #   * DISABLED - Users cannot view or stop the agent session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageBuilderAgentAccessConfig AWS API Documentation
    #
    class ImageBuilderAgentAccessConfig < Struct.new(
      :settings,
      :s3_bucket_arn,
      :screenshots_upload_enabled,
      :screen_resolution,
      :screen_image_format,
      :user_control_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for updating agent access on an image builder. This
    # type supports partial updates, so you only need to specify the fields
    # you want to change. Fields that you omit keep their stored values.
    #
    # @!attribute [rw] settings
    #   The list of agent access settings that define permissions for each
    #   agent action. These settings are merged with the stored settings by
    #   agent action. A setting that you specify replaces the stored setting
    #   for the same agent action. The merged settings must have at least
    #   one agent action enabled.
    #   @return [Array<Types::AgentAccessSetting>]
    #
    # @!attribute [rw] s3_bucket_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 bucket where agent
    #   screenshots are stored. If ScreenshotsUploadEnabled is false after
    #   the merge, the stored bucket ARN is removed.
    #   @return [String]
    #
    # @!attribute [rw] screenshots_upload_enabled
    #   Specifies whether screenshot uploads to Amazon S3 are enabled for
    #   agent sessions.
    #   @return [Boolean]
    #
    # @!attribute [rw] screen_resolution
    #   The screen resolution for the agent streaming environment.
    #
    #   * W\_1280xH\_720 - 1280 x 720 pixels.
    #
    #   ^
    #   @return [String]
    #
    # @!attribute [rw] screen_image_format
    #   The image format for agent screen captures.
    #
    #   * PNG - PNG format.
    #
    #   * JPEG - JPEG format.
    #   @return [String]
    #
    # @!attribute [rw] user_control_mode
    #   The user control mode for agent sessions. This setting determines
    #   how users can interact with agent sessions.
    #
    #   * VIEW\_ONLY - Users can view and observe agent actions as they
    #     happen.
    #
    #   * VIEW\_STOP - Users can view agent actions and stop the agent if
    #     needed.
    #
    #   * DISABLED - Users cannot view or stop the agent session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageBuilderAgentAccessConfigForUpdate AWS API Documentation
    #
    class ImageBuilderAgentAccessConfigForUpdate < Struct.new(
      :settings,
      :s3_bucket_arn,
      :screenshots_upload_enabled,
      :screen_resolution,
      :screen_image_format,
      :user_control_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the reason why the last image builder state change occurred.
    #
    # @!attribute [rw] code
    #   The state change reason code.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The state change reason message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageBuilderStateChangeReason AWS API Documentation
    #
    class ImageBuilderStateChangeReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the permissions for an image.
    #
    # @!attribute [rw] allow_fleet
    #   Indicates whether the image can be used for a fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] allow_image_builder
    #   Indicates whether the image can be used for an image builder.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImagePermissions AWS API Documentation
    #
    class ImagePermissions < Struct.new(
      :allow_fleet,
      :allow_image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the software metadata for an image, such as the installed
    # NVIDIA GRID driver version.
    #
    # @!attribute [rw] nvidia_grid_driver_version
    #   The version of the NVIDIA GRID driver installed on the image. This
    #   field is empty if no NVIDIA GRID driver is installed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageSoftwareMetadata AWS API Documentation
    #
    class ImageSoftwareMetadata < Struct.new(
      :nvidia_grid_driver_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the reason why the last image state change occurred.
    #
    # @!attribute [rw] code
    #   The state change reason code.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The state change reason message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ImageStateChangeReason AWS API Documentation
    #
    class ImageStateChangeReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The image can't be updated because it's not compatible for updates.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/IncompatibleImageException AWS API Documentation
    #
    class IncompatibleImageException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resource cannot be created because your AWS account is suspended.
    # For assistance, contact AWS Support.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/InvalidAccountStatusException AWS API Documentation
    #
    class InvalidAccountStatusException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Indicates an incorrect combination of parameters, or a missing
    # parameter.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/InvalidParameterCombinationException AWS API Documentation
    #
    class InvalidParameterCombinationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified role is invalid.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/InvalidRoleException AWS API Documentation
    #
    class InvalidRoleException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the error that is returned when a usage report can't be
    # generated.
    #
    # @!attribute [rw] error_code
    #   The error code for the error that is returned when a usage report
    #   can't be generated.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message for the error that is returned when a usage report
    #   can't be generated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/LastReportGenerationExecutionError AWS API Documentation
    #
    class LastReportGenerationExecutionError < Struct.new(
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested limit exceeds the permitted limit for an account.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListAssociatedFleetsRequest AWS API Documentation
    #
    class ListAssociatedFleetsRequest < Struct.new(
      :stack_name,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The name of the fleet.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListAssociatedFleetsResult AWS API Documentation
    #
    class ListAssociatedFleetsResult < Struct.new(
      :names,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleet_name
    #   The name of the fleet.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If this value is null, it retrieves the first page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListAssociatedStacksRequest AWS API Documentation
    #
    class ListAssociatedStacksRequest < Struct.new(
      :fleet_name,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] names
    #   The name of the stack.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use to retrieve the next page of results for
    #   this operation. If there are no more pages, this value is null.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListAssociatedStacksResult AWS API Documentation
    #
    class ListAssociatedStacksResult < Struct.new(
      :names,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] entitlement_name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum size of each page of results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListEntitledApplicationsRequest AWS API Documentation
    #
    class ListEntitledApplicationsRequest < Struct.new(
      :stack_name,
      :entitlement_name,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] entitled_applications
    #   The entitled applications.
    #   @return [Array<Types::EntitledApplication>]
    #
    # @!attribute [rw] next_token
    #   The pagination token used to retrieve the next page of results for
    #   this operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListEntitledApplicationsResult AWS API Documentation
    #
    class ListEntitledApplicationsResult < Struct.new(
      :entitled_applications,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filters
    #   Optional filters to apply when listing export image tasks. Filters
    #   help you narrow down the results based on specific criteria.
    #   @return [Array<Types::Filter>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of export image tasks to return in a single
    #   request. The valid range is 1-500, with a default of 50.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token from a previous request. Use this to retrieve
    #   the next page of results when there are more tasks than the
    #   MaxResults limit.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListExportImageTasksRequest AWS API Documentation
    #
    class ListExportImageTasksRequest < Struct.new(
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] export_image_tasks
    #   The list of export image tasks that match the specified criteria.
    #   @return [Array<Types::ExportImageTask>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use for retrieving the next page of results.
    #   This field is only present when there are more results available.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListExportImageTasksResult AWS API Documentation
    #
    class ListExportImageTasksResult < Struct.new(
      :export_image_tasks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The information about the tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the network details of the fleet or image builder instance.
    #
    # @!attribute [rw] eni_private_ip_address
    #   The private IP address of the elastic network interface that is
    #   attached to instances in your VPC.
    #   @return [String]
    #
    # @!attribute [rw] eni_ipv_6_addresses
    #   The IPv6 addresses assigned to the elastic network interface. This
    #   field supports IPv6 connectivity for WorkSpaces Applications
    #   instances.
    #   @return [Array<String>]
    #
    # @!attribute [rw] eni_id
    #   The resource identifier of the elastic network interface that is
    #   attached to instances in your VPC. All network interfaces have the
    #   eni-xxxxxxxx resource identifier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/NetworkAccessConfiguration AWS API Documentation
    #
    class NetworkAccessConfiguration < Struct.new(
      :eni_private_ip_address,
      :eni_ipv_6_addresses,
      :eni_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the network optimization configuration for a stack. When
    # network optimization is enabled, WorkSpaces Applications automatically
    # routes streaming traffic over the AWS global network if the connection
    # can benefit. Traffic may be routed through other AWS Regions,
    # including commercial and opt-in Regions.
    #
    # If you don't specify a network optimization configuration for a
    # stack, the AWS default applies. The AWS default is currently disabled.
    #
    # @!attribute [rw] status
    #   Specifies whether network optimization is enabled for the stack.
    #   ENABLED corresponds to Always on in the console, and DISABLED
    #   corresponds to Always off.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/NetworkOptimizerConfiguration AWS API Documentation
    #
    class NetworkOptimizerConfiguration < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attempted operation is not permitted.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/OperationNotPermittedException AWS API Documentation
    #
    class OperationNotPermittedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # WorkSpaces Applications can't process the request right now because
    # this operation is being throttled. Try again later.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/RequestLimitExceededException AWS API Documentation
    #
    class RequestLimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource already exists.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ResourceAlreadyExistsException AWS API Documentation
    #
    class ResourceAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a resource error.
    #
    # @!attribute [rw] error_code
    #   The error code.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message.
    #   @return [String]
    #
    # @!attribute [rw] error_timestamp
    #   The time the error occurred.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ResourceError AWS API Documentation
    #
    class ResourceError < Struct.new(
      :error_code,
      :error_message,
      :error_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource is in use.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ResourceInUseException AWS API Documentation
    #
    class ResourceInUseException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource exists and is not in use, but isn't available.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ResourceNotAvailableException AWS API Documentation
    #
    class ResourceNotAvailableException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource was not found.
    #
    # @!attribute [rw] message
    #   The error message in the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for runtime validation of imported images. This
    # structure specifies the instance type to use for testing the imported
    # image's streaming capabilities.
    #
    # @!attribute [rw] intended_instance_type
    #   The instance type to use for runtime validation testing. It's
    #   recommended to use the same instance type you plan to use for your
    #   fleet to ensure accurate validation results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/RuntimeValidationConfig AWS API Documentation
    #
    class RuntimeValidationConfig < Struct.new(
      :intended_instance_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the S3 location.
    #
    # @!attribute [rw] s3_bucket
    #   The S3 bucket of the S3 object.
    #   @return [String]
    #
    # @!attribute [rw] s3_key
    #   The S3 key of the S3 object.
    #
    #   This is required when used for the following:
    #
    #   * IconS3Location (Actions: CreateApplication and UpdateApplication)
    #
    #   * SessionScriptS3Location (Actions: CreateFleet and UpdateFleet)
    #
    #   * ScriptDetails (Actions: CreateAppBlock)
    #
    #   * SourceS3Location when creating an app block with `CUSTOM`
    #     PackagingType (Actions: CreateAppBlock)
    #
    #   * SourceS3Location when creating an app block with `APPSTREAM2`
    #     PackagingType, and using an existing application package (VHD
    #     file). In this case, `S3Key` refers to the VHD file. If a new
    #     application package is required, then `S3Key` is not required.
    #     (Actions: CreateAppBlock)
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/S3Location AWS API Documentation
    #
    class S3Location < Struct.new(
      :s3_bucket,
      :s3_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the details of the script.
    #
    # @!attribute [rw] script_s3_location
    #   The S3 object location for the script.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] executable_path
    #   The run path for the script.
    #   @return [String]
    #
    # @!attribute [rw] executable_parameters
    #   The runtime parameters passed to the run path for the script.
    #   @return [String]
    #
    # @!attribute [rw] timeout_in_seconds
    #   The run timeout, in seconds, for the script.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ScriptDetails AWS API Documentation
    #
    class ScriptDetails < Struct.new(
      :script_s3_location,
      :executable_path,
      :executable_parameters,
      :timeout_in_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the credentials for the service account used by the fleet or
    # image builder to connect to the directory.
    #
    # @!attribute [rw] account_name
    #   The user name of the account. This account must have the following
    #   privileges: create computer objects, join computers to the domain,
    #   and change/reset the password on descendant computer objects for the
    #   organizational units specified.
    #   @return [String]
    #
    # @!attribute [rw] account_password
    #   The password for the account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ServiceAccountCredentials AWS API Documentation
    #
    class ServiceAccountCredentials < Struct.new(
      :account_name,
      :account_password)
      SENSITIVE = [:account_name, :account_password]
      include Aws::Structure
    end

    # Describes a streaming session.
    #
    # @!attribute [rw] id
    #   The identifier of the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The identifier of the user for whom the session was created.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack for the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] fleet_name
    #   The name of the fleet for the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The current state of the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] connection_state
    #   Specifies whether a user is connected to the streaming session.
    #   @return [String]
    #
    # @!attribute [rw] start_time
    #   The time when a streaming instance is dedicated for the user.
    #   @return [Time]
    #
    # @!attribute [rw] max_expiration_time
    #   The time when the streaming session is set to expire. This time is
    #   based on the `MaxUserDurationinSeconds` value, which determines the
    #   maximum length of time that a streaming session can run. A streaming
    #   session might end earlier than the time specified in
    #   `SessionMaxExpirationTime`, when the `DisconnectTimeOutInSeconds`
    #   elapses or the user chooses to end his or her session. If the
    #   `DisconnectTimeOutInSeconds` elapses, or the user chooses to end his
    #   or her session, the streaming instance is terminated and the
    #   streaming session ends.
    #   @return [Time]
    #
    # @!attribute [rw] authentication_type
    #   The authentication method. The user is authenticated using a
    #   streaming URL (`API`) or SAML 2.0 federation (`SAML`).
    #   @return [String]
    #
    # @!attribute [rw] network_access_configuration
    #   The network details for the streaming session.
    #   @return [Types::NetworkAccessConfiguration]
    #
    # @!attribute [rw] instance_id
    #   The identifier for the instance hosting the session.
    #   @return [String]
    #
    # @!attribute [rw] instance_drain_status
    #   The drain status of the instance hosting the streaming session. This
    #   only applies to multi-session fleets.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Session AWS API Documentation
    #
    class Session < Struct.new(
      :id,
      :user_id,
      :stack_name,
      :fleet_name,
      :state,
      :connection_state,
      :start_time,
      :max_expiration_time,
      :authentication_type,
      :network_access_configuration,
      :instance_id,
      :instance_drain_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the permissions that are available to the specified AWS
    # account for a shared image.
    #
    # @!attribute [rw] shared_account_id
    #   The 12-digit identifier of the AWS account with which the image is
    #   shared.
    #   @return [String]
    #
    # @!attribute [rw] image_permissions
    #   Describes the permissions for a shared image.
    #   @return [Types::ImagePermissions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/SharedImagePermissions AWS API Documentation
    #
    class SharedImagePermissions < Struct.new(
      :shared_account_id,
      :image_permissions)
      SENSITIVE = []
      include Aws::Structure
    end

    # The association between a license-included application and a resource.
    #
    # @!attribute [rw] software_name
    #   The name of the license-included application.
    #
    #   Possible values include the following:
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Professional\_Plus\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Professional\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Professional\_64Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Office\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2021\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_32Bit
    #
    #   * Microsoft\_Visio\_2024\_LTSC\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2021\_Standard\_64Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_32Bit
    #
    #   * Microsoft\_Project\_2024\_Standard\_64Bit
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The deployment status of the license-included application.
    #   @return [String]
    #
    # @!attribute [rw] deployment_error
    #   The error details for failed deployments of the license-included
    #   application.
    #   @return [Array<Types::ErrorDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/SoftwareAssociations AWS API Documentation
    #
    class SoftwareAssociations < Struct.new(
      :software_name,
      :status,
      :deployment_error)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a stack.
    #
    # @!attribute [rw] arn
    #   The ARN of the stack.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The stack name to display.
    #   @return [String]
    #
    # @!attribute [rw] created_time
    #   The time the stack was created.
    #   @return [Time]
    #
    # @!attribute [rw] storage_connectors
    #   The storage connectors to enable.
    #   @return [Array<Types::StorageConnector>]
    #
    # @!attribute [rw] redirect_url
    #   The URL that users are redirected to after their streaming session
    #   ends.
    #   @return [String]
    #
    # @!attribute [rw] feedback_url
    #   The URL that users are redirected to after they click the Send
    #   Feedback link. If no URL is specified, no Send Feedback link is
    #   displayed.
    #   @return [String]
    #
    # @!attribute [rw] stack_errors
    #   The errors for the stack.
    #   @return [Array<Types::StackError>]
    #
    # @!attribute [rw] user_settings
    #   The actions that are enabled or disabled for users during their
    #   streaming sessions. By default these actions are enabled.
    #   @return [Array<Types::UserSetting>]
    #
    # @!attribute [rw] application_settings
    #   The persistent application settings for users of the stack.
    #   @return [Types::ApplicationSettingsResponse]
    #
    # @!attribute [rw] access_endpoints
    #   The list of virtual private cloud (VPC) interface endpoint objects.
    #   Users of the stack can connect to WorkSpaces Applications only
    #   through the specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] embed_host_domains
    #   The domains where WorkSpaces Applications streaming sessions can be
    #   embedded in an iframe. You must approve the domains that you want to
    #   host embedded WorkSpaces Applications streaming sessions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] streaming_experience_settings
    #   The streaming protocol you want your stack to prefer. This can be
    #   UDP or TCP. Currently, UDP is only supported in the Windows native
    #   client.
    #   @return [Types::StreamingExperienceSettings]
    #
    # @!attribute [rw] content_redirection
    #   Configuration for bidirectional URL redirection between the
    #   streaming session and the local client. Use HostToClient to redirect
    #   URLs from the remote desktop to the local browser.
    #   @return [Types::ContentRedirection]
    #
    # @!attribute [rw] web_authn_redirection
    #   Configuration for WebAuthn redirection between the streaming session
    #   and the user's local device. Use ProcessCompatibilityList to
    #   specify which processes can use WebAuthn redirection on Windows
    #   fleets.
    #   @return [Types::WebAuthnRedirection]
    #
    # @!attribute [rw] agent_access_config
    #   The agent access configuration of the stack, if agent access is
    #   enabled.
    #   @return [Types::AgentAccessConfig]
    #
    # @!attribute [rw] storage_connector_authentication
    #   Indicates whether users' cloud storage authentication persists
    #   across streaming sessions. When this attribute is
    #   FORCE\_REAUTHENTICATION, WorkSpaces Applications removes the stored
    #   authentication for the stack's OneDrive and Google Drive connectors
    #   when a user's session ends. The user links their cloud storage
    #   again on their next session. The default is REUSE\_CREDENTIALS.
    #   @return [String]
    #
    # @!attribute [rw] network_optimizer_configuration
    #   The network optimization configuration of the stack. This value is
    #   returned only if network optimization is configured for the stack.
    #   If it isn't returned, the AWS default applies.
    #   @return [Types::NetworkOptimizerConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Stack AWS API Documentation
    #
    class Stack < Struct.new(
      :arn,
      :name,
      :description,
      :display_name,
      :created_time,
      :storage_connectors,
      :redirect_url,
      :feedback_url,
      :stack_errors,
      :user_settings,
      :application_settings,
      :access_endpoints,
      :embed_host_domains,
      :streaming_experience_settings,
      :content_redirection,
      :web_authn_redirection,
      :agent_access_config,
      :storage_connector_authentication,
      :network_optimizer_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a stack error.
    #
    # @!attribute [rw] error_code
    #   The error code.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StackError AWS API Documentation
    #
    class StackError < Struct.new(
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartAppBlockBuilderRequest AWS API Documentation
    #
    class StartAppBlockBuilderRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder
    #   The app block builder.
    #   @return [Types::AppBlockBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartAppBlockBuilderResult AWS API Documentation
    #
    class StartAppBlockBuilderResult < Struct.new(
      :app_block_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the fleet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartFleetRequest AWS API Documentation
    #
    class StartFleetRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartFleetResult AWS API Documentation
    #
    class StartFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] appstream_agent_version
    #   The version of the WorkSpaces Applications agent to use for this
    #   image builder. To use the latest version of the WorkSpaces
    #   Applications agent, specify \[LATEST\].
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartImageBuilderRequest AWS API Documentation
    #
    class StartImageBuilderRequest < Struct.new(
      :name,
      :appstream_agent_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder
    #   Information about the image builder.
    #   @return [Types::ImageBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartImageBuilderResult AWS API Documentation
    #
    class StartImageBuilderResult < Struct.new(
      :image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder_name
    #   The name of the target image builder instance.
    #   @return [String]
    #
    # @!attribute [rw] retry_failed_deployments
    #   Whether to retry previously failed license included application
    #   deployments.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartSoftwareDeploymentToImageBuilderRequest AWS API Documentation
    #
    class StartSoftwareDeploymentToImageBuilderRequest < Struct.new(
      :image_builder_name,
      :retry_failed_deployments)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StartSoftwareDeploymentToImageBuilderResult AWS API Documentation
    #
    class StartSoftwareDeploymentToImageBuilderResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the app block builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopAppBlockBuilderRequest AWS API Documentation
    #
    class StopAppBlockBuilderRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder
    #   The app block builder.
    #   @return [Types::AppBlockBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopAppBlockBuilderResult AWS API Documentation
    #
    class StopAppBlockBuilderResult < Struct.new(
      :app_block_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the fleet.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopFleetRequest AWS API Documentation
    #
    class StopFleetRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopFleetResult AWS API Documentation
    #
    class StopFleetResult < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopImageBuilderRequest AWS API Documentation
    #
    class StopImageBuilderRequest < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder
    #   Information about the image builder.
    #   @return [Types::ImageBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StopImageBuilderResult AWS API Documentation
    #
    class StopImageBuilderResult < Struct.new(
      :image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a connector that enables persistent storage for users.
    #
    # @!attribute [rw] connector_type
    #   The type of storage connector.
    #   @return [String]
    #
    # @!attribute [rw] resource_identifier
    #   The ARN of the storage connector.
    #   @return [String]
    #
    # @!attribute [rw] domains
    #   The names of the domains for the account.
    #   @return [Array<String>]
    #
    # @!attribute [rw] domains_require_admin_consent
    #   The OneDrive for Business domains where you require admin consent
    #   when users try to link their OneDrive account to WorkSpaces
    #   Applications. The attribute can only be specified when
    #   ConnectorType=ONE\_DRIVE.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StorageConnector AWS API Documentation
    #
    class StorageConnector < Struct.new(
      :connector_type,
      :resource_identifier,
      :domains,
      :domains_require_admin_consent)
      SENSITIVE = []
      include Aws::Structure
    end

    # The streaming protocol you want your stack to prefer. This can be UDP
    # or TCP. Currently, UDP is only supported in the Windows native client.
    #
    # @!attribute [rw] preferred_protocol
    #   The preferred protocol that you want to use while streaming your
    #   application.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/StreamingExperienceSettings AWS API Documentation
    #
    class StreamingExperienceSettings < Struct.new(
      :preferred_protocol)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate. A tag is a key-value pair, and the value is
    #   optional. For example, Environment=Test. If you do not specify a
    #   value, Environment=.
    #
    #   If you do not specify a value, the value is set to an empty string.
    #
    #   Generally allowed characters are: letters, numbers, and spaces
    #   representable in UTF-8, and the following special characters:
    #
    #   \_ . : / = + \\ - @
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The custom branding theme, which might include a custom logo, website
    # links, and other branding to display to users.
    #
    # @!attribute [rw] stack_name
    #   The stack that has the custom branding theme.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the theme.
    #   @return [String]
    #
    # @!attribute [rw] theme_title_text
    #   The browser tab page title.
    #   @return [String]
    #
    # @!attribute [rw] theme_styling
    #   The color that is used for the website links, text, buttons, and
    #   catalog page background.
    #   @return [String]
    #
    # @!attribute [rw] theme_footer_links
    #   The website links that display in the catalog page footer.
    #   @return [Array<Types::ThemeFooterLink>]
    #
    # @!attribute [rw] theme_organization_logo_url
    #   The URL of the logo that displays in the catalog page header.
    #   @return [String]
    #
    # @!attribute [rw] theme_favicon_url
    #   The URL of the icon that displays at the top of a user's browser
    #   tab during streaming sessions.
    #   @return [String]
    #
    # @!attribute [rw] created_time
    #   The time the theme was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/Theme AWS API Documentation
    #
    class Theme < Struct.new(
      :stack_name,
      :state,
      :theme_title_text,
      :theme_styling,
      :theme_footer_links,
      :theme_organization_logo_url,
      :theme_favicon_url,
      :created_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The website links that display in the catalog page footer.
    #
    # @!attribute [rw] display_name
    #   The name of the websites that display in the catalog page footer.
    #   @return [String]
    #
    # @!attribute [rw] footer_link_url
    #   The URL of the websites that display in the catalog page footer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/ThemeFooterLink AWS API Documentation
    #
    class ThemeFooterLink < Struct.new(
      :display_name,
      :footer_link_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag keys for the tags to disassociate.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   The unique name for the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the app block builder.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the app block builder.
    #
    #   `WINDOWS_SERVER_2019` is the only valid value.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching the app block builder. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #   @return [String]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the app block builder.
    #
    #   App block builders require that you specify at least two subnets in
    #   different availability zones.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the app block
    #   builder.
    #   @return [Boolean]
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to apply to the app
    #   block builder. To assume a role, the app block builder calls the AWS
    #   Security Token Service (STS) `AssumeRole` API operation and passes
    #   the ARN of the role to use. The operation creates a new session with
    #   temporary credentials. WorkSpaces Applications retrieves the
    #   temporary credentials and creates the **appstream\_machine\_role**
    #   credential profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Administrators can connect to the app block builder only through the
    #   specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] attributes_to_delete
    #   The attributes to delete from the app block builder.
    #   @return [Array<String>]
    #
    # @!attribute [rw] disable_imdsv1
    #   Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    #   and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateAppBlockBuilderRequest AWS API Documentation
    #
    class UpdateAppBlockBuilderRequest < Struct.new(
      :name,
      :description,
      :display_name,
      :platform,
      :instance_type,
      :vpc_config,
      :enable_default_internet_access,
      :iam_role_arn,
      :access_endpoints,
      :attributes_to_delete,
      :disable_imdsv1)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_block_builder
    #   The app block builder.
    #   @return [Types::AppBlockBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateAppBlockBuilderResult AWS API Documentation
    #
    class UpdateAppBlockBuilderResult < Struct.new(
      :app_block_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the application. This name is visible to users when
    #   display name is not specified.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the application. This name is visible to users
    #   in the application catalog.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the application.
    #   @return [String]
    #
    # @!attribute [rw] icon_s3_location
    #   The icon S3 location of the application.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] launch_path
    #   The launch path of the application.
    #   @return [String]
    #
    # @!attribute [rw] working_directory
    #   The working directory of the application.
    #   @return [String]
    #
    # @!attribute [rw] launch_parameters
    #   The launch parameters of the application.
    #   @return [String]
    #
    # @!attribute [rw] app_block_arn
    #   The ARN of the app block.
    #   @return [String]
    #
    # @!attribute [rw] attributes_to_delete
    #   The attributes to delete for an application.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateApplicationRequest AWS API Documentation
    #
    class UpdateApplicationRequest < Struct.new(
      :name,
      :display_name,
      :description,
      :icon_s3_location,
      :launch_path,
      :working_directory,
      :launch_parameters,
      :app_block_arn,
      :attributes_to_delete)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] application
    #   The application.
    #   @return [Types::Application]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateApplicationResult AWS API Documentation
    #
    class UpdateApplicationResult < Struct.new(
      :application)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_name
    #   The name of the Directory Config object.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_distinguished_names
    #   The distinguished names of the organizational units for computer
    #   accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_account_credentials
    #   The credentials for the service account used by the fleet or image
    #   builder to connect to the directory.
    #   @return [Types::ServiceAccountCredentials]
    #
    # @!attribute [rw] certificate_based_auth_properties
    #   The certificate-based authentication properties used to authenticate
    #   SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    #   domain-joined streaming instances. Fallback is turned on by default
    #   when certificate-based authentication is **Enabled** . Fallback
    #   allows users to log in using their AD domain password if
    #   certificate-based authentication is unsuccessful, or to unlock a
    #   desktop lock screen. **Enabled\_no\_directory\_login\_fallback**
    #   enables certificate-based authentication, but does not allow users
    #   to log in using their AD domain password. Users will be disconnected
    #   to re-authenticate using certificates.
    #   @return [Types::CertificateBasedAuthProperties]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateDirectoryConfigRequest AWS API Documentation
    #
    class UpdateDirectoryConfigRequest < Struct.new(
      :directory_name,
      :organizational_unit_distinguished_names,
      :service_account_credentials,
      :certificate_based_auth_properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] directory_config
    #   Information about the Directory Config object.
    #   @return [Types::DirectoryConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateDirectoryConfigResult AWS API Documentation
    #
    class UpdateDirectoryConfigResult < Struct.new(
      :directory_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] stack_name
    #   The name of the stack with which the entitlement is associated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the entitlement.
    #   @return [String]
    #
    # @!attribute [rw] app_visibility
    #   Specifies whether all or only selected apps are entitled.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attributes of the entitlement.
    #   @return [Array<Types::EntitlementAttribute>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateEntitlementRequest AWS API Documentation
    #
    class UpdateEntitlementRequest < Struct.new(
      :name,
      :stack_name,
      :description,
      :app_visibility,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] entitlement
    #   The entitlement.
    #   @return [Types::Entitlement]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateEntitlementResult AWS API Documentation
    #
    class UpdateEntitlementResult < Struct.new(
      :entitlement)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_name
    #   The name of the image used to create the fleet.
    #   @return [String]
    #
    # @!attribute [rw] image_arn
    #   The ARN of the public, private, or shared image to use.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A unique name for the fleet.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The instance type to use when launching fleet instances. The
    #   following instance types are available:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #
    #   * stream.compute.large
    #
    #   * stream.compute.xlarge
    #
    #   * stream.compute.2xlarge
    #
    #   * stream.compute.4xlarge
    #
    #   * stream.compute.8xlarge
    #
    #   * stream.memory.large
    #
    #   * stream.memory.xlarge
    #
    #   * stream.memory.2xlarge
    #
    #   * stream.memory.4xlarge
    #
    #   * stream.memory.8xlarge
    #
    #   * stream.memory.z1d.large
    #
    #   * stream.memory.z1d.xlarge
    #
    #   * stream.memory.z1d.2xlarge
    #
    #   * stream.memory.z1d.3xlarge
    #
    #   * stream.memory.z1d.6xlarge
    #
    #   * stream.memory.z1d.12xlarge
    #
    #   * stream.graphics.g4dn.xlarge
    #
    #   * stream.graphics.g4dn.2xlarge
    #
    #   * stream.graphics.g4dn.4xlarge
    #
    #   * stream.graphics.g4dn.8xlarge
    #
    #   * stream.graphics.g4dn.12xlarge
    #
    #   * stream.graphics.g4dn.16xlarge
    #
    #   * stream.graphics.g5.xlarge
    #
    #   * stream.graphics.g5.2xlarge
    #
    #   * stream.graphics.g5.4xlarge
    #
    #   * stream.graphics.g5.8xlarge
    #
    #   * stream.graphics.g5.16xlarge
    #
    #   * stream.graphics.g5.12xlarge
    #
    #   * stream.graphics.g5.24xlarge
    #
    #   * stream.graphics.g6.xlarge
    #
    #   * stream.graphics.g6.2xlarge
    #
    #   * stream.graphics.g6.4xlarge
    #
    #   * stream.graphics.g6.8xlarge
    #
    #   * stream.graphics.g6.16xlarge
    #
    #   * stream.graphics.g6.12xlarge
    #
    #   * stream.graphics.g6.24xlarge
    #
    #   * stream.graphics.gr6.4xlarge
    #
    #   * stream.graphics.gr6.8xlarge
    #
    #   * stream.graphics.g6f.large
    #
    #   * stream.graphics.g6f.xlarge
    #
    #   * stream.graphics.g6f.2xlarge
    #
    #   * stream.graphics.g6f.4xlarge
    #
    #   * stream.graphics.gr6f.4xlarge
    #
    #   * stream.graphics.g7.2xlarge
    #
    #   * stream.graphics.g7.4xlarge
    #
    #   * stream.graphics.g7.8xlarge
    #
    #   * stream.graphics.g7.12xlarge
    #
    #   * stream.graphics.g7.24xlarge
    #
    #   * stream.graphics.g7.48xlarge
    #
    #   The following instance types are available for Elastic fleets:
    #
    #   * stream.standard.small
    #
    #   * stream.standard.medium
    #
    #   * stream.standard.large
    #
    #   * stream.standard.xlarge
    #
    #   * stream.standard.2xlarge
    #   @return [String]
    #
    # @!attribute [rw] compute_capacity
    #   The desired capacity for the fleet. This is not allowed for Elastic
    #   fleets.
    #   @return [Types::ComputeCapacity]
    #
    # @!attribute [rw] vpc_config
    #   The VPC configuration for the fleet. This is required for Elastic
    #   fleets, but not required for other fleet types. Elastic fleets
    #   require that you specify at least two subnets in different
    #   availability zones.
    #   @return [Types::VpcConfig]
    #
    # @!attribute [rw] max_user_duration_in_seconds
    #   The maximum amount of time that a streaming session can remain
    #   active, in seconds. If users are still connected to a streaming
    #   instance five minutes before this limit is reached, they are
    #   prompted to save any open documents before being disconnected. After
    #   this time elapses, the instance is terminated and replaced by a new
    #   instance.
    #
    #   Specify a value between 600 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] disconnect_timeout_in_seconds
    #   The amount of time that a streaming session remains active after
    #   users disconnect. If users try to reconnect to the streaming session
    #   after a disconnection or network interruption within this time
    #   interval, they are connected to their previous session. Otherwise,
    #   they are connected to a new session with a new streaming instance.
    #
    #   Specify a value between 60 and 432000.
    #   @return [Integer]
    #
    # @!attribute [rw] delete_vpc_config
    #   Deletes the VPC association for the specified fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The fleet name to display.
    #   @return [String]
    #
    # @!attribute [rw] enable_default_internet_access
    #   Enables or disables default internet access for the fleet.
    #   @return [Boolean]
    #
    # @!attribute [rw] domain_join_info
    #   The name of the directory and organizational unit (OU) to use to
    #   join the fleet to a Microsoft Active Directory domain.
    #   @return [Types::DomainJoinInfo]
    #
    # @!attribute [rw] idle_disconnect_timeout_in_seconds
    #   The amount of time that users can be idle (inactive) before they are
    #   disconnected from their streaming session and the
    #   `DisconnectTimeoutInSeconds` time interval begins. Users are
    #   notified before they are disconnected due to inactivity. If users
    #   try to reconnect to the streaming session before the time interval
    #   specified in `DisconnectTimeoutInSeconds` elapses, they are
    #   connected to their previous session. Users are considered idle when
    #   they stop providing keyboard or mouse input during their streaming
    #   session. File uploads and downloads, audio in, audio out, and pixels
    #   changing do not qualify as user activity. If users continue to be
    #   idle after the time interval in `IdleDisconnectTimeoutInSeconds`
    #   elapses, they are disconnected.
    #
    #   To prevent users from being disconnected due to inactivity, specify
    #   a value of 0. Otherwise, specify a value between 60 and 36000. The
    #   default value is 0.
    #
    #   <note markdown="1"> If you enable this feature, we recommend that you specify a value
    #   that corresponds exactly to a whole number of minutes (for example,
    #   60, 120, and 180). If you don't do this, the value is rounded to
    #   the nearest minute. For example, if you specify a value of 70, users
    #   are disconnected after 1 minute of inactivity. If you specify a
    #   value that is at the midpoint between two different minutes, the
    #   value is rounded up. For example, if you specify a value of 90,
    #   users are disconnected after 2 minutes of inactivity.
    #
    #    </note>
    #   @return [Integer]
    #
    # @!attribute [rw] attributes_to_delete
    #   The fleet attributes to delete.
    #   @return [Array<String>]
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to apply to the
    #   fleet. To assume a role, a fleet instance calls the AWS Security
    #   Token Service (STS) `AssumeRole` API operation and passes the ARN of
    #   the role to use. The operation creates a new session with temporary
    #   credentials. WorkSpaces Applications retrieves the temporary
    #   credentials and creates the **appstream\_machine\_role** credential
    #   profile on the instance.
    #
    #   For more information, see [Using an IAM Role to Grant Permissions to
    #   Applications and Scripts Running on WorkSpaces Applications
    #   Streaming Instances][1] in the *Amazon WorkSpaces Applications
    #   Administration Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/appstream2/latest/developerguide/using-iam-roles-to-grant-permissions-to-applications-scripts-streaming-instances.html
    #   @return [String]
    #
    # @!attribute [rw] stream_view
    #   The WorkSpaces Applications view that is displayed to your users
    #   when they stream from the fleet. When `APP` is specified, only the
    #   windows of applications opened by users display. When `DESKTOP` is
    #   specified, the standard desktop that is provided by the operating
    #   system displays.
    #
    #   The default value is `APP`.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the fleet. WINDOWS\_SERVER\_2019, AMAZON\_LINUX2 and
    #   UBUNTU\_PRO\_2404 are supported for Elastic fleets.
    #   @return [String]
    #
    # @!attribute [rw] max_concurrent_sessions
    #   The maximum number of concurrent sessions for a fleet.
    #   @return [Integer]
    #
    # @!attribute [rw] usb_device_filter_strings
    #   The USB device filter strings that specify which USB devices a user
    #   can redirect to the fleet streaming session, when using the Windows
    #   native client. This is allowed but not required for Elastic fleets.
    #   @return [Array<String>]
    #
    # @!attribute [rw] session_script_s3_location
    #   The S3 location of the session scripts configuration zip file. This
    #   only applies to Elastic fleets.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] max_sessions_per_instance
    #   The maximum number of user sessions on an instance. This only
    #   applies to multi-session fleets.
    #   @return [Integer]
    #
    # @!attribute [rw] disable_imdsv1
    #   Set to true to disable Instance Metadata Service Version 1 (IMDSv1)
    #   and enforce IMDSv2. Set to false to enable both IMDSv1 and IMDSv2.
    #
    #   <note markdown="1"> Before disabling IMDSv1, ensure your WorkSpaces Applications images
    #   are running the agent version or managed image update released on or
    #   after January 16, 2024 to support IMDSv2 enforcement.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @!attribute [rw] root_volume_config
    #   The updated configuration for the root volume of fleet instances.
    #   Note that volume size cannot be decreased below the image volume
    #   size.
    #   @return [Types::VolumeConfig]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateFleetRequest AWS API Documentation
    #
    class UpdateFleetRequest < Struct.new(
      :image_name,
      :image_arn,
      :name,
      :instance_type,
      :compute_capacity,
      :vpc_config,
      :max_user_duration_in_seconds,
      :disconnect_timeout_in_seconds,
      :delete_vpc_config,
      :description,
      :display_name,
      :enable_default_internet_access,
      :domain_join_info,
      :idle_disconnect_timeout_in_seconds,
      :attributes_to_delete,
      :iam_role_arn,
      :stream_view,
      :platform,
      :max_concurrent_sessions,
      :usb_device_filter_strings,
      :session_script_s3_location,
      :max_sessions_per_instance,
      :disable_imdsv1,
      :root_volume_config)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] fleet
    #   Information about the fleet.
    #   @return [Types::Fleet]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateFleetResult AWS API Documentation
    #
    class UpdateFleetResult < Struct.new(
      :fleet)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the image builder.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The image builder name to display.
    #   @return [String]
    #
    # @!attribute [rw] agent_access_config
    #   The configuration for agent access on the image builder. Specify
    #   this to update agent access settings. To remove agent access, use
    #   AttributesToDelete with the AGENT\_ACCESS\_CONFIG value.
    #   @return [Types::ImageBuilderAgentAccessConfigForUpdate]
    #
    # @!attribute [rw] attributes_to_delete
    #   The image builder attributes to delete.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateImageBuilderRequest AWS API Documentation
    #
    class UpdateImageBuilderRequest < Struct.new(
      :name,
      :description,
      :display_name,
      :agent_access_config,
      :attributes_to_delete)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_builder
    #   Information about the image builder.
    #   @return [Types::ImageBuilder]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateImageBuilderResult AWS API Documentation
    #
    class UpdateImageBuilderResult < Struct.new(
      :image_builder)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the private image.
    #   @return [String]
    #
    # @!attribute [rw] shared_account_id
    #   The 12-digit identifier of the AWS account for which you want add or
    #   update image permissions.
    #   @return [String]
    #
    # @!attribute [rw] image_permissions
    #   The permissions for the image.
    #   @return [Types::ImagePermissions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateImagePermissionsRequest AWS API Documentation
    #
    class UpdateImagePermissionsRequest < Struct.new(
      :name,
      :shared_account_id,
      :image_permissions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateImagePermissionsResult AWS API Documentation
    #
    class UpdateImagePermissionsResult < Aws::EmptyStructure; end

    # @!attribute [rw] display_name
    #   The stack name to display.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description to display.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the stack.
    #   @return [String]
    #
    # @!attribute [rw] storage_connectors
    #   The storage connectors to enable.
    #   @return [Array<Types::StorageConnector>]
    #
    # @!attribute [rw] delete_storage_connectors
    #   Deletes the storage connectors currently enabled for the stack.
    #   @return [Boolean]
    #
    # @!attribute [rw] redirect_url
    #   The URL that users are redirected to after their streaming session
    #   ends.
    #   @return [String]
    #
    # @!attribute [rw] feedback_url
    #   The URL that users are redirected to after they choose the Send
    #   Feedback link. If no URL is specified, no Send Feedback link is
    #   displayed.
    #   @return [String]
    #
    # @!attribute [rw] attributes_to_delete
    #   The stack attributes to delete.
    #   @return [Array<String>]
    #
    # @!attribute [rw] user_settings
    #   The actions that are enabled or disabled for users during their
    #   streaming sessions. By default, these actions are enabled.
    #   @return [Array<Types::UserSetting>]
    #
    # @!attribute [rw] application_settings
    #   The persistent application settings for users of a stack. When these
    #   settings are enabled, changes that users make to applications and
    #   Windows settings are automatically saved after each session and
    #   applied to the next session.
    #   @return [Types::ApplicationSettings]
    #
    # @!attribute [rw] access_endpoints
    #   The list of interface VPC endpoint (interface endpoint) objects.
    #   Users of the stack can connect to WorkSpaces Applications only
    #   through the specified endpoints.
    #   @return [Array<Types::AccessEndpoint>]
    #
    # @!attribute [rw] embed_host_domains
    #   The domains where WorkSpaces Applications streaming sessions can be
    #   embedded in an iframe. You must approve the domains that you want to
    #   host embedded WorkSpaces Applications streaming sessions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] streaming_experience_settings
    #   The streaming protocol you want your stack to prefer. This can be
    #   UDP or TCP. Currently, UDP is only supported in the Windows native
    #   client.
    #   @return [Types::StreamingExperienceSettings]
    #
    # @!attribute [rw] content_redirection
    #   Configuration for bidirectional URL redirection between the
    #   streaming session and the local client. Use HostToClient to redirect
    #   URLs from the remote desktop to the local browser.
    #   @return [Types::ContentRedirection]
    #
    # @!attribute [rw] web_authn_redirection
    #   Configuration for WebAuthn redirection between the streaming session
    #   and the user's local device. Use ProcessCompatibilityList to
    #   specify which processes can use WebAuthn redirection on Windows
    #   fleets. To remove WebAuthn redirection, use AttributesToDelete with
    #   the WEB\_AUTHN\_REDIRECTION value.
    #   @return [Types::WebAuthnRedirection]
    #
    # @!attribute [rw] agent_access_config
    #   The configuration for agent access on the stack. Specify this to
    #   update agent access settings. To remove agent access, use
    #   AttributesToDelete with the AGENT\_ACCESS\_CONFIG value.
    #   @return [Types::AgentAccessConfigForUpdate]
    #
    # @!attribute [rw] storage_connector_authentication
    #   Specifies whether users' cloud storage authentication persists
    #   across streaming sessions. When you specify FORCE\_REAUTHENTICATION,
    #   WorkSpaces Applications removes the stored authentication for the
    #   stack's OneDrive and Google Drive connectors when a user's session
    #   ends. The user links their cloud storage again on their next
    #   session. To clear this attribute, add
    #   STORAGE\_CONNECTOR\_AUTHENTICATION to AttributesToDelete.
    #   @return [String]
    #
    # @!attribute [rw] network_optimizer_configuration
    #   The network optimization configuration for the stack. If you omit
    #   this parameter, the current configuration is unchanged. To return
    #   the stack to the AWS default, use AttributesToDelete with the
    #   NETWORK\_OPTIMIZER\_CONFIGURATION value.
    #   @return [Types::NetworkOptimizerConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateStackRequest AWS API Documentation
    #
    class UpdateStackRequest < Struct.new(
      :display_name,
      :description,
      :name,
      :storage_connectors,
      :delete_storage_connectors,
      :redirect_url,
      :feedback_url,
      :attributes_to_delete,
      :user_settings,
      :application_settings,
      :access_endpoints,
      :embed_host_domains,
      :streaming_experience_settings,
      :content_redirection,
      :web_authn_redirection,
      :agent_access_config,
      :storage_connector_authentication,
      :network_optimizer_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack
    #   Information about the stack.
    #   @return [Types::Stack]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateStackResult AWS API Documentation
    #
    class UpdateStackResult < Struct.new(
      :stack)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] stack_name
    #   The name of the stack for the theme.
    #   @return [String]
    #
    # @!attribute [rw] footer_links
    #   The links that are displayed in the footer of the streaming
    #   application catalog page. These links are helpful resources for
    #   users, such as the organization's IT support and product marketing
    #   sites.
    #   @return [Array<Types::ThemeFooterLink>]
    #
    # @!attribute [rw] title_text
    #   The title that is displayed at the top of the browser tab during
    #   users' application streaming sessions.
    #   @return [String]
    #
    # @!attribute [rw] theme_styling
    #   The color theme that is applied to website links, text, and buttons.
    #   These colors are also applied as accents in the background for the
    #   streaming application catalog page.
    #   @return [String]
    #
    # @!attribute [rw] organization_logo_s3_location
    #   The organization logo that appears on the streaming application
    #   catalog page.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] favicon_s3_location
    #   The S3 location of the favicon. The favicon enables users to
    #   recognize their application streaming site in a browser full of tabs
    #   or bookmarks. It is displayed at the top of the browser tab for the
    #   application streaming site during users' streaming sessions.
    #   @return [Types::S3Location]
    #
    # @!attribute [rw] state
    #   Specifies whether custom branding should be applied to catalog page
    #   or not.
    #   @return [String]
    #
    # @!attribute [rw] attributes_to_delete
    #   The attributes to delete.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateThemeForStackRequest AWS API Documentation
    #
    class UpdateThemeForStackRequest < Struct.new(
      :stack_name,
      :footer_links,
      :title_text,
      :theme_styling,
      :organization_logo_s3_location,
      :favicon_s3_location,
      :state,
      :attributes_to_delete)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] theme
    #   The theme object that contains the metadata of the custom branding.
    #   @return [Types::Theme]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UpdateThemeForStackResult AWS API Documentation
    #
    class UpdateThemeForStackResult < Struct.new(
      :theme)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for URL redirection in a specific direction
    # (host-to-client or client-to-host). When enabled, URLs matching the
    # allowed or denied patterns are redirected accordingly. The denied list
    # takes precedence over the allowed list.
    #
    # @!attribute [rw] enabled
    #   Whether URL redirection is enabled for this direction.
    #   @return [Boolean]
    #
    # @!attribute [rw] allowed_urls
    #   List of URL patterns that are allowed to be redirected. URLs
    #   matching these patterns will be redirected unless they also match a
    #   pattern in the denied list.
    #   @return [Array<String>]
    #
    # @!attribute [rw] denied_urls
    #   List of URL patterns that are denied from redirection. This list
    #   takes precedence over the allowed list.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UrlRedirectionConfig AWS API Documentation
    #
    class UrlRedirectionConfig < Struct.new(
      :enabled,
      :allowed_urls,
      :denied_urls)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes information about the usage report subscription.
    #
    # @!attribute [rw] s3_bucket_name
    #   The Amazon S3 bucket where generated reports are stored.
    #
    #   If you enabled on-instance session scripts and Amazon S3 logging for
    #   your session script configuration, WorkSpaces Applications created
    #   an S3 bucket to store the script output. The bucket is unique to
    #   your account and Region. When you enable usage reporting in this
    #   case, WorkSpaces Applications uses the same bucket to store your
    #   usage reports. If you haven't already enabled on-instance session
    #   scripts, when you enable usage reports, WorkSpaces Applications
    #   creates a new S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] schedule
    #   The schedule for generating usage reports.
    #   @return [String]
    #
    # @!attribute [rw] last_generated_report_date
    #   The time when the last usage report was generated.
    #   @return [Time]
    #
    # @!attribute [rw] subscription_errors
    #   The errors that were returned if usage reports couldn't be
    #   generated.
    #   @return [Array<Types::LastReportGenerationExecutionError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UsageReportSubscription AWS API Documentation
    #
    class UsageReportSubscription < Struct.new(
      :s3_bucket_name,
      :schedule,
      :last_generated_report_date,
      :subscription_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a user in the user pool.
    #
    # @!attribute [rw] arn
    #   The ARN of the user.
    #   @return [String]
    #
    # @!attribute [rw] user_name
    #   The email address of the user.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   Specifies whether the user in the user pool is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] status
    #   The status of the user in the user pool. The status can be one of
    #   the following:
    #
    #   * UNCONFIRMED – The user is created but not confirmed.
    #
    #   * CONFIRMED – The user is confirmed.
    #
    #   * ARCHIVED – The user is no longer active.
    #
    #   * COMPROMISED – The user is disabled because of a potential security
    #     threat.
    #
    #   * UNKNOWN – The user status is not known.
    #   @return [String]
    #
    # @!attribute [rw] first_name
    #   The first name, or given name, of the user.
    #   @return [String]
    #
    # @!attribute [rw] last_name
    #   The last name, or surname, of the user.
    #   @return [String]
    #
    # @!attribute [rw] created_time
    #   The date and time the user was created in the user pool.
    #   @return [Time]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/User AWS API Documentation
    #
    class User < Struct.new(
      :arn,
      :user_name,
      :enabled,
      :status,
      :first_name,
      :last_name,
      :created_time,
      :authentication_type)
      SENSITIVE = [:user_name, :first_name, :last_name]
      include Aws::Structure
    end

    # Describes an action and whether the action is enabled or disabled for
    # users during their streaming sessions.
    #
    # @!attribute [rw] action
    #   The action you want to enable or disable. Choose from the following:
    #
    #   AUTO\_TIME\_ZONE\_REDIRECTION
    #
    #   : Controls whether the streaming session's time zone matches the
    #     time zone of your local device.
    #
    #   CLIPBOARD\_COPY\_FROM\_LOCAL\_DEVICE
    #
    #   : Controls whether you can copy data from your local device and
    #     paste it into the streaming session.
    #
    #   CLIPBOARD\_COPY\_TO\_LOCAL\_DEVICE
    #
    #   : Controls whether you can copy data from the streaming session and
    #     paste it to your local device.
    #
    #   DOMAIN\_PASSWORD\_SIGNIN
    #
    #   : Controls whether you can sign in to a domain-joined streaming
    #     session by using your password.
    #
    #   DOMAIN\_SMART\_CARD\_SIGNIN
    #
    #   : Controls whether you can sign in to a domain-joined streaming
    #     session by using a smart card.
    #
    #   FILE\_DOWNLOAD
    #
    #   : Controls whether you can download files from the streaming session
    #     to your local device.
    #
    #   FILE\_UPLOAD
    #
    #   : Controls whether you can upload files from your local device to
    #     the streaming session.
    #
    #   PRINTING\_TO\_LOCAL\_DEVICE
    #
    #   : Controls whether you can print from the streaming session to a
    #     printer on your local device.
    #
    #   SMART\_CARD\_REDIRECTION
    #
    #   : Controls whether smart cards connected to your local device are
    #     redirected into the streaming session. Applications in the session
    #     can access the local smart card for use cases such as
    #     authentication, digital signing, and email encryption.
    #
    #   <note markdown="1"> Smart card redirection was on by default for existing streaming
    #   sessions that use a Windows single-session fleet. To preserve that
    #   behavior, `SMART_CARD_REDIRECTION` is `ENABLED` by default on
    #   existing stacks associated with Windows single-session fleets. To
    #   turn it off, call `UpdateStack` with `SMART_CARD_REDIRECTION` set to
    #   `DISABLED`, and use an image that includes the latest WorkSpaces
    #   Applications agent version.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] permission
    #   Specifies whether to turn the action on or off.
    #   @return [String]
    #
    # @!attribute [rw] maximum_length
    #   Specifies the number of characters that can be copied by end users
    #   from the local device to the remote session, and to the local device
    #   from the remote session.
    #
    #   This can be specified only for the
    #   `CLIPBOARD_COPY_FROM_LOCAL_DEVICE` and
    #   `CLIPBOARD_COPY_TO_LOCAL_DEVICE` actions.
    #
    #   This defaults to 20,971,520 (20 MB) when unspecified and the
    #   permission is `ENABLED`. This can't be specified when the
    #   permission is `DISABLED`.
    #
    #   The value can be between 1 and 20,971,520 (20 MB).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UserSetting AWS API Documentation
    #
    class UserSetting < Struct.new(
      :action,
      :permission,
      :maximum_length)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a user in the user pool and the associated stack.
    #
    # @!attribute [rw] stack_name
    #   The name of the stack that is associated with the user.
    #   @return [String]
    #
    # @!attribute [rw] user_name
    #   The email address of the user who is associated with the stack.
    #
    #   <note markdown="1"> Users' email addresses are case-sensitive.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] authentication_type
    #   The authentication type for the user.
    #   @return [String]
    #
    # @!attribute [rw] send_email_notification
    #   Specifies whether a welcome email is sent to a user after the user
    #   is created in the user pool.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UserStackAssociation AWS API Documentation
    #
    class UserStackAssociation < Struct.new(
      :stack_name,
      :user_name,
      :authentication_type,
      :send_email_notification)
      SENSITIVE = [:user_name]
      include Aws::Structure
    end

    # Describes the error that is returned when a user can’t be associated
    # with or disassociated from a stack.
    #
    # @!attribute [rw] user_stack_association
    #   Information about the user and associated stack.
    #   @return [Types::UserStackAssociation]
    #
    # @!attribute [rw] error_code
    #   The error code for the error that is returned when a user can’t be
    #   associated with or disassociated from a stack.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   The error message for the error that is returned when a user can’t
    #   be associated with or disassociated from a stack.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/UserStackAssociationError AWS API Documentation
    #
    class UserStackAssociationError < Struct.new(
      :user_stack_association,
      :error_code,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for the root volume of fleet instances and image
    # builders. This allows you to customize the storage capacity beyond the
    # default 200 GB.
    #
    # @!attribute [rw] volume_size_in_gb
    #   The size of the root volume in GB. Valid range is 200-500 GB. The
    #   default is 200 GB, which is included in the hourly instance rate.
    #   Additional storage beyond 200 GB incurs extra charges and applies to
    #   instances regardless of their running state.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/VolumeConfig AWS API Documentation
    #
    class VolumeConfig < Struct.new(
      :volume_size_in_gb)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes VPC configuration information for fleets and image builders.
    #
    # @!attribute [rw] subnet_ids
    #   The identifiers of the subnets to which a network interface is
    #   attached from the fleet instance or image builder instance. Fleet
    #   instances use one or more subnets. Image builder instances use one
    #   subnet.
    #   @return [Array<String>]
    #
    # @!attribute [rw] security_group_ids
    #   The identifiers of the security groups for the fleet or image
    #   builder.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/VpcConfig AWS API Documentation
    #
    class VpcConfig < Struct.new(
      :subnet_ids,
      :security_group_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the WebAuthn redirection configuration for a stack. With
    # WebAuthn redirection, your users can complete passkey and security-key
    # authentication from a streaming session by using an authenticator
    # attached to their local device.
    #
    # @!attribute [rw] enabled
    #   Specifies whether WebAuthn redirection is enabled for the stack.
    #   @return [Boolean]
    #
    # @!attribute [rw] process_compatibility_list
    #   The list of process executable names for which you enable WebAuthn
    #   redirection. For example, chrome.exe.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appstream-2016-12-01/WebAuthnRedirection AWS API Documentation
    #
    class WebAuthnRedirection < Struct.new(
      :enabled,
      :process_compatibility_list)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

