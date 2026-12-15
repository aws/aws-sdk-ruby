# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::PartnerCentralAnalytics
  module Types

    # This exception is thrown when the client is not authorized to perform
    # an action
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # This exception is thrown when the request is not formatted correctly.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/BadRequestException AWS API Documentation
    #
    class BadRequestException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An active data subscription with the same dataset, delivery method,
    # and destination already exists for the caller.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] dataset_name
    #   The name of the dataset to subscribe to.
    #   @return [String]
    #
    # @!attribute [rw] delivery_method
    #   How the dataset is delivered.
    #   @return [String]
    #
    # @!attribute [rw] s3_arn
    #   The ARN of the S3 bucket in the caller's account that receives
    #   deliveries.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of the caller-owned KMS key used to encrypt delivered
    #   objects.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that ensures the idempotency of
    #   the request. Reusing a token within 24 hours with the same
    #   parameters returns the original subscription; reusing it with
    #   different parameters is rejected.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Optional tags to apply to the subscription at creation
    #   (tag-on-create). Up to 50 tags; key length 1-128, value length
    #   0-256; keys beginning with the reserved `aws:` prefix are rejected.
    #   The backend authorizes the tags (aws:RequestTag / aws:TagKeys) and
    #   registers them with Tagris as part of the create.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/CreateDataSubscriptionInput AWS API Documentation
    #
    class CreateDataSubscriptionInput < Struct.new(
      :catalog,
      :dataset_name,
      :delivery_method,
      :s3_arn,
      :kms_key_arn,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscription_identifier
    #   The ARN of the created data subscription.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/CreateDataSubscriptionOutput AWS API Documentation
    #
    class CreateDataSubscriptionOutput < Struct.new(
      :data_subscription_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a data subscription.
    #
    # @!attribute [rw] data_subscription_identifier
    #   The ARN of a data subscription.
    #   @return [String]
    #
    # @!attribute [rw] dataset_name
    #   Specifies the name of a dataset. A bare dataset name (not an ARN);
    #   the resource ARN is composed by the runtime/authorizer.
    #   @return [String]
    #
    # @!attribute [rw] delivery_state
    #   The delivery state of the subscription, summarizing whether data is
    #   arriving in your bucket as expected. See DeliveryState for what each
    #   value means. Absent when the service cannot determine it.
    #   @return [String]
    #
    # @!attribute [rw] delivered_through
    #   The extract date through which data has been delivered to your
    #   bucket. Same value as deliveryCompleteness; prefer this member.
    #   Absent until the first successful delivery.
    #   @return [Time]
    #
    # @!attribute [rw] last_delivery_time
    #   When the most recent delivery cycle finished. Absent until a
    #   delivery cycle has finished.
    #   @return [Time]
    #
    # @!attribute [rw] delivery_state_message
    #   A message that explains the delivery state. Present when
    #   deliveryState is ACTION\_NEEDED, where it describes why the last
    #   write to your bucket was refused so you can fix the bucket policy or
    #   KMS key.
    #   @return [String]
    #
    # @!attribute [rw] initial_delivery_progress
    #   How far the first fill of the dataset's history has progressed.
    #   Present only when deliveryState is INITIAL\_DELIVERY.
    #   @return [Types::InitialDeliveryProgress]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/DataSubscriptionSummary AWS API Documentation
    #
    class DataSubscriptionSummary < Struct.new(
      :data_subscription_identifier,
      :dataset_name,
      :delivery_state,
      :delivered_through,
      :last_delivery_time,
      :delivery_state_message,
      :initial_delivery_progress)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] data_subscription_identifier
    #   The ARN of the data subscription to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/DeleteDataSubscriptionInput AWS API Documentation
    #
    class DeleteDataSubscriptionInput < Struct.new(
      :catalog,
      :data_subscription_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/DeleteDataSubscriptionOutput AWS API Documentation
    #
    class DeleteDataSubscriptionOutput < Aws::EmptyStructure; end

    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] data_subscription_identifier
    #   The ARN of the data subscription.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/GetDataSubscriptionInput AWS API Documentation
    #
    class GetDataSubscriptionInput < Struct.new(
      :catalog,
      :data_subscription_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscription_identifier
    #   The ARN of a data subscription.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   Specifies the catalog associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] dataset_name
    #   Specifies the name of a dataset. A bare dataset name (not an ARN);
    #   the resource ARN is composed by the runtime/authorizer.
    #   @return [String]
    #
    # @!attribute [rw] delivery_method
    #   How a dataset is delivered.
    #   @return [String]
    #
    # @!attribute [rw] s3_arn
    #   The ARN of an S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The ARN of a KMS key.
    #   @return [String]
    #
    # @!attribute [rw] create_timestamp
    #   When the subscription was created.
    #   @return [Time]
    #
    # @!attribute [rw] delivery_completeness
    #   The extract date through which data has been delivered. Absent until
    #   the first successful delivery.
    #   @return [Time]
    #
    # @!attribute [rw] delivery_status
    #   The lifecycle state of the subscription.
    #   @return [String]
    #
    # @!attribute [rw] delivery_status_message
    #   Additional detail about the delivery status, when available.
    #   @return [String]
    #
    # @!attribute [rw] delete_timestamp
    #   When the subscription was deleted. Present only on deleted
    #   subscriptions.
    #   @return [Time]
    #
    # @!attribute [rw] delivery_state
    #   The delivery state of the subscription, summarizing whether data is
    #   arriving in your bucket as expected. See DeliveryState for what each
    #   value means. Absent when the service cannot determine it.
    #   @return [String]
    #
    # @!attribute [rw] delivered_through
    #   The extract date through which data has been delivered to your
    #   bucket. Same value as deliveryCompleteness; prefer this member.
    #   Absent until the first successful delivery.
    #   @return [Time]
    #
    # @!attribute [rw] last_delivery_time
    #   When the most recent delivery cycle finished. Absent until a
    #   delivery cycle has finished.
    #   @return [Time]
    #
    # @!attribute [rw] delivery_state_message
    #   A message that explains the delivery state. Present when
    #   deliveryState is ACTION\_NEEDED, where it describes why the last
    #   write to your bucket was refused so you can fix the bucket policy or
    #   KMS key.
    #   @return [String]
    #
    # @!attribute [rw] initial_delivery_progress
    #   How far the first fill of the dataset's history has progressed.
    #   Present only when deliveryState is INITIAL\_DELIVERY.
    #   @return [Types::InitialDeliveryProgress]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/GetDataSubscriptionOutput AWS API Documentation
    #
    class GetDataSubscriptionOutput < Struct.new(
      :data_subscription_identifier,
      :catalog,
      :dataset_name,
      :delivery_method,
      :s3_arn,
      :kms_key_arn,
      :create_timestamp,
      :delivery_completeness,
      :delivery_status,
      :delivery_status_message,
      :delete_timestamp,
      :delivery_state,
      :delivered_through,
      :last_delivery_time,
      :delivery_state_message,
      :initial_delivery_progress)
      SENSITIVE = []
      include Aws::Structure
    end

    # The supplied clientToken was used on a prior successful request with
    # different parameters.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/IdempotentParameterMismatchException AWS API Documentation
    #
    class IdempotentParameterMismatchException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Progress of the initial delivery, which is the first fill of the
    # dataset's history. Present while deliveryState is INITIAL\_DELIVERY.
    # Delivery is complete when daysDelivered equals daysTotal.
    #
    # @!attribute [rw] days_delivered
    #   The number of days of history delivered to your bucket so far. Zero
    #   before the first day is delivered.
    #   @return [Integer]
    #
    # @!attribute [rw] days_total
    #   The total number of days of history the initial delivery covers,
    #   from the dataset's first available date up to the most recent
    #   complete day.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/InitialDeliveryProgress AWS API Documentation
    #
    class InitialDeliveryProgress < Struct.new(
      :days_delivered,
      :days_total)
      SENSITIVE = []
      include Aws::Structure
    end

    # Thrown when an unexpected error occurs while processing the request
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The KMS key is not usable by the delivery principal for the
    # destination bucket. Check the key policy.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/KmsKeyAccessException AWS API Documentation
    #
    class KmsKeyAccessException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog
    #   The catalog whose subscriptions to list.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of subscriptions to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination token from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ListDataSubscriptionsInput AWS API Documentation
    #
    class ListDataSubscriptionsInput < Struct.new(
      :catalog,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscriptions
    #   The data subscriptions owned by the caller, as summaries. Empty when
    #   the caller has no subscriptions. Call GetDataSubscription for the
    #   full detail of an entry.
    #   @return [Array<Types::DataSubscriptionSummary>]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination token to fetch the next page. Absent when no more
    #   results exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ListDataSubscriptionsOutput AWS API Documentation
    #
    class ListDataSubscriptionsOutput < Struct.new(
      :data_subscriptions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the data subscription.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn,
      :catalog)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags on the subscription.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Thrown when the requested resource does not exist
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The destination S3 bucket is not accessible to the delivery principal.
    # Check the bucket policy and ownership.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/S3AccessException AWS API Documentation
    #
    class S3AccessException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Creating the data subscription would exceed the per-dataset
    # subscription quota for the caller.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the data subscription to tag.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add or overwrite. Up to 50 tags; key length 1-128, value
    #   length 0-256; keys beginning with the reserved `aws:` prefix are
    #   rejected.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :catalog,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The request was denied due to request throttling. Reduce your request
    # rate and retry with exponential backoff.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/TooManyRequestsException AWS API Documentation
    #
    class TooManyRequestsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the data subscription to untag.
    #   @return [String]
    #
    # @!attribute [rw] catalog
    #   The catalog the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag keys to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :catalog,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/partnercentral-analytics-2018-05-10/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

  end
end

