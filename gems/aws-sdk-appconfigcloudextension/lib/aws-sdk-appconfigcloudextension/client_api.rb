# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::AppConfigCloudExtension
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessDeniedReason = Shapes::StringShape.new(name: 'AccessDeniedReason')
    AllowedValues = Shapes::ListShape.new(name: 'AllowedValues')
    BadGatewayException = Shapes::StructureShape.new(name: 'BadGatewayException')
    BadGatewayReason = Shapes::StringShape.new(name: 'BadGatewayReason')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    ConfigurationContent = Shapes::BlobShape.new(name: 'ConfigurationContent')
    ConfigurationIdentifier = Shapes::StringShape.new(name: 'ConfigurationIdentifier')
    Constraint = Shapes::UnionShape.new(name: 'Constraint')
    Double = Shapes::FloatShape.new(name: 'Double')
    EnumConstraint = Shapes::StructureShape.new(name: 'EnumConstraint')
    FieldConstraint = Shapes::StructureShape.new(name: 'FieldConstraint')
    FlagAttributeKey = Shapes::StringShape.new(name: 'FlagAttributeKey')
    FlagAttributeNumberList = Shapes::ListShape.new(name: 'FlagAttributeNumberList')
    FlagAttributeStringList = Shapes::ListShape.new(name: 'FlagAttributeStringList')
    FlagAttributeValue = Shapes::UnionShape.new(name: 'FlagAttributeValue')
    FlagAttributes = Shapes::MapShape.new(name: 'FlagAttributes')
    FlagKey = Shapes::StringShape.new(name: 'FlagKey')
    GetConfigurationRequest = Shapes::StructureShape.new(name: 'GetConfigurationRequest')
    GetConfigurationResponse = Shapes::StructureShape.new(name: 'GetConfigurationResponse')
    GetFlagRequest = Shapes::StructureShape.new(name: 'GetFlagRequest')
    GetFlagResponse = Shapes::StructureShape.new(name: 'GetFlagResponse')
    Identifier = Shapes::StringShape.new(name: 'Identifier')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    LengthConstraint = Shapes::StructureShape.new(name: 'LengthConstraint')
    Long = Shapes::IntegerShape.new(name: 'Long')
    LoopDetectedException = Shapes::StructureShape.new(name: 'LoopDetectedException')
    PatternConstraint = Shapes::StructureShape.new(name: 'PatternConstraint')
    RangeConstraint = Shapes::StructureShape.new(name: 'RangeConstraint')
    RequestContext = Shapes::MapShape.new(name: 'RequestContext')
    RequestContextKey = Shapes::StringShape.new(name: 'RequestContextKey')
    RequestContextValue = Shapes::StringShape.new(name: 'RequestContextValue')
    RequestEntityTooLargeException = Shapes::StructureShape.new(name: 'RequestEntityTooLargeException')
    SemanticError = Shapes::StructureShape.new(name: 'SemanticError')
    ServiceUnavailableException = Shapes::StructureShape.new(name: 'ServiceUnavailableException')
    ServiceUnavailableReason = Shapes::StringShape.new(name: 'ServiceUnavailableReason')
    String = Shapes::StringShape.new(name: 'String')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    ThrottlingReason = Shapes::StringShape.new(name: 'ThrottlingReason')
    TypeConstraint = Shapes::StructureShape.new(name: 'TypeConstraint')
    UpgradeRequiredException = Shapes::StructureShape.new(name: 'UpgradeRequiredException')
    UpgradeRequiredReason = Shapes::StringShape.new(name: 'UpgradeRequiredReason')
    ValidationError = Shapes::UnionShape.new(name: 'ValidationError')
    ValidationErrors = Shapes::ListShape.new(name: 'ValidationErrors')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.add_member(:reason, Shapes::ShapeRef.new(shape: AccessDeniedReason, required: true, location_name: "reason"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AllowedValues.member = Shapes::ShapeRef.new(shape: String)

    BadGatewayException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    BadGatewayException.add_member(:reason, Shapes::ShapeRef.new(shape: BadGatewayReason, required: true, location_name: "reason"))
    BadGatewayException.add_member(:extension, Shapes::ShapeRef.new(shape: String, location_name: "extension"))
    BadGatewayException.add_member(:version, Shapes::ShapeRef.new(shape: String, location_name: "version"))
    BadGatewayException.struct_class = Types::BadGatewayException

    Constraint.add_member(:required, Shapes::ShapeRef.new(shape: Boolean, location_name: "required"))
    Constraint.add_member(:type, Shapes::ShapeRef.new(shape: TypeConstraint, location_name: "type"))
    Constraint.add_member(:length, Shapes::ShapeRef.new(shape: LengthConstraint, location_name: "length"))
    Constraint.add_member(:range, Shapes::ShapeRef.new(shape: RangeConstraint, location_name: "range"))
    Constraint.add_member(:pattern, Shapes::ShapeRef.new(shape: PatternConstraint, location_name: "pattern"))
    Constraint.add_member(:enum, Shapes::ShapeRef.new(shape: EnumConstraint, location_name: "enum"))
    Constraint.add_member(:union, Shapes::ShapeRef.new(shape: Boolean, location_name: "union"))
    Constraint.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    Constraint.add_member_subclass(:required, Types::Constraint::Required)
    Constraint.add_member_subclass(:type, Types::Constraint::Type)
    Constraint.add_member_subclass(:length, Types::Constraint::Length)
    Constraint.add_member_subclass(:range, Types::Constraint::Range)
    Constraint.add_member_subclass(:pattern, Types::Constraint::Pattern)
    Constraint.add_member_subclass(:enum, Types::Constraint::Enum)
    Constraint.add_member_subclass(:union, Types::Constraint::Union)
    Constraint.add_member_subclass(:unknown, Types::Constraint::Unknown)
    Constraint.struct_class = Types::Constraint

    EnumConstraint.add_member(:allowed, Shapes::ShapeRef.new(shape: AllowedValues, required: true, location_name: "allowed"))
    EnumConstraint.struct_class = Types::EnumConstraint

    FieldConstraint.add_member(:field, Shapes::ShapeRef.new(shape: String, required: true, location_name: "field"))
    FieldConstraint.add_member(:value, Shapes::ShapeRef.new(shape: String, location_name: "value"))
    FieldConstraint.add_member(:constraint, Shapes::ShapeRef.new(shape: Constraint, required: true, location_name: "constraint"))
    FieldConstraint.struct_class = Types::FieldConstraint

    FlagAttributeNumberList.member = Shapes::ShapeRef.new(shape: Double)

    FlagAttributeStringList.member = Shapes::ShapeRef.new(shape: String)

    FlagAttributeValue.add_member(:string, Shapes::ShapeRef.new(shape: String, location_name: "string"))
    FlagAttributeValue.add_member(:number, Shapes::ShapeRef.new(shape: Double, location_name: "number"))
    FlagAttributeValue.add_member(:boolean, Shapes::ShapeRef.new(shape: Boolean, location_name: "boolean"))
    FlagAttributeValue.add_member(:string_list, Shapes::ShapeRef.new(shape: FlagAttributeStringList, location_name: "stringList"))
    FlagAttributeValue.add_member(:number_list, Shapes::ShapeRef.new(shape: FlagAttributeNumberList, location_name: "numberList"))
    FlagAttributeValue.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    FlagAttributeValue.add_member_subclass(:string, Types::FlagAttributeValue::String)
    FlagAttributeValue.add_member_subclass(:number, Types::FlagAttributeValue::Number)
    FlagAttributeValue.add_member_subclass(:boolean, Types::FlagAttributeValue::Boolean)
    FlagAttributeValue.add_member_subclass(:string_list, Types::FlagAttributeValue::StringList)
    FlagAttributeValue.add_member_subclass(:number_list, Types::FlagAttributeValue::NumberList)
    FlagAttributeValue.add_member_subclass(:unknown, Types::FlagAttributeValue::Unknown)
    FlagAttributeValue.struct_class = Types::FlagAttributeValue

    FlagAttributes.key = Shapes::ShapeRef.new(shape: FlagAttributeKey)
    FlagAttributes.value = Shapes::ShapeRef.new(shape: FlagAttributeValue)

    GetConfigurationRequest.add_member(:application, Shapes::ShapeRef.new(shape: Identifier, required: true, location_name: "application"))
    GetConfigurationRequest.add_member(:environment, Shapes::ShapeRef.new(shape: Identifier, required: true, location_name: "environment"))
    GetConfigurationRequest.add_member(:configuration, Shapes::ShapeRef.new(shape: ConfigurationIdentifier, required: true, location_name: "configuration"))
    GetConfigurationRequest.struct_class = Types::GetConfigurationRequest

    GetConfigurationResponse.add_member(:content, Shapes::ShapeRef.new(shape: ConfigurationContent, required: true, location_name: "content"))
    GetConfigurationResponse.add_member(:content_type, Shapes::ShapeRef.new(shape: String, required: true, location_name: "contentType"))
    GetConfigurationResponse.add_member(:revision, Shapes::ShapeRef.new(shape: String, required: true, location_name: "revision"))
    GetConfigurationResponse.add_member(:version_label, Shapes::ShapeRef.new(shape: String, location_name: "versionLabel"))
    GetConfigurationResponse.struct_class = Types::GetConfigurationResponse

    GetFlagRequest.add_member(:application, Shapes::ShapeRef.new(shape: Identifier, required: true, location_name: "application"))
    GetFlagRequest.add_member(:environment, Shapes::ShapeRef.new(shape: Identifier, required: true, location_name: "environment"))
    GetFlagRequest.add_member(:configuration, Shapes::ShapeRef.new(shape: ConfigurationIdentifier, required: true, location_name: "configuration"))
    GetFlagRequest.add_member(:flag, Shapes::ShapeRef.new(shape: FlagKey, required: true, location_name: "flag"))
    GetFlagRequest.add_member(:context, Shapes::ShapeRef.new(shape: RequestContext, location_name: "context"))
    GetFlagRequest.struct_class = Types::GetFlagRequest

    GetFlagResponse.add_member(:enabled, Shapes::ShapeRef.new(shape: Boolean, required: true, location_name: "enabled"))
    GetFlagResponse.add_member(:variant, Shapes::ShapeRef.new(shape: String, location_name: "variant"))
    GetFlagResponse.add_member(:attributes, Shapes::ShapeRef.new(shape: FlagAttributes, location_name: "attributes"))
    GetFlagResponse.struct_class = Types::GetFlagResponse

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    LengthConstraint.add_member(:min, Shapes::ShapeRef.new(shape: Long, location_name: "min"))
    LengthConstraint.add_member(:max, Shapes::ShapeRef.new(shape: Long, location_name: "max"))
    LengthConstraint.add_member(:tested, Shapes::ShapeRef.new(shape: Long, required: true, location_name: "tested"))
    LengthConstraint.struct_class = Types::LengthConstraint

    LoopDetectedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    LoopDetectedException.struct_class = Types::LoopDetectedException

    PatternConstraint.add_member(:pattern, Shapes::ShapeRef.new(shape: String, required: true, location_name: "pattern"))
    PatternConstraint.struct_class = Types::PatternConstraint

    RangeConstraint.add_member(:min, Shapes::ShapeRef.new(shape: Double, location_name: "min"))
    RangeConstraint.add_member(:max, Shapes::ShapeRef.new(shape: Double, location_name: "max"))
    RangeConstraint.struct_class = Types::RangeConstraint

    RequestContext.key = Shapes::ShapeRef.new(shape: RequestContextKey)
    RequestContext.value = Shapes::ShapeRef.new(shape: RequestContextValue)

    RequestEntityTooLargeException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    RequestEntityTooLargeException.struct_class = Types::RequestEntityTooLargeException

    SemanticError.add_member(:problem, Shapes::ShapeRef.new(shape: String, required: true, location_name: "problem"))
    SemanticError.add_member(:item, Shapes::ShapeRef.new(shape: String, location_name: "item"))
    SemanticError.add_member(:value, Shapes::ShapeRef.new(shape: String, location_name: "value"))
    SemanticError.struct_class = Types::SemanticError

    ServiceUnavailableException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ServiceUnavailableException.add_member(:reason, Shapes::ShapeRef.new(shape: ServiceUnavailableReason, required: true, location_name: "reason"))
    ServiceUnavailableException.add_member(:extension, Shapes::ShapeRef.new(shape: String, location_name: "extension"))
    ServiceUnavailableException.struct_class = Types::ServiceUnavailableException

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:reason, Shapes::ShapeRef.new(shape: ThrottlingReason, required: true, location_name: "reason"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "retryAfterSeconds"))
    ThrottlingException.add_member(:extension, Shapes::ShapeRef.new(shape: String, required: true, location_name: "extension"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TypeConstraint.add_member(:expected, Shapes::ShapeRef.new(shape: String, required: true, location_name: "expected"))
    TypeConstraint.struct_class = Types::TypeConstraint

    UpgradeRequiredException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    UpgradeRequiredException.add_member(:reason, Shapes::ShapeRef.new(shape: UpgradeRequiredReason, required: true, location_name: "reason"))
    UpgradeRequiredException.add_member(:extension, Shapes::ShapeRef.new(shape: String, required: true, location_name: "extension"))
    UpgradeRequiredException.add_member(:version, Shapes::ShapeRef.new(shape: String, required: true, location_name: "version"))
    UpgradeRequiredException.struct_class = Types::UpgradeRequiredException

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


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2024-10-09"

      api.metadata = {
        "apiVersion" => "2024-10-09",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "appconfigcloudextension",
        "jsonVersion" => "1.1",
        "protocol" => "json",
        "protocols" => ["json"],
        "serviceFullName" => "AWS AppConfig Cloud Extension",
        "serviceId" => "AppConfigCloudExtension",
        "signatureVersion" => "v4",
        "signingName" => "appconfig",
        "targetPrefix" => "AppConfig",
        "uid" => "appconfigcloudextension-2024-10-09",
      }

      api.add_operation(:get_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConfiguration"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: RequestEntityTooLargeException)
        o.errors << Shapes::ShapeRef.new(shape: BadGatewayException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UpgradeRequiredException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: LoopDetectedException)
      end)

      api.add_operation(:get_flag, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetFlag"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: GetFlagRequest)
        o.output = Shapes::ShapeRef.new(shape: GetFlagResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceUnavailableException)
        o.errors << Shapes::ShapeRef.new(shape: RequestEntityTooLargeException)
        o.errors << Shapes::ShapeRef.new(shape: BadGatewayException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UpgradeRequiredException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: LoopDetectedException)
      end)
    end

  end
end
