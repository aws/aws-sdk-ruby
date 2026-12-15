# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::ECRPublic
  module Types

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repositories to associate. If you
    #   do not specify a registry, the default public registry is assumed.
    #   You can specify only your own account ID. Cross-account access
    #   through a repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the source repository. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_name
    #   The name of the repository to associate with the source repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_type
    #   The type of the repository to associate with the source repository.
    #   This must be different from the type of the source repository. Valid
    #   values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociateRepositoriesRequest AWS API Documentation
    #
    class AssociateRepositoriesRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :associated_repository_name,
      :associated_repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_name
    #   The name of the repository that's associated with the source
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_type
    #   The type of the repository that's associated with the source
    #   repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociateRepositoriesResponse AWS API Documentation
    #
    class AssociateRepositoriesResponse < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :associated_repository_name,
      :associated_repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that identifies a repository that's associated with another
    # repository.
    #
    # @!attribute [rw] repository_name
    #   The name of the associated repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the associated repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociatedRepository AWS API Documentation
    #
    class AssociatedRepository < Struct.new(
      :repository_name,
      :repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # One of the specified repositories is already associated with another
    # repository. A repository can have only one associated repository. Use
    # `DisassociateRepositories` to remove the existing association, then
    # try again.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociationAlreadyExistsException AWS API Documentation
    #
    class AssociationAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified repositories aren't associated. Check the repository
    # names and types, and use `DescribePremiumRepositories` or
    # `DescribeRepositories` to check the current association.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AssociationNotFoundException AWS API Documentation
    #
    class AssociationNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An authorization token data object that corresponds to a public
    # registry.
    #
    # @!attribute [rw] authorization_token
    #   A base64-encoded string that contains authorization data for a
    #   public Amazon ECR registry. When the string is decoded, it's
    #   presented in the format `user:password` for public registry
    #   authentication using `docker login`.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The Unix time in seconds and milliseconds when the authorization
    #   token expires. Authorization tokens are valid for 12 hours.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/AuthorizationData AWS API Documentation
    #
    class AuthorizationData < Struct.new(
      :authorization_token,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, associated
    #   with the public registry that contains the image layers to check. If
    #   you do not specify a registry, the default public registry is
    #   assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that's associated with the image layers
    #   to check.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] layer_digests
    #   The digests of the image layers to check.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchCheckLayerAvailabilityRequest AWS API Documentation
    #
    class BatchCheckLayerAvailabilityRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :layer_digests)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] layers
    #   A list of image layer objects that correspond to the image layer
    #   references in the request.
    #   @return [Array<Types::Layer>]
    #
    # @!attribute [rw] failures
    #   Any failures associated with the call.
    #   @return [Array<Types::LayerFailure>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchCheckLayerAvailabilityResponse AWS API Documentation
    #
    class BatchCheckLayerAvailabilityResponse < Struct.new(
      :layers,
      :failures)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry that contains the image to delete. If
    #   you do not specify a registry, the default public registry is
    #   assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository in a public registry that contains the image to
    #   delete.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] image_ids
    #   A list of image ID references that correspond to images to delete.
    #   The format of the `imageIds` reference is `imageTag=tag` or
    #   `imageDigest=digest`.
    #   @return [Array<Types::ImageIdentifier>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchDeleteImageRequest AWS API Documentation
    #
    class BatchDeleteImageRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_ids
    #   The image IDs of the deleted images.
    #   @return [Array<Types::ImageIdentifier>]
    #
    # @!attribute [rw] failures
    #   Any failures associated with the call.
    #   @return [Array<Types::ImageFailure>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/BatchDeleteImageResponse AWS API Documentation
    #
    class BatchDeleteImageResponse < Struct.new(
      :image_ids,
      :failures)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, associated
    #   with the registry where layers are uploaded. If you do not specify a
    #   registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository in a public registry to associate with
    #   the image layer.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] upload_id
    #   The upload ID from a previous `InitiateLayerUpload` operation to
    #   associate with the image layer.
    #   @return [String]
    #
    # @!attribute [rw] layer_digests
    #   The `sha256` digest of the image layer.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CompleteLayerUploadRequest AWS API Documentation
    #
    class CompleteLayerUploadRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :upload_id,
      :layer_digests)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The public registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] upload_id
    #   The upload ID that's associated with the layer.
    #   @return [String]
    #
    # @!attribute [rw] layer_digest
    #   The `sha256` digest of the image layer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CompleteLayerUploadResponse AWS API Documentation
    #
    class CompleteLayerUploadResponse < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :upload_id,
      :layer_digest)
      SENSITIVE = []
      include Aws::Structure
    end

    # Another operation is in progress on the same resource. Wait and then
    # retry the request.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the container image involved in
    # a finding.
    #
    # @!attribute [rw] architecture
    #   The architecture of the image.
    #   @return [String]
    #
    # @!attribute [rw] author
    #   The image author.
    #   @return [String]
    #
    # @!attribute [rw] image_hash
    #   The digest of the image.
    #   @return [String]
    #
    # @!attribute [rw] image_tags
    #   The image tags that are associated with the image.
    #   @return [Array<String>]
    #
    # @!attribute [rw] platform
    #   The platform of the image.
    #   @return [String]
    #
    # @!attribute [rw] pushed_at
    #   The date and time the image was pushed.
    #   @return [Time]
    #
    # @!attribute [rw] registry
    #   The registry that the image is in.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that the image is in.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ContainerImageDetails AWS API Documentation
    #
    class ContainerImageDetails < Struct.new(
      :architecture,
      :author,
      :image_hash,
      :image_tags,
      :platform,
      :pushed_at,
      :registry,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name to use for the premium repository. You can specify the name
    #   on its own (for example `nginx-web-app`) or prepend a namespace to
    #   group the repository into a category (for example
    #   `project-a/nginx-web-app`). You can give a premium repository the
    #   same name as a free repository in the same registry.
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   The details about the premium repository that are publicly visible
    #   in the Amazon ECR Public Gallery. A premium repository is listed in
    #   the Amazon ECR Public Gallery when it's `AVAILABLE` and at least
    #   one of its Amazon Web Services Marketplace products is public.
    #   @return [Types::RepositoryCatalogDataInput]
    #
    # @!attribute [rw] marketplace_products
    #   The list of Amazon Web Services Marketplace product IDs for the
    #   premium repository. You can specify from one to five product IDs.
    #   Your account must own each product, and each product must have an
    #   Amazon ECR Public Premium delivery option. You can't specify the
    #   same product ID more than once.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   The metadata that you apply to the premium repository to help
    #   categorize and organize your repositories. Each tag consists of a
    #   key and an optional value. You define both of them. Tag keys can
    #   have a maximum character length of 128 characters, and tag values
    #   can have a maximum length of 256 characters.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreatePremiumRepositoryRequest AWS API Documentation
    #
    class CreatePremiumRepositoryRequest < Struct.new(
      :repository_name,
      :catalog_data,
      :marketplace_products,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] premium_repository
    #   The premium repository that was created.
    #   @return [Types::PremiumRepository]
    #
    # @!attribute [rw] catalog_data
    #   The catalog data for the premium repository that was created.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreatePremiumRepositoryResponse AWS API Documentation
    #
    class CreatePremiumRepositoryResponse < Struct.new(
      :premium_repository,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name to use for the repository. This appears publicly in the
    #   Amazon ECR Public Gallery. The repository name can be specified on
    #   its own (for example `nginx-web-app`) or prepended with a namespace
    #   to group the repository into a category (for example
    #   `project-a/nginx-web-app`).
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   The details about the repository that are publicly visible in the
    #   Amazon ECR Public Gallery.
    #   @return [Types::RepositoryCatalogDataInput]
    #
    # @!attribute [rw] tags
    #   The metadata that you apply to each repository to help categorize
    #   and organize your repositories. Each tag consists of a key and an
    #   optional value. You define both of them. Tag keys can have a maximum
    #   character length of 128 characters, and tag values can have a
    #   maximum length of 256 characters.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreateRepositoryRequest AWS API Documentation
    #
    class CreateRepositoryRequest < Struct.new(
      :repository_name,
      :catalog_data,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository
    #   The repository that was created.
    #   @return [Types::Repository]
    #
    # @!attribute [rw] catalog_data
    #   The catalog data for the repository that was created.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CreateRepositoryResponse AWS API Documentation
    #
    class CreateRepositoryResponse < Struct.new(
      :repository,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a CVSS score for a finding, including the base score, scoring
    # vector, CVSS version, and the source of the score.
    #
    # @!attribute [rw] base_score
    #   The base CVSS score that's used for the finding.
    #   @return [Float]
    #
    # @!attribute [rw] scoring_vector
    #   The vector string of the CVSS score.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source of the CVSS score.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of CVSS that's used for the score.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CvssScore AWS API Documentation
    #
    class CvssScore < Struct.new(
      :base_score,
      :scoring_vector,
      :source,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an adjustment that Amazon Inspector made to the CVSS
    # score of a finding.
    #
    # @!attribute [rw] metric
    #   The metric that was used to adjust the CVSS score.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that the CVSS score was adjusted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CvssScoreAdjustment AWS API Documentation
    #
    class CvssScoreAdjustment < Struct.new(
      :metric,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the CVSS score that Amazon Inspector used for a finding,
    # including its scoring vector, version, source, and any adjustments.
    #
    # @!attribute [rw] adjustments
    #   An object that contains details about the adjustments to the CVSS
    #   score.
    #   @return [Array<Types::CvssScoreAdjustment>]
    #
    # @!attribute [rw] score
    #   The CVSS score.
    #   @return [Float]
    #
    # @!attribute [rw] score_source
    #   The source of the CVSS data.
    #   @return [String]
    #
    # @!attribute [rw] scoring_vector
    #   The vector for the CVSS score.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The CVSS version that's used in scoring.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/CvssScoreDetails AWS API Documentation
    #
    class CvssScoreDetails < Struct.new(
      :adjustments,
      :score,
      :score_source,
      :scoring_vector,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository policy to
    #   delete. If you do not specify a registry, the default public
    #   registry is assumed. You can specify only your own account ID.
    #   Cross-account access through a repository policy isn't supported
    #   for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository that's associated with the
    #   repository policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepositoryPolicyRequest AWS API Documentation
    #
    class DeletePremiumRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy that was deleted from the premium
    #   repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepositoryPolicyResponse AWS API Documentation
    #
    class DeletePremiumRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository to delete. If
    #   you do not specify a registry, the default public registry is
    #   assumed. You can specify only your own account ID. Cross-account
    #   access through a repository policy isn't supported for this
    #   operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepositoryRequest AWS API Documentation
    #
    class DeletePremiumRepositoryRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] premium_repository
    #   The premium repository that was deleted. Only the `registryId`,
    #   `repositoryName`, `repositoryArn`, `repositoryUri`, and `createdAt`
    #   fields are returned.
    #   @return [Types::PremiumRepository]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletePremiumRepositoryResponse AWS API Documentation
    #
    class DeletePremiumRepositoryResponse < Struct.new(
      :premium_repository)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository policy to delete. If
    #   you do not specify a registry, the default public registry is
    #   assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that's associated with the repository
    #   policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepositoryPolicyRequest AWS API Documentation
    #
    class DeleteRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy that was deleted from the repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepositoryPolicyResponse AWS API Documentation
    #
    class DeleteRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository to delete. If you do
    #   not specify a registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository to delete.
    #   @return [String]
    #
    # @!attribute [rw] force
    #   The force option can be used to delete a repository that contains
    #   images. If the force option is not used, the repository must be
    #   empty prior to deletion.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepositoryRequest AWS API Documentation
    #
    class DeleteRepositoryRequest < Struct.new(
      :registry_id,
      :repository_name,
      :force)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository
    #   The repository that was deleted.
    #   @return [Types::Repository]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeleteRepositoryResponse AWS API Documentation
    #
    class DeleteRepositoryResponse < Struct.new(
      :repository)
      SENSITIVE = []
      include Aws::Structure
    end

    # You can't delete this image directly because the premium repository
    # is no longer in the `DRAFT` state. To remove the image, use
    # `SetImageStatus` to deprecate it.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DeletionNotAllowedException AWS API Documentation
    #
    class DeletionNotAllowedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name of the premium repository that contains the image tags to
    #   describe.
    #   @return [String]
    #
    # @!attribute [rw] registry_alias
    #   The registry alias of the publisher that owns the premium
    #   repository. The alias is the first part of the premium repository
    #   URI.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledImageTags` request where you used `maxResults` and
    #   the results exceeded the value of that parameter. Pagination
    #   continues from the end of the previous results that returned the
    #   `nextToken` value. If there are no more results to return, this
    #   value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `DescribeEntitledImageTags`
    #   returns in paginated output. When you use this parameter,
    #   `DescribeEntitledImageTags` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribeEntitledImageTags` request
    #   with the returned `nextToken` value. You can specify a value between
    #   1 and 1000. If you don't use this parameter,
    #   `DescribeEntitledImageTags` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImageTagsRequest AWS API Documentation
    #
    class DescribeEntitledImageTagsRequest < Struct.new(
      :repository_name,
      :registry_alias,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name of the premium repository that's associated with the
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] registry_alias
    #   The registry alias that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] image_tag_details
    #   The image tag details for the images in the premium repository.
    #   @return [Array<Types::EntitledImageTagDetail>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future
    #   `DescribeEntitledImageTags` request. When the results of a
    #   `DescribeEntitledImageTags` request exceed `maxResults`, you can use
    #   this value to retrieve the next page of results. If there are no
    #   more results to return, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImageTagsResponse AWS API Documentation
    #
    class DescribeEntitledImageTagsResponse < Struct.new(
      :repository_name,
      :registry_alias,
      :image_tag_details,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name of the premium repository that contains the images to
    #   describe.
    #   @return [String]
    #
    # @!attribute [rw] registry_alias
    #   The registry alias of the publisher that owns the premium
    #   repository. The alias is the first part of the premium repository
    #   URI.
    #   @return [String]
    #
    # @!attribute [rw] image_ids
    #   The list of image IDs for the requested premium repository. If you
    #   specify images with `imageIds`, you can't use `maxResults` or
    #   `nextToken`.
    #   @return [Array<Types::ImageIdentifier>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledImages` request where you used `maxResults` and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `DescribeEntitledImages` returns
    #   in paginated output. When you use this parameter,
    #   `DescribeEntitledImages` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribeEntitledImages` request
    #   with the returned `nextToken` value. You can specify a value between
    #   1 and 1000. If you don't use this parameter,
    #   `DescribeEntitledImages` returns up to 100 results and a `nextToken`
    #   value, if applicable.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImagesRequest AWS API Documentation
    #
    class DescribeEntitledImagesRequest < Struct.new(
      :repository_name,
      :registry_alias,
      :image_ids,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The name of the premium repository that's associated with the
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] registry_alias
    #   The registry alias that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] image_details
    #   A list of `EntitledImageDetail` objects that contain data about the
    #   images.
    #   @return [Array<Types::EntitledImageDetail>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future
    #   `DescribeEntitledImages` request. When the results of a
    #   `DescribeEntitledImages` request exceed `maxResults`, you can use
    #   this value to retrieve the next page of results. If there are no
    #   more results to return, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledImagesResponse AWS API Documentation
    #
    class DescribeEntitledImagesResponse < Struct.new(
      :repository_name,
      :registry_alias,
      :image_details,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeEntitledRepositories` request. Pagination continues from
    #   the end of the previous results. A `nextToken` is valid only for the
    #   account that received it. If the request fails with
    #   `InvalidParameterException` because the token no longer matches,
    #   start again without a `nextToken`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `DescribeEntitledRepositories`
    #   returns in paginated output. You can specify a value between 1 and
    #   1000. If you don't use this parameter,
    #   `DescribeEntitledRepositories` returns up to 100 results. A page can
    #   contain fewer than `maxResults` results, or none, and still return a
    #   `nextToken`. Keep sending requests until `nextToken` is `null`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledRepositoriesRequest AWS API Documentation
    #
    class DescribeEntitledRepositoriesRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repositories
    #   A list of premium repositories that you're entitled to. Each entry
    #   is a repository and product pair. A repository that you can access
    #   through more than one product appears once for each product, and the
    #   same pair can appear on more than one page. Group entries by
    #   `repositoryArn`.
    #   @return [Array<Types::EntitledRepository>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future
    #   `DescribeEntitledRepositories` request. When the results of a
    #   `DescribeEntitledRepositories` request exceed `maxResults`, you can
    #   use this value to retrieve the next page of results. If there are no
    #   more results to return, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeEntitledRepositoriesResponse AWS API Documentation
    #
    class DescribeEntitledRepositoriesResponse < Struct.new(
      :repositories,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository where the image is. If
    #   you do not specify a registry, the default public registry is
    #   assumed. You can specify only your own account ID. Cross-account
    #   access through a repository policy isn't supported for this
    #   operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository that contains the image to describe scan findings
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. Currently, image scanning is supported
    #   only for premium repositories, so you must specify `PREMIUM`. If you
    #   don't specify a type, Amazon ECR uses `FREE`, and the request fails
    #   with `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] image_id
    #   The image ID of the image to describe scan findings for.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImageScanFindings` request where you used `maxResults` and
    #   the results exceeded the value of that parameter. Pagination
    #   continues from the end of the previous results that returned the
    #   `nextToken` value. If there are no more results to return, this
    #   value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `DescribeImageScanFindings`
    #   returns in paginated output. When you use this parameter,
    #   `DescribeImageScanFindings` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribeImageScanFindings` request
    #   with the returned `nextToken` value. You can specify a value between
    #   1 and 100. If you don't use this parameter,
    #   `DescribeImageScanFindings` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageScanFindingsRequest AWS API Documentation
    #
    class DescribeImageScanFindingsRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_id,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] image_id
    #   The image ID that's associated with the request.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] image_scan_status
    #   The current state of the scan.
    #   @return [Types::ImageScanStatus]
    #
    # @!attribute [rw] image_scan_findings
    #   The information about the last completed image scan.
    #   @return [Types::ImageScanFindings]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future
    #   `DescribeImageScanFindings` request. When the results of a
    #   `DescribeImageScanFindings` request exceed `maxResults`, you can use
    #   this value to retrieve the next page of results. If there are no
    #   more results to return, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageScanFindingsResponse AWS API Documentation
    #
    class DescribeImageScanFindingsResponse < Struct.new(
      :registry_id,
      :repository_name,
      :image_id,
      :image_scan_status,
      :image_scan_findings,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository where images are
    #   described. If you do not specify a registry, the default public
    #   registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that contains the image tag details to
    #   describe.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImageTags` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #   If you specify images with `imageIds`, you can't use this option.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeImageTags` in paginated output. When this parameter is
    #   used, `DescribeImageTags` only returns `maxResults` results in a
    #   single page along with a `nextToken` response element. You can see
    #   the remaining results of the initial request by sending another
    #   `DescribeImageTags` request with the returned `nextToken` value.
    #   This value can be between 1 and 1000. If this parameter isn't used,
    #   then `DescribeImageTags` returns up to 100 results and a `nextToken`
    #   value, if applicable. If you specify images with `imageIds`, you
    #   can't use this option.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageTagsRequest AWS API Documentation
    #
    class DescribeImageTagsRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_tag_details
    #   The image tag details for the images in the requested repository.
    #   @return [Array<Types::ImageTagDetail>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future `DescribeImageTags`
    #   request. When the results of a `DescribeImageTags` request exceed
    #   `maxResults`, you can use this value to retrieve the next page of
    #   results. If there are no more results to return, this value is
    #   `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImageTagsResponse AWS API Documentation
    #
    class DescribeImageTagsResponse < Struct.new(
      :image_tag_details,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository where images are
    #   described. If you do not specify a registry, the default public
    #   registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository that contains the images to describe.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] image_ids
    #   The list of image IDs for the requested repository.
    #   @return [Array<Types::ImageIdentifier>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeImages` request where `maxResults` was used and the results
    #   exceeded the value of that parameter. Pagination continues from the
    #   end of the previous results that returned the `nextToken` value. If
    #   there are no more results to return, this value is `null`. If you
    #   specify images with `imageIds`, you can't use this option.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeImages` in paginated output. When this parameter is used,
    #   `DescribeImages` only returns `maxResults` results in a single page
    #   along with a `nextToken` response element. You can see the remaining
    #   results of the initial request by sending another `DescribeImages`
    #   request with the returned `nextToken` value. This value can be
    #   between 1 and 1000. If this parameter isn't used, then
    #   `DescribeImages` returns up to 100 results and a `nextToken` value,
    #   if applicable. If you specify images with `imageIds`, you can't use
    #   this option.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImagesRequest AWS API Documentation
    #
    class DescribeImagesRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_ids,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image_details
    #   A list of `ImageDetail` objects that contain data about the image.
    #   @return [Array<Types::ImageDetail>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future `DescribeImages`
    #   request. When the results of a `DescribeImages` request exceed
    #   `maxResults`, you can use this value to retrieve the next page of
    #   results. If there are no more results to return, this value is
    #   `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeImagesResponse AWS API Documentation
    #
    class DescribeImagesResponse < Struct.new(
      :image_details,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repositories to describe.
    #   If you do not specify a registry, the default public registry is
    #   assumed. You can specify only your own account ID. Cross-account
    #   access through a repository policy isn't supported for this
    #   operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_names
    #   The names of the premium repositories to describe. If this parameter
    #   isn't specified, all premium repositories in the registry are
    #   described. If you specify repository names, you can't use
    #   `maxResults` or `nextToken`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `DescribePremiumRepositories`
    #   returns in paginated output. When you use this parameter,
    #   `DescribePremiumRepositories` returns only `maxResults` results in a
    #   single page along with a `nextToken` response element. To see the
    #   remaining results, send another `DescribePremiumRepositories`
    #   request with the returned `nextToken` value. You can specify a value
    #   between 1 and 1000. If you don't use this parameter,
    #   `DescribePremiumRepositories` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribePremiumRepositories` request where you used `maxResults`
    #   and the results exceeded the value of that parameter. Pagination
    #   continues from the end of the previous results that returned the
    #   `nextToken` value. If there are no more results to return, this
    #   value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribePremiumRepositoriesRequest AWS API Documentation
    #
    class DescribePremiumRepositoriesRequest < Struct.new(
      :registry_id,
      :repository_names,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repositories
    #   A list of premium repository objects that describe the premium
    #   repositories.
    #   @return [Array<Types::PremiumRepository>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future
    #   `DescribePremiumRepositories` request. When the results of a
    #   `DescribePremiumRepositories` request exceed `maxResults`, you can
    #   use this value to retrieve the next page of results. If there are no
    #   more results to return, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribePremiumRepositoriesResponse AWS API Documentation
    #
    class DescribePremiumRepositoriesResponse < Struct.new(
      :repositories,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeRegistries` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeRegistries` in paginated output. When this parameter is
    #   used, `DescribeRegistries` only returns `maxResults` results in a
    #   single page along with a `nextToken` response element. The remaining
    #   results of the initial request can be seen by sending another
    #   `DescribeRegistries` request with the returned `nextToken` value.
    #   This value can be between 1 and 1000. If this parameter isn't used,
    #   then `DescribeRegistries` returns up to 100 results and a
    #   `nextToken` value, if applicable.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRegistriesRequest AWS API Documentation
    #
    class DescribeRegistriesRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registries
    #   An object that contains the details for a public registry.
    #   @return [Array<Types::Registry>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future `DescribeRepositories`
    #   request. If the results of a `DescribeRepositories` request exceed
    #   `maxResults`, you can use this value to retrieve the next page of
    #   results. If there are no more results, this value is `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRegistriesResponse AWS API Documentation
    #
    class DescribeRegistriesResponse < Struct.new(
      :registries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repositories to be described. If you do
    #   not specify a registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_names
    #   A list of repositories to describe. If this parameter is omitted,
    #   then all repositories in a registry are described.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `DescribeRepositories` request where `maxResults` was used and the
    #   results exceeded the value of that parameter. Pagination continues
    #   from the end of the previous results that returned the `nextToken`
    #   value. If there are no more results to return, this value is `null`.
    #   If you specify repositories with `repositoryNames`, you can't use
    #   this option.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of repository results that's returned by
    #   `DescribeRepositories` in paginated output. When this parameter is
    #   used, `DescribeRepositories` only returns `maxResults` results in a
    #   single page along with a `nextToken` response element. You can see
    #   the remaining results of the initial request by sending another
    #   `DescribeRepositories` request with the returned `nextToken` value.
    #   This value can be between 1 and 1000. If this parameter isn't used,
    #   then `DescribeRepositories` returns up to 100 results and a
    #   `nextToken` value, if applicable. If you specify repositories with
    #   `repositoryNames`, you can't use this option.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRepositoriesRequest AWS API Documentation
    #
    class DescribeRepositoriesRequest < Struct.new(
      :registry_id,
      :repository_names,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repositories
    #   A list of repository objects corresponding to valid repositories.
    #   @return [Array<Types::Repository>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future `DescribeRepositories`
    #   request. When the results of a `DescribeRepositories` request exceed
    #   `maxResults`, this value can be used to retrieve the next page of
    #   results. If there are no more results to return, this value is
    #   `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DescribeRepositoriesResponse AWS API Documentation
    #
    class DescribeRepositoriesResponse < Struct.new(
      :repositories,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repositories to disassociate. If
    #   you do not specify a registry, the default public registry is
    #   assumed. You can specify only your own account ID. Cross-account
    #   access through a repository policy isn't supported for this
    #   operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the source repository. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_name
    #   The name of the repository to disassociate from the source
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_type
    #   The type of the repository to disassociate from the source
    #   repository. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DisassociateRepositoriesRequest AWS API Documentation
    #
    class DisassociateRepositoriesRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :associated_repository_name,
      :associated_repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the source repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_name
    #   The name of the repository that was disassociated from the source
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] associated_repository_type
    #   The type of the repository that was disassociated from the source
    #   repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/DisassociateRepositoriesResponse AWS API Documentation
    #
    class DisassociateRepositoriesResponse < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :associated_repository_name,
      :associated_repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified layer upload doesn't contain any layer parts.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/EmptyUploadException AWS API Documentation
    #
    class EmptyUploadException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes an image in a premium repository that you're
    # entitled to. It's returned by a `DescribeEntitledImages` operation.
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository where this image belongs.
    #   @return [String]
    #
    # @!attribute [rw] image_digest
    #   The `sha256` digest of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] image_tags
    #   The list of tags that's associated with this image.
    #   @return [Array<String>]
    #
    # @!attribute [rw] image_size_in_bytes
    #   The size, in bytes, of the image in the repository. If the image is
    #   a manifest list, this is the max size of all manifests in the list.
    #   @return [Integer]
    #
    # @!attribute [rw] image_pushed_at
    #   The date and time that the image was pushed to the repository.
    #   @return [Time]
    #
    # @!attribute [rw] image_manifest_media_type
    #   The media type of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] artifact_media_type
    #   The artifact media type of the image.
    #   @return [String]
    #
    # @!attribute [rw] image_status
    #   The status of the image. Valid values:
    #
    #   * `ACTIVE`: The image isn't scheduled for deletion.
    #
    #   * `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #     can still pull it until it's deleted.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_deletion_at
    #   The date and time that the deprecated image is scheduled for
    #   deletion. This is the time of the `SetImageStatus` request plus the
    #   deprecation period. Amazon ECR deletes the image within 24 hours
    #   after this time. Amazon ECR returns this value only when the image
    #   status is `DEPRECATED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/EntitledImageDetail AWS API Documentation
    #
    class EntitledImageDetail < Struct.new(
      :repository_name,
      :image_digest,
      :image_tags,
      :image_size_in_bytes,
      :image_pushed_at,
      :image_manifest_media_type,
      :artifact_media_type,
      :image_status,
      :scheduled_deletion_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents the image tag details for an image in a
    # premium repository that you're entitled to.
    #
    # @!attribute [rw] image_tag
    #   The tag that's associated with the image.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time stamp that indicates when the image tag was created.
    #   @return [Time]
    #
    # @!attribute [rw] image_detail
    #   An object that describes the details of the image.
    #   @return [Types::ReferencedImageDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/EntitledImageTagDetail AWS API Documentation
    #
    class EntitledImageTagDetail < Struct.new(
      :image_tag,
      :created_at,
      :image_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes a premium repository that you're entitled to
    # through an Amazon Web Services Marketplace purchase.
    #
    # @!attribute [rw] registry_alias
    #   The registry alias of the publisher that owns the premium
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_arn
    #   The ARN of the premium repository. This ARN doesn't contain an
    #   account ID. It has the format
    #   `arn:aws:ecr-public:::entitled-repository/registry-alias/repository-name`.
    #   @return [String]
    #
    # @!attribute [rw] repository_uri
    #   The URI of the premium repository. Use this URI to pull images from
    #   the repository.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the premium repository. Valid values:
    #
    #   * `AVAILABLE`: The repository is shown in the Amazon ECR Public
    #     Gallery, and you can pull from it.
    #
    #   * `HIDDEN`: The repository isn't shown in the Amazon ECR Public
    #     Gallery, but because you have an active entitlement, you can still
    #     pull from it.
    #   @return [String]
    #
    # @!attribute [rw] entitled_via_product_id
    #   The ID of the Amazon Web Services Marketplace product that gives you
    #   access to the premium repository.
    #   @return [String]
    #
    # @!attribute [rw] registry_display_name
    #   The display name of the publisher's registry. This value can be
    #   empty.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/EntitledRepository AWS API Documentation
    #
    class EntitledRepository < Struct.new(
      :registry_alias,
      :repository_name,
      :repository_arn,
      :repository_uri,
      :state,
      :entitled_via_product_id,
      :registry_display_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # You don't have an active Amazon Web Services Marketplace entitlement
    # for the specified premium repository, the repository doesn't exist,
    # or the repository isn't available yet. Check the registry alias and
    # repository name, and use `DescribeEntitledRepositories` to list the
    # premium repositories that you're entitled to.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/EntitlementNotFoundException AWS API Documentation
    #
    class EntitlementNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetAuthorizationTokenRequest AWS API Documentation
    #
    class GetAuthorizationTokenRequest < Aws::EmptyStructure; end

    # @!attribute [rw] authorization_data
    #   An authorization token data object that corresponds to a public
    #   registry.
    #   @return [Types::AuthorizationData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetAuthorizationTokenResponse AWS API Documentation
    #
    class GetAuthorizationTokenResponse < Struct.new(
      :authorization_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] report_id
    #   The ID of the publisher report to download.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetDownloadUrlForPublisherReportRequest AWS API Documentation
    #
    class GetDownloadUrlForPublisherReportRequest < Struct.new(
      :report_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] report_id
    #   The ID of the publisher report.
    #   @return [String]
    #
    # @!attribute [rw] download_url
    #   The URL that you can use to download the publisher report. The URL
    #   is valid for up to one hour and can expire sooner. If the download
    #   fails, call `GetDownloadUrlForPublisherReport` again.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetDownloadUrlForPublisherReportResponse AWS API Documentation
    #
    class GetDownloadUrlForPublisherReportResponse < Struct.new(
      :report_id,
      :download_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository to retrieve the catalog data for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryCatalogDataRequest AWS API Documentation
    #
    class GetPremiumRepositoryCatalogDataRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   The catalog data that's associated with the premium repository.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryCatalogDataResponse AWS API Documentation
    #
    class GetPremiumRepositoryCatalogDataResponse < Struct.new(
      :registry_id,
      :repository_name,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository with the policy to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryPolicyRequest AWS API Documentation
    #
    class GetPremiumRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The repository policy text that's associated with the premium
    #   repository. The policy text is in JSON format.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetPremiumRepositoryPolicyResponse AWS API Documentation
    #
    class GetPremiumRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRegistryCatalogDataRequest AWS API Documentation
    #
    class GetRegistryCatalogDataRequest < Aws::EmptyStructure; end

    # @!attribute [rw] registry_catalog_data
    #   The catalog metadata for the public registry.
    #   @return [Types::RegistryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRegistryCatalogDataResponse AWS API Documentation
    #
    class GetRegistryCatalogDataResponse < Struct.new(
      :registry_catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repositories to be described. If you do
    #   not specify a registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository to retrieve the catalog metadata for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryCatalogDataRequest AWS API Documentation
    #
    class GetRepositoryCatalogDataRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog_data
    #   The catalog metadata for the repository.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryCatalogDataResponse AWS API Documentation
    #
    class GetRepositoryCatalogDataResponse < Struct.new(
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository. If you do not specify
    #   a registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository with the policy to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryPolicyRequest AWS API Documentation
    #
    class GetRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The repository policy text that's associated with the repository.
    #   The policy text will be in JSON format.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/GetRepositoryPolicyResponse AWS API Documentation
    #
    class GetRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents an Amazon ECR image.
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry containing the image.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that's associated with the image.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] image_id
    #   An object that contains the image tag and image digest associated
    #   with an image.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] image_manifest
    #   The image manifest that's associated with the image.
    #   @return [String]
    #
    # @!attribute [rw] image_manifest_media_type
    #   The manifest media type of the image.
    #   @return [String]
    #
    # @!attribute [rw] subject_manifest_digest
    #   The digest of the manifest that this image refers to as its subject.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Image AWS API Documentation
    #
    class Image < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_id,
      :image_manifest,
      :image_manifest_media_type,
      :subject_manifest_digest)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified image has already been pushed, and there were no changes
    # to the manifest or image tag after the last push.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageAlreadyExistsException AWS API Documentation
    #
    class ImageAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes an image that's returned by a
    # `DescribeImages` operation.
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry where this image belongs.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository where this image belongs.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] image_digest
    #   The `sha256` digest of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] image_tags
    #   The list of tags that's associated with this image.
    #   @return [Array<String>]
    #
    # @!attribute [rw] image_size_in_bytes
    #   The size, in bytes, of the image in the repository.
    #
    #   If the image is a manifest list, this is the max size of all
    #   manifests in the list.
    #
    #   <note markdown="1"> Beginning with Docker version 1.9, the Docker client compresses
    #   image layers before pushing them to a V2 Docker registry. The output
    #   of the `docker images` command shows the uncompressed image size, so
    #   it might return a larger image size than the image sizes that are
    #   returned by `DescribeImages`.
    #
    #    </note>
    #   @return [Integer]
    #
    # @!attribute [rw] image_pushed_at
    #   The date and time, expressed in standard JavaScript date format,
    #   that the current image was pushed to the repository at.
    #   @return [Time]
    #
    # @!attribute [rw] image_manifest_media_type
    #   The media type of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] artifact_media_type
    #   The artifact media type of the image.
    #   @return [String]
    #
    # @!attribute [rw] subject_manifest_digest
    #   The digest of the manifest that this image refers to as its subject.
    #   @return [String]
    #
    # @!attribute [rw] image_status
    #   The status of the image. Valid values:
    #
    #   * `ACTIVE`: The image isn't scheduled for deletion.
    #
    #   * `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #     can still pull it until it's deleted.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_deletion_at
    #   The date and time that the deprecated image is scheduled for
    #   deletion. This is the time of the `SetImageStatus` request plus the
    #   deprecation period. Amazon ECR deletes the image within 24 hours
    #   after this time. Amazon ECR returns this value only when the image
    #   status is `DEPRECATED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageDetail AWS API Documentation
    #
    class ImageDetail < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_digest,
      :image_tags,
      :image_size_in_bytes,
      :image_pushed_at,
      :image_manifest_media_type,
      :artifact_media_type,
      :subject_manifest_digest,
      :image_status,
      :scheduled_deletion_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified image digest doesn't match the digest that Amazon ECR
    # calculated for the image.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageDigestDoesNotMatchException AWS API Documentation
    #
    class ImageDigestDoesNotMatchException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents an Amazon ECR image failure.
    #
    # @!attribute [rw] image_id
    #   The image ID that's associated with the failure.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] failure_code
    #   The code that's associated with the failure.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason for the failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageFailure AWS API Documentation
    #
    class ImageFailure < Struct.new(
      :image_id,
      :failure_code,
      :failure_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object with identifying information for an Amazon ECR image.
    #
    # @!attribute [rw] image_digest
    #   The `sha256` digest of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] image_tag
    #   The tag that's used for the image.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageIdentifier AWS API Documentation
    #
    class ImageIdentifier < Struct.new(
      :image_digest,
      :image_tag)
      SENSITIVE = []
      include Aws::Structure
    end

    # The image requested doesn't exist in the specified repository. Check
    # the image tag or digest. To list the images in a repository, use
    # `DescribeImages` or `DescribeImageTags`, or for a premium repository
    # that you're entitled to, `DescribeEntitledImages` or
    # `DescribeEntitledImageTags`.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageNotFoundException AWS API Documentation
    #
    class ImageNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the details of one vulnerability found in an image, including
    # its severity, score, affected packages, and remediation.
    #
    # @!attribute [rw] aws_account_id
    #   The Amazon Web Services account ID that's associated with the
    #   image.
    #   @return [String]
    #
    # @!attribute [rw] finding_id
    #   The ID of the finding.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the finding.
    #   @return [String]
    #
    # @!attribute [rw] first_observed_at
    #   The date and time that the finding was first observed.
    #   @return [Time]
    #
    # @!attribute [rw] last_observed_at
    #   The date and time that the finding was last observed.
    #   @return [Time]
    #
    # @!attribute [rw] package_vulnerability_details
    #   An object that contains the details of a package vulnerability
    #   finding.
    #   @return [Types::PackageVulnerabilityDetails]
    #
    # @!attribute [rw] remediation
    #   An object that contains the details about how to remediate a
    #   finding.
    #   @return [Types::Remediation]
    #
    # @!attribute [rw] resources
    #   Contains information about the resources involved in a finding.
    #   @return [Array<Types::Resource>]
    #
    # @!attribute [rw] score
    #   The Amazon Inspector score that's assigned to the finding.
    #   @return [Float]
    #
    # @!attribute [rw] score_details
    #   An object that contains the details of the Amazon Inspector score.
    #   @return [Types::ScoreDetails]
    #
    # @!attribute [rw] severity
    #   The severity of the finding.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the finding.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title of the finding.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the finding.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The date and time the finding was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] fix_available
    #   Details on whether a fix is available through a version update. This
    #   value can be `YES`, `NO`, or `PARTIAL`. A `PARTIAL` fix means that
    #   some, but not all, of the packages identified in the finding have
    #   fixes available through updated versions.
    #   @return [String]
    #
    # @!attribute [rw] exploit_available
    #   If a finding discovered in your environment has an exploit
    #   available. This value can be `YES` or `NO`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageScanFinding AWS API Documentation
    #
    class ImageScanFinding < Struct.new(
      :aws_account_id,
      :finding_id,
      :description,
      :first_observed_at,
      :last_observed_at,
      :package_vulnerability_details,
      :remediation,
      :resources,
      :score,
      :score_details,
      :severity,
      :status,
      :title,
      :type,
      :updated_at,
      :fix_available,
      :exploit_available)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the results of an image scan, including the findings, the
    # counts of findings by severity, and when the scan completed.
    #
    # @!attribute [rw] image_scan_completed_at
    #   The time when the last image scan was completed.
    #   @return [Time]
    #
    # @!attribute [rw] vulnerability_source_updated_at
    #   The time when the vulnerability data was last scanned.
    #   @return [Time]
    #
    # @!attribute [rw] finding_severity_counts
    #   The image vulnerability counts, sorted by severity.
    #   @return [Hash<String,Integer>]
    #
    # @!attribute [rw] findings
    #   The findings from the image scan.
    #   @return [Array<Types::ImageScanFinding>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageScanFindings AWS API Documentation
    #
    class ImageScanFindings < Struct.new(
      :image_scan_completed_at,
      :vulnerability_source_updated_at,
      :finding_severity_counts,
      :findings)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the current status of an image scan and a description of that
    # status.
    #
    # @!attribute [rw] status
    #   The current state of the image scan. Valid values:
    #
    #   * `ACTIVE`: The scan is complete and the findings are available.
    #     Amazon ECR keeps the findings up to date as new vulnerabilities
    #     are published.
    #
    #   * `PENDING`: The scan is in progress, and the findings aren't
    #     available yet.
    #
    #   * `COMPLETE`: The scan completed successfully.
    #
    #   * `FAILED`: The scan failed.
    #
    #   * `UNSUPPORTED_IMAGE`: The image can't be scanned because its media
    #     type, operating system, or package manager isn't supported.
    #
    #   * `FINDINGS_UNAVAILABLE`: The findings aren't available for the
    #     image.
    #
    #   * `SCAN_ELIGIBILITY_EXPIRED`: The image is no longer eligible for
    #     scanning, so its findings aren't updated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the image scan status.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageScanStatus AWS API Documentation
    #
    class ImageScanStatus < Struct.new(
      :status,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified image is tagged with a tag that already exists. The
    # repository is configured for tag immutability.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageTagAlreadyExistsException AWS API Documentation
    #
    class ImageTagAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents the image tag details for an image.
    #
    # @!attribute [rw] image_tag
    #   The tag that's associated with the image.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time stamp that indicates when the image tag was created.
    #   @return [Time]
    #
    # @!attribute [rw] image_detail
    #   An object that describes the details of an image.
    #   @return [Types::ReferencedImageDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ImageTagDetail AWS API Documentation
    #
    class ImageTagDetail < Struct.new(
      :image_tag,
      :created_at,
      :image_detail)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry to which you intend to upload layers.
    #   If you do not specify a registry, the default public registry is
    #   assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that you want to upload layers to.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InitiateLayerUploadRequest AWS API Documentation
    #
    class InitiateLayerUploadRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] upload_id
    #   The upload ID for the layer upload. This parameter is passed to
    #   further `UploadLayerPart` and `CompleteLayerUpload` operations.
    #   @return [String]
    #
    # @!attribute [rw] part_size
    #   The size, in bytes, that Amazon ECR expects future layer part
    #   uploads to be.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InitiateLayerUploadResponse AWS API Documentation
    #
    class InitiateLayerUploadResponse < Struct.new(
      :upload_id,
      :part_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The layer digest calculation performed by Amazon ECR when the image
    # layer doesn't match the digest specified.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InvalidLayerException AWS API Documentation
    #
    class InvalidLayerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The layer part size isn't valid, or the first byte specified isn't
    # consecutive to the last byte of a previous layer part upload.
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the layer
    #   part.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository.
    #   @return [String]
    #
    # @!attribute [rw] upload_id
    #   The upload ID that's associated with the layer part.
    #   @return [String]
    #
    # @!attribute [rw] last_valid_byte_received
    #   The position of the last byte of the layer part.
    #   @return [Integer]
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InvalidLayerPartException AWS API Documentation
    #
    class InvalidLayerPartException < Struct.new(
      :registry_id,
      :repository_name,
      :upload_id,
      :last_valid_byte_received,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified parameter is invalid. Review the available parameters
    # for the API request.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InvalidParameterException AWS API Documentation
    #
    class InvalidParameterException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An invalid parameter has been specified. Tag keys can have a maximum
    # character length of 128 characters, and tag values can have a maximum
    # length of 256 characters.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/InvalidTagParameterException AWS API Documentation
    #
    class InvalidTagParameterException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents an Amazon ECR image layer.
    #
    # @!attribute [rw] layer_digest
    #   The `sha256` digest of the image layer.
    #   @return [String]
    #
    # @!attribute [rw] layer_availability
    #   The availability status of the image layer.
    #   @return [String]
    #
    # @!attribute [rw] layer_size
    #   The size, in bytes, of the image layer.
    #   @return [Integer]
    #
    # @!attribute [rw] media_type
    #   The media type of the layer, such as
    #   `application/vnd.docker.image.rootfs.diff.tar.gzip` or
    #   `application/vnd.oci.image.layer.v1.tar+gzip`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Layer AWS API Documentation
    #
    class Layer < Struct.new(
      :layer_digest,
      :layer_availability,
      :layer_size,
      :media_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The image layer already exists in the associated repository.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/LayerAlreadyExistsException AWS API Documentation
    #
    class LayerAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents an Amazon ECR image layer failure.
    #
    # @!attribute [rw] layer_digest
    #   The layer digest that's associated with the failure.
    #   @return [String]
    #
    # @!attribute [rw] failure_code
    #   The failure code that's associated with the failure.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason for the failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/LayerFailure AWS API Documentation
    #
    class LayerFailure < Struct.new(
      :layer_digest,
      :failure_code,
      :failure_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Layer parts must be at least 5 MiB in size.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/LayerPartTooSmallException AWS API Documentation
    #
    class LayerPartTooSmallException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified layers can't be found, or the specified layer isn't
    # valid for this repository.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/LayersNotFoundException AWS API Documentation
    #
    class LayersNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The operation didn't succeed because it would have exceeded a service
    # limit for your account. For more information, see [Amazon ECR Public
    # service quotas][1] in the Amazon Elastic Container Registry Public
    # User Guide.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-service-quotas.html
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] report_type
    #   The type of report to list. If you don't specify a type, reports of
    #   all types are listed. Valid values:
    #
    #   * `SUMMARY`: The number of pulls and version checks for each image.
    #
    #   * `TRENDS`: The same counts for each image, broken down by the
    #     country, cloud provider, client, domain and company of the puller.
    #   @return [String]
    #
    # @!attribute [rw] granularity
    #   The time period that each report covers. If you don't specify a
    #   granularity, reports of all granularities are listed. Valid values:
    #
    #   * `WEEKLY`: Each report covers one week, from Monday to Sunday.
    #
    #   * `MONTHLY`: Each report covers one calendar month.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that `ListPublisherReports` returns in
    #   paginated output. When you use this parameter,
    #   `ListPublisherReports` returns only `maxResults` results in a single
    #   page along with a `nextToken` response element. To see the remaining
    #   results, send another `ListPublisherReports` request with the
    #   returned `nextToken` value. You can specify a value between 1 and
    #   1000. If you don't use this parameter, `ListPublisherReports`
    #   returns up to 100 results and a `nextToken` value, if applicable. A
    #   page can contain fewer than `maxResults` reports, so use `nextToken`
    #   to check for more.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value that's returned from a previous paginated
    #   `ListPublisherReports` request. Pagination continues from the end of
    #   the previous results. You must specify the same `reportType` and
    #   `granularity` values as the request that returned the token;
    #   otherwise, the request fails with `InvalidParameterException`.
    #
    #   <note markdown="1"> This token should be treated as an opaque identifier that is only
    #   used to retrieve the next items in a list and not for other
    #   programmatic purposes.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListPublisherReportsRequest AWS API Documentation
    #
    class ListPublisherReportsRequest < Struct.new(
      :report_type,
      :granularity,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] reports
    #   A list of publisher reports.
    #   @return [Array<Types::PublisherReport>]
    #
    # @!attribute [rw] next_token
    #   The `nextToken` value to include in a future `ListPublisherReports`
    #   request. When the results of a `ListPublisherReports` request exceed
    #   `maxResults`, you can use this value to retrieve the next page of
    #   results. If there are no more results to return, this value is
    #   `null`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListPublisherReportsResponse AWS API Documentation
    #
    class ListPublisherReportsResponse < Struct.new(
      :reports,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) that identifies the resource to list
    #   the tags for. Currently, the supported resource is an Amazon ECR
    #   Public repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags for the resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the details of a package vulnerability, including its ID,
    # CVSS scores, vendor severity, and the packages it affects.
    #
    # @!attribute [rw] cvss
    #   An object that contains details about the CVSS score of a finding.
    #   @return [Array<Types::CvssScore>]
    #
    # @!attribute [rw] reference_urls
    #   One or more URLs that contain details about this vulnerability type.
    #   @return [Array<String>]
    #
    # @!attribute [rw] related_vulnerabilities
    #   One or more vulnerabilities related to the one identified in this
    #   finding.
    #   @return [Array<String>]
    #
    # @!attribute [rw] source
    #   The source of the vulnerability information.
    #   @return [String]
    #
    # @!attribute [rw] source_url
    #   A URL to the source of the vulnerability information.
    #   @return [String]
    #
    # @!attribute [rw] vendor_created_at
    #   The date and time that this vulnerability was first added to the
    #   vendor's database.
    #   @return [Time]
    #
    # @!attribute [rw] vendor_severity
    #   The severity the vendor has given to this vulnerability type.
    #   @return [String]
    #
    # @!attribute [rw] vendor_updated_at
    #   The date and time the vendor last updated this vulnerability in
    #   their database.
    #   @return [Time]
    #
    # @!attribute [rw] vulnerability_id
    #   The ID given to this vulnerability.
    #   @return [String]
    #
    # @!attribute [rw] vulnerable_packages
    #   The packages impacted by this vulnerability.
    #   @return [Array<Types::VulnerablePackage>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PackageVulnerabilityDetails AWS API Documentation
    #
    class PackageVulnerabilityDetails < Struct.new(
      :cvss,
      :reference_urls,
      :related_vulnerabilities,
      :source,
      :source_url,
      :vendor_created_at,
      :vendor_severity,
      :vendor_updated_at,
      :vulnerability_id,
      :vulnerable_packages)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that represents a premium repository.
    #
    # @!attribute [rw] repository_arn
    #   The ARN for the premium repository. The ARN has the format
    #   `arn:aws:ecr-public::012345678910:premium-repository/repository-name`.
    #   @return [String]
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_uri
    #   The URI of the premium repository. You can use this URI for image
    #   `push` and `pull` operations.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time, in JavaScript date format, when the premium
    #   repository was created.
    #   @return [Time]
    #
    # @!attribute [rw] marketplace_products
    #   The Amazon Web Services Marketplace product IDs for the premium
    #   repository.
    #   @return [Array<String>]
    #
    # @!attribute [rw] associated_repositories
    #   The repositories that are associated with the premium repository.
    #   @return [Array<Types::AssociatedRepository>]
    #
    # @!attribute [rw] state
    #   The state of the premium repository. A premium repository in the
    #   `DRAFT` state is only accessible to you. A premium repository in the
    #   `AVAILABLE` state is listed in the Amazon ECR Public Gallery when at
    #   least one of its Amazon Web Services Marketplace products is public.
    #   A premium repository in the `HIDDEN` state isn't listed in the
    #   Amazon ECR Public Gallery, but buyers with an active entitlement can
    #   still pull from it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PremiumRepository AWS API Documentation
    #
    class PremiumRepository < Struct.new(
      :repository_arn,
      :registry_id,
      :repository_name,
      :repository_uri,
      :created_at,
      :marketplace_products,
      :associated_repositories,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes a publisher report for a public registry.
    #
    # @!attribute [rw] report_id
    #   The ID of the report. Use this ID with
    #   `GetDownloadUrlForPublisherReport` to download the report.
    #   @return [String]
    #
    # @!attribute [rw] report_type
    #   The type of the report. Valid values:
    #
    #   * `SUMMARY`: The number of pulls and version checks for each image.
    #
    #   * `TRENDS`: The same counts for each image, broken down by the
    #     country, cloud provider, client, domain and company of the puller.
    #   @return [String]
    #
    # @!attribute [rw] granularity
    #   The time period that the report covers. Valid values:
    #
    #   * `WEEKLY`: Each report covers one week, from Monday to Sunday.
    #
    #   * `MONTHLY`: Each report covers one calendar month.
    #   @return [String]
    #
    # @!attribute [rw] period
    #   The first and last dates of the time period that the report covers.
    #   @return [Types::PublisherReportPeriod]
    #
    # @!attribute [rw] size_in_bytes
    #   The size of the compressed report file, in bytes.
    #   @return [Integer]
    #
    # @!attribute [rw] created_at
    #   The date and time that the report was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PublisherReport AWS API Documentation
    #
    class PublisherReport < Struct.new(
      :report_id,
      :report_type,
      :granularity,
      :period,
      :size_in_bytes,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified publisher report can't be found. Check the report ID,
    # and use `ListPublisherReports` to list the available reports.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PublisherReportNotFoundException AWS API Documentation
    #
    class PublisherReportNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The first and last dates of the time period that a publisher report
    # covers. Both dates are included in the period.
    #
    # @!attribute [rw] start_date
    #   The first date of the period, in UTC, in the format `YYYY-MM-DD`.
    #   For example, `2026-10-01`.
    #   @return [String]
    #
    # @!attribute [rw] end_date
    #   The last date of the period, in UTC, in the format `YYYY-MM-DD`. For
    #   example, `2026-10-31`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PublisherReportPeriod AWS API Documentation
    #
    class PublisherReportPeriod < Struct.new(
      :start_date,
      :end_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the public registry that contains the repository
    #   where the image is put. If you do not specify a registry, the
    #   default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository where the image is put.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] image_manifest
    #   The image manifest that corresponds to the image to be uploaded.
    #   @return [String]
    #
    # @!attribute [rw] image_manifest_media_type
    #   The media type of the image manifest. If you push an image manifest
    #   that doesn't contain the `mediaType` field, you must specify the
    #   `imageManifestMediaType` in the request.
    #   @return [String]
    #
    # @!attribute [rw] image_tag
    #   The tag to associate with the image. This parameter is optional.
    #   @return [String]
    #
    # @!attribute [rw] image_digest
    #   The image digest of the image manifest that corresponds to the
    #   image.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutImageRequest AWS API Documentation
    #
    class PutImageRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_manifest,
      :image_manifest_media_type,
      :image_tag,
      :image_digest)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] image
    #   Details of the image uploaded.
    #   @return [Types::Image]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutImageResponse AWS API Documentation
    #
    class PutImageResponse < Struct.new(
      :image)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository to create or update the catalog
    #   data for.
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   An object that contains the catalog data to update for the premium
    #   repository. Fields that you leave out aren't changed. To remove the
    #   logo, specify an empty `logoImageBlob`.
    #   @return [Types::RepositoryCatalogDataInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryCatalogDataRequest AWS API Documentation
    #
    class PutPremiumRepositoryCatalogDataRequest < Struct.new(
      :registry_id,
      :repository_name,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   The full catalog data of the premium repository after the update.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryCatalogDataResponse AWS API Documentation
    #
    class PutPremiumRepositoryCatalogDataResponse < Struct.new(
      :registry_id,
      :repository_name,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository to set the products for.
    #   @return [String]
    #
    # @!attribute [rw] marketplace_products
    #   The full list of Amazon Web Services Marketplace product IDs for the
    #   premium repository. This list replaces the existing list. You can
    #   specify from one to five product IDs. Your account must own each
    #   product, and each product must have an Amazon ECR Public Premium
    #   delivery option. You can't specify the same product ID more than
    #   once.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryProductsRequest AWS API Documentation
    #
    class PutPremiumRepositoryProductsRequest < Struct.new(
      :registry_id,
      :repository_name,
      :marketplace_products)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] marketplace_products
    #   The list of Amazon Web Services Marketplace product IDs that's now
    #   set on the premium repository.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutPremiumRepositoryProductsResponse AWS API Documentation
    #
    class PutPremiumRepositoryProductsResponse < Struct.new(
      :registry_id,
      :repository_name,
      :marketplace_products)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] display_name
    #   The display name for a public registry. The display name is shown as
    #   the repository author in the Amazon ECR Public Gallery.
    #
    #   <note markdown="1"> The registry display name is only publicly visible in the Amazon ECR
    #   Public Gallery for verified accounts.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the public registry. This description is shown in
    #   the Amazon ECR Public Gallery.
    #   @return [String]
    #
    # @!attribute [rw] logo_image_blob
    #   The base64-encoded logo image for the public registry. This logo is
    #   shown in the Amazon ECR Public Gallery.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRegistryCatalogDataRequest AWS API Documentation
    #
    class PutRegistryCatalogDataRequest < Struct.new(
      :display_name,
      :description,
      :logo_image_blob)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_catalog_data
    #   The catalog data for the public registry.
    #   @return [Types::RegistryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRegistryCatalogDataResponse AWS API Documentation
    #
    class PutRegistryCatalogDataResponse < Struct.new(
      :registry_catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry the repository is in. If you do not specify a
    #   registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository to create or update the catalog data for.
    #   @return [String]
    #
    # @!attribute [rw] catalog_data
    #   An object containing the catalog data for a repository. This data is
    #   publicly visible in the Amazon ECR Public Gallery.
    #   @return [Types::RepositoryCatalogDataInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRepositoryCatalogDataRequest AWS API Documentation
    #
    class PutRepositoryCatalogDataRequest < Struct.new(
      :registry_id,
      :repository_name,
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] catalog_data
    #   The catalog data for the repository.
    #   @return [Types::RepositoryCatalogData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/PutRepositoryCatalogDataResponse AWS API Documentation
    #
    class PutRepositoryCatalogDataResponse < Struct.new(
      :catalog_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the recommended action to remediate a finding and a URL with
    # more information about it.
    #
    # @!attribute [rw] url
    #   The URL address to the CVE remediation recommendations.
    #   @return [String]
    #
    # @!attribute [rw] text
    #   The recommended course of action to remediate the finding.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Recommendation AWS API Documentation
    #
    class Recommendation < Struct.new(
      :url,
      :text)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes the image tag details that are returned by a
    # `DescribeImageTags` action.
    #
    # @!attribute [rw] image_digest
    #   The `sha256` digest of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] image_size_in_bytes
    #   The size, in bytes, of the image in the repository.
    #
    #   If the image is a manifest list, this is the max size of all
    #   manifests in the list.
    #
    #   <note markdown="1"> Beginning with Docker version 1.9, the Docker client compresses
    #   image layers before pushing them to a V2 Docker registry. The output
    #   of the `docker images` command shows the uncompressed image size, so
    #   it might return a larger image size than the image sizes that are
    #   returned by `DescribeImages`.
    #
    #    </note>
    #   @return [Integer]
    #
    # @!attribute [rw] image_pushed_at
    #   The date and time, expressed in standard JavaScript date format,
    #   which the current image tag was pushed to the repository at.
    #   @return [Time]
    #
    # @!attribute [rw] image_manifest_media_type
    #   The media type of the image manifest.
    #   @return [String]
    #
    # @!attribute [rw] artifact_media_type
    #   The artifact media type of the image.
    #   @return [String]
    #
    # @!attribute [rw] image_status
    #   The status of the image. Valid values:
    #
    #   * `ACTIVE`: The image isn't scheduled for deletion.
    #
    #   * `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #     can still pull it until it's deleted.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_deletion_at
    #   The date and time that the deprecated image is scheduled for
    #   deletion. This is the time of the `SetImageStatus` request plus the
    #   deprecation period. Amazon ECR deletes the image within 24 hours
    #   after this time. Amazon ECR returns this value only when the image
    #   status is `DEPRECATED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ReferencedImageDetail AWS API Documentation
    #
    class ReferencedImageDetail < Struct.new(
      :image_digest,
      :image_size_in_bytes,
      :image_pushed_at,
      :image_manifest_media_type,
      :artifact_media_type,
      :image_status,
      :scheduled_deletion_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The manifest list is referencing an image that doesn't exist.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ReferencedImagesNotFoundException AWS API Documentation
    #
    class ReferencedImagesNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The details of a public registry.
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry. If you do not specify a registry, the default public
    #   registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] registry_arn
    #   The Amazon Resource Name (ARN) of the public registry.
    #   @return [String]
    #
    # @!attribute [rw] registry_uri
    #   The URI of a public registry. The URI contains a universal prefix
    #   and the registry alias.
    #   @return [String]
    #
    # @!attribute [rw] verified
    #   Indicates whether the account is a verified Amazon Web Services
    #   Marketplace vendor. If an account is verified, each public
    #   repository receives a verified account badge on the Amazon ECR
    #   Public Gallery.
    #   @return [Boolean]
    #
    # @!attribute [rw] aliases
    #   An array of objects that represents the aliases for a public
    #   registry.
    #   @return [Array<Types::RegistryAlias>]
    #
    # @!attribute [rw] premium_status
    #   Indicates whether the registry is enabled for premium repositories.
    #   @return [String]
    #
    # @!attribute [rw] premium_registry_uri
    #   The URI of the endpoint for the premium repositories in the
    #   registry.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Registry AWS API Documentation
    #
    class Registry < Struct.new(
      :registry_id,
      :registry_arn,
      :registry_uri,
      :verified,
      :aliases,
      :premium_status,
      :premium_registry_uri)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object representing the aliases for a public registry. A public
    # registry is given an alias when it's created. However, a custom alias
    # can be set using the Amazon ECR console. For more information, see
    # [Public registries][1] in the *Amazon Elastic Container Registry
    # Public User Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-registries.html
    #
    # @!attribute [rw] name
    #   The name of the registry alias.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the registry alias.
    #   @return [String]
    #
    # @!attribute [rw] primary_registry_alias
    #   Indicates whether the registry alias is the primary alias for the
    #   registry. If true, the alias is the primary registry alias and is
    #   displayed in both the repository URL and the image URI used in the
    #   `docker pull` commands on the Amazon ECR Public Gallery.
    #
    #   <note markdown="1"> A registry alias that isn't the primary registry alias can be used
    #   in the repository URI in a `docker pull` command.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @!attribute [rw] default_registry_alias
    #   Indicates whether the registry alias is the default alias for the
    #   registry. When the first public repository is created, your public
    #   registry is assigned a default registry alias.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RegistryAlias AWS API Documentation
    #
    class RegistryAlias < Struct.new(
      :name,
      :status,
      :primary_registry_alias,
      :default_registry_alias)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata for a public registry.
    #
    # @!attribute [rw] display_name
    #   The display name for a public registry. This appears on the Amazon
    #   ECR Public Gallery.
    #
    #   Only accounts that have the verified account badge can have a
    #   registry display name.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the public registry.
    #   @return [String]
    #
    # @!attribute [rw] logo_url
    #   The URL of the logo for the public registry.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RegistryCatalogData AWS API Documentation
    #
    class RegistryCatalogData < Struct.new(
      :display_name,
      :description,
      :logo_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # The registry doesn't exist.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RegistryNotFoundException AWS API Documentation
    #
    class RegistryNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about how to remediate a finding, including the
    # recommended action and a URL with more information.
    #
    # @!attribute [rw] recommendation
    #   An object that contains information about the recommended course of
    #   action to remediate the finding.
    #   @return [Types::Recommendation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Remediation AWS API Documentation
    #
    class Remediation < Struct.new(
      :recommendation)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object representing a repository.
    #
    # @!attribute [rw] repository_arn
    #   The Amazon Resource Name (ARN) that identifies the repository. The
    #   ARN contains the `arn:aws:ecr` namespace, followed by the region of
    #   the repository, Amazon Web Services account ID of the repository
    #   owner, repository namespace, and repository name. For example,
    #   `arn:aws:ecr:region:012345678910:repository/test`.
    #   @return [String]
    #
    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository.
    #   @return [String]
    #
    # @!attribute [rw] repository_uri
    #   The URI for the repository. You can use this URI for container image
    #   `push` and `pull` operations.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time, in JavaScript date format, when the repository
    #   was created.
    #   @return [Time]
    #
    # @!attribute [rw] associated_repositories
    #   The repositories that are associated with this repository.
    #   @return [Array<Types::AssociatedRepository>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Repository AWS API Documentation
    #
    class Repository < Struct.new(
      :repository_arn,
      :registry_id,
      :repository_name,
      :repository_uri,
      :created_at,
      :associated_repositories)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified repository already exists in the specified registry.
    # Choose a different repository name, or use the existing repository.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryAlreadyExistsException AWS API Documentation
    #
    class RepositoryAlreadyExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The catalog data for a repository. This data is publicly visible in
    # the Amazon ECR Public Gallery.
    #
    # @!attribute [rw] description
    #   The short description of the repository.
    #   @return [String]
    #
    # @!attribute [rw] architectures
    #   The architecture tags that are associated with the repository.
    #
    #   <note markdown="1"> Only supported operating system tags appear publicly in the Amazon
    #   ECR Public Gallery. For more information, see
    #   `RepositoryCatalogDataInput`.
    #
    #    </note>
    #   @return [Array<String>]
    #
    # @!attribute [rw] operating_systems
    #   The operating system tags that are associated with the repository.
    #
    #   <note markdown="1"> Only supported operating system tags appear publicly in the Amazon
    #   ECR Public Gallery. For more information, see
    #   `RepositoryCatalogDataInput`.
    #
    #    </note>
    #   @return [Array<String>]
    #
    # @!attribute [rw] logo_url
    #   The URL that contains the logo that's associated with the
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] about_text
    #   The longform description of the contents of the repository. This
    #   text appears in the repository details on the Amazon ECR Public
    #   Gallery.
    #   @return [String]
    #
    # @!attribute [rw] usage_text
    #   The longform usage details of the contents of the repository. The
    #   usage text provides context for users of the repository.
    #   @return [String]
    #
    # @!attribute [rw] marketplace_certified
    #   Indicates whether the repository is certified by Amazon Web Services
    #   Marketplace.
    #   @return [Boolean]
    #
    # @!attribute [rw] categories
    #   The categories that the repository belongs to in the Amazon ECR
    #   Public Gallery.
    #   @return [Array<String>]
    #
    # @!attribute [rw] badges
    #   The badges that apply to the repository, such as `FIPS` or `SBOM`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] artifact_types
    #   The types of artifacts that the repository contains, such as `IMAGE`
    #   or `HELM`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryCatalogData AWS API Documentation
    #
    class RepositoryCatalogData < Struct.new(
      :description,
      :architectures,
      :operating_systems,
      :logo_url,
      :about_text,
      :usage_text,
      :marketplace_certified,
      :categories,
      :badges,
      :artifact_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the catalog data for a repository. This data
    # is publicly visible in the Amazon ECR Public Gallery.
    #
    # @!attribute [rw] description
    #   A short description of the contents of the repository. This text
    #   appears in both the image details and also when searching for
    #   repositories on the Amazon ECR Public Gallery.
    #   @return [String]
    #
    # @!attribute [rw] architectures
    #   The system architecture that the images in the repository are
    #   compatible with. On the Amazon ECR Public Gallery, the following
    #   supported architectures appear as badges on the repository and are
    #   used as search filters.
    #
    #   <note markdown="1"> If an unsupported tag is added to your repository catalog data,
    #   it's associated with the repository and can be retrieved using the
    #   API but isn't discoverable in the Amazon ECR Public Gallery.
    #
    #    </note>
    #
    #   * `ARM`
    #
    #   * `ARM 64`
    #
    #   * `x86`
    #
    #   * `x86-64`
    #   @return [Array<String>]
    #
    # @!attribute [rw] operating_systems
    #   The operating systems that the images in the repository are
    #   compatible with. On the Amazon ECR Public Gallery, the following
    #   supported operating systems appear as badges on the repository and
    #   are used as search filters.
    #
    #   <note markdown="1"> If an unsupported tag is added to your repository catalog data,
    #   it's associated with the repository and can be retrieved using the
    #   API but isn't discoverable in the Amazon ECR Public Gallery.
    #
    #    </note>
    #
    #   * `Linux`
    #
    #   * `Windows`
    #   @return [Array<String>]
    #
    # @!attribute [rw] logo_image_blob
    #   The base64-encoded repository logo payload.
    #
    #   <note markdown="1"> The repository logo is only publicly visible in the Amazon ECR
    #   Public Gallery for verified accounts.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] about_text
    #   A detailed description of the contents of the repository. It's
    #   publicly visible in the Amazon ECR Public Gallery. The text must be
    #   in markdown format.
    #   @return [String]
    #
    # @!attribute [rw] usage_text
    #   Detailed information about how to use the contents of the
    #   repository. It's publicly visible in the Amazon ECR Public Gallery.
    #   The usage text provides context, support information, and additional
    #   usage details for users of the repository. The text must be in
    #   markdown format.
    #   @return [String]
    #
    # @!attribute [rw] categories
    #   The categories that the repository belongs to in the Amazon ECR
    #   Public Gallery. You can specify up to three categories, and each
    #   category can only be specified once.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryCatalogDataInput AWS API Documentation
    #
    class RepositoryCatalogDataInput < Struct.new(
      :description,
      :architectures,
      :operating_systems,
      :logo_image_blob,
      :about_text,
      :usage_text,
      :categories)
      SENSITIVE = []
      include Aws::Structure
    end

    # The repository catalog data doesn't exist. Use
    # `PutRepositoryCatalogData` or `PutPremiumRepositoryCatalogData` to set
    # the catalog data for the repository.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryCatalogDataNotFoundException AWS API Documentation
    #
    class RepositoryCatalogDataNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified repository contains images. Remove the images from the
    # repository, then try again. For a free repository, you can also delete
    # the repository and its images with the `force` parameter of
    # `DeleteRepository`. `DeletePremiumRepository` doesn't support
    # `force`.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryNotEmptyException AWS API Documentation
    #
    class RepositoryNotEmptyException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified repository can't be found. Check the spelling of the
    # specified repository and ensure that you're performing operations on
    # the correct registry.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryNotFoundException AWS API Documentation
    #
    class RepositoryNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified repository and registry combination doesn't have an
    # associated repository policy. Use `SetRepositoryPolicy` or
    # `SetPremiumRepositoryPolicy` to set a policy on the repository.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/RepositoryPolicyNotFoundException AWS API Documentation
    #
    class RepositoryPolicyNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the type of the resource involved in a finding and details
    # about it, such as the container image.
    #
    # @!attribute [rw] details
    #   An object that contains details about the resource involved in a
    #   finding.
    #   @return [Types::ResourceDetails]
    #
    # @!attribute [rw] type
    #   The type of resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Resource AWS API Documentation
    #
    class Resource < Struct.new(
      :details,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about the resource involved in a finding. For an
    # image scan finding, this is the container image.
    #
    # @!attribute [rw] container_image
    #   An object that contains details about the container image involved
    #   in the finding.
    #   @return [Types::ContainerImageDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ResourceDetails AWS API Documentation
    #
    class ResourceDetails < Struct.new(
      :container_image)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified image scan can't be found. Make sure that the image has
    # been scanned.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ScanNotFoundException AWS API Documentation
    #
    class ScanNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the CVSS score details, including the scoring vector,
    # version, and any adjustments, that Amazon Inspector used to score a
    # finding.
    #
    # @!attribute [rw] cvss
    #   An object that contains details about the CVSS score given to a
    #   finding.
    #   @return [Types::CvssScoreDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ScoreDetails AWS API Documentation
    #
    class ScoreDetails < Struct.new(
      :cvss)
      SENSITIVE = []
      include Aws::Structure
    end

    # These errors are usually caused by a server-side issue. Retry the
    # request. If it continues to fail, contact Amazon Web Services Support.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ServerException AWS API Documentation
    #
    class ServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the image. If you do not specify a
    #   registry, the default public registry is assumed. You can specify
    #   only your own account ID. Cross-account access through a repository
    #   policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that contains the image.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. You can set the image status only in a
    #   `PREMIUM` repository.
    #   @return [String]
    #
    # @!attribute [rw] image_id
    #   The image ID of the image to set the status for. If you specify a
    #   tag, the tag is resolved to the digest of the image that it
    #   currently points to, and the status is set on that image.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] status
    #   The status to set on the image. Valid values:
    #
    #   * `ACTIVE`: Cancels a pending deletion. You can do this only before
    #     the scheduled deletion time.
    #
    #   * `DEPRECATED`: Schedules the image for deletion after the
    #     deprecation period.
    #
    #   After the scheduled deletion time, you can't change the status of
    #   the image.
    #
    #   If the image is part of a manifest list, Amazon ECR requires that a
    #   manifest list is deleted before the images that it references. To
    #   deprecate an image that a manifest list references, deprecate the
    #   manifest list first, with a scheduled deletion time before the
    #   image's. You can't set a manifest list to `ACTIVE` while it
    #   references deprecated images. Requests that break these rules fail
    #   with `ValidationException`.
    #   @return [String]
    #
    # @!attribute [rw] deprecation_period_days
    #   The number of days that Amazon ECR waits before it deletes the
    #   deprecated image. You can specify a value between 90 and 365. This
    #   parameter is required when you set `status` to `DEPRECATED`. Don't
    #   specify it when you set `status` to `ACTIVE`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetImageStatusRequest AWS API Documentation
    #
    class SetImageStatusRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :image_id,
      :status,
      :deprecation_period_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] image_id
    #   The image ID of the image that the status was set on.
    #   @return [Types::ImageIdentifier]
    #
    # @!attribute [rw] status
    #   The status of the image. Valid values:
    #
    #   * `ACTIVE`: The image isn't scheduled for deletion.
    #
    #   * `DEPRECATED`: The image is scheduled for deletion. Entitled buyers
    #     can still pull it until it's deleted.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_deletion_at
    #   The date and time that the deprecated image is scheduled for
    #   deletion. This is the time of the `SetImageStatus` request plus the
    #   deprecation period. Amazon ECR deletes the image within 24 hours
    #   after this time. Amazon ECR returns this value only when the image
    #   status is `DEPRECATED`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetImageStatusResponse AWS API Documentation
    #
    class SetImageStatusResponse < Struct.new(
      :repository_name,
      :repository_type,
      :image_id,
      :status,
      :scheduled_deletion_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the premium repository. If you do not
    #   specify a registry, the default public registry is assumed. You can
    #   specify only your own account ID. Cross-account access through a
    #   repository policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the premium repository to receive the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy text to apply to the premium repository.
    #   For more information, see [Amazon ECR repository policies][1] in the
    #   *Amazon Elastic Container Registry Public User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #   @return [String]
    #
    # @!attribute [rw] force
    #   If the policy that you want to set on a premium repository policy
    #   would prevent you from setting another policy in the future, you
    #   must force the `SetPremiumRepositoryPolicy` operation. This prevents
    #   accidental premium repository lockouts.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetPremiumRepositoryPolicyRequest AWS API Documentation
    #
    class SetPremiumRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text,
      :force)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The premium repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy text that's applied to the premium
    #   repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetPremiumRepositoryPolicyResponse AWS API Documentation
    #
    class SetPremiumRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   registry that contains the repository. If you do not specify a
    #   registry, the default public registry is assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository to receive the policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy text to apply to the repository. For more
    #   information, see [Amazon ECR repository policies][1] in the *Amazon
    #   Elastic Container Registry Public User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonECR/latest/public/public-repository-policies.html
    #   @return [String]
    #
    # @!attribute [rw] force
    #   If the policy that you want to set on a repository policy would
    #   prevent you from setting another policy in the future, you must
    #   force the `SetRepositoryPolicy` operation. This prevents accidental
    #   repository lockouts.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryPolicyRequest AWS API Documentation
    #
    class SetRepositoryPolicyRequest < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text,
      :force)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] policy_text
    #   The JSON repository policy text that's applied to the repository.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryPolicyResponse AWS API Documentation
    #
    class SetRepositoryPolicyResponse < Struct.new(
      :registry_id,
      :repository_name,
      :policy_text)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID that's associated with the
    #   public registry that contains the repository. If you do not specify
    #   a registry, the default public registry is assumed. You can specify
    #   only your own account ID. Cross-account access through a repository
    #   policy isn't supported for this operation.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository to set the state for.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. Currently, you can set the state only
    #   for a `PREMIUM` repository. `FREE` isn't supported, and the request
    #   fails with `InvalidParameterException`.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state to set on the repository. Valid values:
    #
    #   * `AVAILABLE`: Entitled buyers can pull from the repository, and
    #     it's listed in the Amazon ECR Public Gallery when at least one of
    #     its Amazon Web Services Marketplace products is public.
    #
    #   * `HIDDEN`: The repository isn't listed in the Amazon ECR Public
    #     Gallery. Buyers with an active entitlement can still pull from it.
    #
    #   A repository can move from `DRAFT` to `AVAILABLE`, and between
    #   `AVAILABLE` and `HIDDEN`. It can't return to `DRAFT`. Other changes
    #   fail with `InvalidParameterException`. If you specify the current
    #   state, the request succeeds and nothing changes.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryStateRequest AWS API Documentation
    #
    class SetRepositoryStateRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the repository after the update. Valid values:
    #
    #   * `AVAILABLE`: Entitled buyers can pull from the repository, and
    #     it's listed in the Amazon ECR Public Gallery when at least one of
    #     its Amazon Web Services Marketplace products is public.
    #
    #   * `HIDDEN`: The repository isn't listed in the Amazon ECR Public
    #     Gallery. Buyers with an active entitlement can still pull from it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/SetRepositoryStateResponse AWS API Documentation
    #
    class SetRepositoryStateResponse < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata that you apply to a resource to help you categorize and
    # organize them. Each tag consists of a key and an optional value. You
    # define both. Tag keys can have a maximum character length of 128
    # characters, and tag values can have a maximum length of 256
    # characters.
    #
    # @!attribute [rw] key
    #   One part of a key-value pair that make up a tag. A `key` is a
    #   general label that acts like a category for more specific tag
    #   values.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The optional part of a key-value pair that make up a tag. A `value`
    #   acts as a descriptor within a tag category (key).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to add tags to.
    #   Currently, the supported resource is an Amazon ECR Public
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to add to the resource. A tag is an array of key-value
    #   pairs. Tag keys can have a maximum character length of 128
    #   characters, and tag values can have a maximum length of 256
    #   characters.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The list of tags on the repository is over the limit. A repository can
    # have up to 50 tags. Remove tags with `UntagResource`, or specify fewer
    # tags, then try again.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/TooManyTagsException AWS API Documentation
    #
    class TooManyTagsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The action isn't supported in this Region. Check that the action is
    # available in the Amazon Web Services Region that you're using, and
    # try again in a supported Region.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UnsupportedCommandException AWS API Documentation
    #
    class UnsupportedCommandException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to delete tags from.
    #   Currently, the supported resource is an Amazon ECR Public
    #   repository.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The keys of the tags to be removed.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] registry_id
    #   The Amazon Web Services account ID, or registry alias, that's
    #   associated with the registry that you're uploading layer parts to.
    #   If you do not specify a registry, the default public registry is
    #   assumed.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The name of the repository that you're uploading layer parts to.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository. If you don't specify a type, Amazon ECR
    #   uses `FREE`. Valid values:
    #
    #   * `FREE`: A free repository.
    #
    #   * `PREMIUM`: A premium repository that holds paid content.
    #   @return [String]
    #
    # @!attribute [rw] upload_id
    #   The upload ID from a previous `InitiateLayerUpload` operation to
    #   associate with the layer part upload.
    #   @return [String]
    #
    # @!attribute [rw] part_first_byte
    #   The position of the first byte of the layer part witin the overall
    #   image layer.
    #   @return [Integer]
    #
    # @!attribute [rw] part_last_byte
    #   The position of the last byte of the layer part within the overall
    #   image layer.
    #   @return [Integer]
    #
    # @!attribute [rw] layer_part_blob
    #   The base64-encoded layer part payload.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UploadLayerPartRequest AWS API Documentation
    #
    class UploadLayerPartRequest < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :upload_id,
      :part_first_byte,
      :part_last_byte,
      :layer_part_blob)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] registry_id
    #   The registry ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_name
    #   The repository name that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] repository_type
    #   The type of the repository.
    #   @return [String]
    #
    # @!attribute [rw] upload_id
    #   The upload ID that's associated with the request.
    #   @return [String]
    #
    # @!attribute [rw] last_byte_received
    #   The integer value of the last byte that's received in the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UploadLayerPartResponse AWS API Documentation
    #
    class UploadLayerPartResponse < Struct.new(
      :registry_id,
      :repository_name,
      :repository_type,
      :upload_id,
      :last_byte_received)
      SENSITIVE = []
      include Aws::Structure
    end

    # The upload can't be found, or the specified upload ID isn't valid
    # for this repository.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/UploadNotFoundException AWS API Documentation
    #
    class UploadNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # There was an error validating the request. Check the request
    # parameters and try again.
    #
    # @!attribute [rw] message
    #   The error message associated with the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a vulnerable package in the image,
    # including its name, version, architecture, and source layer, and the
    # version that fixes the vulnerability.
    #
    # @!attribute [rw] arch
    #   The architecture of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] epoch
    #   The epoch of the vulnerable package.
    #   @return [Integer]
    #
    # @!attribute [rw] file_path
    #   The file path of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] package_manager
    #   The package manager of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] release
    #   The release of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] source_layer_hash
    #   The source layer hash of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The version of the vulnerable package.
    #   @return [String]
    #
    # @!attribute [rw] fixed_in_version
    #   The version of the package that contains the vulnerability fix.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ecr-public-2020-10-30/VulnerablePackage AWS API Documentation
    #
    class VulnerablePackage < Struct.new(
      :arch,
      :epoch,
      :file_path,
      :name,
      :package_manager,
      :release,
      :source_layer_hash,
      :version,
      :fixed_in_version)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

