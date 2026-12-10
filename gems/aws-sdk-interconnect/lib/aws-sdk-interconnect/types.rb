# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Interconnect
  module Types

    # @!attribute [rw] attach_point
    #   The AttachPoint to which the connection should be associated.
    #   @return [Types::AttachPoint]
    #
    # @!attribute [rw] activation_key
    #   An Activation Key that was generated on a supported partner's
    #   portal. This key captures the desired parameters from the initial
    #   creation request.
    #
    #   The details of this request can be described using with
    #   DescribeConnectionProposal.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description to distinguish this Connection.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the resulting Connection.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token used for the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/AcceptConnectionProposalRequest AWS API Documentation
    #
    class AcceptConnectionProposalRequest < Struct.new(
      :attach_point,
      :activation_key,
      :description,
      :tags,
      :client_token)
      SENSITIVE = [:activation_key]
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The created Connection object.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/AcceptConnectionProposalResponse AWS API Documentation
    #
    class AcceptConnectionProposalResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # The calling principal is not allowed to access the specified resource,
    # or the resource does not exist.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A physical street address.
    #
    # @!attribute [rw] street
    #   The street name.
    #   @return [String]
    #
    # @!attribute [rw] address_number
    #   The building or street number.
    #   @return [String]
    #
    # @!attribute [rw] locality
    #   The city or locality.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The state, province or region.
    #   @return [String]
    #
    # @!attribute [rw] postal_code
    #   The postal code.
    #   @return [String]
    #
    # @!attribute [rw] country
    #   The ISO 3166 two-letter or three-letter country code.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/Address AWS API Documentation
    #
    class Address < Struct.new(
      :street,
      :address_number,
      :locality,
      :region,
      :postal_code,
      :country)
      SENSITIVE = []
      include Aws::Structure
    end

    # A generalization of an Amazon Web Services network location to which a
    # Connection can be attached.
    #
    # Currently, the only supported type of AttachPoint is a DirectConnect
    # Gateway.
    #
    # @note AttachPoint is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AttachPoint is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AttachPoint corresponding to the set member.
    #
    # @!attribute [rw] direct_connect_gateway
    #   Identifies an DirectConnect Gateway attach point by
    #   DirectConnectGatewayID.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   Identifies an attach point by full ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/AttachPoint AWS API Documentation
    #
    class AttachPoint < Struct.new(
      :direct_connect_gateway,
      :arn,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DirectConnectGateway < AttachPoint; end
      class Arn < AttachPoint; end
      class Unknown < AttachPoint; end
    end

    # Describes a possible Attach Point for a Connection.
    #
    # @!attribute [rw] type
    #   The type of identifier for the AttachPoint, which will dictate the
    #   syntax of the identifier.
    #
    #   Current types include:
    #
    #   * ARN
    #
    #   * DirectConnect Gateway
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The identifier for the specific type of the AttachPoint.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The descriptive name of the identifier attach point.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/AttachPointDescriptor AWS API Documentation
    #
    class AttachPointDescriptor < Struct.new(
      :type,
      :identifier,
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the details about the available and supported bandwidths.
    #
    # @!attribute [rw] available
    #   The list of currently available bandwidths.
    #   @return [Array<String>]
    #
    # @!attribute [rw] supported
    #   The list of all bandwidths that this environment plans to support
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/Bandwidths AWS API Documentation
    #
    class Bandwidths < Struct.new(
      :available,
      :supported)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to a conflict.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The object describing the provided connectivity from the Amazon Web
    # Services region to the partner location.
    #
    # @!attribute [rw] id
    #   The short identifier of the connection object.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   An ARN of a Connection object.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A descriptive name for the Connection.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The specific selected bandwidth of this Connection.
    #   @return [String]
    #
    # @!attribute [rw] attach_point
    #   The Attach Point to which the Connection should be associated.
    #   @return [Types::AttachPoint]
    #
    # @!attribute [rw] environment_id
    #   The specific Environment this Connection is placed upon.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The provider on the remote side of this Connection.
    #   @return [Types::Provider]
    #
    # @!attribute [rw] location
    #   The provider specific location on the remote side of this Connection
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The specific product type of this Connection.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   * `requested`: The initial state of a connection. The state will
    #     remain here until the Connection is accepted on the Partner
    #     portal.
    #
    #   * `pending`: The connection has been accepted and is being
    #     provisioned between Amazon Web Services and the Partner.
    #
    #   * `available`: The connection has been fully provisioned between
    #     Amazon Web Services and the Partner.
    #
    #   * `deleting`: The connection is being deleted.
    #
    #   * `deleted`: The connection has been deleted.
    #
    #   * `failed`: The connection has failed to be created.
    #
    #   * `updating`: The connection is being updated.
    #   @return [String]
    #
    # @!attribute [rw] shared_id
    #   An identifier used by both Amazon Web Services and the remote
    #   partner to identify the specific Connection.
    #   @return [String]
    #
    # @!attribute [rw] billing_tier
    #   The billing tier this Connection is currently assigned.
    #   @return [Integer]
    #
    # @!attribute [rw] owner_account
    #   The account that owns this Connection
    #   @return [String]
    #
    # @!attribute [rw] activation_key
    #   The Activation Key associated to this Connection.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags on the Connection
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/Connection AWS API Documentation
    #
    class Connection < Struct.new(
      :id,
      :arn,
      :description,
      :bandwidth,
      :attach_point,
      :environment_id,
      :provider,
      :location,
      :type,
      :state,
      :shared_id,
      :billing_tier,
      :owner_account,
      :activation_key,
      :tags)
      SENSITIVE = [:activation_key]
      include Aws::Structure
    end

    # Summarized view of a Connection object.
    #
    # @!attribute [rw] id
    #   The identifier of the requested Connection
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The ARN of the Connection
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A descriptive name of the Connection
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The bandwidth of the Connection
    #   @return [String]
    #
    # @!attribute [rw] attach_point
    #   The Attach Point to which the Connection should be associated.
    #   @return [Types::AttachPoint]
    #
    # @!attribute [rw] environment_id
    #   The Environment that this Connection is created on.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The provider on the remote end of this Connection
    #   @return [Types::Provider]
    #
    # @!attribute [rw] location
    #   The provider specific location at the remote end of this Connection
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The product variant supplied by this resource.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   * `requested`: The initial state of a connection. The state will
    #     remain here until the Connection is accepted on the Partner
    #     portal.
    #
    #   * `pending`: The connection has been accepted and is being
    #     provisioned between Amazon Web Services and the Partner.
    #
    #   * `available`: The connection has been fully provisioned between
    #     Amazon Web Services and the Partner.
    #
    #   * `deleting`: The connection is being deleted.
    #
    #   * `deleted`: The connection has been deleted.
    #
    #   * `failed`: The connection has failed to be created.
    #
    #   * `updating`: The connection is being updated.
    #   @return [String]
    #
    # @!attribute [rw] shared_id
    #   An identifier used by both Amazon Web Services and the remote
    #   partner to identify the specific Connection.
    #   @return [String]
    #
    # @!attribute [rw] billing_tier
    #   The billing tier this Connection is currently assigned.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ConnectionSummary AWS API Documentation
    #
    class ConnectionSummary < Struct.new(
      :id,
      :arn,
      :description,
      :bandwidth,
      :attach_point,
      :environment_id,
      :provider,
      :location,
      :type,
      :state,
      :shared_id,
      :billing_tier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] description
    #   A description to distinguish this Connection.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The desired bandwidth of the requested Connection
    #   @return [String]
    #
    # @!attribute [rw] attach_point
    #   The AttachPoint to which the connection should be associated.
    #   @return [Types::AttachPoint]
    #
    # @!attribute [rw] environment_id
    #   The identifier of the Environment across which this Connection
    #   should be created.
    #
    #   The available Environment objects can be determined using
    #   ListEnvironments.
    #   @return [String]
    #
    # @!attribute [rw] remote_account
    #   Account and/or principal identifying information that can be
    #   verified by the partner of this specific Environment.
    #   @return [Types::RemoteAccountIdentifier]
    #
    # @!attribute [rw] tags
    #   The tag to associate with the resulting Connection.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   Idempotency token used for the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/CreateConnectionRequest AWS API Documentation
    #
    class CreateConnectionRequest < Struct.new(
      :description,
      :bandwidth,
      :attach_point,
      :environment_id,
      :remote_account,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The resulting Connection.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/CreateConnectionResponse AWS API Documentation
    #
    class CreateConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The identifier of the Connection to be deleted.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token used for the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/DeleteConnectionRequest AWS API Documentation
    #
    class DeleteConnectionRequest < Struct.new(
      :identifier,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The Connection object that has been marked for deletion.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/DeleteConnectionResponse AWS API Documentation
    #
    class DeleteConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] activation_key
    #   An Activation Key that was generated on a supported partner's
    #   portal. This key captures the desired parameters from the initial
    #   creation request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/DescribeConnectionProposalRequest AWS API Documentation
    #
    class DescribeConnectionProposalRequest < Struct.new(
      :activation_key)
      SENSITIVE = [:activation_key]
      include Aws::Structure
    end

    # @!attribute [rw] bandwidth
    #   The bandwidth of the proposed Connection.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   The identifier of the Environment upon which the Connection would be
    #   placed if this proposal were accepted.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The partner provider of the specific Environment of the proposal.
    #   @return [Types::Provider]
    #
    # @!attribute [rw] location
    #   The partner specific location distinguisher of the specific
    #   Environment of the proposal.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/DescribeConnectionProposalResponse AWS API Documentation
    #
    class DescribeConnectionProposalResponse < Struct.new(
      :bandwidth,
      :environment_id,
      :provider,
      :location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the logical topology that an Amazon Web Services Interconnect
    # Connection is created upon.
    #
    # Specifically, an Environment defines the partner The remote Cloud
    # Service Provider of this resource. or The remote Last Mile Provider of
    # this resource. and the region or location specification to which an
    # Amazon Web Services Interconnect Connection can be made.
    #
    # @!attribute [rw] provider
    #   The provider on the remote side of this Connection.
    #   @return [Types::Provider]
    #
    # @!attribute [rw] location
    #   The provider specific location on the remote side of this
    #   Connection.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   The identifier of this Environment
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the Environment. Possible values:
    #
    #   * `available`: The environment is available and new Connection
    #     objects can be requested.
    #
    #   * `limited`: The environment is available, but overall capacity is
    #     limited. The set of available bandwidths
    #
    #   * `unavailable`: The environment is currently unavailable.
    #   @return [String]
    #
    # @!attribute [rw] bandwidths
    #   The sets of bandwidths that are available and supported on this
    #   environment.
    #   @return [Types::Bandwidths]
    #
    # @!attribute [rw] type
    #   The specific product type of Connection objects provided by this
    #   Environment.
    #   @return [String]
    #
    # @!attribute [rw] activation_page_url
    #   An HTTPS URL on the remote partner portal where the Activation Key
    #   should be brought to complete the creation process.
    #   @return [String]
    #
    # @!attribute [rw] remote_identifier_type
    #   The type of identifying information that should be supplied to the
    #   `remoteAccount` parameter of a CreateConnection call for this
    #   specific Environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/Environment AWS API Documentation
    #
    class Environment < Struct.new(
      :provider,
      :location,
      :environment_id,
      :state,
      :bandwidths,
      :type,
      :activation_page_url,
      :remote_identifier_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the estimated range of time for a partner to install
    # connectivity at the searched address, expressed as a low and high
    # value with a unit.
    #
    # @!attribute [rw] min
    #   The low end of the estimated range.
    #   @return [Integer]
    #
    # @!attribute [rw] max
    #   The high end of the estimated range.
    #   @return [Integer]
    #
    # @!attribute [rw] unit
    #   The unit of the range. Possible values:
    #
    #   * `CALENDAR_DAYS` – Calendar days.
    #
    #   * `BUSINESS_DAYS` – Business days.
    #
    #   * `WEEKS` – Weeks.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/EstimatedInstallationTime AWS API Documentation
    #
    class EstimatedInstallationTime < Struct.new(
      :min,
      :max,
      :unit)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] identifier
    #   The identifier of the requested Connection
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetConnectionRequest AWS API Documentation
    #
    class GetConnectionRequest < Struct.new(
      :identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The existing Connection resource.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetConnectionResponse AWS API Documentation
    #
    class GetConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The identifier of the specific Environment to describe.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetEnvironmentRequest AWS API Documentation
    #
    class GetEnvironmentRequest < Struct.new(
      :id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment
    #   The requested Environment structure.
    #   @return [Types::Environment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetEnvironmentResponse AWS API Documentation
    #
    class GetEnvironmentResponse < Struct.new(
      :environment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] search_identifier
    #   The identifier of the search, as returned by
    #   StartPartnerAvailabilitySearch.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetPartnerAvailabilitySearchRequest AWS API Documentation
    #
    class GetPartnerAvailabilitySearchRequest < Struct.new(
      :search_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] metadata
    #   The PartnerAvailabilitySearchMetadata of the search, including its
    #   status.
    #   @return [Types::PartnerAvailabilitySearchMetadata]
    #
    # @!attribute [rw] results
    #   The PartnerAvailabilitySearchResult objects received so far, one for
    #   each partner that has responded.
    #   @return [Array<Types::PartnerAvailabilitySearchResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/GetPartnerAvailabilitySearchResponse AWS API Documentation
    #
    class GetPartnerAvailabilitySearchResponse < Struct.new(
      :metadata,
      :results)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to incorrect client supplied parameters.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/InterconnectClientException AWS API Documentation
    #
    class InterconnectClientException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request resulted in an exception internal to the service.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/InterconnectServerException AWS API Documentation
    #
    class InterconnectServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input fails to satisfy the constraints specified.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/InterconnectValidationException AWS API Documentation
    #
    class InterconnectValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environment_id
    #   The identifier of the Environment for which to list valid Attach
    #   Points.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The max number of list results in a single paginated response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token from a previous paginated response indicating you
    #   wish to get the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListAttachPointsRequest AWS API Documentation
    #
    class ListAttachPointsRequest < Struct.new(
      :environment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attach_points
    #   The valid AttachPoint
    #   @return [Array<Types::AttachPointDescriptor>]
    #
    # @!attribute [rw] next_token
    #   A pagination token indicating that there are more results that can
    #   be fetched.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListAttachPointsResponse AWS API Documentation
    #
    class ListAttachPointsResponse < Struct.new(
      :attach_points,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The max number of list results in a single paginated response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token from a previous paginated response indicating you
    #   wish to get the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   Filter the results to only include Connection objects in the given
    #   Connection$state.
    #   @return [String]
    #
    # @!attribute [rw] environment_id
    #   Filter the results to only include Connection objects on the given
    #   Environment.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   Filter the results to only include Connection objects to the given
    #   Provider.
    #   @return [Types::Provider]
    #
    # @!attribute [rw] attach_point
    #   Filter results to only include Connection objects attached to the
    #   given AttachPoint.
    #   @return [Types::AttachPoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListConnectionsRequest AWS API Documentation
    #
    class ListConnectionsRequest < Struct.new(
      :max_results,
      :next_token,
      :state,
      :environment_id,
      :provider,
      :attach_point)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connections
    #   The resulting list of Connection objects.
    #   @return [Array<Types::ConnectionSummary>]
    #
    # @!attribute [rw] next_token
    #   A pagination token for use in subsequent calls to fetch the next
    #   page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListConnectionsResponse AWS API Documentation
    #
    class ListConnectionsResponse < Struct.new(
      :connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The max number of list results in a single paginated response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token from a previous paginated response indicating you
    #   wish to get the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   Filter results to only include Environment objects that connect to
    #   the Provider.
    #   @return [Types::Provider]
    #
    # @!attribute [rw] location
    #   Filter results to only include Environment objects that connect to a
    #   given location distiguisher.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListEnvironmentsRequest AWS API Documentation
    #
    class ListEnvironmentsRequest < Struct.new(
      :max_results,
      :next_token,
      :provider,
      :location)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] environments
    #   The list of matching Environment objects.
    #   @return [Array<Types::Environment>]
    #
    # @!attribute [rw] next_token
    #   A pagination token for use in subsequent calls to fetch the next
    #   page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListEnvironmentsResponse AWS API Documentation
    #
    class ListEnvironmentsResponse < Struct.new(
      :environments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The max number of list results in a single paginated response. The
    #   default is 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A pagination token from a previous paginated response indicating you
    #   wish to get the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListPartnerAvailabilitySearchesRequest AWS API Documentation
    #
    class ListPartnerAvailabilitySearchesRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] items
    #   The list of PartnerAvailabilitySearchSummary objects.
    #   @return [Array<Types::PartnerAvailabilitySearchSummary>]
    #
    # @!attribute [rw] next_token
    #   A pagination token for use in subsequent calls to fetch the next
    #   page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListPartnerAvailabilitySearchesResponse AWS API Documentation
    #
    class ListPartnerAvailabilitySearchesResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The resource ARN for which to list tags.
    #
    #   Currently this must be an ARN for a Connection resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags on the specified ARN.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains metadata about a partner availability search, including its
    # identifier, status, searched address, and timestamps.
    #
    # @!attribute [rw] id
    #   The identifier of the search.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the search. Possible values:
    #
    #   * `PENDING` – The search is running and is waiting for partners to
    #     respond.
    #
    #   * `COMPLETE` – All partners responded.
    #
    #   * `PARTIAL` – Some partners responded and some did not.
    #
    #   * `FAILED` – No partner responded.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the search started.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the search was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] address
    #   The standardized Address that was searched.
    #   @return [Types::Address]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/PartnerAvailabilitySearchMetadata AWS API Documentation
    #
    class PartnerAvailabilitySearchMetadata < Struct.new(
      :id,
      :status,
      :created_at,
      :updated_at,
      :address)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # The connectivity that one partner offers at the searched address.
    #
    # @!attribute [rw] partner_id
    #   The identifier of the partner.
    #   @return [String]
    #
    # @!attribute [rw] partner_name
    #   The name of the partner.
    #   @return [String]
    #
    # @!attribute [rw] canonical_address
    #   The Address as standardized by the partner.
    #   @return [Types::Address]
    #
    # @!attribute [rw] available_bandwidths
    #   The bandwidths the partner offers at the address.
    #   @return [Array<String>]
    #
    # @!attribute [rw] status
    #   The partner's coverage at the address. Possible values:
    #
    #   * `ON_NET` – The address is on the partner's network.
    #
    #   * `NEAR_BY_FACILITY` – The partner has a facility near the address.
    #
    #   * `AVAILABLE` – The partner can provide connectivity at the address.
    #
    #   * `NOT_AVAILABLE` – The partner cannot provide connectivity at the
    #     address.
    #   @return [String]
    #
    # @!attribute [rw] estimated_installation_time
    #   The EstimatedInstallationTime for the partner to install
    #   connectivity at the address.
    #   @return [Types::EstimatedInstallationTime]
    #
    # @!attribute [rw] port_types
    #   The port types the partner offers at the address.
    #   @return [Array<String>]
    #
    # @!attribute [rw] sla
    #   The partner's service level agreement (SLA), as an availability
    #   percentage. For example, `99.95`.
    #   @return [Float]
    #
    # @!attribute [rw] partner_portal
    #   A link to the partner's portal, where you can order connectivity at
    #   the address.
    #   @return [String]
    #
    # @!attribute [rw] more_information_uri
    #   A link to more information from the partner about connectivity at
    #   the address.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/PartnerAvailabilitySearchResult AWS API Documentation
    #
    class PartnerAvailabilitySearchResult < Struct.new(
      :partner_id,
      :partner_name,
      :canonical_address,
      :available_bandwidths,
      :status,
      :estimated_installation_time,
      :port_types,
      :sla,
      :partner_portal,
      :more_information_uri)
      SENSITIVE = [:canonical_address]
      include Aws::Structure
    end

    # Contains summary information about a partner availability search: its
    # identifier, status, and timestamps. For more information about the
    # searched address, see GetPartnerAvailabilitySearch.
    #
    # @!attribute [rw] id
    #   The identifier of the search.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the search. Possible values:
    #
    #   * `PENDING` – The search is running and is waiting for partners to
    #     respond.
    #
    #   * `COMPLETE` – All partners responded.
    #
    #   * `PARTIAL` – Some partners responded and some did not.
    #
    #   * `FAILED` – No partner responded.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the search started.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the search was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/PartnerAvailabilitySearchSummary AWS API Documentation
    #
    class PartnerAvailabilitySearchSummary < Struct.new(
      :id,
      :status,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the respective Amazon Web Services Interconnect Partner
    # organization.
    #
    # @note Provider is a union - when making an API calls you must set exactly one of the members.
    #
    # @note Provider is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of Provider corresponding to the set member.
    #
    # @!attribute [rw] cloud_service_provider
    #   The provider's name. Specifically, connections to/from this Cloud
    #   Service Provider will be considered Multicloud connections.
    #   @return [String]
    #
    # @!attribute [rw] last_mile_provider
    #   The provider's name. Specifically, connections to/from this Last
    #   Mile Provider will be considered LastMile connections.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/Provider AWS API Documentation
    #
    class Provider < Struct.new(
      :cloud_service_provider,
      :last_mile_provider,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CloudServiceProvider < Provider; end
      class LastMileProvider < Provider; end
      class Unknown < Provider; end
    end

    # The types of identifiers that may be needed for remote account
    # specification.
    #
    # @note RemoteAccountIdentifier is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] identifier
    #   A generic bit of identifying information. Can be used in place of
    #   any of the more specific types.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/RemoteAccountIdentifier AWS API Documentation
    #
    class RemoteAccountIdentifier < Struct.new(
      :identifier,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Identifier < RemoteAccountIdentifier; end
      class Unknown < RemoteAccountIdentifier; end
    end

    # The request specifies a resource that does not exist on the server.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested operation would result in the calling principal
    # exceeding their allotted quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] address
    #   The Address to search for partner connectivity.
    #   @return [Types::Address]
    #
    # @!attribute [rw] bandwidth
    #   Limit results to partners that offer this bandwidth, for example
    #   `1Gbps`.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service returns the result of the original request and
    #   does not start a new search.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/StartPartnerAvailabilitySearchRequest AWS API Documentation
    #
    class StartPartnerAvailabilitySearchRequest < Struct.new(
      :address,
      :bandwidth,
      :client_token)
      SENSITIVE = [:address]
      include Aws::Structure
    end

    # @!attribute [rw] id
    #   The identifier of the search.
    #   @return [String]
    #
    # @!attribute [rw] canonical_address
    #   The standardized form of the requested Address that the search uses.
    #   @return [Types::Address]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/StartPartnerAvailabilitySearchResponse AWS API Documentation
    #
    class StartPartnerAvailabilitySearchResponse < Struct.new(
      :id,
      :canonical_address)
      SENSITIVE = [:canonical_address]
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The ARN of the resource that should receive the new tags.
    #
    #   Currently this must be an ARN for a Connection resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A map of tags to apply to the specified resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The ARN of the resource from which the specified tags should be
    #   removed.
    #
    #   Currently this must be an ARN for a Connection resource.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The list of tag keys that should be removed from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] identifier
    #   The identifier of the Connection that should be updated.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   An updated description to apply to the Connection
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   Request a new bandwidth size on the given Connection.
    #
    #   Note that changes to the size may be subject to additional policy,
    #   and does require the remote partner provider to acknowledge and
    #   permit this new bandwidth size.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   Idempotency token used for the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/UpdateConnectionRequest AWS API Documentation
    #
    class UpdateConnectionRequest < Struct.new(
      :identifier,
      :description,
      :bandwidth,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   The resulting updated Connection
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/interconnect-2022-07-26/UpdateConnectionResponse AWS API Documentation
    #
    class UpdateConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

