# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CloudExtensions
  module Types

    # The caller does not have permission to perform the operation.
    #
    # @!attribute [rw] message
    #   A human-readable description of why the request was denied.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specification for an array-typed setting. The element type is
    # described in the itemDefinition.
    #
    # @!attribute [rw] min_length
    #   The fewest items the array may hold.
    #   @return [Integer]
    #
    # @!attribute [rw] max_length
    #   The most items the array may hold, between 1 and 100. Must be at
    #   least minLength.
    #   @return [Integer]
    #
    # @!attribute [rw] item_definition
    #   The definition for each element in the array.
    #   @return [Types::SettingDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ArraySetting AWS API Documentation
    #
    class ArraySetting < Struct.new(
      :min_length,
      :max_length,
      :item_definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # Controls how clients identify themselves when interacting with an
    # extension.
    #
    # @note Authentication is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Authentication is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Authentication corresponding to the set member.
    #
    # @!attribute [rw] none
    #   Whether clients may interact with the extension interface without
    #   authenticating.
    #   @return [Boolean]
    #
    # @!attribute [rw] runtime_credentials
    #   Clients sign requests with SigV4 using the AWS credentials the Cloud
    #   Extensions Runtime gets from its environment.
    #   @return [Types::RuntimeCredentials]
    #
    # @!attribute [rw] extension_key
    #   Clients sign requests with SigV4 using a key the service issues.
    #   @return [Types::ExtensionKey]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/Authentication AWS API Documentation
    #
    class Authentication < Struct.new(
      :none,
      :runtime_credentials,
      :extension_key,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class None < Authentication; end
      class RuntimeCredentials < Authentication; end
      class ExtensionKey < Authentication; end
      class Unknown < Authentication; end
    end

    # Requests permission to call AWS service APIs.
    #
    # @!attribute [rw] services
    #   A map of AWS service names to the list of API operations the
    #   extension is allowed to invoke.
    #   @return [Hash<String,Array<String>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/AwsServiceCapability AWS API Documentation
    #
    class AwsServiceCapability < Struct.new(
      :services)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specification for a boolean-typed setting.
    #
    # @!attribute [rw] default
    #   The default value used when the deployer does not provide one.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/BooleanSetting AWS API Documentation
    #
    class BooleanSetting < Struct.new(
      :default)
      SENSITIVE = []
      include Aws::Structure
    end

    # Declares a host capability that an extension requires. Capabilities
    # must be explicitly approved by the deployer before the extension can
    # use them.
    #
    # @!attribute [rw] id
    #   A unique identifier for this capability within the extension's
    #   configuration.
    #   @return [String]
    #
    # @!attribute [rw] purpose
    #   A description of why the extension needs this capability and how it
    #   will be used.
    #   @return [String]
    #
    # @!attribute [rw] required
    #   Whether this capability is mandatory for the extension to function.
    #   Defaults to false.
    #   @return [Boolean]
    #
    # @!attribute [rw] definition
    #   The type-specific details of the requested capability.
    #   @return [Types::CapabilityDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/Capability AWS API Documentation
    #
    class Capability < Struct.new(
      :id,
      :purpose,
      :required,
      :definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # The definition for a requested capability. Exactly one member must be
    # set, indicating the capability type.
    #
    # @note CapabilityDefinition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CapabilityDefinition corresponding to the set member.
    #
    # @!attribute [rw] filesystem
    #   Access to the host filesystem.
    #   @return [Types::FileSystemCapability]
    #
    # @!attribute [rw] aws
    #   Permission to call AWS service APIs.
    #   @return [Types::AwsServiceCapability]
    #
    # @!attribute [rw] exec
    #   Permission to execute a host command.
    #   @return [Types::ExecCapability]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/CapabilityDefinition AWS API Documentation
    #
    class CapabilityDefinition < Struct.new(
      :filesystem,
      :aws,
      :exec,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Filesystem < CapabilityDefinition; end
      class Aws < CapabilityDefinition; end
      class Exec < CapabilityDefinition; end
      class Unknown < CapabilityDefinition; end
    end

    # What a request conflicts with. Exactly one member is set.
    #
    # @!attribute [rw] duplicate_value
    #   Another resource already has the value the request gives a field
    #   that must be unique, such as a profile's name.
    #   @return [Types::DuplicateValueConflict]
    #
    # @!attribute [rw] resource_state
    #   The target resource's state doesn't allow the request.
    #   @return [Types::ResourceStateConflict]
    #
    # @!attribute [rw] dependency_state
    #   A resource the request depends on is in a state that doesn't allow
    #   the request, such as a draft revised after the caller read its
    #   draftRevision.
    #   @return [Types::DependencyStateConflict]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/Conflict AWS API Documentation
    #
    class Conflict < Struct.new(
      :duplicate_value,
      :resource_state,
      :dependency_state,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DuplicateValue < Conflict; end
      class ResourceState < Conflict; end
      class DependencyState < Conflict; end
      class Unknown < Conflict; end
    end

    # The request conflicts with the current state of the resource.
    #
    # @!attribute [rw] message
    #   A short summary that is the same for every ConflictException. Read
    #   conflict for the details.
    #   @return [String]
    #
    # @!attribute [rw] conflict
    #   The details of the conflict.
    #   @return [Types::Conflict]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :conflict)
      SENSITIVE = []
      include Aws::Structure
    end

    # The profile, extension, and configuration for the new entry.
    #
    # @!attribute [rw] profile_identifier
    #   The identifier (id or name) of the profile to bind the extension to.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   request is processed at most once.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] extension_identifier
    #   The id of the extension to bind, such as aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The entry's name, unique within the profile. Defaults to the name
    #   in the extension's id.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the entry's purpose.
    #   @return [String]
    #
    # @!attribute [rw] interfaces
    #   Per-interface options, keyed by the id of an interface the extension
    #   declares.
    #   @return [Hash<String,Types::InterfaceOptions>]
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension assumes when calling AWS services. The
    #   role must be assumable by the Cloud Extensions Runtime's principal.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] settings
    #   The setting values to use for this extension, as free-form JSON.
    #   Keys are the extension's setting ids and the values are validated
    #   against the extension's settings definitions. A setting that is
    #   omitted or null takes its default, if it has one. A null inside an
    #   array is rejected.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] approve
    #   A list of capability paths to approve. Each path must correspond to
    #   a capability instance declared by the extension.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   Tags to assign to the profile entry.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/CreateProfileEntryInput AWS API Documentation
    #
    class CreateProfileEntryInput < Struct.new(
      :profile_identifier,
      :client_token,
      :extension_identifier,
      :name,
      :description,
      :interfaces,
      :execution_role,
      :version_policy,
      :settings,
      :approve,
      :tags)
      SENSITIVE = [:settings]
      include Aws::Structure
    end

    # A profile entry binds an extension to a profile, defining which
    # version to track and how the extension is configured for that
    # deployment context. Each profile can have one entry per extension.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile entry, unique within the profile. Defaults
    #   to the name in the extension's id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The id of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] extension_id
    #   The id of the extension this entry references, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] extension_display_name
    #   The display name of the extension this entry references.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] resolved_version
    #   The extension version the entry's version policy selects, which the
    #   Cloud Extensions Runtime runs.
    #   @return [String]
    #
    # @!attribute [rw] latest_version
    #   The extension's latest released version, whether or not the
    #   entry's version policy selects it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the profile entry was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile entry was last updated. Equal to createdAt until
    #   the first update.
    #   @return [Time]
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension assumes when calling AWS services. The
    #   role must be assumable by the Cloud Extensions Runtime's principal.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the entry's purpose.
    #   @return [String]
    #
    # @!attribute [rw] effective_settings
    #   The setting values to use for this extension, including any applied
    #   default values. The settings will be validated against the
    #   extension's settings' definitions.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] approved_capabilities
    #   A map of capability paths to their approved specifications.
    #   Capabilities must be explicitly approved before the extension can
    #   use them.
    #   @return [Hash<String,Types::CapabilityDefinition>]
    #
    # @!attribute [rw] inherited
    #   The profile's extension defaults. An option set in an entry's
    #   interfaces overrides the same option in the inherited
    #   interfaceDefaults.
    #   @return [Types::ExtensionDefaults]
    #
    # @!attribute [rw] interfaces
    #   Per-interface options for this entry, keyed by the id of an
    #   interface the extension declares.
    #   @return [Hash<String,Types::InterfaceOptions>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/CreateProfileEntryOutput AWS API Documentation
    #
    class CreateProfileEntryOutput < Struct.new(
      :id,
      :name,
      :arn,
      :profile_id,
      :profile_name,
      :extension_id,
      :extension_display_name,
      :version_policy,
      :resolved_version,
      :latest_version,
      :created_at,
      :updated_at,
      :execution_role,
      :description,
      :effective_settings,
      :approved_capabilities,
      :inherited,
      :interfaces)
      SENSITIVE = [:effective_settings]
      include Aws::Structure
    end

    # The properties for the new profile.
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   request is processed at most once.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile. Must be unique within the account.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description of the profile's purpose or target
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] extension_defaults
    #   Default values used by the extensions in this profile. These can be
    #   overridden at the profile entry level.
    #   @return [Types::ExtensionDefaults]
    #
    # @!attribute [rw] tags
    #   Tags to assign to the profile.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/CreateProfileInput AWS API Documentation
    #
    class CreateProfileInput < Struct.new(
      :client_token,
      :name,
      :description,
      :extension_defaults,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A profile represents a deployment target — the configuration context
    # in which extensions run. Profiles own profile entries that bind
    # specific extensions to the profile's execution environment.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @!attribute [rw] entry_count
    #   The number of entries in this profile.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   When the profile was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile was last updated. Equal to createdAt until the
    #   first update.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A human-readable description of this profile's purpose or target
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] extension_defaults
    #   Default values used by the extensions in this profile. These can be
    #   overridden at the profile entry level.
    #   @return [Types::ExtensionDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/CreateProfileOutput AWS API Documentation
    #
    class CreateProfileOutput < Struct.new(
      :id,
      :name,
      :arn,
      :entry_count,
      :created_at,
      :updated_at,
      :description,
      :extension_defaults)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies the profile entry to delete.
    #
    # @!attribute [rw] identifier
    #   The identifier of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_identifier
    #   The identifier of the owning profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/DeleteProfileEntryInput AWS API Documentation
    #
    class DeleteProfileEntryInput < Struct.new(
      :identifier,
      :profile_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies the profile to delete.
    #
    # @!attribute [rw] identifier
    #   The identifier (id or name) of the profile to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/DeleteProfileInput AWS API Documentation
    #
    class DeleteProfileInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # A resource the request depends on is in a state that doesn't allow
    # the request.
    #
    # @!attribute [rw] dependency
    #   The dependency causing the conflict.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   An identifier for the conflicting dependency.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the dependency that conflicts with the request.
    #   @return [String]
    #
    # @!attribute [rw] problem
    #   The problem caused by the dependency's state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/DependencyStateConflict AWS API Documentation
    #
    class DependencyStateConflict < Struct.new(
      :dependency,
      :identifier,
      :state,
      :problem)
      SENSITIVE = []
      include Aws::Structure
    end

    # A field that must be unique has a value another resource already uses.
    #
    # @!attribute [rw] field
    #   The name of the field causing a conflict.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the conflicting field.
    #   @return [String]
    #
    # @!attribute [rw] conflicts_with
    #   The identifier of the conflicting item.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/DuplicateValueConflict AWS API Documentation
    #
    class DuplicateValueConflict < Struct.new(
      :field,
      :value,
      :conflicts_with)
      SENSITIVE = []
      include Aws::Structure
    end

    # Requests permission to execute a host command.
    #
    # @!attribute [rw] command
    #   The command to execute.
    #   @return [String]
    #
    # @!attribute [rw] args
    #   Arguments passed to the command.
    #   @return [Array<String>]
    #
    # @!attribute [rw] timeout_in_seconds
    #   Maximum time in seconds the command is allowed to run before being
    #   terminated.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ExecCapability AWS API Documentation
    #
    class ExecCapability < Struct.new(
      :command,
      :args,
      :timeout_in_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration schema declared by an extension, defining settings
    # the deployer can customize and capabilities the extension requires
    # from the host environment.
    #
    # @!attribute [rw] settings
    #   The configurable settings exposed by this extension.
    #   @return [Array<Types::Setting>]
    #
    # @!attribute [rw] capabilities
    #   The host capabilities this extension requires to function
    #   (filesystem access, AWS service calls, exec permissions).
    #   @return [Array<Types::Capability>]
    #
    # @!attribute [rw] interfaces
    #   The interfaces this extension serves to clients.
    #   @return [Array<Types::Interface>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ExtensionConfiguration AWS API Documentation
    #
    class ExtensionConfiguration < Struct.new(
      :settings,
      :capabilities,
      :interfaces)
      SENSITIVE = []
      include Aws::Structure
    end

    # Default runtime settings for the profile entries in this profile.
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension should assume when calling AWS services.
    #   This role must be assumable by the Cloud Extensions Runtime's
    #   principal. On update, an empty string removes the default role.
    #   @return [String]
    #
    # @!attribute [rw] interface_defaults
    #   Default options for the interfaces of the extensions in this
    #   profile, by interface type.
    #   @return [Types::InterfaceDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ExtensionDefaults AWS API Documentation
    #
    class ExtensionDefaults < Struct.new(
      :execution_role,
      :interface_defaults)
      SENSITIVE = []
      include Aws::Structure
    end

    # A SigV4 key clients use to interact with an extension interface.
    #
    # @!attribute [rw] access_key_id
    #   The service-generated SigV4 access key id. Set by the service; a
    #   value supplied in a request is ignored.
    #   @return [String]
    #
    # @!attribute [rw] secret_key
    #   The SigV4 secret key, supplied inline or by reference to a Secrets
    #   Manager secret. If omitted, the service generates a literal; an
    #   update that supplies no secret key rotates it.
    #   @return [Types::SecretKey]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ExtensionKey AWS API Documentation
    #
    class ExtensionKey < Struct.new(
      :access_key_id,
      :secret_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a released extension, returned in list operations.
    #
    # @!attribute [rw] id
    #   The extension's id, in the form namespace:name, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The extension's display name.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the extension.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The semantic version of this release.
    #   @return [String]
    #
    # @!attribute [rw] overview
    #   A short summary of what the extension does, suitable for a catalog
    #   listing.
    #   @return [String]
    #
    # @!attribute [rw] documentation_link
    #   A link to external documentation for this extension.
    #   @return [String]
    #
    # @!attribute [rw] release_notes
    #   Author-provided notes describing what changed in this release.
    #   @return [String]
    #
    # @!attribute [rw] released_at
    #   The timestamp when this version was released.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ExtensionSummary AWS API Documentation
    #
    class ExtensionSummary < Struct.new(
      :id,
      :display_name,
      :arn,
      :version,
      :overview,
      :documentation_link,
      :release_notes,
      :released_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A field whose value failed a constraint.
    #
    # @!attribute [rw] field
    #   The path of the field that failed validation, with nested members
    #   joined by dots, such as `versionPolicy.versionSelector`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value the constraint evaluated: the field's value, or its
    #   length when the constraint is len.
    #   @return [String]
    #
    # @!attribute [rw] constraint
    #   The reason why the field's value is invalid.
    #   @return [String]
    #
    # @!attribute [rw] constraint_values_from
    #   Where each of the constraint's values came from, when any was read
    #   from another field. Each entry is the path of that field, or a
    #   \{label} such as \{account.maxExtensionSize} for a value the caller
    #   doesn't set.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/FieldConstraint AWS API Documentation
    #
    class FieldConstraint < Struct.new(
      :field,
      :value,
      :constraint,
      :constraint_values_from)
      SENSITIVE = []
      include Aws::Structure
    end

    # Requests access to the host filesystem. The extension can read from or
    # write to specified paths.
    #
    # @!attribute [rw] directory
    #   A base directory path. If provided, grants access to this directory
    #   and its contents.
    #   @return [String]
    #
    # @!attribute [rw] paths
    #   Specific file paths to grant access to. Use when access to
    #   individual files is needed rather than an entire directory.
    #   @return [Array<String>]
    #
    # @!attribute [rw] access_mode
    #   The level of filesystem access requested.
    #   @return [String]
    #
    # @!attribute [rw] create_mode
    #   Controls the visibility of files created by the extension. Required
    #   when accessMode is READ\_WRITE.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/FileSystemCapability AWS API Documentation
    #
    class FileSystemCapability < Struct.new(
      :directory,
      :paths,
      :access_mode,
      :create_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specification for a floating-point-typed setting.
    #
    # @!attribute [rw] default
    #   The default value used when the deployer does not provide one.
    #   @return [Float]
    #
    # @!attribute [rw] min
    #   The smallest allowed value, inclusive.
    #   @return [Float]
    #
    # @!attribute [rw] max
    #   The largest allowed value, inclusive. Must be at least min.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/FloatSetting AWS API Documentation
    #
    class FloatSetting < Struct.new(
      :default,
      :min,
      :max)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies the extension and optionally a specific version to
    # retrieve.
    #
    # @!attribute [rw] identifier
    #   The id of the extension, such as aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] extension_version
    #   The version to retrieve. Omit it to retrieve the latest release.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetExtensionInput AWS API Documentation
    #
    class GetExtensionInput < Struct.new(
      :identifier,
      :extension_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # A released, immutable extension package. Represents a versioned unit
    # of compute that can be deployed to profiles via profile entries. Each
    # extension version is a published snapshot of an extension draft.
    #
    # @!attribute [rw] id
    #   The extension's id, in the form namespace:name, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The extension's display name.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the extension.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The semantic version of this release.
    #   @return [String]
    #
    # @!attribute [rw] overview
    #   A short summary of what the extension does, suitable for a catalog
    #   listing.
    #   @return [String]
    #
    # @!attribute [rw] documentation_link
    #   A link to external documentation for this extension.
    #   @return [String]
    #
    # @!attribute [rw] release_notes
    #   Author-provided notes describing what changed in this release.
    #   @return [String]
    #
    # @!attribute [rw] released_at
    #   The timestamp when this version was released.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A full description of the extension's purpose and functionality.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The settings, capabilities and interfaces declared by this extension
    #   version.
    #   @return [Types::ExtensionConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetExtensionOutput AWS API Documentation
    #
    class GetExtensionOutput < Struct.new(
      :id,
      :display_name,
      :arn,
      :version,
      :overview,
      :documentation_link,
      :release_notes,
      :released_at,
      :description,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identifies the profile entry to retrieve.
    #
    # @!attribute [rw] identifier
    #   The identifier (id or name) of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_identifier
    #   The identifier of the owning profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetProfileEntryInput AWS API Documentation
    #
    class GetProfileEntryInput < Struct.new(
      :identifier,
      :profile_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # A profile entry binds an extension to a profile, defining which
    # version to track and how the extension is configured for that
    # deployment context. Each profile can have one entry per extension.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile entry, unique within the profile. Defaults
    #   to the name in the extension's id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The id of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] extension_id
    #   The id of the extension this entry references, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] extension_display_name
    #   The display name of the extension this entry references.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] resolved_version
    #   The extension version the entry's version policy selects, which the
    #   Cloud Extensions Runtime runs.
    #   @return [String]
    #
    # @!attribute [rw] latest_version
    #   The extension's latest released version, whether or not the
    #   entry's version policy selects it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the profile entry was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile entry was last updated. Equal to createdAt until
    #   the first update.
    #   @return [Time]
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension assumes when calling AWS services. The
    #   role must be assumable by the Cloud Extensions Runtime's principal.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the entry's purpose.
    #   @return [String]
    #
    # @!attribute [rw] effective_settings
    #   The setting values to use for this extension, including any applied
    #   default values. The settings will be validated against the
    #   extension's settings' definitions.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] approved_capabilities
    #   A map of capability paths to their approved specifications.
    #   Capabilities must be explicitly approved before the extension can
    #   use them.
    #   @return [Hash<String,Types::CapabilityDefinition>]
    #
    # @!attribute [rw] inherited
    #   The profile's extension defaults. An option set in an entry's
    #   interfaces overrides the same option in the inherited
    #   interfaceDefaults.
    #   @return [Types::ExtensionDefaults]
    #
    # @!attribute [rw] interfaces
    #   Per-interface options for this entry, keyed by the id of an
    #   interface the extension declares.
    #   @return [Hash<String,Types::InterfaceOptions>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetProfileEntryOutput AWS API Documentation
    #
    class GetProfileEntryOutput < Struct.new(
      :id,
      :name,
      :arn,
      :profile_id,
      :profile_name,
      :extension_id,
      :extension_display_name,
      :version_policy,
      :resolved_version,
      :latest_version,
      :created_at,
      :updated_at,
      :execution_role,
      :description,
      :effective_settings,
      :approved_capabilities,
      :inherited,
      :interfaces)
      SENSITIVE = [:effective_settings]
      include Aws::Structure
    end

    # Identifies the profile to retrieve.
    #
    # @!attribute [rw] identifier
    #   The identifier (id or name) of the profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetProfileInput AWS API Documentation
    #
    class GetProfileInput < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # A profile represents a deployment target — the configuration context
    # in which extensions run. Profiles own profile entries that bind
    # specific extensions to the profile's execution environment.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @!attribute [rw] entry_count
    #   The number of entries in this profile.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   When the profile was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile was last updated. Equal to createdAt until the
    #   first update.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A human-readable description of this profile's purpose or target
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] extension_defaults
    #   Default values used by the extensions in this profile. These can be
    #   overridden at the profile entry level.
    #   @return [Types::ExtensionDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GetProfileOutput AWS API Documentation
    #
    class GetProfileOutput < Struct.new(
      :id,
      :name,
      :arn,
      :entry_count,
      :created_at,
      :updated_at,
      :description,
      :extension_defaults)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specification for a group-typed setting. A group is a nested
    # configuration block containing its own settings and optional
    # capabilities, enabling hierarchical configuration.
    #
    # @!attribute [rw] settings
    #   The settings within this group.
    #   @return [Array<Types::Setting>]
    #
    # @!attribute [rw] capabilities
    #   Optional capabilities scoped to this group.
    #   @return [Array<Types::Capability>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/GroupSetting AWS API Documentation
    #
    class GroupSetting < Struct.new(
      :settings,
      :capabilities)
      SENSITIVE = []
      include Aws::Structure
    end

    # Default options for the HTTP interfaces of the extensions in this
    # profile.
    #
    # @!attribute [rw] authentication
    #   The default authentication for clients calling an HTTP interface.
    #   Applies unless the profile entry sets authentication in that
    #   interface's options.
    #   @return [Types::Authentication]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/HttpInterfaceDefaults AWS API Documentation
    #
    class HttpInterfaceDefaults < Struct.new(
      :authentication)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for an HTTP interface of an extension.
    #
    # @!attribute [rw] authentication
    #   How clients authenticate when calling this interface. Overrides the
    #   authentication in the profile's interfaceDefaults.
    #   @return [Types::Authentication]
    #
    # @!attribute [rw] base_path
    #   The path prefix under which this interface is served. Set by the
    #   service; a request that sets it is rejected.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/HttpInterfaceOptions AWS API Documentation
    #
    class HttpInterfaceOptions < Struct.new(
      :authentication,
      :base_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specification for an integer-typed setting.
    #
    # @!attribute [rw] default
    #   The default value used when the deployer does not provide one.
    #   @return [Integer]
    #
    # @!attribute [rw] min
    #   The smallest allowed value, inclusive.
    #   @return [Integer]
    #
    # @!attribute [rw] max
    #   The largest allowed value, inclusive. Must be at least min.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/IntegerSetting AWS API Documentation
    #
    class IntegerSetting < Struct.new(
      :default,
      :min,
      :max)
      SENSITIVE = []
      include Aws::Structure
    end

    # Declares an HTTP interface that an extension serves to clients.
    #
    # @!attribute [rw] id
    #   A unique identifier for this interface within the extension's
    #   configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/Interface AWS API Documentation
    #
    class Interface < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Default interface options, with one member per interface type. Each
    # member applies to every interface of that type unless the profile
    # entry sets the same option in that interface's options.
    #
    # @!attribute [rw] http
    #   Default options for HTTP interfaces.
    #   @return [Types::HttpInterfaceDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/InterfaceDefaults AWS API Documentation
    #
    class InterfaceDefaults < Struct.new(
      :http)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for one interface of an extension. Exactly one member must be
    # set.
    #
    # @note InterfaceOptions is a union - when making an API calls you must set exactly one of the members.
    #
    # @note InterfaceOptions is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of InterfaceOptions corresponding to the set member.
    #
    # @!attribute [rw] http
    #   Options for an HTTP interface.
    #   @return [Types::HttpInterfaceOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/InterfaceOptions AWS API Documentation
    #
    class InterfaceOptions < Struct.new(
      :http,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Http < InterfaceOptions; end
      class Unknown < InterfaceOptions; end
    end

    # The service couldn't process the request because of an internal
    # error. Retry with capped exponential backoff and jitter.
    #
    # @!attribute [rw] message
    #   A short summary that is the same for every InternalServerException.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   When present, the number of seconds to wait before retrying, from
    #   the Retry-After header.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # The extension whose versions to list, with an optional filter and
    # pagination parameters.
    #
    # @!attribute [rw] identifier
    #   The id of the extension whose versions to list.
    #   @return [String]
    #
    # @!attribute [rw] version_selector
    #   Optional selector that limits the results to matching versions, such
    #   as `1.x.x`.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of versions to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListExtensionVersionsInput AWS API Documentation
    #
    class ListExtensionVersionsInput < Struct.new(
      :identifier,
      :version_selector,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A page of extension versions.
    #
    # @!attribute [rw] items
    #   The versions in this page of results, newest first.
    #   @return [Array<Types::ExtensionSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Absent when there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListExtensionVersionsOutput AWS API Documentation
    #
    class ListExtensionVersionsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Pagination parameters.
    #
    # @!attribute [rw] max_results
    #   The maximum number of extensions to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListExtensionsInput AWS API Documentation
    #
    class ListExtensionsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A page of extensions.
    #
    # @!attribute [rw] items
    #   The latest version of each extension in this page of results.
    #   @return [Array<Types::ExtensionSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Absent when there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListExtensionsOutput AWS API Documentation
    #
    class ListExtensionsOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The profile whose entries to list, with pagination parameters.
    #
    # @!attribute [rw] profile_identifier
    #   The identifier of the profile whose entries to list.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of profile entries to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListProfileEntriesInput AWS API Documentation
    #
    class ListProfileEntriesInput < Struct.new(
      :profile_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A page of profile entries.
    #
    # @!attribute [rw] items
    #   The profile entries in this page of results.
    #   @return [Array<Types::ProfileEntrySummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Absent when there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListProfileEntriesOutput AWS API Documentation
    #
    class ListProfileEntriesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Optional filters and pagination parameters.
    #
    # @!attribute [rw] name
    #   Optional filter to match profiles by name.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of profiles to return in one page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token returned by a previous call, to retrieve the next page of
    #   results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListProfilesInput AWS API Documentation
    #
    class ListProfilesInput < Struct.new(
      :name,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A page of profiles.
    #
    # @!attribute [rw] items
    #   The profiles in this page of results.
    #   @return [Array<Types::ProfileSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to retrieve the next page of results. Absent when there are
    #   no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListProfilesOutput AWS API Documentation
    #
    class ListProfilesOutput < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the profile or profile entry whose tags to list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The resource's tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a profile entry.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile entry, unique within the profile. Defaults
    #   to the name in the extension's id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The id of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] extension_id
    #   The id of the extension this entry references, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] extension_display_name
    #   The display name of the extension this entry references.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] resolved_version
    #   The extension version the entry's version policy selects, which the
    #   Cloud Extensions Runtime runs.
    #   @return [String]
    #
    # @!attribute [rw] latest_version
    #   The extension's latest released version, whether or not the
    #   entry's version policy selects it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the profile entry was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile entry was last updated. Equal to createdAt until
    #   the first update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ProfileEntrySummary AWS API Documentation
    #
    class ProfileEntrySummary < Struct.new(
      :id,
      :name,
      :arn,
      :profile_id,
      :profile_name,
      :extension_id,
      :extension_display_name,
      :version_policy,
      :resolved_version,
      :latest_version,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary view of a profile, returned in list operations.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @!attribute [rw] entry_count
    #   The number of entries in this profile.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   When the profile was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile was last updated. Equal to createdAt until the
    #   first update.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ProfileSummary AWS API Documentation
    #
    class ProfileSummary < Struct.new(
      :id,
      :name,
      :arn,
      :entry_count,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource does not exist or the caller does not have
    # permission to access it.
    #
    # @!attribute [rw] message
    #   A short summary that is the same for every
    #   ResourceNotFoundException. Read resourceType and identifier for the
    #   details.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of resource that was not found.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The identifier that was used in the lookup.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_type,
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The target resource's state doesn't allow the request.
    #
    # @!attribute [rw] state
    #   The state of the resource that conflicts with the request.
    #   @return [String]
    #
    # @!attribute [rw] problem
    #   The problem caused by the resource's state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ResourceStateConflict AWS API Documentation
    #
    class ResourceStateConflict < Struct.new(
      :state,
      :problem)
      SENSITIVE = []
      include Aws::Structure
    end

    # Verifies clients against the Cloud Extensions Runtime's own AWS
    # credentials. Works only when the credential source returns the same
    # credentials to every process that reads it, such as an instance
    # profile, an ECS task role, a Lambda function's environment, or static
    # keys in a shared credentials file. Credentials minted separately for
    # each reader, such as from an assumed-role, IAM Identity Center, or web
    # identity profile, can't be verified.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/RuntimeCredentials AWS API Documentation
    #
    class RuntimeCredentials < Aws::EmptyStructure; end

    # A SigV4 secret key, supplied inline or by reference to a Secrets
    # Manager secret. Exactly one member must be set.
    #
    # @note SecretKey is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SecretKey is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SecretKey corresponding to the set member.
    #
    # @!attribute [rw] literal
    #   The secret key value supplied inline. Returned unmasked only in the
    #   create or update response that sets or rotates it; masked everywhere
    #   else.
    #   @return [String]
    #
    # @!attribute [rw] reference
    #   The ARN of a Secrets Manager secret holding the secret key.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/SecretKey AWS API Documentation
    #
    class SecretKey < Struct.new(
      :literal,
      :reference,
      :unknown)
      SENSITIVE = [:literal]
      include Aws::Structure
      include Aws::Structure::Union

      class Literal < SecretKey; end
      class Reference < SecretKey; end
      class Unknown < SecretKey; end
    end

    # A problem with the request that a single field constraint doesn't
    # describe.
    #
    # @!attribute [rw] problem
    #   An uppercase code naming the problem, such as `UNKNOWN_CAPABILITY`
    #   or `REQUIRES_EXACTLY_ONE_MEMBER`.
    #   @return [String]
    #
    # @!attribute [rw] item
    #   The field or item the problem applies to, such as `approve` or
    #   `nextToken`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value that caused the problem, when there is one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/SemanticError AWS API Documentation
    #
    class SemanticError < Struct.new(
      :problem,
      :item,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would exceed a service quota for the account.
    #
    # @!attribute [rw] message
    #   A short summary that is the same for every
    #   ServiceQuotaExceededException. Read resourceType and resourceId for
    #   the details.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of resource whose quota would be exceeded, such as the
    #   account that holds a set of profiles.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource whose quota would be exceeded.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The service code for quota lookup.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The quota code that would be exceeded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_type,
      :resource_id,
      :service_code,
      :quota_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines a configurable setting that an extension exposes to deployers.
    # Settings are part of an extension's declared configuration schema.
    #
    # @!attribute [rw] id
    #   A unique identifier for this setting within the extension's
    #   configuration.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   A short, human-readable label for this setting, suitable for display
    #   in a UI.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of what this setting controls and how it affects the
    #   extension's behavior.
    #   @return [String]
    #
    # @!attribute [rw] required
    #   Whether the deployer must provide a value for this setting. Defaults
    #   to false.
    #   @return [Boolean]
    #
    # @!attribute [rw] active_when
    #   A conditional expression referencing another setting's id. When
    #   specified, this setting is only active (visible and applicable) when
    #   the referenced condition is met.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The type and constraints for this setting's value.
    #   @return [Types::SettingDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/Setting AWS API Documentation
    #
    class Setting < Struct.new(
      :id,
      :display_name,
      :description,
      :required,
      :active_when,
      :definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the data type and validation constraints for a setting value.
    # Exactly one member must be set.
    #
    # @note SettingDefinition is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SettingDefinition corresponding to the set member.
    #
    # @!attribute [rw] string
    #   The setting's value is a string.
    #   @return [Types::StringSetting]
    #
    # @!attribute [rw] integer
    #   The setting's value is a whole number.
    #   @return [Types::IntegerSetting]
    #
    # @!attribute [rw] float
    #   The setting's value is a number that may have a fractional part.
    #   @return [Types::FloatSetting]
    #
    # @!attribute [rw] boolean
    #   The setting's value is true or false.
    #   @return [Types::BooleanSetting]
    #
    # @!attribute [rw] array
    #   The setting's value is a JSON array whose items share one
    #   definition.
    #   @return [Types::ArraySetting]
    #
    # @!attribute [rw] group
    #   The setting's value is a JSON object holding a nested set of
    #   settings.
    #   @return [Types::GroupSetting]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/SettingDefinition AWS API Documentation
    #
    class SettingDefinition < Struct.new(
      :string,
      :integer,
      :float,
      :boolean,
      :array,
      :group,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class String < SettingDefinition; end
      class Integer < SettingDefinition; end
      class Float < SettingDefinition; end
      class Boolean < SettingDefinition; end
      class Array < SettingDefinition; end
      class Group < SettingDefinition; end
      class Unknown < SettingDefinition; end
    end

    # Specification for a string-typed setting.
    #
    # @!attribute [rw] default
    #   The default value used when the deployer does not provide one.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   A named format constraint that implies additional validation (e.g.
    #   'arn' or 'filepath').
    #   @return [String]
    #
    # @!attribute [rw] pattern
    #   A regular expression the value must match.
    #   @return [String]
    #
    # @!attribute [rw] enum
    #   An explicit list of allowed values. The deployer must choose from
    #   this set.
    #   @return [Array<String>]
    #
    # @!attribute [rw] min_length
    #   The shortest length the value may have.
    #   @return [Integer]
    #
    # @!attribute [rw] max_length
    #   The longest length the value may have. Must be greater than 0 and at
    #   least minLength.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/StringSetting AWS API Documentation
    #
    class StringSetting < Struct.new(
      :default,
      :format,
      :pattern,
      :enum,
      :min_length,
      :max_length)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the profile or profile entry to tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add or replace.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The request rate exceeded a limit. Retry with capped exponential
    # backoff and jitter.
    #
    # @!attribute [rw] message
    #   A human-readable description of the error.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   When present, the number of seconds to wait before retrying, from
    #   the Retry-After header.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the profile or profile entry to remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # The identifier of the profile entry to update and the fields to
    # change.
    #
    # @!attribute [rw] identifier
    #   The identifier of the profile entry
    #   @return [String]
    #
    # @!attribute [rw] profile_identifier
    #   The identifier of the owning profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A new name for the entry, unique within the profile.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A new description of the entry's purpose. An empty string removes
    #   the description.
    #   @return [String]
    #
    # @!attribute [rw] interfaces
    #   Per-interface options, keyed by the id of an interface the extension
    #   declares.
    #   @return [Hash<String,Types::InterfaceOptions>]
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension assumes when calling AWS services. The
    #   role must be assumable by the Cloud Extensions Runtime's principal.
    #   An empty string removes the entry's role, so the profile's default
    #   applies.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] settings
    #   Changes to the entry's setting values, applied as a JSON merge
    #   patch (RFC 7396). An omitted setting is unchanged, null removes a
    #   setting so it takes its default if it has one, an object merges into
    #   a group's stored values, and any other value replaces the stored
    #   one. An array replaces the whole stored array, and a null inside an
    #   array is rejected. Keys are the extension's setting ids and the
    #   merged values are validated against the extension's settings
    #   definitions.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] approve
    #   The complete list of capability paths to approve, replacing the
    #   entry's current approvals. A capability left out of the list is no
    #   longer approved. Omit approve to keep the current approvals.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UpdateProfileEntryInput AWS API Documentation
    #
    class UpdateProfileEntryInput < Struct.new(
      :identifier,
      :profile_identifier,
      :name,
      :description,
      :interfaces,
      :execution_role,
      :version_policy,
      :settings,
      :approve)
      SENSITIVE = [:settings]
      include Aws::Structure
    end

    # A profile entry binds an extension to a profile, defining which
    # version to track and how the extension is configured for that
    # deployment context. Each profile can have one entry per extension.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile entry, unique within the profile. Defaults
    #   to the name in the extension's id.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile entry.
    #   @return [String]
    #
    # @!attribute [rw] profile_id
    #   The id of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] profile_name
    #   The name of the profile this entry belongs to.
    #   @return [String]
    #
    # @!attribute [rw] extension_id
    #   The id of the extension this entry references, such as
    #   aws:secretsmanager.
    #   @return [String]
    #
    # @!attribute [rw] extension_display_name
    #   The display name of the extension this entry references.
    #   @return [String]
    #
    # @!attribute [rw] version_policy
    #   Controls which extension version this entry tracks and how it adopts
    #   new releases.
    #   @return [Types::VersionPolicy]
    #
    # @!attribute [rw] resolved_version
    #   The extension version the entry's version policy selects, which the
    #   Cloud Extensions Runtime runs.
    #   @return [String]
    #
    # @!attribute [rw] latest_version
    #   The extension's latest released version, whether or not the
    #   entry's version policy selects it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   When the profile entry was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile entry was last updated. Equal to createdAt until
    #   the first update.
    #   @return [Time]
    #
    # @!attribute [rw] execution_role
    #   The IAM role an extension assumes when calling AWS services. The
    #   role must be assumable by the Cloud Extensions Runtime's principal.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the entry's purpose.
    #   @return [String]
    #
    # @!attribute [rw] effective_settings
    #   The setting values to use for this extension, including any applied
    #   default values. The settings will be validated against the
    #   extension's settings' definitions.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] approved_capabilities
    #   A map of capability paths to their approved specifications.
    #   Capabilities must be explicitly approved before the extension can
    #   use them.
    #   @return [Hash<String,Types::CapabilityDefinition>]
    #
    # @!attribute [rw] inherited
    #   The profile's extension defaults. An option set in an entry's
    #   interfaces overrides the same option in the inherited
    #   interfaceDefaults.
    #   @return [Types::ExtensionDefaults]
    #
    # @!attribute [rw] interfaces
    #   Per-interface options for this entry, keyed by the id of an
    #   interface the extension declares.
    #   @return [Hash<String,Types::InterfaceOptions>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UpdateProfileEntryOutput AWS API Documentation
    #
    class UpdateProfileEntryOutput < Struct.new(
      :id,
      :name,
      :arn,
      :profile_id,
      :profile_name,
      :extension_id,
      :extension_display_name,
      :version_policy,
      :resolved_version,
      :latest_version,
      :created_at,
      :updated_at,
      :execution_role,
      :description,
      :effective_settings,
      :approved_capabilities,
      :inherited,
      :interfaces)
      SENSITIVE = [:effective_settings]
      include Aws::Structure
    end

    # The identifier of the profile to update and the fields to change.
    #
    # @!attribute [rw] identifier
    #   The identifier (id or name) of the profile to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name of the profile. Must be unique within the account.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description of the profile's purpose or target
    #   environment. An empty string removes the description.
    #   @return [String]
    #
    # @!attribute [rw] extension_defaults
    #   Default values used by the extensions in this profile. These can be
    #   overridden at the profile entry level.
    #   @return [Types::ExtensionDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UpdateProfileInput AWS API Documentation
    #
    class UpdateProfileInput < Struct.new(
      :identifier,
      :name,
      :description,
      :extension_defaults)
      SENSITIVE = []
      include Aws::Structure
    end

    # A profile represents a deployment target — the configuration context
    # in which extensions run. Profiles own profile entries that bind
    # specific extensions to the profile's execution environment.
    #
    # @!attribute [rw] id
    #   The service-generated id of the profile.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the profile.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the profile.
    #   @return [String]
    #
    # @!attribute [rw] entry_count
    #   The number of entries in this profile.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   When the profile was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   When the profile was last updated. Equal to createdAt until the
    #   first update.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A human-readable description of this profile's purpose or target
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] extension_defaults
    #   Default values used by the extensions in this profile. These can be
    #   overridden at the profile entry level.
    #   @return [Types::ExtensionDefaults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/UpdateProfileOutput AWS API Documentation
    #
    class UpdateProfileOutput < Struct.new(
      :id,
      :name,
      :arn,
      :entry_count,
      :created_at,
      :updated_at,
      :description,
      :extension_defaults)
      SENSITIVE = []
      include Aws::Structure
    end

    # One reason a request failed validation. Exactly one member is set.
    #
    # @!attribute [rw] field_constraint
    #   A field's value failed a constraint, such as a length limit or a
    #   pattern.
    #   @return [Types::FieldConstraint]
    #
    # @!attribute [rw] semantic_error
    #   The request has a problem that a single constraint doesn't
    #   describe, such as an approve entry that names no capability, or an
    #   expired nextToken.
    #   @return [Types::SemanticError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ValidationError AWS API Documentation
    #
    class ValidationError < Struct.new(
      :field_constraint,
      :semantic_error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class FieldConstraint < ValidationError; end
      class SemanticError < ValidationError; end
      class Unknown < ValidationError; end
    end

    # The request was malformed or contained invalid parameter values.
    #
    # @!attribute [rw] message
    #   A short summary that is the same for every ValidationException. Read
    #   reason and errors for the details.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   A machine-readable classification of the validation failure.
    #   @return [String]
    #
    # @!attribute [rw] errors
    #   A list of specific field-level validation errors, when available.
    #   @return [Array<Types::ValidationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies how a profile entry selects which extension version to use.
    #
    # @!attribute [rw] update_strategy
    #   The update strategy to use when a new extension version is
    #   available.
    #   @return [String]
    #
    # @!attribute [rw] version_selector
    #   An optional version selector that constrains which versions are
    #   eligible. If the strategy is AUTOMATIC, this allows limiting updates
    #   to patches within a minor version. When MANUAL, the value must
    #   correspond to a specific Extension version
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/cloudextensions-2026-11-29/VersionPolicy AWS API Documentation
    #
    class VersionPolicy < Struct.new(
      :update_strategy,
      :version_selector)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

