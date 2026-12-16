# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::S3Vectors
  module Types

    # Access denied.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The raw BM25 relevance score for a single searchable metadata key.
    #
    # @!attribute [rw] metadata_key
    #   The searchable metadata key that the score applies to.
    #   @return [String]
    #
    # @!attribute [rw] score
    #   The BM25 relevance score.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/Bm25Score AWS API Documentation
    #
    class Bm25Score < Struct.new(
      :metadata_key,
      :score)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed because a vector bucket name or a vector index name
    # already exists. Vector bucket names must be unique within your Amazon
    # Web Services account for each Amazon Web Services Region. Vector index
    # names must be unique within your vector bucket. Choose a different
    # vector bucket name or vector index name, and try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to create the vector index in.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket to create the
    #   vector index in.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index to create.
    #   @return [String]
    #
    # @!attribute [rw] data_type
    #   The data type of the vectors to be inserted into the vector index.
    #   @return [String]
    #
    # @!attribute [rw] dimension
    #   The dimensions of the vectors to be inserted into the vector index.
    #   @return [Integer]
    #
    # @!attribute [rw] distance_metric
    #   The distance metric to be used for similarity search.
    #   @return [String]
    #
    # @!attribute [rw] metadata_configuration
    #   The metadata configuration for the vector index.
    #   @return [Types::MetadataConfiguration]
    #
    # @!attribute [rw] encryption_configuration
    #   The encryption configuration for a vector index. By default, if you
    #   don't specify, all new vectors in the vector index will use the
    #   encryption configuration of the vector bucket.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] tags
    #   An array of user-defined tags that you would like to apply to the
    #   vector index that you are creating. A tag is a key-value pair that
    #   you apply to your resources. Tags can help you organize, track
    #   costs, and control access to resources. For more information, see
    #   [Tagging for cost allocation or attribute-based access control
    #   (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateIndex` permission to create a vector index with
    #   tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateIndexInput AWS API Documentation
    #
    class CreateIndexInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :index_name,
      :data_type,
      :dimension,
      :distance_metric,
      :metadata_configuration,
      :encryption_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the newly created vector index.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateIndexOutput AWS API Documentation
    #
    class CreateIndexOutput < Struct.new(
      :index_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to create.
    #   @return [String]
    #
    # @!attribute [rw] encryption_configuration
    #   The encryption configuration for the vector bucket. By default, if
    #   you don't specify, all new vectors in Amazon S3 vector buckets use
    #   server-side encryption with Amazon S3 managed keys (SSE-S3),
    #   specifically `AES256`.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] tags
    #   An array of user-defined tags that you would like to apply to the
    #   vector bucket that you are creating. A tag is a key-value pair that
    #   you apply to your resources. Tags can help you organize and control
    #   access to resources. For more information, see [Tagging for cost
    #   allocation or attribute-based access control (ABAC)][1].
    #
    #   <note markdown="1"> You must have the `s3vectors:TagResource` permission in addition to
    #   `s3vectors:CreateVectorBucket` permission to create a vector bucket
    #   with tags.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateVectorBucketInput AWS API Documentation
    #
    class CreateVectorBucketInput < Struct.new(
      :vector_bucket_name,
      :encryption_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the newly created vector bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/CreateVectorBucketOutput AWS API Documentation
    #
    class CreateVectorBucketOutput < Struct.new(
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index to delete.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteIndexInput AWS API Documentation
    #
    class DeleteIndexInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteIndexOutput AWS API Documentation
    #
    class DeleteIndexOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to delete.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The ARN of the vector bucket to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucketInput AWS API Documentation
    #
    class DeleteVectorBucketInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucketOutput AWS API Documentation
    #
    class DeleteVectorBucketOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to delete the policy from.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The ARN of the vector bucket to delete the policy from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucketPolicyInput AWS API Documentation
    #
    class DeleteVectorBucketPolicyInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorBucketPolicyOutput AWS API Documentation
    #
    class DeleteVectorBucketPolicyOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index that contains a vector you want to
    #   delete.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index that contains a vector you want to
    #   delete.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The keys of the vectors to delete.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorsInput AWS API Documentation
    #
    class DeleteVectorsInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/DeleteVectorsOutput AWS API Documentation
    #
    class DeleteVectorsOutput < Aws::EmptyStructure; end

    # The encryption configuration for a vector bucket or index. By default,
    # if you don't specify, all new vectors in Amazon S3 vector buckets use
    # server-side encryption with Amazon S3 managed keys (SSE-S3),
    # specifically `AES256`. You can optionally override bucket level
    # encryption settings, and set a specific encryption configuration for a
    # vector index at the time of index creation.
    #
    # @!attribute [rw] sse_type
    #   The server-side encryption type to use for the encryption
    #   configuration of the vector bucket. By default, if you don't
    #   specify, all new vectors in Amazon S3 vector buckets use server-side
    #   encryption with Amazon S3 managed keys (SSE-S3), specifically
    #   `AES256`.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   Amazon Web Services Key Management Service (KMS) customer managed
    #   key ID to use for the encryption configuration. This parameter is
    #   allowed if and only if `sseType` is set to `aws:kms`.
    #
    #   To specify the KMS key, you must use the format of the KMS key
    #   Amazon Resource Name (ARN).
    #
    #   For example, specify Key ARN in the following format:
    #   `arn:aws:kms:us-east-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/EncryptionConfiguration AWS API Documentation
    #
    class EncryptionConfiguration < Struct.new(
      :sse_type,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetIndexInput AWS API Documentation
    #
    class GetIndexInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] index
    #   The attributes of the vector index.
    #   @return [Types::Index]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetIndexOutput AWS API Documentation
    #
    class GetIndexOutput < Struct.new(
      :index)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attributes of a vector returned by the `GetVectors` operation.
    #
    # @!attribute [rw] key
    #   The name of the vector.
    #   @return [String]
    #
    # @!attribute [rw] data
    #   The vector data of the vector.
    #   @return [Types::VectorData]
    #
    # @!attribute [rw] metadata
    #   Metadata about the vector.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetOutputVector AWS API Documentation
    #
    class GetOutputVector < Struct.new(
      :key,
      :data,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to retrieve information about.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The ARN of the vector bucket to retrieve information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketInput AWS API Documentation
    #
    class GetVectorBucketInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket. Specify either `vectorBucketName` or
    #   `vectorBucketArn`.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket. Specify either
    #   `vectorBucketName` or `vectorBucketArn`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketLoggingInput AWS API Documentation
    #
    class GetVectorBucketLoggingInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_logging_status
    #   The logging status of the vector bucket. If logging is disabled,
    #   `loggingEnabled` is absent.
    #   @return [Types::VectorBucketLoggingStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketLoggingOutput AWS API Documentation
    #
    class GetVectorBucketLoggingOutput < Struct.new(
      :vector_bucket_logging_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket
    #   The attributes of the vector bucket.
    #   @return [Types::VectorBucket]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketOutput AWS API Documentation
    #
    class GetVectorBucketOutput < Struct.new(
      :vector_bucket)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The ARN of the vector bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketPolicyInput AWS API Documentation
    #
    class GetVectorBucketPolicyInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy
    #   The `JSON` that defines the policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorBucketPolicyOutput AWS API Documentation
    #
    class GetVectorBucketPolicyOutput < Struct.new(
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] keys
    #   The names of the vectors you want to return attributes for.
    #   @return [Array<String>]
    #
    # @!attribute [rw] return_data
    #   Indicates whether to include the vector data in the response. The
    #   default value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] return_metadata
    #   Indicates whether to include metadata in the response. The default
    #   value is `false`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorsInput AWS API Documentation
    #
    class GetVectorsInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :keys,
      :return_data,
      :return_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vectors
    #   The attributes of the vectors.
    #   @return [Array<Types::GetOutputVector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/GetVectorsOutput AWS API Documentation
    #
    class GetVectorsOutput < Struct.new(
      :vectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attributes of a vector index.
    #
    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   Date and time when the vector index was created.
    #   @return [Time]
    #
    # @!attribute [rw] data_type
    #   The data type of the vectors inserted into the vector index.
    #   @return [String]
    #
    # @!attribute [rw] dimension
    #   The number of values in the vectors that are inserted into the
    #   vector index.
    #   @return [Integer]
    #
    # @!attribute [rw] distance_metric
    #   The distance metric to be used for similarity search.
    #   @return [String]
    #
    # @!attribute [rw] metadata_configuration
    #   The metadata configuration for the vector index.
    #   @return [Types::MetadataConfiguration]
    #
    # @!attribute [rw] encryption_configuration
    #   The encryption configuration for a vector index. By default, if you
    #   don't specify, all new vectors in the vector index will use the
    #   encryption configuration of the vector bucket.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] index_mode
    #   The mode that determines how the vector index processes queries.
    #
    #   Valid values:
    #
    #   * `CLASSIC` - Applies metadata filters during the vector search.
    #
    #   * `ENHANCED` - Applies metadata filters before the vector search.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/Index AWS API Documentation
    #
    class Index < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :creation_time,
      :data_type,
      :dimension,
      :distance_metric,
      :metadata_configuration,
      :encryption_configuration,
      :index_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a vector index.
    #
    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   Date and time when the vector index was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/IndexSummary AWS API Documentation
    #
    class IndexSummary < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :creation_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed due to an internal server error.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified Amazon Web Services KMS key isn't enabled.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/KmsDisabledException AWS API Documentation
    #
    class KmsDisabledException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected for one of the following reasons:
    #
    # * The `KeyUsage` value of the KMS key is incompatible with the API
    #   operation.
    #
    # * The encryption algorithm or signing algorithm specified for the
    #   operation is incompatible with the type of key material in the KMS
    #   key (`KeySpec`).
    #
    # For more information, see [InvalidKeyUsageException][1] in the *Amazon
    # Web Services Key Management Service API Reference*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html#API_Encrypt_Errors
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/KmsInvalidKeyUsageException AWS API Documentation
    #
    class KmsInvalidKeyUsageException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The key state of the KMS key isn't compatible with the operation.
    #
    # For more information, see [KMSInvalidStateException][1] in the *Amazon
    # Web Services Key Management Service API Reference*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/kms/latest/APIReference/API_Encrypt.html#API_Encrypt_Errors
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/KmsInvalidStateException AWS API Documentation
    #
    class KmsInvalidStateException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The KMS key can't be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/KmsNotFoundException AWS API Documentation
    #
    class KmsNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector indexes.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The ARN of the vector bucket that contains the vector indexes.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to be returned in the response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The previous pagination token.
    #   @return [String]
    #
    # @!attribute [rw] prefix
    #   Limits the response to vector indexes that begin with the specified
    #   prefix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListIndexesInput AWS API Documentation
    #
    class ListIndexesInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :max_results,
      :next_token,
      :prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The next pagination token.
    #   @return [String]
    #
    # @!attribute [rw] indexes
    #   The attributes of the vector indexes
    #   @return [Array<Types::IndexSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListIndexesOutput AWS API Documentation
    #
    class ListIndexesOutput < Struct.new(
      :next_token,
      :indexes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attributes of a vector returned by the `ListVectors` operation.
    #
    # @!attribute [rw] key
    #   The name of the vector.
    #   @return [String]
    #
    # @!attribute [rw] data
    #   The vector data of the vector.
    #   @return [Types::VectorData]
    #
    # @!attribute [rw] metadata
    #   Metadata about the vector.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListOutputVector AWS API Documentation
    #
    class ListOutputVector < Struct.new(
      :key,
      :data,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource
    #   that you want to list tags for. The tagged resource can be a vector
    #   bucket or a vector index.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The user-defined tags that are applied to the S3 Vectors resource.
    #   For more information, see [Tagging for cost allocation or
    #   attribute-based access control (ABAC)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of vector buckets to be returned in the response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The previous pagination token.
    #   @return [String]
    #
    # @!attribute [rw] prefix
    #   Limits the response to vector buckets that begin with the specified
    #   prefix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectorBucketsInput AWS API Documentation
    #
    class ListVectorBucketsInput < Struct.new(
      :max_results,
      :next_token,
      :prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The element is included in the response when there are more buckets
    #   to be listed with pagination.
    #   @return [String]
    #
    # @!attribute [rw] vector_buckets
    #   The list of vector buckets owned by the requester.
    #   @return [Array<Types::VectorBucketSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectorBucketsOutput AWS API Documentation
    #
    class ListVectorBucketsOutput < Struct.new(
      :next_token,
      :vector_buckets)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The Amazon resource Name (ARN) of the vector index.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of vectors to return on a page.
    #
    #   If you don't specify `maxResults`, the `ListVectors` operation uses
    #   a default value of 500.
    #
    #   If the processed dataset size exceeds 60 MB before reaching the
    #   `maxResults` value, the operation stops and returns the vectors that
    #   are retrieved up to that point, along with a `nextToken` that you
    #   can use in a subsequent request to retrieve the next set of results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous request. The value of this field is
    #   empty for an initial request.
    #   @return [String]
    #
    # @!attribute [rw] segment_count
    #   For a parallel `ListVectors` request, `segmentCount` represents the
    #   total number of vector segments into which the `ListVectors`
    #   operation will be divided. The value of `segmentCount` corresponds
    #   to the number of application workers that will perform the parallel
    #   `ListVectors` operation. For example, if you want to use four
    #   application threads to list vectors in a vector index, specify a
    #   `segmentCount` value of 4.
    #
    #   If you specify a `segmentCount` value of 1, the `ListVectors`
    #   operation will be sequential rather than parallel.
    #
    #   If you specify `segmentCount`, you must also specify `segmentIndex`.
    #   @return [Integer]
    #
    # @!attribute [rw] segment_index
    #   For a parallel `ListVectors` request, `segmentIndex` is the index of
    #   the segment from which to list vectors in the current request. It
    #   identifies an individual segment to be listed by an application
    #   worker.
    #
    #   Segment IDs are zero-based, so the first segment is always 0. For
    #   example, if you want to use four application threads to list vectors
    #   in a vector index, then the first thread specifies a `segmentIndex`
    #   value of 0, the second thread specifies 1, and so on.
    #
    #   The value of `segmentIndex` must be less than the value provided for
    #   `segmentCount`.
    #
    #   If you provide `segmentIndex`, you must also provide `segmentCount`.
    #   @return [Integer]
    #
    # @!attribute [rw] return_data
    #   If true, the vector data of each vector will be included in the
    #   response. The default value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] return_metadata
    #   If true, the metadata associated with each vector will be included
    #   in the response. The default value is `false`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectorsInput AWS API Documentation
    #
    class ListVectorsInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :max_results,
      :next_token,
      :segment_count,
      :segment_index,
      :return_data,
      :return_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   Pagination token to be used in the subsequent request. The field is
    #   empty if no further pagination is required.
    #   @return [String]
    #
    # @!attribute [rw] vectors
    #   Vectors in the current segment.
    #   @return [Array<Types::ListOutputVector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ListVectorsOutput AWS API Documentation
    #
    class ListVectorsOutput < Struct.new(
      :next_token,
      :vectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes where logs are stored and the prefix that Amazon S3 assigns
    # to all log object keys for a vector bucket.
    #
    # @!attribute [rw] target_bucket
    #   The name of the general purpose bucket that logs are delivered to.
    #   The bucket must be in the same Amazon Web Services Region and owned
    #   by the same Amazon Web Services account as the vector bucket. The
    #   bucket can't use SSE-KMS or DSSE-KMS default encryption and can't
    #   have S3 Object Lock enabled.
    #
    #   The bucket also can't have Requester Pays enabled. S3 Vectors
    #   doesn't check for Requester Pays when you enable or update logging.
    #   If the target bucket has Requester Pays enabled, log records can't
    #   be delivered and are lost.
    #
    #   You can deliver logs from multiple vector buckets to the same target
    #   bucket. In this case, choose a different `targetPrefix` for each
    #   vector bucket so that you can tell their log objects apart.
    #   @return [String]
    #
    # @!attribute [rw] target_prefix
    #   The prefix for the keys of the log objects that are delivered to the
    #   target bucket. Specify an empty string if you don't want to add a
    #   prefix. The prefix can be up to 800 bytes in UTF-8 encoding.
    #   @return [String]
    #
    # @!attribute [rw] target_object_key_format
    #   The key format of the log objects. Log object keys are always
    #   partitioned by date.
    #   @return [Types::TargetObjectKeyFormat]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/LoggingEnabled AWS API Documentation
    #
    class LoggingEnabled < Struct.new(
      :target_bucket,
      :target_prefix,
      :target_object_key_format)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata configuration for a vector index.
    #
    # @!attribute [rw] non_filterable_metadata_keys
    #   Non-filterable metadata keys allow you to enrich vectors with
    #   additional context during storage and retrieval. You can't use
    #   these keys in metadata filters. You can still make a non-filterable
    #   key full-text searchable by configuring it separately in
    #   `textSearchConfigurations`. You can retrieve non-filterable metadata
    #   keys after finding the vectors. For more information about
    #   non-filterable metadata keys, see [Vectors][1] and [Limitations and
    #   restrictions][2] in the *Amazon S3 User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-vectors.html
    #   [2]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-limitations.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] text_search_configurations
    #   Full-text search configurations for searchable metadata keys.
    #   @return [Array<Types::TextSearchConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/MetadataConfiguration AWS API Documentation
    #
    class MetadataConfiguration < Struct.new(
      :non_filterable_metadata_keys,
      :text_search_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Text search configurations to add to a vector index.
    #
    # @!attribute [rw] text_search_configurations
    #   Text search configurations to add. Amazon S3 Vectors begins building
    #   the corresponding full-text indexes after the update is accepted.
    #   @return [Array<Types::TextSearchConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/MetadataConfigurationAdd AWS API Documentation
    #
    class MetadataConfigurationAdd < Struct.new(
      :text_search_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Text search configurations to delete from a vector index.
    #
    # @!attribute [rw] text_search_configurations
    #   Searchable metadata keys whose text search configurations to delete.
    #   @return [Array<Types::TextSearchConfigurationKey>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/MetadataConfigurationDelete AWS API Documentation
    #
    class MetadataConfigurationDelete < Struct.new(
      :text_search_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was rejected because the specified resource can't be
    # found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/NotFoundException AWS API Documentation
    #
    class NotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Amazon S3 keys for log objects are partitioned in the following
    # format:
    # `[DestinationPrefix][SourceAccountId]/[SourceRegion]/[SourceBucket]/[YYYY]/[MM]/[DD]/[YYYY]-[MM]-[DD]-[hh]-[mm]-[ss]-[UniqueString]`
    #
    # `DestinationPrefix` is the value of `targetPrefix`, and `SourceBucket`
    # is the name of the source vector bucket.
    #
    # @!attribute [rw] partition_date_source
    #   The date to use for the log object key partitions. Valid values are
    #   `EventTime`, the time that the requests in the log were made, and
    #   `DeliveryTime`, the time that the log was delivered.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PartitionedPrefix AWS API Documentation
    #
    class PartitionedPrefix < Struct.new(
      :partition_date_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attributes of a vector to add to a vector index.
    #
    # @!attribute [rw] key
    #   The name of the vector. The key uniquely identifies the vector in a
    #   vector index.
    #   @return [String]
    #
    # @!attribute [rw] data
    #   The vector data of the vector.
    #
    #   Vector dimensions must match the dimension count that's configured
    #   for the vector index.
    #
    #   * For the `cosine` distance metric, zero vectors (vectors containing
    #     all zeros) aren't allowed.
    #
    #   * For both `cosine` and `euclidean` distance metrics, vector data
    #     must contain only valid floating-point values. Invalid values such
    #     as NaN (Not a Number) or Infinity aren't allowed.
    #   @return [Types::VectorData]
    #
    # @!attribute [rw] metadata
    #   Metadata about the vector. All metadata entries undergo validation
    #   to ensure they meet the format requirements for size and data types.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutInputVector AWS API Documentation
    #
    class PutInputVector < Struct.new(
      :key,
      :data,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket to update.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket to update.
    #   @return [String]
    #
    # @!attribute [rw] default_index_mode
    #   The default mode to assign to new vector indexes in the vector
    #   bucket. This change doesn't affect existing vector indexes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketDefaultIndexModeInput AWS API Documentation
    #
    class PutVectorBucketDefaultIndexModeInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :default_index_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketDefaultIndexModeOutput AWS API Documentation
    #
    class PutVectorBucketDefaultIndexModeOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket. Specify either `vectorBucketName` or
    #   `vectorBucketArn`.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket. Specify either
    #   `vectorBucketName` or `vectorBucketArn`.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_logging_status
    #   The logging status to apply to the vector bucket. To disable
    #   logging, specify an empty `vectorBucketLoggingStatus`.
    #   @return [Types::VectorBucketLoggingStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketLoggingInput AWS API Documentation
    #
    class PutVectorBucketLoggingInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :vector_bucket_logging_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketLoggingOutput AWS API Documentation
    #
    class PutVectorBucketLoggingOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The `JSON` that defines the policy. For more information about
    #   bucket policies for S3 Vectors, see [Managing vector bucket
    #   policies][1] in the *Amazon S3 User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-bucket-policy.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketPolicyInput AWS API Documentation
    #
    class PutVectorBucketPolicyInput < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorBucketPolicyOutput AWS API Documentation
    #
    class PutVectorBucketPolicyOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index where you want to write vectors.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index where you want to write vectors.
    #   @return [String]
    #
    # @!attribute [rw] vectors
    #   The vectors to add to a vector index. The number of vectors in a
    #   single request must not exceed the resource capacity, otherwise the
    #   request will be rejected with the error
    #   `ServiceUnavailableException` with the error message "Currently
    #   unable to handle the request".
    #   @return [Array<Types::PutInputVector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorsInput AWS API Documentation
    #
    class PutVectorsInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :vectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/PutVectorsOutput AWS API Documentation
    #
    class PutVectorsOutput < Aws::EmptyStructure; end

    # Contains the key and optional distance, relevance scores, and metadata
    # for a vector returned by the `QueryVectors` operation.
    #
    # @!attribute [rw] distance
    #   The measure of similarity between the vector in the response and the
    #   query vector.
    #   @return [Float]
    #
    # @!attribute [rw] scores
    #   The relevance scores for a full-text-only or hybrid result, when
    #   requested through `returnScores`.
    #   @return [Types::QueryScores]
    #
    # @!attribute [rw] key
    #   The key of the matching vector.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   The metadata associated with the vector, if requested.
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryOutputVector AWS API Documentation
    #
    class QueryOutputVector < Struct.new(
      :distance,
      :scores,
      :key,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Relevance scores for a full-text-only or hybrid search result.
    #
    # @!attribute [rw] fused
    #   The Reciprocal Rank Fusion (RRF) score that combines the vector and
    #   full-text rankings. This field is returned only for hybrid requests.
    #   @return [Float]
    #
    # @!attribute [rw] bm25_scores
    #   The BM25 scores for the searchable metadata keys that the result
    #   matched.
    #   @return [Array<Types::Bm25Score>]
    #
    # @!attribute [rw] vector_distance
    #   The distance from the query vector. This field is returned when a
    #   hybrid result matches the vector search.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryScores AWS API Documentation
    #
    class QueryScores < Struct.new(
      :fused,
      :bm25_scores,
      :vector_distance)
      SENSITIVE = []
      include Aws::Structure
    end

    # A full-text search query for a single metadata key.
    #
    # @!attribute [rw] text
    #   The full-text query string.
    #   @return [String]
    #
    # @!attribute [rw] metadata_key
    #   The searchable metadata key to query.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryText AWS API Documentation
    #
    class QueryText < Struct.new(
      :text,
      :metadata_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index that you want to query.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The ARN of the vector index that you want to query.
    #   @return [String]
    #
    # @!attribute [rw] top_k
    #   The number of results to return for each query.
    #   @return [Integer]
    #
    # @!attribute [rw] query_vector
    #   The query vector for vector similarity search. The query vector must
    #   have the same dimension as the vector index. For example, if the
    #   vector index has 384 dimensions, the query vector must also have 384
    #   dimensions. You can omit this parameter when you supply `queryTexts`
    #   to perform a full-text-only search. A request must include
    #   `queryVector`, `queryTexts`, or both.
    #   @return [Types::VectorData]
    #
    # @!attribute [rw] filter
    #   Metadata filter to apply during the query. For more information
    #   about metadata keys, see [Metadata filtering][1] in the *Amazon S3
    #   User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/s3-vectors-metadata-filtering.html
    #   @return [Hash,Array,String,Numeric,Boolean]
    #
    # @!attribute [rw] query_mode
    #   The mode to use to process the query. If you don't specify a query
    #   mode, the operation uses the mode that's currently configured for
    #   the vector index.
    #
    #   Valid values:
    #
    #   * `CLASSIC` - Applies metadata filters during the vector search. You
    #     can't specify `CLASSIC` for an `ENHANCED` index.
    #
    #   * `ENHANCED` - Applies metadata filters before the vector search.
    #   @return [String]
    #
    # @!attribute [rw] return_metadata
    #   Indicates whether to include metadata in the response. The default
    #   value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] return_distance
    #   Indicates whether to include the computed distance in the response.
    #   The default value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] query_texts
    #   Full-text queries for searchable metadata keys. Omit `queryVector`
    #   to run a full-text-only search, or provide both fields to run a
    #   hybrid search. Each entry must target a distinct searchable metadata
    #   key.
    #   @return [Array<Types::QueryText>]
    #
    # @!attribute [rw] return_scores
    #   Indicates whether to include relevance scores in the response.
    #   Full-text-only results can include BM25 scores. Hybrid results can
    #   also include a Reciprocal Rank Fusion (RRF) score and vector
    #   distance. This setting doesn't add scores to vector-only requests.
    #   The default value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] next_token
    #   Pagination token from a previous request. The value of this field is
    #   empty for an initial request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryVectorsInput AWS API Documentation
    #
    class QueryVectorsInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :top_k,
      :query_vector,
      :filter,
      :query_mode,
      :return_metadata,
      :return_distance,
      :query_texts,
      :return_scores,
      :next_token)
      SENSITIVE = [:query_texts]
      include Aws::Structure
    end

    # @!attribute [rw] vectors
    #   The matching vector results in ranked order. Results are ranked by
    #   vector distance for a vector-only search, by BM25 relevance for a
    #   full-text-only search, and by RRF score for a hybrid search.
    #   @return [Array<Types::QueryOutputVector>]
    #
    # @!attribute [rw] distance_metric
    #   The distance metric that was used for the similarity search
    #   calculation. This is the same distance metric that was configured
    #   for the vector index when it was created.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Pagination token to be used in the subsequent page request. The
    #   field is empty if no further pagination is required.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/QueryVectorsOutput AWS API Documentation
    #
    class QueryVectorsOutput < Struct.new(
      :vectors,
      :distance_metric,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request timed out. Retry your request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/RequestTimeoutException AWS API Documentation
    #
    class RequestTimeoutException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Your request exceeds a service quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The service is unavailable. Wait briefly and retry your request. If it
    # continues to fail, increase your waiting time between retries.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ServiceUnavailableException AWS API Documentation
    #
    class ServiceUnavailableException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource
    #   that you're applying tags to. The tagged resource can be a vector
    #   bucket or a vector index.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The user-defined tag that you want to add to the specified S3
    #   Vectors resource. For more information, see [Tagging for cost
    #   allocation or attribute-based access control (ABAC)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TagResourceOutput AWS API Documentation
    #
    class TagResourceOutput < Aws::EmptyStructure; end

    # The key format of the log objects. Only `partitionedPrefix` is
    # supported.
    #
    # @!attribute [rw] partitioned_prefix
    #   Partitions log object keys by date.
    #   @return [Types::PartitionedPrefix]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TargetObjectKeyFormat AWS API Documentation
    #
    class TargetObjectKeyFormat < Struct.new(
      :partitioned_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # A full-text search configuration for a single metadata key.
    #
    # @!attribute [rw] metadata_key
    #   The metadata key to make full-text searchable.
    #   @return [String]
    #
    # @!attribute [rw] language
    #   The language that the text search analyzer uses. Valid values are
    #   `en` (English), `fr` (French), `es` (Spanish), `pt` (Portuguese),
    #   `it` (Italian), `de` (German), `nl` (Dutch), `zh` (Chinese), `ja`
    #   (Japanese), and `ko` (Korean). If you don't specify a language,
    #   Amazon S3 Vectors uses the default standard analyzer.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The backfill status of the text search configuration. Valid values
    #   are `ACTIVE`, which indicates that the analyzer is built and serving
    #   queries, and `BUILDING`, which indicates that the analyzer is being
    #   backfilled and isn't yet serving queries. This field is returned by
    #   `GetIndex`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TextSearchConfiguration AWS API Documentation
    #
    class TextSearchConfiguration < Struct.new(
      :metadata_key,
      :language,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A searchable metadata key that identifies a text search configuration.
    #
    # @!attribute [rw] metadata_key
    #   The searchable metadata key whose text search configuration to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TextSearchConfigurationKey AWS API Documentation
    #
    class TextSearchConfigurationKey < Struct.new(
      :metadata_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/TooManyRequestsException AWS API Documentation
    #
    class TooManyRequestsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the Amazon S3 Vectors resource
    #   that you're removing tags from. The tagged resource can be a vector
    #   bucket or a vector index.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The array of tag keys that you're removing from the S3 Vectors
    #   resource. For more information, see [Tagging for cost allocation or
    #   attribute-based access control (ABAC)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonS3/latest/userguide/tagging.html
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UntagResourceOutput AWS API Documentation
    #
    class UntagResourceOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index to update.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the vector index to update.
    #   @return [String]
    #
    # @!attribute [rw] index_mode
    #   The new mode for the vector index.
    #
    #   Valid values:
    #
    #   * `CLASSIC` - Applies metadata filters during the vector search. You
    #     can specify `CLASSIC` only for a vector index in a vector bucket
    #     created before September 30, 2026.
    #
    #   * `ENHANCED` - Applies metadata filters before the vector search.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateIndexModeInput AWS API Documentation
    #
    class UpdateIndexModeInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :index_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateIndexModeOutput AWS API Documentation
    #
    class UpdateIndexModeOutput < Aws::EmptyStructure; end

    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket that contains the vector index.
    #   @return [String]
    #
    # @!attribute [rw] index_name
    #   The name of the vector index to update.
    #   @return [String]
    #
    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the vector index to update.
    #   @return [String]
    #
    # @!attribute [rw] add
    #   Text search configurations to add to the vector index.
    #   @return [Types::MetadataConfigurationAdd]
    #
    # @!attribute [rw] delete
    #   Text search configurations to delete from the vector index.
    #   @return [Types::MetadataConfigurationDelete]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateMetadataConfigurationInput AWS API Documentation
    #
    class UpdateMetadataConfigurationInput < Struct.new(
      :vector_bucket_name,
      :index_name,
      :index_arn,
      :add,
      :delete)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] index_arn
    #   The Amazon Resource Name (ARN) of the updated vector index.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/UpdateMetadataConfigurationOutput AWS API Documentation
    #
    class UpdateMetadataConfigurationOutput < Struct.new(
      :index_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested action isn't valid.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   A list of specific validation failures that are encountered during
    #   input processing. Each entry in the list contains a path to the
    #   field that failed validation and a detailed message that explains
    #   why the validation failed. To satisfy multiple constraints, a field
    #   can appear multiple times in this list if it failed. You can use the
    #   information to identify and fix the specific validation issues in
    #   your request.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a validation exception.
    #
    # @!attribute [rw] path
    #   A path about the validation exception.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message about the validation exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :path,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attributes of a vector bucket.
    #
    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   Date and time when the vector bucket was created.
    #   @return [Time]
    #
    # @!attribute [rw] encryption_configuration
    #   The encryption configuration for the vector bucket.
    #   @return [Types::EncryptionConfiguration]
    #
    # @!attribute [rw] default_index_mode
    #   The mode that is automatically assigned to new vector indexes in the
    #   vector bucket. Changing the default index mode doesn't affect
    #   existing vector indexes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/VectorBucket AWS API Documentation
    #
    class VectorBucket < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :creation_time,
      :encryption_configuration,
      :default_index_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The server access logging status of a vector bucket. To enable
    # logging, specify `loggingEnabled`. To disable logging, specify an
    # empty `vectorBucketLoggingStatus`.
    #
    # @!attribute [rw] logging_enabled
    #   Where logs for the vector bucket are delivered and how the log
    #   objects are named. Must be populated to enable logging.
    #   @return [Types::LoggingEnabled]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/VectorBucketLoggingStatus AWS API Documentation
    #
    class VectorBucketLoggingStatus < Struct.new(
      :logging_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a vector bucket.
    #
    # @!attribute [rw] vector_bucket_name
    #   The name of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] vector_bucket_arn
    #   The Amazon Resource Name (ARN) of the vector bucket.
    #   @return [String]
    #
    # @!attribute [rw] creation_time
    #   Date and time when the vector bucket was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/VectorBucketSummary AWS API Documentation
    #
    class VectorBucketSummary < Struct.new(
      :vector_bucket_name,
      :vector_bucket_arn,
      :creation_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The vector data in different formats.
    #
    # @note VectorData is a union - when making an API calls you must set exactly one of the members.
    #
    # @note VectorData is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of VectorData corresponding to the set member.
    #
    # @!attribute [rw] float32
    #   The vector data as 32-bit floating point numbers. The number of
    #   elements in this array must exactly match the dimension of the
    #   vector index where the operation is being performed.
    #   @return [Array<Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/s3vectors-2025-07-15/VectorData AWS API Documentation
    #
    class VectorData < Struct.new(
      :float32,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Float32 < VectorData; end
      class Unknown < VectorData; end
    end

  end
end

