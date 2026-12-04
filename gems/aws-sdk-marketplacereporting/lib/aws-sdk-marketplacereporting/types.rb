# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::MarketplaceReporting
  module Types

    # You do not have sufficient access to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request is malformed, or it contains an error such as an invalid
    # parameter. Ensure the request has all required parameters.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/BadRequestException AWS API Documentation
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] dataset_identifier
    #   The ARN of the seller dataset to subscribe to. The account in the
    #   ARN must be the calling account.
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
    #   Tags to apply to the new subscription. Up to 50 tags; key length
    #   1-128, value length 0-256; keys beginning with the reserved `aws:`
    #   prefix are rejected.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/CreateDataSubscriptionInput AWS API Documentation
    #
    class CreateDataSubscriptionInput < Struct.new(
      :dataset_identifier,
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/CreateDataSubscriptionOutput AWS API Documentation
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
    # @!attribute [rw] dataset_identifier
    #   The ARN of a seller dataset.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/DataSubscriptionSummary AWS API Documentation
    #
    class DataSubscriptionSummary < Struct.new(
      :data_subscription_identifier,
      :dataset_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscription_identifier
    #   The ARN of the data subscription to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/DeleteDataSubscriptionInput AWS API Documentation
    #
    class DeleteDataSubscriptionInput < Struct.new(
      :data_subscription_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/DeleteDataSubscriptionOutput AWS API Documentation
    #
    class DeleteDataSubscriptionOutput < Aws::EmptyStructure; end

    # @!attribute [rw] dashboard_identifier
    #   The ARN of the requested dashboard.
    #   @return [String]
    #
    # @!attribute [rw] embedding_domains
    #   Fully qualified domains that you add to the allow list for access to
    #   the generated URL that is then embedded. You can list up to two
    #   domains or subdomains in each API call. To include all subdomains
    #   under a specific domain, use `*`. For example,
    #   `https://*.amazon.com` includes all subdomains under
    #   `https://aws.amazon.com`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/GetBuyerDashboardInput AWS API Documentation
    #
    class GetBuyerDashboardInput < Struct.new(
      :dashboard_identifier,
      :embedding_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] embed_url
    #   The dashboard's embedding URL.
    #   @return [String]
    #
    # @!attribute [rw] dashboard_identifier
    #   The ARN of the returned dashboard.
    #   @return [String]
    #
    # @!attribute [rw] embedding_domains
    #   The fully qualified domains specified in the request. The domains
    #   enable access to the generated URL that is then embedded. You can
    #   list up to two domains or subdomains in each API call. To include
    #   all subdomains under a specific domain, use `*`. For example,
    #   `https://*.amazon.com` includes all subdomains under
    #   `https://aws.amazon.com`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/GetBuyerDashboardOutput AWS API Documentation
    #
    class GetBuyerDashboardOutput < Struct.new(
      :embed_url,
      :dashboard_identifier,
      :embedding_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscription_identifier
    #   The ARN of the data subscription.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/GetDataSubscriptionInput AWS API Documentation
    #
    class GetDataSubscriptionInput < Struct.new(
      :data_subscription_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscription_identifier
    #   The ARN of a data subscription.
    #   @return [String]
    #
    # @!attribute [rw] dataset_identifier
    #   The ARN of a seller dataset.
    #   @return [String]
    #
    # @!attribute [rw] delivery_method
    #   How a dataset is delivered. Only S3 is available at launch.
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/GetDataSubscriptionOutput AWS API Documentation
    #
    class GetDataSubscriptionOutput < Struct.new(
      :data_subscription_identifier,
      :dataset_identifier,
      :delivery_method,
      :s3_arn,
      :kms_key_arn,
      :create_timestamp,
      :delivery_completeness,
      :delivery_status,
      :delivery_status_message,
      :delete_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The supplied clientToken was used on a prior successful request with
    # different parameters.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/IdempotentParameterMismatchException AWS API Documentation
    #
    class IdempotentParameterMismatchException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation failed due to a server error.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/InternalServerException AWS API Documentation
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/KmsKeyAccessException AWS API Documentation
    #
    class KmsKeyAccessException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of subscriptions to return per page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination token from a previous response.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ListDataSubscriptionsInput AWS API Documentation
    #
    class ListDataSubscriptionsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] data_subscriptions
    #   The data subscriptions owned by the calling account, one summary per
    #   subscription. Empty when the account has no active subscriptions.
    #   @return [Array<Types::DataSubscriptionSummary>]
    #
    # @!attribute [rw] next_token
    #   Opaque pagination token to fetch the next page. Absent when no more
    #   results exist.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ListDataSubscriptionsOutput AWS API Documentation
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags on the subscription.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested data subscription does not exist or is not owned by the
    # calling account.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ResourceNotFoundException AWS API Documentation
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/S3AccessException AWS API Documentation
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
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ServiceQuotaExceededException AWS API Documentation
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
    # @!attribute [rw] tags
    #   The tags to add or overwrite. Up to 50 tags; key length 1-128, value
    #   length 0-256; keys beginning with the reserved `aws:` prefix are
    #   rejected.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The request was throttled. Retry with exponential backoff.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # You do not have permission to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/UnauthorizedException AWS API Documentation
    #
    class UnauthorizedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the data subscription to untag.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag keys to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/marketplace-reporting-2018-05-10/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

  end
end

