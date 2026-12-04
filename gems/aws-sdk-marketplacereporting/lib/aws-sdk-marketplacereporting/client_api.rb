# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::MarketplaceReporting
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    BadRequestException = Shapes::StructureShape.new(name: 'BadRequestException')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    CreateDataSubscriptionInput = Shapes::StructureShape.new(name: 'CreateDataSubscriptionInput')
    CreateDataSubscriptionOutput = Shapes::StructureShape.new(name: 'CreateDataSubscriptionOutput')
    DashboardIdentifier = Shapes::StringShape.new(name: 'DashboardIdentifier')
    DataSubscriptionIdentifier = Shapes::StringShape.new(name: 'DataSubscriptionIdentifier')
    DataSubscriptionSummary = Shapes::StructureShape.new(name: 'DataSubscriptionSummary')
    DataSubscriptionSummaryList = Shapes::ListShape.new(name: 'DataSubscriptionSummaryList')
    DeleteDataSubscriptionInput = Shapes::StructureShape.new(name: 'DeleteDataSubscriptionInput')
    DeleteDataSubscriptionOutput = Shapes::StructureShape.new(name: 'DeleteDataSubscriptionOutput')
    DeliveryMethod = Shapes::StringShape.new(name: 'DeliveryMethod')
    DeliveryStatus = Shapes::StringShape.new(name: 'DeliveryStatus')
    DeliveryStatusMessage = Shapes::StringShape.new(name: 'DeliveryStatusMessage')
    EmbeddingDomain = Shapes::StringShape.new(name: 'EmbeddingDomain')
    EmbeddingDomains = Shapes::ListShape.new(name: 'EmbeddingDomains')
    GetBuyerDashboardInput = Shapes::StructureShape.new(name: 'GetBuyerDashboardInput')
    GetBuyerDashboardOutput = Shapes::StructureShape.new(name: 'GetBuyerDashboardOutput')
    GetDataSubscriptionInput = Shapes::StructureShape.new(name: 'GetDataSubscriptionInput')
    GetDataSubscriptionOutput = Shapes::StructureShape.new(name: 'GetDataSubscriptionOutput')
    IdempotentParameterMismatchException = Shapes::StructureShape.new(name: 'IdempotentParameterMismatchException')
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
    SellerDatasetIdentifier = Shapes::StringShape.new(name: 'SellerDatasetIdentifier')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    String = Shapes::StringShape.new(name: 'String')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagMap = Shapes::MapShape.new(name: 'TagMap')
    TagResourceInput = Shapes::StructureShape.new(name: 'TagResourceInput')
    TagResourceOutput = Shapes::StructureShape.new(name: 'TagResourceOutput')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    Timestamp = Shapes::TimestampShape.new(name: 'Timestamp')
    UnauthorizedException = Shapes::StructureShape.new(name: 'UnauthorizedException')
    UntagResourceInput = Shapes::StructureShape.new(name: 'UntagResourceInput')
    UntagResourceOutput = Shapes::StructureShape.new(name: 'UntagResourceOutput')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    BadRequestException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    BadRequestException.struct_class = Types::BadRequestException

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ConflictException.struct_class = Types::ConflictException

    CreateDataSubscriptionInput.add_member(:dataset_identifier, Shapes::ShapeRef.new(shape: SellerDatasetIdentifier, required: true, location_name: "datasetIdentifier"))
    CreateDataSubscriptionInput.add_member(:delivery_method, Shapes::ShapeRef.new(shape: DeliveryMethod, required: true, location_name: "deliveryMethod"))
    CreateDataSubscriptionInput.add_member(:s3_arn, Shapes::ShapeRef.new(shape: S3BucketArn, required: true, location_name: "s3Arn"))
    CreateDataSubscriptionInput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, required: true, location_name: "kmsKeyArn"))
    CreateDataSubscriptionInput.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "clientToken"))
    CreateDataSubscriptionInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, location_name: "tags"))
    CreateDataSubscriptionInput.struct_class = Types::CreateDataSubscriptionInput

    CreateDataSubscriptionOutput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    CreateDataSubscriptionOutput.struct_class = Types::CreateDataSubscriptionOutput

    DataSubscriptionSummary.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    DataSubscriptionSummary.add_member(:dataset_identifier, Shapes::ShapeRef.new(shape: SellerDatasetIdentifier, required: true, location_name: "datasetIdentifier"))
    DataSubscriptionSummary.struct_class = Types::DataSubscriptionSummary

    DataSubscriptionSummaryList.member = Shapes::ShapeRef.new(shape: DataSubscriptionSummary)

    DeleteDataSubscriptionInput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    DeleteDataSubscriptionInput.struct_class = Types::DeleteDataSubscriptionInput

    DeleteDataSubscriptionOutput.struct_class = Types::DeleteDataSubscriptionOutput

    EmbeddingDomains.member = Shapes::ShapeRef.new(shape: EmbeddingDomain)

    GetBuyerDashboardInput.add_member(:dashboard_identifier, Shapes::ShapeRef.new(shape: DashboardIdentifier, required: true, location_name: "dashboardIdentifier"))
    GetBuyerDashboardInput.add_member(:embedding_domains, Shapes::ShapeRef.new(shape: EmbeddingDomains, required: true, location_name: "embeddingDomains"))
    GetBuyerDashboardInput.struct_class = Types::GetBuyerDashboardInput

    GetBuyerDashboardOutput.add_member(:embed_url, Shapes::ShapeRef.new(shape: String, required: true, location_name: "embedUrl"))
    GetBuyerDashboardOutput.add_member(:dashboard_identifier, Shapes::ShapeRef.new(shape: DashboardIdentifier, required: true, location_name: "dashboardIdentifier"))
    GetBuyerDashboardOutput.add_member(:embedding_domains, Shapes::ShapeRef.new(shape: EmbeddingDomains, required: true, location_name: "embeddingDomains"))
    GetBuyerDashboardOutput.struct_class = Types::GetBuyerDashboardOutput

    GetDataSubscriptionInput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    GetDataSubscriptionInput.struct_class = Types::GetDataSubscriptionInput

    GetDataSubscriptionOutput.add_member(:data_subscription_identifier, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "dataSubscriptionIdentifier"))
    GetDataSubscriptionOutput.add_member(:dataset_identifier, Shapes::ShapeRef.new(shape: SellerDatasetIdentifier, required: true, location_name: "datasetIdentifier"))
    GetDataSubscriptionOutput.add_member(:delivery_method, Shapes::ShapeRef.new(shape: DeliveryMethod, required: true, location_name: "deliveryMethod"))
    GetDataSubscriptionOutput.add_member(:s3_arn, Shapes::ShapeRef.new(shape: S3BucketArn, required: true, location_name: "s3Arn"))
    GetDataSubscriptionOutput.add_member(:kms_key_arn, Shapes::ShapeRef.new(shape: KmsKeyArn, required: true, location_name: "kmsKeyArn"))
    GetDataSubscriptionOutput.add_member(:create_timestamp, Shapes::ShapeRef.new(shape: Timestamp, required: true, location_name: "createTimestamp"))
    GetDataSubscriptionOutput.add_member(:delivery_completeness, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deliveryCompleteness"))
    GetDataSubscriptionOutput.add_member(:delivery_status, Shapes::ShapeRef.new(shape: DeliveryStatus, required: true, location_name: "deliveryStatus"))
    GetDataSubscriptionOutput.add_member(:delivery_status_message, Shapes::ShapeRef.new(shape: DeliveryStatusMessage, location_name: "deliveryStatusMessage"))
    GetDataSubscriptionOutput.add_member(:delete_timestamp, Shapes::ShapeRef.new(shape: Timestamp, location_name: "deleteTimestamp"))
    GetDataSubscriptionOutput.struct_class = Types::GetDataSubscriptionOutput

    IdempotentParameterMismatchException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    IdempotentParameterMismatchException.struct_class = Types::IdempotentParameterMismatchException

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    InternalServerException.struct_class = Types::InternalServerException

    KmsKeyAccessException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    KmsKeyAccessException.struct_class = Types::KmsKeyAccessException

    ListDataSubscriptionsInput.add_member(:max_results, Shapes::ShapeRef.new(shape: ListDataSubscriptionsInputMaxResultsInteger, location_name: "maxResults"))
    ListDataSubscriptionsInput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDataSubscriptionsInput.struct_class = Types::ListDataSubscriptionsInput

    ListDataSubscriptionsOutput.add_member(:data_subscriptions, Shapes::ShapeRef.new(shape: DataSubscriptionSummaryList, required: true, location_name: "dataSubscriptions"))
    ListDataSubscriptionsOutput.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "nextToken"))
    ListDataSubscriptionsOutput.struct_class = Types::ListDataSubscriptionsOutput

    ListTagsForResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "resourceArn"))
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
    TagResourceInput.add_member(:tags, Shapes::ShapeRef.new(shape: TagMap, required: true, location_name: "tags"))
    TagResourceInput.struct_class = Types::TagResourceInput

    TagResourceOutput.struct_class = Types::TagResourceOutput

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    ThrottlingException.struct_class = Types::ThrottlingException

    UnauthorizedException.add_member(:message, Shapes::ShapeRef.new(shape: String, location_name: "message"))
    UnauthorizedException.struct_class = Types::UnauthorizedException

    UntagResourceInput.add_member(:resource_arn, Shapes::ShapeRef.new(shape: DataSubscriptionIdentifier, required: true, location_name: "resourceArn"))
    UntagResourceInput.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location_name: "tagKeys"))
    UntagResourceInput.struct_class = Types::UntagResourceInput

    UntagResourceOutput.struct_class = Types::UntagResourceOutput


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2018-05-10"

      api.metadata = {
        "apiVersion" => "2018-05-10",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "reporting-marketplace",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceFullName" => "AWS Marketplace Reporting Service",
        "serviceId" => "Marketplace Reporting",
        "signatureVersion" => "v4",
        "signingName" => "aws-marketplace",
        "uid" => "marketplace-reporting-2018-05-10",
      }

      api.add_operation(:create_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/createDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: CreateDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: CreateDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: KmsKeyAccessException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: IdempotentParameterMismatchException)
        o.errors << Shapes::ShapeRef.new(shape: S3AccessException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:delete_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/deleteDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: DeleteDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: DeleteDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:get_buyer_dashboard, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetBuyerDashboard"
        o.http_method = "POST"
        o.http_request_uri = "/getBuyerDashboard"
        o.input = Shapes::ShapeRef.new(shape: GetBuyerDashboardInput)
        o.output = Shapes::ShapeRef.new(shape: GetBuyerDashboardOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:get_data_subscription, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDataSubscription"
        o.http_method = "POST"
        o.http_request_uri = "/getDataSubscription"
        o.input = Shapes::ShapeRef.new(shape: GetDataSubscriptionInput)
        o.output = Shapes::ShapeRef.new(shape: GetDataSubscriptionOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:list_data_subscriptions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListDataSubscriptions"
        o.http_method = "POST"
        o.http_request_uri = "/listDataSubscriptions"
        o.input = Shapes::ShapeRef.new(shape: ListDataSubscriptionsInput)
        o.output = Shapes::ShapeRef.new(shape: ListDataSubscriptionsOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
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
        o.http_request_uri = "/listTagsForResource"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceInput)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tagResource"
        o.input = Shapes::ShapeRef.new(shape: TagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: TagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "POST"
        o.http_request_uri = "/untagResource"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceInput)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceOutput)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: BadRequestException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: UnauthorizedException)
      end)
    end

  end
end
