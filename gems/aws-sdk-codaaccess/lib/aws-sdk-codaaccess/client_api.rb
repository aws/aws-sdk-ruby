# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::CODAAccess
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccessGroupArn = Shapes::StringShape.new(name: 'AccessGroupArn')
    CapabilityGrantArn = Shapes::StringShape.new(name: 'CapabilityGrantArn')
    ContextAssertion = Shapes::StringShape.new(name: 'ContextAssertion')
    ContextProviderArn = Shapes::StringShape.new(name: 'ContextProviderArn')
    GrantContext = Shapes::StructureShape.new(name: 'GrantContext')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    IssueGrantContextInput = Shapes::StructureShape.new(name: 'IssueGrantContextInput')
    IssueGrantContextOutput = Shapes::StructureShape.new(name: 'IssueGrantContextOutput')
    IssueGrantContextRequestId = Shapes::StringShape.new(name: 'IssueGrantContextRequestId')
    ProvidedContext = Shapes::StructureShape.new(name: 'ProvidedContext')
    RoleArn = Shapes::StringShape.new(name: 'RoleArn')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    errorMessage = Shapes::StringShape.new(name: 'errorMessage')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    GrantContext.add_member(:role_arn, Shapes::ShapeRef.new(shape: RoleArn, required: true, location_name: "RoleArn"))
    GrantContext.add_member(:provided_context, Shapes::ShapeRef.new(shape: ProvidedContext, required: true, location_name: "ProvidedContext"))
    GrantContext.add_member(:expires_at, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "ExpiresAt"))
    GrantContext.add_member(:request_id, Shapes::ShapeRef.new(shape: IssueGrantContextRequestId, required: true, location_name: "RequestId"))
    GrantContext.struct_class = Types::GrantContext

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    InternalServerException.struct_class = Types::InternalServerException

    IssueGrantContextInput.add_member(:access_group_arn, Shapes::ShapeRef.new(shape: AccessGroupArn, required: true, location_name: "AccessGroupArn"))
    IssueGrantContextInput.add_member(:capability_grant_arn, Shapes::ShapeRef.new(shape: CapabilityGrantArn, required: true, location_name: "CapabilityGrantArn"))
    IssueGrantContextInput.struct_class = Types::IssueGrantContextInput

    IssueGrantContextOutput.add_member(:grant_context, Shapes::ShapeRef.new(shape: GrantContext, required: true, location_name: "GrantContext"))
    IssueGrantContextOutput.struct_class = Types::IssueGrantContextOutput

    ProvidedContext.add_member(:provider_arn, Shapes::ShapeRef.new(shape: ContextProviderArn, required: true, location_name: "ProviderArn"))
    ProvidedContext.add_member(:context_assertion, Shapes::ShapeRef.new(shape: ContextAssertion, required: true, location_name: "ContextAssertion"))
    ProvidedContext.struct_class = Types::ProvidedContext

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: errorMessage, required: true, location_name: "Message"))
    ValidationException.struct_class = Types::ValidationException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-10-07"

      api.metadata = {
        "apiVersion" => "2026-10-07",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "coda-access",
        "jsonVersion" => "1.0",
        "protocol" => "json",
        "protocols" => ["json"],
        "serviceFullName" => "AWS IAM CODA Access",
        "serviceId" => "CODA Access",
        "signatureVersion" => "v4",
        "signingName" => "coda-access",
        "targetPrefix" => "CODAAccess_20261007",
        "uid" => "coda-access-2026-10-07",
      }

      api.add_operation(:issue_grant_context, Seahorse::Model::Operation.new.tap do |o|
        o.name = "IssueGrantContext"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: IssueGrantContextInput)
        o.output = Shapes::ShapeRef.new(shape: IssueGrantContextOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
      end)
    end

  end
end
