# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CloudExtensions
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessModeType = Shapes::StringShape.new(name: 'AccessModeType')
    ApprovedCapabilities = Shapes::MapShape.new(name: 'ApprovedCapabilities')
    ArgList = Shapes::ListShape.new(name: 'ArgList')
    Arn = Shapes::StringShape.new(name: 'Arn')
    ArraySetting = Shapes::StructureShape.new(name: 'ArraySetting')
    ArraySettingMaxLengthInteger = Shapes::IntegerShape.new(name: 'ArraySettingMaxLengthInteger')
    Authentication = Shapes::UnionShape.new(name: 'Authentication')
    AwsServiceCapability = Shapes::StructureShape.new(name: 'AwsServiceCapability')
    BasePath = Shapes::StringShape.new(name: 'BasePath')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BooleanSetting = Shapes::StructureShape.new(name: 'BooleanSetting')
    Capability = Shapes::StructureShape.new(name: 'Capability')
    CapabilityDefinition = Shapes::UnionShape.new(name: 'CapabilityDefinition')
    CapabilityList = Shapes::ListShape.new(name: 'CapabilityList')
    CapabilityPath = Shapes::StringShape.new(name: 'CapabilityPath')
    CapabilityPathList = Shapes::ListShape.new(name: 'CapabilityPathList')
    ClearableDescription_256 = Shapes::StringShape.new(name: 'ClearableDescription_256')
    ClearableRoleArn = Shapes::StringShape.new(name: 'ClearableRoleArn')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConfigurationId = Shapes::StringShape.new(name: 'ConfigurationId')
    Conflict = Shapes::UnionShape.new(name: 'Conflict')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConstraintValueSources = Shapes::ListShape.new(name: 'ConstraintValueSources')
    CreateModeType = Shapes::StringShape.new(name: 'CreateModeType')
    CreateProfileEntryInput = Shapes::StructureShape.new(name: 'CreateProfileEntryInput')
    CreateProfileEntryOutput = Shapes::StructureShape.new(name: 'CreateProfileEntryOutput')
    CreateProfileInput = Shapes::StructureShape.new(name: 'CreateProfileInput')
    CreateProfileOutput = Shapes::StructureShape.new(name: 'CreateProfileOutput')
    DeleteProfileEntryInput = Shapes::StructureShape.new(name: 'DeleteProfileEntryInput')
    DeleteProfileInput = Shapes::StructureShape.new(name: 'DeleteProfileInput')
    DependencyStateConflict = Shapes::StructureShape.new(name: 'DependencyStateConflict')
    Description_2048 = Shapes::StringShape.new(name: 'Description_2048')
    Description_256 = Shapes::StringShape.new(name: 'Description_256')
    DisplayName = Shapes::StringShape.new(name: 'DisplayName')
    Double = Shapes::FloatShape.new(name: 'Double')
    DuplicateValueConflict = Shapes::StructureShape.new(name: 'DuplicateValueConflict')
    ExecCapability = Shapes::StructureShape.new(name: 'ExecCapability')
    ExtensionConfiguration = Shapes::StructureShape.new(name: 'ExtensionConfiguration')
    ExtensionDefaults = Shapes::StructureShape.new(name: 'ExtensionDefaults')
    ExtensionId = Shapes::StringShape.new(name: 'ExtensionId')
    ExtensionKey = Shapes::StructureShape.new(name: 'ExtensionKey')
    ExtensionSummaries = Shapes::ListShape.new(name: 'ExtensionSummaries')
    ExtensionSummary = Shapes::StructureShape.new(name: 'ExtensionSummary')
    FieldConstraint = Shapes::StructureShape.new(name: 'FieldConstraint')
    FileSystemCapability = Shapes::StructureShape.new(name: 'FileSystemCapability')
    FloatSetting = Shapes::StructureShape.new(name: 'FloatSetting')
    FormatType = Shapes::StringShape.new(name: 'FormatType')
    GetExtensionInput = Shapes::StructureShape.new(name: 'GetExtensionInput')
    GetExtensionOutput = Shapes::StructureShape.new(name: 'GetExtensionOutput')
    GetProfileEntryInput = Shapes::StructureShape.new(name: 'GetProfileEntryInput')
    GetProfileEntryOutput = Shapes::StructureShape.new(name: 'GetProfileEntryOutput')
    GetProfileInput = Shapes::StructureShape.new(name: 'GetProfileInput')
    GetProfileOutput = Shapes::StructureShape.new(name: 'GetProfileOutput')
    GroupSetting = Shapes::StructureShape.new(name: 'GroupSetting')
    HttpInterfaceDefaults = Shapes::StructureShape.new(name: 'HttpInterfaceDefaults')
    HttpInterfaceOptions = Shapes::StructureShape.new(name: 'HttpInterfaceOptions')
    Id = Shapes::StringShape.new(name: 'Id')
    Identifier = Shapes::StringShape.new(name: 'Identifier')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    IntegerSetting = Shapes::StructureShape.new(name: 'IntegerSetting')
    Integer_1_10 = Shapes::IntegerShape.new(name: 'Integer_1_10')
    Interface = Shapes::StructureShape.new(name: 'Interface')
    InterfaceDefaults = Shapes::StructureShape.new(name: 'InterfaceDefaults')
    InterfaceId = Shapes::StringShape.new(name: 'InterfaceId')
    InterfaceList = Shapes::ListShape.new(name: 'InterfaceList')
    InterfaceOptions = Shapes::UnionShape.new(name: 'InterfaceOptions')
    InterfaceOptionsMap = Shapes::MapShape.new(name: 'InterfaceOptionsMap')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    IsoTimestamp = Shapes::TimestampShape.new(name: 'IsoTimestamp', timestampFormat: "iso8601")
    KeyId = Shapes::StringShape.new(name: 'KeyId')
    ListExtensionVersionsInput = Shapes::StructureShape.new(name: 'ListExtensionVersionsInput')
    ListExtensionVersionsOutput = Shapes::StructureShape.new(name: 'ListExtensionVersionsOutput')
    ListExtensionsInput = Shapes::StructureShape.new(name: 'ListExtensionsInput')
    ListExtensionsOutput = Shapes::StructureShape.new(name: 'ListExtensionsOutput')
    ListProfileEntriesInput = Shapes::StructureShape.new(name: 'ListProfileEntriesInput')
    ListProfileEntriesOutput = Shapes::StructureShape.new(name: 'ListProfileEntriesOutput')
    ListProfilesInput = Shapes::StructureShape.new(name: 'ListProfilesInput')
    ListProfilesOutput = Shapes::StructureShape.new(name: 'ListProfilesOutput')
    ListTagsForResourceInput = Shapes::StructureShape.new(name: 'ListTagsForResourceInput')
    ListTagsForResourceOutput = Shapes::StructureShape.new(name: 'ListTagsForResourceOutput')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MapServiceToOperationList = Shapes::MapShape.new(name: 'MapServiceToOperationList')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    Name = Shapes::StringShape.new(name: 'Name')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    NonNegativeInteger = Shapes::IntegerShape.new(name: 'NonNegativeInteger')
    OperationList = Shapes::ListShape.new(name: 'OperationList')
    PathList = Shapes::ListShape.new(name: 'PathList')
    ProfileArn = Shapes::StringShape.new(name: 'ProfileArn')
    ProfileEntryArn = Shapes::StringShape.new(name: 'ProfileEntryArn')
    ProfileEntrySummaries = Shapes::ListShape.new(name: 'ProfileEntrySummaries')
    ProfileEntrySummary = Shapes::StructureShape.new(name: 'ProfileEntrySummary')
    ProfileSummaries = Shapes::ListShape.new(name: 'ProfileSummaries')
    ProfileSummary = Shapes::StructureShape.new(name: 'ProfileSummary')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourceStateConflict = Shapes::StructureShape.new(name: 'ResourceStateConflict')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    RuntimeCredentials = Shapes::StructureShape.new(name: 'RuntimeCredentials')
    SecretKey = Shapes::UnionShape.new(name: 'SecretKey')
    SecretLiteral = Shapes::StringShape.new(name: 'SecretLiteral')
    SecretReference = Shapes::StringShape.new(name: 'SecretReference')
    SemanticError = Shapes::StructureShape.new(name: 'SemanticError')
    SemanticVersion = Shapes::StringShape.new(name: 'SemanticVersion')
    SemanticVersionSelector = Shapes::StringShape.new(name: 'SemanticVersionSelector')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    Setting = Shapes::StructureShape.new(name: 'Setting')
    SettingDefinition = Shapes::UnionShape.new(name: 'SettingDefinition')
    SettingList = Shapes::ListShape.new(name: 'SettingList')
    Settings = Shapes::DocumentShape.new(name: 'Settings', document: true)
    String = Shapes::StringShape.new(name: 'String')
    StringEnumList = Shapes::ListShape.new(name: 'StringEnumList')
    StringSetting = Shapes::StructureShape.new(name: 'StringSetting')
    String_0_255 = Shapes::StringShape.new(name: 'String_0_255')
    String_12_512 = Shapes::StringShape.new(name: 'String_12_512')
    String_1_128 = Shapes::StringShape.new(name: 'String_1_128')
    String_1_16 = Shapes::StringShape.new(name: 'String_1_16')
    String_1_255 = Shapes::StringShape.new(name: 'String_1_255')
    String_1_256 = Shapes::StringShape.new(name: 'String_1_256')
    String_1_32 = Shapes::StringShape.new(name: 'String_1_32')
    String_1_512 = Shapes::StringShape.new(name: 'String_1_512')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')
    UpdateProfileEntryInput = Shapes::StructureShape.new(name: 'UpdateProfileEntryInput')
    UpdateProfileEntryOutput = Shapes::StructureShape.new(name: 'UpdateProfileEntryOutput')
    UpdateProfileInput = Shapes::StructureShape.new(name: 'UpdateProfileInput')
    UpdateProfileOutput = Shapes::StructureShape.new(name: 'UpdateProfileOutput')
    UpdateStrategy = Shapes::StringShape.new(name: 'UpdateStrategy')
    Url = Shapes::StringShape.new(name: 'Url')
    ValidationError = Shapes::UnionShape.new(name: 'ValidationError')
    ValidationErrors = Shapes::ListShape.new(name: 'ValidationErrors')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    VersionPolicy = Shapes::StructureShape.new(name: 'VersionPolicy')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    ApprovedCapabilities.key = Shapes::ShapeRef.new(shape: CapabilityPath)
    ApprovedCapabilities.value = Shapes::ShapeRef.new(shape: CapabilityDefinition)

    ArgList.member = Shapes::ShapeRef.new(shape: String_1_128)

    ArraySetting.add_member(:min_length, Shapes::ShapeRef.new(shape: NonNegativeInteger, location_name: "minLength"))
    ArraySetting.add_member(:max_length, Shapes::ShapeRef.new(shape: ArraySettingMaxLengthInteger, location_name: "maxLength"))
    ArraySetting.add_member(:item_definition, Shapes::ShapeRef.new(shape: SettingDefinition, required: true, location_name: "itemDefinition"))
    ArraySetting.struct_class = Types::ArraySetting

    Authentication.add_member(:none, Shapes::ShapeRef.new(shape: Boolean, location_name: "none"))
    Authentication.add_member(:runtime_credentials, Shapes::ShapeRef.new(shape: RuntimeCredentials, location_name: "runtimeCredentials"))
    Authentication.add_member(:extension_key, Shapes::ShapeRef.new(shape: ExtensionKey, location_name: "extensionKey"))
    Authentication.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Authentication.add_member_subclass(:none, Types::Authentication::None)
    Authentication.add_member_subclass(:runtime_credentials, Types::Authentication::RuntimeCredentials)
    Authentication.add_member_subclass(:extension_key, Types::Authentication::ExtensionKey)
    Authentication.add_member_subclass(:unknown, Types::Authentication::Unknown)
    Authentication.struct_class = Types::Authentication

    AwsServiceCapability.add_member(:services, Shapes::ShapeRef.new(shape: MapServiceToOperationList, required: true, location_name: "services"))
    AwsServiceCapability.struct_class = Types::AwsServiceCapability

    BooleanSetting.add_member(:default, Shapes::ShapeRef.new(shape: Boolean, location_name: "default"))
    BooleanSetting.struct_class = Types::BooleanSetting

    Capability.add_member(:id, Shapes::ShapeRef.new(shape: ConfigurationId, required: true, location_name: "id"))
    Capability.add_member(:purpose, Shapes::ShapeRef.new(shape: Description_256, required: true, location_name: "purpose"))
    Capability.add_member(:required, Shapes::ShapeRef.new(shape: Boolean, location_name: "required"))
    Capability.add_member(:definition, Shapes::ShapeRef.new(shape: CapabilityDefinition, required: true, location_name: "definition"))
    Capability.struct_class = Types::Capability

    CapabilityDefinition.add_member(:filesystem, Shapes::ShapeRef.new(shape: FileSystemCapability, location_name: "filesystem"))
    CapabilityDefinition.add_member(:aws, Shapes::ShapeRef.new(shape: AwsServiceCapability, location_name: "aws"))
    CapabilityDefinition.add_member(:exec, Shapes::ShapeRef.new(shape: ExecCapability, location_name: "exec"))
    CapabilityDefinition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    CapabilityDefinition.add_member_subclass(:filesystem, Types::CapabilityDefinition::Filesystem)
    CapabilityDefinition.add_member_subclass(:aws, Types::CapabilityDefinition::Aws)
    CapabilityDefinition.add_member_subclass(:exec, Types::CapabilityDefinition::Exec)
    CapabilityDefinition.add_member_subclass(:unknown, Types::CapabilityDefinition::Unknown)
    CapabilityDefinition.struct_class = Types::CapabilityDefinition

    CapabilityList.member = Shapes::ShapeRef.new(shape: Capability)

    CapabilityPathList.member = Shapes::ShapeRef.new(shape: CapabilityPath)

    Conflict.add_member(:duplicate_value, Shapes::ShapeRef.new(shape: DuplicateValueConflict, location_name: "duplicateValue"))
    Conflict.add_member(:resource_state, Shapes::ShapeRef.new(shape: ResourceStateConflict, location_name: "resourceState"))
    Conflict.add_member(:dependency_state, Shapes::ShapeRef.new(shape: DependencyStateConflict, location_name: "dependencyState"))
    Conflict.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Conflict.add_member_subclass(:duplicate_value, Types::Conflict::DuplicateValue)
    Conflict.add_member_subclass(:resource_state, Types::Conflict::ResourceState)
    Conflict.add_member_subclass(:dependency_state, Types::Conflict::DependencyState)
    Conflict.add_member_subclass(:unknown, Types::Conflict::Unknown)
    Conflict.struct_class = Types::Conflict

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ConflictException.add_member(:conflict, Shapes::ShapeRef.new(shape: Conflict, location_name: "conflict"))
    ConflictException.struct_class = Types::ConflictException

    ConstraintValueSources.member = Shapes::ShapeRef.new(shape: String)

    CreateProfileEntryInput.add_member(:profile_identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "profileIdentifier"))
    CreateProfileEntryInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateProfileEntryInput.add_member(:extension_identifier, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "extensionIdentifier"))
    CreateProfileEntryInput.add_member(:name, Shapes::ShapeRef.new(shape: Name, location_name: "name"))
    CreateProfileEntryInput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    CreateProfileEntryInput.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceOptionsMap, location_name: "interfaces"))
    CreateProfileEntryInput.add_member(:execution_role, Shapes::ShapeRef.new(shape: RoleArn, location_name: "executionRole"))
    CreateProfileEntryInput.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    CreateProfileEntryInput.add_member(:settings, Shapes::ShapeRef.new(shape: Settings, location_name: "settings"))
    CreateProfileEntryInput.add_member(:approve, Shapes::ShapeRef.new(shape: CapabilityPathList, location_name: "approve"))
    CreateProfileEntryInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateProfileEntryInput.struct_class = Types::CreateProfileEntryInput

    CreateProfileEntryOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    CreateProfileEntryOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    CreateProfileEntryOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileEntryArn, required: true, location_name: "arn"))
    CreateProfileEntryOutput.add_member(:profile_id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "profileId"))
    CreateProfileEntryOutput.add_member(:profile_name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "profileName"))
    CreateProfileEntryOutput.add_member(:extension_id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "extensionId"))
    CreateProfileEntryOutput.add_member(:extension_display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "extensionDisplayName"))
    CreateProfileEntryOutput.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    CreateProfileEntryOutput.add_member(:resolved_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "resolvedVersion"))
    CreateProfileEntryOutput.add_member(:latest_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "latestVersion"))
    CreateProfileEntryOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    CreateProfileEntryOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    CreateProfileEntryOutput.add_member(:execution_role, Shapes::ShapeRef.new(shape: RoleArn, location_name: "executionRole"))
    CreateProfileEntryOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    CreateProfileEntryOutput.add_member(:effective_settings, Shapes::ShapeRef.new(shape: Settings, location_name: "effectiveSettings"))
    CreateProfileEntryOutput.add_member(:approved_capabilities, Shapes::ShapeRef.new(shape: ApprovedCapabilities, location_name: "approvedCapabilities"))
    CreateProfileEntryOutput.add_member(:inherited, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "inherited"))
    CreateProfileEntryOutput.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceOptionsMap, location_name: "interfaces"))
    CreateProfileEntryOutput.struct_class = Types::CreateProfileEntryOutput

    CreateProfileInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken", metadata: {"idempotencyToken" => true}))
    CreateProfileInput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    CreateProfileInput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    CreateProfileInput.add_member(:extension_defaults, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "extensionDefaults"))
    CreateProfileInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateProfileInput.struct_class = Types::CreateProfileInput

    CreateProfileOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    CreateProfileOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    CreateProfileOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "arn"))
    CreateProfileOutput.add_member(:entry_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "entryCount"))
    CreateProfileOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    CreateProfileOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    CreateProfileOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    CreateProfileOutput.add_member(:extension_defaults, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "extensionDefaults"))
    CreateProfileOutput.struct_class = Types::CreateProfileOutput

    DeleteProfileEntryInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    DeleteProfileEntryInput.add_member(:profile_identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "profileIdentifier"))
    DeleteProfileEntryInput.struct_class = Types::DeleteProfileEntryInput

    DeleteProfileInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    DeleteProfileInput.struct_class = Types::DeleteProfileInput

    DependencyStateConflict.add_member(:dependency, Shapes::ShapeRef.new(shape: String, location_name: "dependency"))
    DependencyStateConflict.add_member(:identifier, Shapes::ShapeRef.new(shape: String, location_name: "identifier"))
    DependencyStateConflict.add_member(:state, Shapes::ShapeRef.new(shape: String, location_name: "state"))
    DependencyStateConflict.add_member(:problem, Shapes::ShapeRef.new(shape: String, location_name: "problem"))
    DependencyStateConflict.struct_class = Types::DependencyStateConflict

    DuplicateValueConflict.add_member(:field, Shapes::ShapeRef.new(shape: String, required: true, location_name: "field"))
    DuplicateValueConflict.add_member(:value, Shapes::ShapeRef.new(shape: String, required: true, location_name: "value"))
    DuplicateValueConflict.add_member(:conflicts_with, Shapes::ShapeRef.new(shape: String, location_name: "conflictsWith"))
    DuplicateValueConflict.struct_class = Types::DuplicateValueConflict

    ExecCapability.add_member(:command, Shapes::ShapeRef.new(shape: String_1_512, required: true, location_name: "command"))
    ExecCapability.add_member(:args, Shapes::ShapeRef.new(shape: ArgList, location_name: "args"))
    ExecCapability.add_member(:timeout_in_seconds, Shapes::ShapeRef.new(shape: Integer_1_10, location_name: "timeoutInSeconds"))
    ExecCapability.struct_class = Types::ExecCapability

    ExtensionConfiguration.add_member(:settings, Shapes::ShapeRef.new(shape: SettingList, location_name: "settings"))
    ExtensionConfiguration.add_member(:capabilities, Shapes::ShapeRef.new(shape: CapabilityList, location_name: "capabilities"))
    ExtensionConfiguration.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceList, location_name: "interfaces"))
    ExtensionConfiguration.struct_class = Types::ExtensionConfiguration

    ExtensionDefaults.add_member(:execution_role, Shapes::ShapeRef.new(shape: ClearableRoleArn, location_name: "executionRole"))
    ExtensionDefaults.add_member(:interface_defaults, Shapes::ShapeRef.new(shape: InterfaceDefaults, location_name: "interfaceDefaults"))
    ExtensionDefaults.struct_class = Types::ExtensionDefaults

    ExtensionKey.add_member(:access_key_id, Shapes::ShapeRef.new(shape: KeyId, location_name: "accessKeyId"))
    ExtensionKey.add_member(:secret_key, Shapes::ShapeRef.new(shape: SecretKey, location_name: "secretKey"))
    ExtensionKey.struct_class = Types::ExtensionKey

    ExtensionSummaries.member = Shapes::ShapeRef.new(shape: ExtensionSummary)

    ExtensionSummary.add_member(:id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "id"))
    ExtensionSummary.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "displayName"))
    ExtensionSummary.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    ExtensionSummary.add_member(:version, Shapes::ShapeRef.new(shape: SemanticVersion, required: true, location_name: "version"))
    ExtensionSummary.add_member(:overview, Shapes::ShapeRef.new(shape: Description_256, location_name: "overview"))
    ExtensionSummary.add_member(:documentation_link, Shapes::ShapeRef.new(shape: Url, location_name: "documentationLink"))
    ExtensionSummary.add_member(:release_notes, Shapes::ShapeRef.new(shape: String_12_512, location_name: "releaseNotes"))
    ExtensionSummary.add_member(:released_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "releasedAt"))
    ExtensionSummary.struct_class = Types::ExtensionSummary

    FieldConstraint.add_member(:field, Shapes::ShapeRef.new(shape: String, location_name: "field"))
    FieldConstraint.add_member(:value, Shapes::ShapeRef.new(shape: String, location_name: "value"))
    FieldConstraint.add_member(:constraint, Shapes::ShapeRef.new(shape: String, location_name: "constraint"))
    FieldConstraint.add_member(:constraint_values_from, Shapes::ShapeRef.new(shape: ConstraintValueSources, location_name: "constraintValuesFrom"))
    FieldConstraint.struct_class = Types::FieldConstraint

    FileSystemCapability.add_member(:directory, Shapes::ShapeRef.new(shape: String_0_255, location_name: "directory"))
    FileSystemCapability.add_member(:paths, Shapes::ShapeRef.new(shape: PathList, location_name: "paths"))
    FileSystemCapability.add_member(:access_mode, Shapes::ShapeRef.new(shape: AccessModeType, required: true, location_name: "accessMode"))
    FileSystemCapability.add_member(:create_mode, Shapes::ShapeRef.new(shape: CreateModeType, location_name: "createMode"))
    FileSystemCapability.struct_class = Types::FileSystemCapability

    FloatSetting.add_member(:default, Shapes::ShapeRef.new(shape: Double, location_name: "default"))
    FloatSetting.add_member(:min, Shapes::ShapeRef.new(shape: Double, location_name: "min"))
    FloatSetting.add_member(:max, Shapes::ShapeRef.new(shape: Double, location_name: "max"))
    FloatSetting.struct_class = Types::FloatSetting

    GetExtensionInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location: "uri", location_name: "identifier"))
    GetExtensionInput.add_member(:extension_version, Shapes::ShapeRef.new(shape: SemanticVersion, location: "querystring", location_name: "version"))
    GetExtensionInput.struct_class = Types::GetExtensionInput

    GetExtensionOutput.add_member(:id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "id"))
    GetExtensionOutput.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "displayName"))
    GetExtensionOutput.add_member(:arn, Shapes::ShapeRef.new(shape: Arn, required: true, location_name: "arn"))
    GetExtensionOutput.add_member(:version, Shapes::ShapeRef.new(shape: SemanticVersion, required: true, location_name: "version"))
    GetExtensionOutput.add_member(:overview, Shapes::ShapeRef.new(shape: Description_256, location_name: "overview"))
    GetExtensionOutput.add_member(:documentation_link, Shapes::ShapeRef.new(shape: Url, location_name: "documentationLink"))
    GetExtensionOutput.add_member(:release_notes, Shapes::ShapeRef.new(shape: String_12_512, location_name: "releaseNotes"))
    GetExtensionOutput.add_member(:released_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "releasedAt"))
    GetExtensionOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_2048, location_name: "description"))
    GetExtensionOutput.add_member(:configuration, Shapes::ShapeRef.new(shape: ExtensionConfiguration, location_name: "configuration"))
    GetExtensionOutput.struct_class = Types::GetExtensionOutput

    GetProfileEntryInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    GetProfileEntryInput.add_member(:profile_identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "profileIdentifier"))
    GetProfileEntryInput.struct_class = Types::GetProfileEntryInput

    GetProfileEntryOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    GetProfileEntryOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    GetProfileEntryOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileEntryArn, required: true, location_name: "arn"))
    GetProfileEntryOutput.add_member(:profile_id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "profileId"))
    GetProfileEntryOutput.add_member(:profile_name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "profileName"))
    GetProfileEntryOutput.add_member(:extension_id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "extensionId"))
    GetProfileEntryOutput.add_member(:extension_display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "extensionDisplayName"))
    GetProfileEntryOutput.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    GetProfileEntryOutput.add_member(:resolved_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "resolvedVersion"))
    GetProfileEntryOutput.add_member(:latest_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "latestVersion"))
    GetProfileEntryOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    GetProfileEntryOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    GetProfileEntryOutput.add_member(:execution_role, Shapes::ShapeRef.new(shape: RoleArn, location_name: "executionRole"))
    GetProfileEntryOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    GetProfileEntryOutput.add_member(:effective_settings, Shapes::ShapeRef.new(shape: Settings, location_name: "effectiveSettings"))
    GetProfileEntryOutput.add_member(:approved_capabilities, Shapes::ShapeRef.new(shape: ApprovedCapabilities, location_name: "approvedCapabilities"))
    GetProfileEntryOutput.add_member(:inherited, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "inherited"))
    GetProfileEntryOutput.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceOptionsMap, location_name: "interfaces"))
    GetProfileEntryOutput.struct_class = Types::GetProfileEntryOutput

    GetProfileInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    GetProfileInput.struct_class = Types::GetProfileInput

    GetProfileOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    GetProfileOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    GetProfileOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "arn"))
    GetProfileOutput.add_member(:entry_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "entryCount"))
    GetProfileOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    GetProfileOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    GetProfileOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    GetProfileOutput.add_member(:extension_defaults, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "extensionDefaults"))
    GetProfileOutput.struct_class = Types::GetProfileOutput

    GroupSetting.add_member(:settings, Shapes::ShapeRef.new(shape: SettingList, required: true, location_name: "settings"))
    GroupSetting.add_member(:capabilities, Shapes::ShapeRef.new(shape: CapabilityList, location_name: "capabilities"))
    GroupSetting.struct_class = Types::GroupSetting

    HttpInterfaceDefaults.add_member(:authentication, Shapes::ShapeRef.new(shape: Authentication, location_name: "authentication"))
    HttpInterfaceDefaults.struct_class = Types::HttpInterfaceDefaults

    HttpInterfaceOptions.add_member(:authentication, Shapes::ShapeRef.new(shape: Authentication, location_name: "authentication"))
    HttpInterfaceOptions.add_member(:base_path, Shapes::ShapeRef.new(shape: BasePath, location_name: "basePath"))
    HttpInterfaceOptions.struct_class = Types::HttpInterfaceOptions

    IntegerSetting.add_member(:default, Shapes::ShapeRef.new(shape: Long, location_name: "default"))
    IntegerSetting.add_member(:min, Shapes::ShapeRef.new(shape: Long, location_name: "min"))
    IntegerSetting.add_member(:max, Shapes::ShapeRef.new(shape: Long, location_name: "max"))
    IntegerSetting.struct_class = Types::IntegerSetting

    Interface.add_member(:id, Shapes::ShapeRef.new(shape: InterfaceId, required: true, location_name: "id"))
    Interface.struct_class = Types::Interface

    InterfaceDefaults.add_member(:http, Shapes::ShapeRef.new(shape: HttpInterfaceDefaults, location_name: "http"))
    InterfaceDefaults.struct_class = Types::InterfaceDefaults

    InterfaceList.member = Shapes::ShapeRef.new(shape: Interface)

    InterfaceOptions.add_member(:http, Shapes::ShapeRef.new(shape: HttpInterfaceOptions, location_name: "http"))
    InterfaceOptions.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    InterfaceOptions.add_member_subclass(:http, Types::InterfaceOptions::Http)
    InterfaceOptions.add_member_subclass(:unknown, Types::InterfaceOptions::Unknown)
    InterfaceOptions.struct_class = Types::InterfaceOptions

    InterfaceOptionsMap.key = Shapes::ShapeRef.new(shape: InterfaceId)
    InterfaceOptionsMap.value = Shapes::ShapeRef.new(shape: InterfaceOptions)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    ListExtensionVersionsInput.add_member(:identifier, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location: "uri", location_name: "identifier"))
    ListExtensionVersionsInput.add_member(:version_selector, Shapes::ShapeRef.new(shape: SemanticVersionSelector, location: "querystring", location_name: "versionSelector"))
    ListExtensionVersionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListExtensionVersionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListExtensionVersionsInput.struct_class = Types::ListExtensionVersionsInput

    ListExtensionVersionsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ExtensionSummaries, required: true, location_name: "items"))
    ListExtensionVersionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExtensionVersionsOutput.struct_class = Types::ListExtensionVersionsOutput

    ListExtensionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListExtensionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListExtensionsInput.struct_class = Types::ListExtensionsInput

    ListExtensionsOutput.add_member(:items, Shapes::ShapeRef.new(shape: ExtensionSummaries, required: true, location_name: "items"))
    ListExtensionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListExtensionsOutput.struct_class = Types::ListExtensionsOutput

    ListProfileEntriesInput.add_member(:profile_identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "profileIdentifier"))
    ListProfileEntriesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListProfileEntriesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListProfileEntriesInput.struct_class = Types::ListProfileEntriesInput

    ListProfileEntriesOutput.add_member(:items, Shapes::ShapeRef.new(shape: ProfileEntrySummaries, required: true, location_name: "items"))
    ListProfileEntriesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListProfileEntriesOutput.struct_class = Types::ListProfileEntriesOutput

    ListProfilesInput.add_member(:name, Shapes::ShapeRef.new(shape: String_1_32, location: "querystring", location_name: "name"))
    ListProfilesInput.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListProfilesInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListProfilesInput.struct_class = Types::ListProfilesInput

    ListProfilesOutput.add_member(:items, Shapes::ShapeRef.new(shape: ProfileSummaries, required: true, location_name: "items"))
    ListProfilesOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListProfilesOutput.struct_class = Types::ListProfilesOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    ListTagsForResourceInput.struct_class = Types::ListTagsForResourceInput

    ListTagsForResourceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    ListTagsForResourceOutput.struct_class = Types::ListTagsForResourceOutput

    MapServiceToOperationList.key = Shapes::ShapeRef.new(shape: String_1_32)
    MapServiceToOperationList.value = Shapes::ShapeRef.new(shape: OperationList)

    OperationList.member = Shapes::ShapeRef.new(shape: String_1_128)

    PathList.member = Shapes::ShapeRef.new(shape: String_1_255)

    ProfileEntrySummaries.member = Shapes::ShapeRef.new(shape: ProfileEntrySummary)

    ProfileEntrySummary.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    ProfileEntrySummary.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    ProfileEntrySummary.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileEntryArn, required: true, location_name: "arn"))
    ProfileEntrySummary.add_member(:profile_id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "profileId"))
    ProfileEntrySummary.add_member(:profile_name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "profileName"))
    ProfileEntrySummary.add_member(:extension_id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "extensionId"))
    ProfileEntrySummary.add_member(:extension_display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "extensionDisplayName"))
    ProfileEntrySummary.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    ProfileEntrySummary.add_member(:resolved_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "resolvedVersion"))
    ProfileEntrySummary.add_member(:latest_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "latestVersion"))
    ProfileEntrySummary.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    ProfileEntrySummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    ProfileEntrySummary.struct_class = Types::ProfileEntrySummary

    ProfileSummaries.member = Shapes::ShapeRef.new(shape: ProfileSummary)

    ProfileSummary.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    ProfileSummary.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    ProfileSummary.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "arn"))
    ProfileSummary.add_member(:entry_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "entryCount"))
    ProfileSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    ProfileSummary.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    ProfileSummary.struct_class = Types::ProfileSummary

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ResourceNotFoundException.add_member(:identifier, Shapes::ShapeRef.new(shape: String, location_name: "identifier"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    ResourceStateConflict.add_member(:state, Shapes::ShapeRef.new(shape: String, location_name: "state"))
    ResourceStateConflict.add_member(:problem, Shapes::ShapeRef.new(shape: String, location_name: "problem"))
    ResourceStateConflict.struct_class = Types::ResourceStateConflict

    RuntimeCredentials.struct_class = Types::RuntimeCredentials

    SecretKey.add_member(:literal, Shapes::ShapeRef.new(shape: SecretLiteral, location_name: "literal"))
    SecretKey.add_member(:reference, Shapes::ShapeRef.new(shape: SecretReference, location_name: "reference"))
    SecretKey.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SecretKey.add_member_subclass(:literal, Types::SecretKey::Literal)
    SecretKey.add_member_subclass(:reference, Types::SecretKey::Reference)
    SecretKey.add_member_subclass(:unknown, Types::SecretKey::Unknown)
    SecretKey.struct_class = Types::SecretKey

    SemanticError.add_member(:problem, Shapes::ShapeRef.new(shape: String, required: true, location_name: "problem"))
    SemanticError.add_member(:item, Shapes::ShapeRef.new(shape: String, location_name: "item"))
    SemanticError.add_member(:value, Shapes::ShapeRef.new(shape: String, location_name: "value"))
    SemanticError.struct_class = Types::SemanticError

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: String, location_name: "resourceType"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: String, location_name: "resourceId"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: String, location_name: "serviceCode"))
    ServiceQuotaExceededException.add_member(:quota_code, Shapes::ShapeRef.new(shape: String, location_name: "quotaCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    Setting.add_member(:id, Shapes::ShapeRef.new(shape: ConfigurationId, required: true, location_name: "id"))
    Setting.add_member(:display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "displayName"))
    Setting.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, required: true, location_name: "description"))
    Setting.add_member(:required, Shapes::ShapeRef.new(shape: Boolean, location_name: "required"))
    Setting.add_member(:active_when, Shapes::ShapeRef.new(shape: String_1_256, location_name: "activeWhen"))
    Setting.add_member(:definition, Shapes::ShapeRef.new(shape: SettingDefinition, required: true, location_name: "definition"))
    Setting.struct_class = Types::Setting

    SettingDefinition.add_member(:string, Shapes::ShapeRef.new(shape: StringSetting, location_name: "string"))
    SettingDefinition.add_member(:integer, Shapes::ShapeRef.new(shape: IntegerSetting, location_name: "integer"))
    SettingDefinition.add_member(:float, Shapes::ShapeRef.new(shape: FloatSetting, location_name: "float"))
    SettingDefinition.add_member(:boolean, Shapes::ShapeRef.new(shape: BooleanSetting, location_name: "boolean"))
    SettingDefinition.add_member(:array, Shapes::ShapeRef.new(shape: ArraySetting, location_name: "array"))
    SettingDefinition.add_member(:group, Shapes::ShapeRef.new(shape: GroupSetting, location_name: "group"))
    SettingDefinition.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SettingDefinition.add_member_subclass(:string, Types::SettingDefinition::String)
    SettingDefinition.add_member_subclass(:integer, Types::SettingDefinition::Integer)
    SettingDefinition.add_member_subclass(:float, Types::SettingDefinition::Float)
    SettingDefinition.add_member_subclass(:boolean, Types::SettingDefinition::Boolean)
    SettingDefinition.add_member_subclass(:array, Types::SettingDefinition::Array)
    SettingDefinition.add_member_subclass(:group, Types::SettingDefinition::Group)
    SettingDefinition.add_member_subclass(:unknown, Types::SettingDefinition::Unknown)
    SettingDefinition.struct_class = Types::SettingDefinition

    SettingList.member = Shapes::ShapeRef.new(shape: Setting)

    StringEnumList.member = Shapes::ShapeRef.new(shape: String_1_16)

    StringSetting.add_member(:default, Shapes::ShapeRef.new(shape: String_1_256, location_name: "default"))
    StringSetting.add_member(:format, Shapes::ShapeRef.new(shape: FormatType, location_name: "format"))
    StringSetting.add_member(:pattern, Shapes::ShapeRef.new(shape: String_1_256, location_name: "pattern"))
    StringSetting.add_member(:enum, Shapes::ShapeRef.new(shape: StringEnumList, location_name: "enum"))
    StringSetting.add_member(:min_length, Shapes::ShapeRef.new(shape: NonNegativeInteger, location_name: "minLength"))
    StringSetting.add_member(:max_length, Shapes::ShapeRef.new(shape: NonNegativeInteger, location_name: "maxLength"))
    StringSetting.struct_class = Types::StringSetting

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: Arn, required: true, location: "uri", location_name: "resourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput

    UpdateProfileEntryInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    UpdateProfileEntryInput.add_member(:profile_identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "profileIdentifier"))
    UpdateProfileEntryInput.add_member(:name, Shapes::ShapeRef.new(shape: Name, location_name: "name"))
    UpdateProfileEntryInput.add_member(:description, Shapes::ShapeRef.new(shape: ClearableDescription_256, location_name: "description"))
    UpdateProfileEntryInput.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceOptionsMap, location_name: "interfaces"))
    UpdateProfileEntryInput.add_member(:execution_role, Shapes::ShapeRef.new(shape: ClearableRoleArn, location_name: "executionRole"))
    UpdateProfileEntryInput.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    UpdateProfileEntryInput.add_member(:settings, Shapes::ShapeRef.new(shape: Settings, location_name: "settings"))
    UpdateProfileEntryInput.add_member(:approve, Shapes::ShapeRef.new(shape: CapabilityPathList, location_name: "approve"))
    UpdateProfileEntryInput.struct_class = Types::UpdateProfileEntryInput

    UpdateProfileEntryOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    UpdateProfileEntryOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    UpdateProfileEntryOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileEntryArn, required: true, location_name: "arn"))
    UpdateProfileEntryOutput.add_member(:profile_id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "profileId"))
    UpdateProfileEntryOutput.add_member(:profile_name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "profileName"))
    UpdateProfileEntryOutput.add_member(:extension_id, Shapes::ShapeRef.new(shape: ExtensionId, required: true, location_name: "extensionId"))
    UpdateProfileEntryOutput.add_member(:extension_display_name, Shapes::ShapeRef.new(shape: DisplayName, required: true, location_name: "extensionDisplayName"))
    UpdateProfileEntryOutput.add_member(:version_policy, Shapes::ShapeRef.new(shape: VersionPolicy, location_name: "versionPolicy"))
    UpdateProfileEntryOutput.add_member(:resolved_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "resolvedVersion"))
    UpdateProfileEntryOutput.add_member(:latest_version, Shapes::ShapeRef.new(shape: SemanticVersion, location_name: "latestVersion"))
    UpdateProfileEntryOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    UpdateProfileEntryOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    UpdateProfileEntryOutput.add_member(:execution_role, Shapes::ShapeRef.new(shape: RoleArn, location_name: "executionRole"))
    UpdateProfileEntryOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    UpdateProfileEntryOutput.add_member(:effective_settings, Shapes::ShapeRef.new(shape: Settings, location_name: "effectiveSettings"))
    UpdateProfileEntryOutput.add_member(:approved_capabilities, Shapes::ShapeRef.new(shape: ApprovedCapabilities, location_name: "approvedCapabilities"))
    UpdateProfileEntryOutput.add_member(:inherited, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "inherited"))
    UpdateProfileEntryOutput.add_member(:interfaces, Shapes::ShapeRef.new(shape: InterfaceOptionsMap, location_name: "interfaces"))
    UpdateProfileEntryOutput.struct_class = Types::UpdateProfileEntryOutput

    UpdateProfileInput.add_member(:identifier, Shapes::ShapeRef.new(shape: Identifier, required: true, location: "uri", location_name: "identifier"))
    UpdateProfileInput.add_member(:name, Shapes::ShapeRef.new(shape: Name, location_name: "name"))
    UpdateProfileInput.add_member(:description, Shapes::ShapeRef.new(shape: ClearableDescription_256, location_name: "description"))
    UpdateProfileInput.add_member(:extension_defaults, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "extensionDefaults"))
    UpdateProfileInput.struct_class = Types::UpdateProfileInput

    UpdateProfileOutput.add_member(:id, Shapes::ShapeRef.new(shape: Id, required: true, location_name: "id"))
    UpdateProfileOutput.add_member(:name, Shapes::ShapeRef.new(shape: Name, required: true, location_name: "name"))
    UpdateProfileOutput.add_member(:arn, Shapes::ShapeRef.new(shape: ProfileArn, required: true, location_name: "arn"))
    UpdateProfileOutput.add_member(:entry_count, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "entryCount"))
    UpdateProfileOutput.add_member(:created_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "createdAt"))
    UpdateProfileOutput.add_member(:updated_at, Shapes::ShapeRef.new(shape: IsoTimestamp, required: true, location_name: "updatedAt"))
    UpdateProfileOutput.add_member(:description, Shapes::ShapeRef.new(shape: Description_256, location_name: "description"))
    UpdateProfileOutput.add_member(:extension_defaults, Shapes::ShapeRef.new(shape: ExtensionDefaults, location_name: "extensionDefaults"))
    UpdateProfileOutput.struct_class = Types::UpdateProfileOutput

    ValidationError.add_member(:field_constraint, Shapes::ShapeRef.new(shape: FieldConstraint, location_name: "fieldConstraint"))
    ValidationError.add_member(:semantic_error, Shapes::ShapeRef.new(shape: SemanticError, location_name: "semanticError"))
    ValidationError.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    ValidationError.add_member_subclass(:field_constraint, Types::ValidationError::FieldConstraint)
    ValidationError.add_member_subclass(:semantic_error, Types::ValidationError::SemanticError)
    ValidationError.add_member_subclass(:unknown, Types::ValidationError::Unknown)
    ValidationError.struct_class = Types::ValidationError

    ValidationErrors.member = Shapes::ShapeRef.new(shape: ValidationError)

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, required: true, location_name: "reason"))
    ValidationException.add_member(:errors, Shapes::ShapeRef.new(shape: ValidationErrors, location_name: "errors"))
    ValidationException.struct_class = Types::ValidationException

    VersionPolicy.add_member(:update_strategy, Shapes::ShapeRef.new(shape: UpdateStrategy, location_name: "updateStrategy"))
    VersionPolicy.add_member(:version_selector, Shapes::ShapeRef.new(shape: SemanticVersionSelector, location_name: "versionSelector"))
    VersionPolicy.struct_class = Types::VersionPolicy


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-11-29"

      api.metadata = {
        "apiVersion" => "2026-11-29",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "cloudextensions",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Cloud Extensions",
        "serviceId" => "CloudExtensions",
        "signatureVersion" => "v4",
        "signingName" => "cloudextensions",
        "uid" => "cloudextensions-2026-11-29",
      }

      api.add_operation(:create_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateProfile"
        o.http_method = "POST"
        o.http_request_uri = "/profiles"
        o.input = Shapes::ShapeRef.new(shape: CreateProfileInput)
        o.output = Shapes::ShapeRef.new(shape: CreateProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:create_profile_entry, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateProfileEntry"
        o.http_method = "POST"
        o.http_request_uri = "/profiles/{profileIdentifier}/entries"
        o.input = Shapes::ShapeRef.new(shape: CreateProfileEntryInput)
        o.output = Shapes::ShapeRef.new(shape: CreateProfileEntryOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteProfile"
        o.http_method = "DELETE"
        o.http_request_uri = "/profiles/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: DeleteProfileInput)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:delete_profile_entry, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteProfileEntry"
        o.http_method = "DELETE"
        o.http_request_uri = "/profiles/{profileIdentifier}/entries/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: DeleteProfileEntryInput)
        o.output = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_extension, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetExtension"
        o.http_method = "GET"
        o.http_request_uri = "/extensions/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: GetExtensionInput)
        o.output = Shapes::ShapeRef.new(shape: GetExtensionOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetProfile"
        o.http_method = "GET"
        o.http_request_uri = "/profiles/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: GetProfileInput)
        o.output = Shapes::ShapeRef.new(shape: GetProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:get_profile_entry, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetProfileEntry"
        o.http_method = "GET"
        o.http_request_uri = "/profiles/{profileIdentifier}/entries/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: GetProfileEntryInput)
        o.output = Shapes::ShapeRef.new(shape: GetProfileEntryOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:list_extension_versions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListExtensionVersions"
        o.http_method = "GET"
        o.http_request_uri = "/extensions/{identifier}/versions"
        o.input = Shapes::ShapeRef.new(shape: ListExtensionVersionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListExtensionVersionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_extensions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListExtensions"
        o.http_method = "GET"
        o.http_request_uri = "/extensions"
        o.input = Shapes::ShapeRef.new(shape: ListExtensionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListExtensionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_profile_entries, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListProfileEntries"
        o.http_method = "GET"
        o.http_request_uri = "/profiles/{profileIdentifier}/entries"
        o.input = Shapes::ShapeRef.new(shape: ListProfileEntriesInput)
        o.output = Shapes::ShapeRef.new(shape: ListProfileEntriesOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_profiles, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListProfiles"
        o.http_method = "GET"
        o.http_request_uri = "/profiles"
        o.input = Shapes::ShapeRef.new(shape: ListProfilesInput)
        o.output = Shapes::ShapeRef.new(shape: ListProfilesOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "GET"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_profile, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateProfile"
        o.http_method = "PATCH"
        o.http_request_uri = "/profiles/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: UpdateProfileInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateProfileOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)

      api.add_operation(:update_profile_entry, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateProfileEntry"
        o.http_method = "PATCH"
        o.http_request_uri = "/profiles/{profileIdentifier}/entries/{identifier}"
        o.input = Shapes::ShapeRef.new(shape: UpdateProfileEntryInput)
        o.output = Shapes::ShapeRef.new(shape: UpdateProfileEntryOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
      end)
    end

  end
end
