# frozen_string_literal: true

# This is generated code!

module Aws::SageMakerRuntimeHTTP2
  # This module contains a schema composed of shapes used by the client.
  module Schema

    InputValidationError = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#InputValidationError", name: "InputValidationError", traits: {"smithy.api#error" => "client", "smithy.api#httpError" => 400})
    InternalServerError = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#InternalServerError", name: "InternalServerError", traits: {"smithy.api#error" => "server", "smithy.api#httpError" => 500})
    InternalStreamFailure = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#InternalStreamFailure", name: "InternalStreamFailure", traits: {"smithy.api#error" => "server"})
    InvokeEndpointWithBidirectionalStreamInput = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#InvokeEndpointWithBidirectionalStreamInput", name: "InvokeEndpointWithBidirectionalStreamInput")
    InvokeEndpointWithBidirectionalStreamOutput = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#InvokeEndpointWithBidirectionalStreamOutput", name: "InvokeEndpointWithBidirectionalStreamOutput")
    ModelError = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#ModelError", name: "ModelError", traits: {"smithy.api#error" => "client", "smithy.api#httpError" => 424})
    ModelStreamError = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#ModelStreamError", name: "ModelStreamError", traits: {"smithy.api#error" => "client"})
    RequestPayloadPart = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#RequestPayloadPart", name: "RequestPayloadPart")
    RequestStreamEvent = ::Smithy::Schema::Shapes::UnionShape.new(id: "com.amazonaws.sagemakerruntimehttp2#RequestStreamEvent", name: "RequestStreamEvent", traits: {"smithy.api#streaming" => {}})
    ResponsePayloadPart = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#ResponsePayloadPart", name: "ResponsePayloadPart")
    ResponseStreamEvent = ::Smithy::Schema::Shapes::UnionShape.new(id: "com.amazonaws.sagemakerruntimehttp2#ResponseStreamEvent", name: "ResponseStreamEvent", traits: {"smithy.api#streaming" => {}})
    SensitiveBlob = ::Smithy::Schema::Shapes::BlobShape.new(id: "com.amazonaws.sagemakerruntimehttp2#SensitiveBlob", name: "SensitiveBlob", traits: {"smithy.api#sensitive" => {}})
    ServiceUnavailableError = ::Smithy::Schema::Shapes::StructureShape.new(id: "com.amazonaws.sagemakerruntimehttp2#ServiceUnavailableError", name: "ServiceUnavailableError", traits: {"smithy.api#error" => "server", "smithy.api#httpError" => 503})

    InputValidationError.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    InputValidationError.add_member(:error_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ErrorCode"))
    InputValidationError.type = Types::InputValidationError
    InternalServerError.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    InternalServerError.add_member(:error_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ErrorCode"))
    InternalServerError.type = Types::InternalServerError
    InternalStreamFailure.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    InternalStreamFailure.type = Types::InternalStreamFailure
    InvokeEndpointWithBidirectionalStreamInput.add_member(:endpoint_name, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "EndpointName", traits: {"smithy.api#httpLabel" => {}, "smithy.api#length" => {"max" => 63}, "smithy.api#pattern" => "^[a-zA-Z0-9](-*[a-zA-Z0-9])*", "smithy.api#required" => {}}))
    InvokeEndpointWithBidirectionalStreamInput.add_member(:body, ::Smithy::Schema::Shapes::MemberShape.new(target: RequestStreamEvent, name: "Body", traits: {"smithy.api#httpPayload" => {}, "smithy.api#required" => {}}))
    InvokeEndpointWithBidirectionalStreamInput.add_member(:target_variant, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "TargetVariant", traits: {"smithy.api#httpHeader" => "X-Amzn-SageMaker-Target-Variant", "smithy.api#length" => {"max" => 63}, "smithy.api#pattern" => "^[a-zA-Z0-9](-*[a-zA-Z0-9])*"}))
    InvokeEndpointWithBidirectionalStreamInput.add_member(:model_invocation_path, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ModelInvocationPath", traits: {"smithy.api#httpHeader" => "X-Amzn-SageMaker-Model-Invocation-Path", "smithy.api#length" => {"max" => 100}, "smithy.api#pattern" => "^[A-Za-z0-9\\-._]+(?:/[A-Za-z0-9\\-._]+)*$"}))
    InvokeEndpointWithBidirectionalStreamInput.add_member(:model_query_string, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ModelQueryString", traits: {"smithy.api#httpHeader" => "X-Amzn-SageMaker-Model-Query-String", "smithy.api#length" => {"max" => 2048}, "smithy.api#pattern" => "^[a-zA-Z0-9][A-Za-z0-9_-]*=(?:[A-Za-z0-9._~\\-]|%[0-9A-Fa-f]{2})+(?:&[a-zA-Z0-9][A-Za-z0-9_-]*=(?:[A-Za-z0-9._~\\-]|%[0-9A-Fa-f]{2})+)*$"}))
    InvokeEndpointWithBidirectionalStreamInput[:http_payload] = :body
    InvokeEndpointWithBidirectionalStreamInput[:http_payload_member] = InvokeEndpointWithBidirectionalStreamInput.member(:body)
    InvokeEndpointWithBidirectionalStreamInput.type = Types::InvokeEndpointWithBidirectionalStreamInput
    InvokeEndpointWithBidirectionalStreamOutput.add_member(:body, ::Smithy::Schema::Shapes::MemberShape.new(target: ResponseStreamEvent, name: "Body", traits: {"smithy.api#httpPayload" => {}, "smithy.api#required" => {}}))
    InvokeEndpointWithBidirectionalStreamOutput.add_member(:invoked_production_variant, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "InvokedProductionVariant", traits: {"smithy.api#httpHeader" => "X-Amzn-Invoked-Production-Variant", "smithy.api#length" => {"max" => 1024}, "smithy.api#pattern" => "\\p{ASCII}*"}))
    InvokeEndpointWithBidirectionalStreamOutput[:http_payload] = :body
    InvokeEndpointWithBidirectionalStreamOutput[:http_payload_member] = InvokeEndpointWithBidirectionalStreamOutput.member(:body)
    InvokeEndpointWithBidirectionalStreamOutput.type = Types::InvokeEndpointWithBidirectionalStreamOutput
    ModelError.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    ModelError.add_member(:original_status_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::Integer, name: "OriginalStatusCode"))
    ModelError.add_member(:original_message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "OriginalMessage"))
    ModelError.add_member(:log_stream_arn, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "LogStreamArn"))
    ModelError.add_member(:error_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ErrorCode"))
    ModelError.type = Types::ModelError
    ModelStreamError.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    ModelStreamError.add_member(:error_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ErrorCode"))
    ModelStreamError.type = Types::ModelStreamError
    RequestPayloadPart.add_member(:bytes, ::Smithy::Schema::Shapes::MemberShape.new(target: SensitiveBlob, name: "Bytes", traits: {"smithy.api#eventPayload" => {}}))
    RequestPayloadPart.add_member(:data_type, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "DataType", traits: {"smithy.api#eventHeader" => {}, "smithy.api#pattern" => "^(UTF8)$|^(BINARY)$"}))
    RequestPayloadPart.add_member(:completion_state, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "CompletionState", traits: {"smithy.api#eventHeader" => {}, "smithy.api#pattern" => "^(PARTIAL)$|^(COMPLETE)$"}))
    RequestPayloadPart.add_member(:p, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "P", traits: {"smithy.api#eventHeader" => {}}))
    RequestPayloadPart.type = Types::RequestPayloadPart
    RequestStreamEvent.add_member(:payload_part, Types::RequestStreamEvent::PayloadPart, ::Smithy::Schema::Shapes::MemberShape.new(target: RequestPayloadPart, name: "PayloadPart"))
    RequestStreamEvent.add_member(:unknown, Types::RequestStreamEvent::Unknown, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::Unit))
    RequestStreamEvent.type = Types::RequestStreamEvent
    ResponsePayloadPart.add_member(:bytes, ::Smithy::Schema::Shapes::MemberShape.new(target: SensitiveBlob, name: "Bytes", traits: {"smithy.api#eventPayload" => {}}))
    ResponsePayloadPart.add_member(:data_type, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "DataType", traits: {"smithy.api#eventHeader" => {}, "smithy.api#pattern" => "^(UTF8)$|^(BINARY)$"}))
    ResponsePayloadPart.add_member(:completion_state, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "CompletionState", traits: {"smithy.api#eventHeader" => {}, "smithy.api#pattern" => "^(PARTIAL)$|^(COMPLETE)$"}))
    ResponsePayloadPart.add_member(:p, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "P", traits: {"smithy.api#eventHeader" => {}}))
    ResponsePayloadPart.type = Types::ResponsePayloadPart
    ResponseStreamEvent.add_member(:payload_part, Types::ResponseStreamEvent::PayloadPart, ::Smithy::Schema::Shapes::MemberShape.new(target: ResponsePayloadPart, name: "PayloadPart"))
    ResponseStreamEvent.add_member(:model_stream_error, Types::ResponseStreamEvent::ModelStreamError, ::Smithy::Schema::Shapes::MemberShape.new(target: ModelStreamError, name: "ModelStreamError"))
    ResponseStreamEvent.add_member(:internal_stream_failure, Types::ResponseStreamEvent::InternalStreamFailure, ::Smithy::Schema::Shapes::MemberShape.new(target: InternalStreamFailure, name: "InternalStreamFailure"))
    ResponseStreamEvent.add_member(:unknown, Types::ResponseStreamEvent::Unknown, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::Unit))
    ResponseStreamEvent.type = Types::ResponseStreamEvent
    ServiceUnavailableError.add_member(:message, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "Message"))
    ServiceUnavailableError.add_member(:error_code, ::Smithy::Schema::Shapes::MemberShape.new(target: ::Smithy::Schema::Shapes::Prelude::String, name: "ErrorCode"))
    ServiceUnavailableError.type = Types::ServiceUnavailableError

    AmazonSageMakerRuntimeHttp2 = ::Smithy::Schema::Shapes::ServiceShape.new do |service|
      service.id = "com.amazonaws.sagemakerruntimehttp2#AmazonSageMakerRuntimeHttp2"
      service.name = "AmazonSageMakerRuntimeHttp2"
      service.version = "2025-10-01"
      service.traits = {"aws.api#service" => {"sdkId" => "SageMaker Runtime HTTP2", "arnNamespace" => "sagemaker", "cloudFormationName" => "SageMakerRuntime", "endpointPrefix" => "runtime.sagemaker"}, "aws.auth#sigv4" => {"name" => "sagemaker"}, "aws.endpoints#standardRegionalEndpoints" => {"partitionSpecialCases" => {"aws" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-cn" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-us-gov" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-iso" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-iso-b" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-iso-f" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}], "aws-eusc" => [{"endpoint" => "https://{service}.{region}.{dnsSuffix}:8443", "fips" => false, "dualStack" => false}, {"endpoint" => "https://{service}.{region}.{dualStackDnsSuffix}:8443", "fips" => false, "dualStack" => true}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dnsSuffix}:8443", "fips" => true, "dualStack" => false}, {"endpoint" => "https://runtime-fips.sagemaker.{region}.{dualStackDnsSuffix}:8443", "fips" => true, "dualStack" => true}]}}, "aws.protocols#restJson1" => {"http" => ["h2"], "eventStreamHttp" => ["h2"]}, "smithy.api#title" => "Amazon SageMaker Runtime HTTP2"}
      service.add_operation(:invoke_endpoint_with_bidirectional_stream, ::Smithy::Schema::Shapes::OperationShape.new do |operation|
        operation.id = "com.amazonaws.sagemakerruntimehttp2#InvokeEndpointWithBidirectionalStream"
        operation.name = "InvokeEndpointWithBidirectionalStream"
        operation.input = InvokeEndpointWithBidirectionalStreamInput
        operation.output = InvokeEndpointWithBidirectionalStreamOutput
        operation.errors << InputValidationError
        operation.errors << InternalServerError
        operation.errors << InternalStreamFailure
        operation.errors << ModelError
        operation.errors << ModelStreamError
        operation.errors << ServiceUnavailableError
        operation.traits = {"smithy.api#http" => {"method" => "POST", "uri" => "/endpoints/{EndpointName}/invocations-bidirectional-stream"}}
      end)
    end

    class << self
      def type_registry
        return @type_registry if @type_registry

        shapes = constants.map { |sym| const_get(sym) }.select { |const| const.is_a?(::Smithy::Schema::Shapes::StructureShape) }
        @type_registry = ::Smithy::Schema::TypeRegistry.new(shapes)
      end
    end
  end
end
