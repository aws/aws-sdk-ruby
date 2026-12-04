# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::PartnerCentralAnalytics
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    BadRequestException = Shapes::StructureShape.new(name: 'BadRequestException')
    Catalog = Shapes::StringShape.new(name: 'Catalog')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateDataSubscriptionInput = Shapes::StructureShape.new(name: 'CreateDataSubscriptionInput')
    CreateDataSubscriptionOutput = Shapes::StructureShape.new(name: 'CreateDataSubscriptionOutput')
    DataSubscriptionIdentifier = Shapes::StringShape.new(name: 'DataSubscriptionIdentifier')
    DataSubscriptionSummary = Shapes::StructureShape.new(name: 'DataSubscriptionSummary')
    DataSubscriptionSummaryList = Shapes::ListShape.new(name: 'DataSubscriptionSummaryList')
    DatasetName = Shapes::StringShape.new(name: 'DatasetName')
    DeleteDataSubscriptionInput = Shapes::StructureShape.new(name: 'DeleteDataSubscriptionInput')
    DeleteDataSubscriptionOutput = Shapes::StructureShape.new(name: 'DeleteDataSubscriptionOutput')
    DeliveryMethod = Shapes::StringShape.new(name: 'DeliveryMethod')
    DeliveryState = Shapes::StringShape.new(name: 'DeliveryState')
    DeliveryStateMessage = Shapes::StringShape.new(name: 'DeliveryStateMessage')
    DeliveryStatus = Shapes::StringShape.new(name: 'DeliveryStatus')
    DeliveryStatusMessage = Shapes::StringShape.new(name: 'DeliveryStatusMessage')
    GetDataSubscriptionInput = Shapes::StructureShape.new(name: 'GetDataSubscriptionInput')
    GetDataSubscriptionOutput = Shapes::StructureShape.new(name: 'GetDataSubscriptionOutput')
    IdempotentParameterMismatchException = Shapes::StructureShape.new(name: 'IdempotentParameterMismatchException')
    InitialDeliveryProgress = Shapes::StructureShape.new(name: 'InitialDeliveryProgress')
    InitialDeliveryProgressDaysDeliveredInteger = Shapes::IntegerShape.new(name: 'InitialDeliveryProgressDaysDeliveredInteger')
    InitialDeliveryProgressDaysTotalInteger = Shapes::IntegerShape.new(name: 'InitialDeliveryProgressDaysTotalInteger')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    KmsKeyAccessException = Shapes::StructureShape.new(name: 'KmsKeyAccessException')
    KmsKeyArn = Shapes::StringShape.new(name: 'KmsKeyArn')
    ListDataSubscriptionsInput = Shapes::StructureShape.new(name: 'ListDataSubscriptionsInput')
    ListDataSubscriptionsInputMaxResultsInteger = Shapes::IntegerShape.new(name: 'ListDataSubscriptionsInputMaxResultsInteger')
    ListDataSubscriptionsOutput = Shapes::StructureShape.new(name: 'ListDataSubscriptionsOutput')
    ListTagsForResourceInput = Shapes::StructureShape.new(name: 'ListTagsForResourceInput')
    ListTagsForResourceOutput = Shapes::StructureShape.new(name: 'ListTagsForResourceOutput')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    S3AccessException = Shapes::StructureShape.new(name: 'S3AccessException')
    S3BucketArn = Shapes::StringShape.new(name: 'S3BucketArn')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    String = Shapes::StringShape.new(name: 'String')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    TooManyRequestsException = Shapes::StructureShape.new(name: 'TooManyRequestsException')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    BadRequestException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    BadRequestException.struct_class = Types::BadRequestException

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    CreateDataSubscriptionInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    CreateDataSubscriptionInput.add_member(:dataset_name, Shapes::ShapeRef.new(shape: DatasetName, required: true, location_name: "datasetName"))
    CreateDataSubscriptionInput.add_member(:delivery_method, Shapes::ShapeRef.new(shape: DeliveryMethod, required: true, location_name: "deliveryMethod"))
    CreateDataSubscriptionInput.add_member(:s3_arn, Shapes::ShapeRef.new(shape: S3BucketArn, required: true, location_name: "s3Arn"))
    CreateDataSubscriptionInput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, required: true, location_name: "kmsKeyArn"))
    CreateDataSubscriptionInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken"))
    CreateDataSubscriptionInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateDataSubscriptionInput.struct_class = Types::CreateDataSubscriptionInput

    CreateDataSubscriptionOutput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    CreateDataSubscriptionOutput.struct_class = Types::CreateDataSubscriptionOutput

    DataSubscriptionSummary.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    DataSubscriptionSummary.add_member(:dataset_name, Shapes::ShapeRef.new(shape: DatasetName, required: true, location_name: "datasetName"))
    DataSubscriptionSummary.add_member(:delivery_state, Shapes::ShapeRef.new(shape: DeliveryState, location_name: "deliveryState"))
    DataSubscriptionSummary.add_member(:delivered_through, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deliveredThrough"))
    DataSubscriptionSummary.add_member(:last_delivery_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastDeliveryTime"))
    DataSubscriptionSummary.add_member(:delivery_state_message, Shapes::ShapeRef.new(shape: DeliveryStateMessage, location_name: "deliveryStateMessage"))
    DataSubscriptionSummary.add_member(:initial_delivery_progress, Shapes::ShapeRef.new(shape: InitialDeliveryProgress, location_name: "initialDeliveryProgress"))
    DataSubscriptionSummary.struct_class = Types::DataSubscriptionSummary

    DataSubscriptionSummaryList.member = Shapes::ShapeRef.new(shape: DataSubscriptionSummary)

    DeleteDataSubscriptionInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    DeleteDataSubscriptionInput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    DeleteDataSubscriptionInput.struct_class = Types::DeleteDataSubscriptionInput

    DeleteDataSubscriptionOutput.struct_class = Types::DeleteDataSubscriptionOutput

    GetDataSubscriptionInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetDataSubscriptionInput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    GetDataSubscriptionInput.struct_class = Types::GetDataSubscriptionInput

    GetDataSubscriptionOutput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    GetDataSubscriptionOutput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    GetDataSubscriptionOutput.add_member(:dataset_name, Shapes::ShapeRef.new(shape: DatasetName, required: true, location_name: "datasetName"))
    GetDataSubscriptionOutput.add_member(:delivery_method, Shapes::ShapeRef.new(shape: DeliveryMethod, required: true, location_name: "deliveryMethod"))
    GetDataSubscriptionOutput.add_member(:s3_arn, Shapes::ShapeRef.new(shape: S3BucketArn, required: true, location_name: "s3Arn"))
    GetDataSubscriptionOutput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, required: true, location_name: "kmsKeyArn"))
    GetDataSubscriptionOutput.add_member(:create_timestamp, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createTimestamp"))
    GetDataSubscriptionOutput.add_member(:delivery_completeness, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deliveryCompleteness"))
    GetDataSubscriptionOutput.add_member(:delivery_status, Shapes::ShapeRef.new(shape: DeliveryStatus, required: true, location_name: "deliveryStatus"))
    GetDataSubscriptionOutput.add_member(:delivery_status_message, Shapes::ShapeRef.new(shape: DeliveryStatusMessage, location_name: "deliveryStatusMessage"))
    GetDataSubscriptionOutput.add_member(:delete_timestamp, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deleteTimestamp"))
    GetDataSubscriptionOutput.add_member(:delivery_state, Shapes::ShapeRef.new(shape: DeliveryState, location_name: "deliveryState"))
    GetDataSubscriptionOutput.add_member(:delivered_through, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deliveredThrough"))
    GetDataSubscriptionOutput.add_member(:last_delivery_time, Shapes::ShapeRef.new(shape: Timestamp, location_name: "lastDeliveryTime"))
    GetDataSubscriptionOutput.add_member(:delivery_state_message, Shapes::ShapeRef.new(shape: DeliveryStateMessage, location_name: "deliveryStateMessage"))
    GetDataSubscriptionOutput.add_member(:initial_delivery_progress, Shapes::ShapeRef.new(shape: InitialDeliveryProgress, location_name: "initialDeliveryProgress"))
    GetDataSubscriptionOutput.struct_class = Types::GetDataSubscriptionOutput

    IdempotentParameterMismatchException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    IdempotentParameterMismatchException.struct_class = Types::IdempotentParameterMismatchException

    InitialDeliveryProgress.add_member(:days_delivered, Shapes::ShapeRef.new(shape: InitialDeliveryProgressDaysDeliveredInteger, location_name: "daysDelivered"))
    InitialDeliveryProgress.add_member(:days_total, Shapes::ShapeRef.new(shape: InitialDeliveryProgressDaysTotalInteger, location_name: "daysTotal"))
    InitialDeliveryProgress.struct_class = Types::InitialDeliveryProgress

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    KmsKeyAccessException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    KmsKeyAccessException.struct_class = Types::KmsKeyAccessException

    ListDataSubscriptionsInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    ListDataSubscriptionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDataSubscriptionsInputMaxResultsInteger, location_name: "maxResults"))
    ListDataSubscriptionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDataSubscriptionsInput.struct_class = Types::ListDataSubscriptionsInput

    ListDataSubscriptionsOutput.add_member(:data_subscriptions, Shapes::ShapeRef.new(shape: DataSubscriptionSummaryList, required: true, location_name: "dataSubscriptions"))
    ListDataSubscriptionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDataSubscriptionsOutput.struct_class = Types::ListDataSubscriptionsOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "resourceArn"))
    ListTagsForResourceInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    ListTagsForResourceInput.struct_class = Types::ListTagsForResourceInput

    ListTagsForResourceOutput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    ListTagsForResourceOutput.struct_class = Types::ListTagsForResourceOutput

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    S3AccessException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    S3AccessException.struct_class = Types::S3AccessException

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagMap.key = Shapes::ShapeRef.new(shape: TagKey)
    TagMap.value = Shapes::ShapeRef.new(shape: TagValue)

    TagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "resourceArn"))
    TagResourceInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    TooManyRequestsException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    TooManyRequestsException.struct_class = Types::TooManyRequestsException

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "resourceArn"))
    UntagResourceInput.add_member(:catalog, Shapes::ShapeRef.new(shape: Catalog, required: true, location_name: "catalog"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "tagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2018-05-10"

      api.metadata = {
        "apiVersion" => "2018-05-10",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "partnercentral-analytics",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "Partner Central Analytics API",
        "serviceId" => "PartnerCentral Analytics",
        "signatureVersion" => "v4",
        "signingName" => "partnercentral",
        "uid" => "partnercentral-analytics-2018-05-10",
      }

      api.add_operation(:create_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/CreateDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: CreateDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotentParameterMismatchException)
        o.errors << Shapes::ShapeRef.new(shape: S3AccessException)
        o.errors << Shapes::ShapeRef.new(shape: KmsKeyAccessException)
      end)

      api.add_operation(:delete_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/DeleteDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: DeleteDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:get_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/GetDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: GetDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: GetDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:list_data_subscriptions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDataSubscriptions"
        o.http_method = "POST"
        o.http_request_uri = "/ListDataSubscriptions"
        o.input = Shapes::ShapeRef.new(shape: ListDataSubscriptionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListDataSubscriptionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "POST"
        o.http_request_uri = "/ListTagsForResource"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/TagResource"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/UntagResource"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: TooManyRequestsException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
      end)
    end

  end
end
