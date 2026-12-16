# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::NetworkManager
  module Types

    # Specifies a location in Amazon Web Services.
    #
    # @!attribute [rw] zone
    #   The Zone that the device is located in. Specify the ID of an
    #   Availability Zone, Local Zone, Wavelength Zone, or an Outpost.
    #   @return [String]
    #
    # @!attribute [rw] subnet_arn
    #   The Amazon Resource Name (ARN) of the subnet that the device is
    #   located in.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AWSLocation AWS API Documentation
    #
    class AWSLocation < Struct.new(
      :zone,
      :subnet_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AcceptAttachmentRequest AWS API Documentation
    #
    class AcceptAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment
    #   The response to the attachment request.
    #   @return [Types::Attachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AcceptAttachmentResponse AWS API Documentation
    #
    class AcceptAttachmentResponse < Struct.new(
      :attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # You do not have sufficient access to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason_code
    #   A prerequisite that you must complete before you retry the request.
    #   Only the network scope operations return this value. Branch on this
    #   value rather than on `Message`. These are the same codes that a
    #   network scope and a network scope principal carry in `StateReason`,
    #   so a prerequisite that is missing when you make the request and one
    #   that is found to be missing later are reported the same way.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :reason_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the current status of an account within an Amazon Web
    # Services Organization, including service-linked roles (SLRs).
    #
    # @!attribute [rw] account_id
    #   The ID of an account within the Amazon Web Services Organization.
    #   @return [String]
    #
    # @!attribute [rw] slr_deployment_status
    #   The status of SLR deployment for the account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AccountStatus AWS API Documentation
    #
    class AccountStatus < Struct.new(
      :account_id,
      :slr_deployment_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of your global network.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_id
    #   The ID of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateConnectPeerRequest AWS API Documentation
    #
    class AssociateConnectPeerRequest < Struct.new(
      :global_network_id,
      :connect_peer_id,
      :device_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer_association
    #   The response to the Connect peer request.
    #   @return [Types::ConnectPeerAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateConnectPeerResponse AWS API Documentation
    #
    class AssociateConnectPeerResponse < Struct.new(
      :connect_peer_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway to associate
    #   with the context store.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateContextStoreRequest AWS API Documentation
    #
    class AssociateContextStoreRequest < Struct.new(
      :context_store_id,
      :transit_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_association
    #   Information about the context store association.
    #   @return [Types::ContextStoreAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateContextStoreResponse AWS API Documentation
    #
    class AssociateContextStoreResponse < Struct.new(
      :context_store_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] customer_gateway_arn
    #   The Amazon Resource Name (ARN) of the customer gateway.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateCustomerGatewayRequest AWS API Documentation
    #
    class AssociateCustomerGatewayRequest < Struct.new(
      :customer_gateway_arn,
      :global_network_id,
      :device_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] customer_gateway_association
    #   The customer gateway association.
    #   @return [Types::CustomerGatewayAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateCustomerGatewayResponse AWS API Documentation
    #
    class AssociateCustomerGatewayResponse < Struct.new(
      :customer_gateway_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateLinkRequest AWS API Documentation
    #
    class AssociateLinkRequest < Struct.new(
      :global_network_id,
      :device_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link_association
    #   The link association.
    #   @return [Types::LinkAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateLinkResponse AWS API Documentation
    #
    class AssociateLinkResponse < Struct.new(
      :link_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope to associate the principal with.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The 12-digit ID of the AWS account to associate with the network
    #   scope.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateNetworkScopePrincipalRequest AWS API Documentation
    #
    class AssociateNetworkScopePrincipalRequest < Struct.new(
      :network_scope_id,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal.
    #   @return [String]
    #
    # @!attribute [rw] principal_regions
    #   The AWS Regions of the network scope. A principal always has all of
    #   the Regions of the network scope. To see whether the account is
    #   covered in each Region, call `ListNetworkScopePrincipals`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state
    #   The state of the principal, which is `ASSOCIATING` while the
    #   association is being applied.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the principal, if a reason
    #   applies.
    #   @return [Types::NetworkScopePrincipalStateReason]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateNetworkScopePrincipalResponse AWS API Documentation
    #
    class AssociateNetworkScopePrincipalResponse < Struct.new(
      :network_scope_id,
      :principal,
      :principal_regions,
      :state,
      :state_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_connect_peer_arn
    #   The Amazon Resource Name (ARN) of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateTransitGatewayConnectPeerRequest AWS API Documentation
    #
    class AssociateTransitGatewayConnectPeerRequest < Struct.new(
      :global_network_id,
      :transit_gateway_connect_peer_arn,
      :device_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_connect_peer_association
    #   The transit gateway Connect peer association.
    #   @return [Types::TransitGatewayConnectPeerAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AssociateTransitGatewayConnectPeerResponse AWS API Documentation
    #
    class AssociateTransitGatewayConnectPeerResponse < Struct.new(
      :transit_gateway_connect_peer_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network attachment.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_arn
    #   The ARN of a core network.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The ID of the attachment account owner.
    #   @return [String]
    #
    # @!attribute [rw] attachment_type
    #   The type of attachment.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Region where the edge is located. This is returned for all
    #   attachment types except a Direct Connect gateway attachment, which
    #   instead returns `EdgeLocations`.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   The edge locations that the Direct Connect gateway is associated
    #   with. This is returned only for Direct Connect gateway attachments.
    #   All other attachment types retrun `EdgeLocation`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resource_arn
    #   The attachment resource ARN.
    #   @return [String]
    #
    # @!attribute [rw] attachment_policy_rule_number
    #   The policy rule number associated with the attachment.
    #   @return [Integer]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment attachment.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The name of the network function group.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   The state of NAT gateway support on the attachment. This is returned
    #   only to the core network owner for attachment types that support
    #   NAT.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Indicates whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules. This is returned
    #   only to the core network owner for attachment types that support
    #   NAT.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   The tags associated with the attachment.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] proposed_segment_change
    #   The attachment to move from one segment to another.
    #   @return [Types::ProposedSegmentChange]
    #
    # @!attribute [rw] proposed_network_function_group_change
    #   Describes a proposed change to a network function group associated
    #   with the attachment.
    #   @return [Types::ProposedNetworkFunctionGroupChange]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the attachment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the attachment was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] last_modification_errors
    #   Describes the error associated with the attachment request.
    #   @return [Array<Types::AttachmentError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Attachment AWS API Documentation
    #
    class Attachment < Struct.new(
      :core_network_id,
      :core_network_arn,
      :attachment_id,
      :owner_account_id,
      :attachment_type,
      :state,
      :edge_location,
      :edge_locations,
      :resource_arn,
      :attachment_policy_rule_number,
      :segment_name,
      :network_function_group_name,
      :nat_gateway_support,
      :nat_system_route_support,
      :tags,
      :proposed_segment_change,
      :proposed_network_function_group_change,
      :created_at,
      :updated_at,
      :last_modification_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the error associated with an attachment request.
    #
    # @!attribute [rw] code
    #   The error code for the attachment request.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message associated with the error `code`.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the requested attachment resource.
    #   @return [String]
    #
    # @!attribute [rw] request_id
    #   The ID of the attachment request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AttachmentError AWS API Documentation
    #
    class AttachmentError < Struct.new(
      :code,
      :message,
      :resource_arn,
      :request_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the NAT configuration of a core network attachment.
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   The state of NAT gateway support on the attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Indicates whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules.
    #   @return [Boolean]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules of the attachment.
    #   @return [Array<Types::NatRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AttachmentNatConfiguration AWS API Documentation
    #
    class AttachmentNatConfiguration < Struct.new(
      :attachment_id,
      :nat_gateway_support,
      :nat_system_route_support,
      :nat_gateway_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about routing policy associations for an
    # attachment.
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment associated with the routing policy.
    #   @return [String]
    #
    # @!attribute [rw] pending_routing_policies
    #   The list of routing policies that are pending association with the
    #   attachment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] associated_routing_policies
    #   The list of routing policies currently associated with the
    #   attachment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label associated with the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/AttachmentRoutingPolicyAssociationSummary AWS API Documentation
    #
    class AttachmentRoutingPolicyAssociationSummary < Struct.new(
      :attachment_id,
      :pending_routing_policies,
      :associated_routing_policies,
      :routing_policy_label)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes bandwidth information.
    #
    # @!attribute [rw] upload_speed
    #   Upload speed in Mbps.
    #   @return [Integer]
    #
    # @!attribute [rw] download_speed
    #   Download speed in Mbps.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Bandwidth AWS API Documentation
    #
    class Bandwidth < Struct.new(
      :upload_speed,
      :download_speed)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the BGP options.
    #
    # @!attribute [rw] peer_asn
    #   The Peer ASN of the BGP.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/BgpOptions AWS API Documentation
    #
    class BgpOptions < Struct.new(
      :peer_asn)
      SENSITIVE = []
      include Aws::Structure
    end

    # There was a conflict processing the request. Updating or deleting the
    # resource can cause an inconsistent state.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network Connect attachment.
    #
    # @!attribute [rw] attachment
    #   The attachment details.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] transport_attachment_id
    #   The ID of the transport attachment.
    #   @return [String]
    #
    # @!attribute [rw] options
    #   Options for connecting an attachment.
    #   @return [Types::ConnectAttachmentOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectAttachment AWS API Documentation
    #
    class ConnectAttachment < Struct.new(
      :attachment,
      :transport_attachment_id,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network Connect attachment options.
    #
    # @!attribute [rw] protocol
    #   The protocol used for the attachment connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectAttachmentOptions AWS API Documentation
    #
    class ConnectAttachmentOptions < Struct.new(
      :protocol)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network Connect peer.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] connect_attachment_id
    #   The ID of the attachment to connect.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_id
    #   The ID of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Connect peer Regions where edges are located.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the Connect peer was created.
    #   @return [Time]
    #
    # @!attribute [rw] configuration
    #   The configuration of the Connect peer.
    #   @return [Types::ConnectPeerConfiguration]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the Connect peer.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] subnet_arn
    #   The subnet ARN for the Connect peer. This only applies only when the
    #   protocol is NO\_ENCAP.
    #   @return [String]
    #
    # @!attribute [rw] last_modification_errors
    #   Describes the error associated with the attachment request.
    #   @return [Array<Types::ConnectPeerError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeer AWS API Documentation
    #
    class ConnectPeer < Struct.new(
      :core_network_id,
      :connect_attachment_id,
      :connect_peer_id,
      :edge_location,
      :state,
      :created_at,
      :configuration,
      :tags,
      :subnet_arn,
      :last_modification_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network Connect peer association.
    #
    # @!attribute [rw] connect_peer_id
    #   The ID of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device to connect to.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the Connect peer association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeerAssociation AWS API Documentation
    #
    class ConnectPeerAssociation < Struct.new(
      :connect_peer_id,
      :global_network_id,
      :device_id,
      :link_id,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network BGP configuration.
    #
    # @!attribute [rw] core_network_asn
    #   The ASN of the Coret Network.
    #   @return [Integer]
    #
    # @!attribute [rw] peer_asn
    #   The ASN of the Connect peer.
    #   @return [Integer]
    #
    # @!attribute [rw] core_network_address
    #   The address of a core network.
    #   @return [String]
    #
    # @!attribute [rw] peer_address
    #   The address of a core network Connect peer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeerBgpConfiguration AWS API Documentation
    #
    class ConnectPeerBgpConfiguration < Struct.new(
      :core_network_asn,
      :peer_asn,
      :core_network_address,
      :peer_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network Connect peer configuration.
    #
    # @!attribute [rw] core_network_address
    #   The IP address of a core network.
    #   @return [String]
    #
    # @!attribute [rw] peer_address
    #   The IP address of the Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] inside_cidr_blocks
    #   The inside IP addresses used for a Connect peer configuration.
    #   @return [Array<String>]
    #
    # @!attribute [rw] protocol
    #   The protocol used for a Connect peer configuration.
    #   @return [String]
    #
    # @!attribute [rw] bgp_configurations
    #   The Connect peer BGP configurations.
    #   @return [Array<Types::ConnectPeerBgpConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeerConfiguration AWS API Documentation
    #
    class ConnectPeerConfiguration < Struct.new(
      :core_network_address,
      :peer_address,
      :inside_cidr_blocks,
      :protocol,
      :bgp_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an error associated with a Connect peer request
    #
    # @!attribute [rw] code
    #   The error code for the Connect peer request.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message associated with the error `code`.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the requested Connect peer resource.
    #   @return [String]
    #
    # @!attribute [rw] request_id
    #   The ID of the Connect peer request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeerError AWS API Documentation
    #
    class ConnectPeerError < Struct.new(
      :code,
      :message,
      :resource_arn,
      :request_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary description of a Connect peer.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] connect_attachment_id
    #   The ID of a Connect peer attachment.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_id
    #   The ID of a Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Region where the edge is located.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_state
    #   The state of a Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when a Connect peer was created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the Connect peer summary.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] subnet_arn
    #   The subnet ARN for the Connect peer summary.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectPeerSummary AWS API Documentation
    #
    class ConnectPeerSummary < Struct.new(
      :core_network_id,
      :connect_attachment_id,
      :connect_peer_id,
      :edge_location,
      :connect_peer_state,
      :created_at,
      :tags,
      :subnet_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a connection.
    #
    # @!attribute [rw] connection_id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] connection_arn
    #   The Amazon Resource Name (ARN) of the connection.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the first device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] connected_device_id
    #   The ID of the second device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link for the first device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] connected_link_id
    #   The ID of the link for the second device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the connection.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the connection was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the connection.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags for the connection.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Connection AWS API Documentation
    #
    class Connection < Struct.new(
      :connection_id,
      :connection_arn,
      :global_network_id,
      :device_id,
      :connected_device_id,
      :link_id,
      :connected_link_id,
      :description,
      :created_at,
      :state,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes connection health.
    #
    # @!attribute [rw] type
    #   The connection type.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The connection status.
    #   @return [String]
    #
    # @!attribute [rw] timestamp
    #   The time the status was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ConnectionHealth AWS API Documentation
    #
    class ConnectionHealth < Struct.new(
      :type,
      :status,
      :timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a context entry that was added to or removed from a context
    # store.
    #
    # @!attribute [rw] change_type
    #   The type of change. The possible values are the following:
    #
    #   * `ADDED`: The context entry was added to the context store.
    #
    #   * `REMOVED`: The context entry was removed from the context store.
    #   @return [String]
    #
    # @!attribute [rw] context
    #   The context entry that was added or removed.
    #   @return [Types::ContextEntry]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ContextChange AWS API Documentation
    #
    class ContextChange < Struct.new(
      :change_type,
      :context)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a context entry in a context store. A context entry
    # describes a resource, such as a security group, subnet, or attachment.
    #
    # @!attribute [rw] context_id
    #   The ID of the context entry.
    #   @return [String]
    #
    # @!attribute [rw] context_type
    #   The type of the context entry, for example `SegmentId`, `Subnet`, or
    #   `Attachment`.
    #   @return [String]
    #
    # @!attribute [rw] segment_type
    #   The type of the segment, for example `SecurityGroup`. Network
    #   Manager returns this value only when the context type is
    #   `SegmentId`.
    #   @return [String]
    #
    # @!attribute [rw] public_id
    #   The ID of the resource, for example a security group ID, subnet ID,
    #   or transit gateway attachment ID.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the resource.
    #   @return [String]
    #
    # @!attribute [rw] availability_zone
    #   The ID of the Availability Zone of the resource, for example
    #   `use1-az2`. Network Manager returns this value only when the context
    #   type is `Subnet`.
    #   @return [String]
    #
    # @!attribute [rw] attachment_type
    #   The type of the attachment, for example `VPC`. Network Manager
    #   returns this value only when the context type is `Attachment`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ContextEntry AWS API Documentation
    #
    class ContextEntry < Struct.new(
      :context_id,
      :context_type,
      :segment_type,
      :public_id,
      :region,
      :availability_zone,
      :attachment_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a context store.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network that the context store belongs to.
    #   @return [String]
    #
    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] context_store_arn
    #   The Amazon Resource Name (ARN) of the context store.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the context store.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the context store was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the context store. The possible values are the
    #   following:
    #
    #   * `PENDING`: The context store is being created.
    #
    #   * `AVAILABLE`: The context store is ready to use.
    #
    #   * `UPDATING`: The context store is being updated.
    #
    #   * `DELETING`: The context store is being deleted.
    #
    #   * `DELETED`: The context store is deleted.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with the context store.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ContextStore AWS API Documentation
    #
    class ContextStore < Struct.new(
      :global_network_id,
      :context_store_id,
      :context_store_arn,
      :description,
      :created_at,
      :state,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the association between a context store and a transit
    # gateway.
    #
    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the association was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the association. The possible values are the following:
    #
    #   * `ASSOCIATING`: The transit gateway is being associated with the
    #     context store.
    #
    #   * `ASSOCIATED`: The transit gateway is associated with the context
    #     store.
    #
    #   * `DISASSOCIATING`: The transit gateway is being disassociated from
    #     the context store.
    #
    #   * `FAILED`: The association failed. To remove it, disassociate the
    #     transit gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ContextStoreAssociation AWS API Documentation
    #
    class ContextStoreAssociation < Struct.new(
      :context_store_id,
      :transit_gateway_arn,
      :created_at,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network that your core network is a part of.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_arn
    #   The ARN of a core network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a core network.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when a core network was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The current state of a core network.
    #   @return [String]
    #
    # @!attribute [rw] segments
    #   The segments within a core network.
    #   @return [Array<Types::CoreNetworkSegment>]
    #
    # @!attribute [rw] network_function_groups
    #   The network function groups associated with a core network.
    #   @return [Array<Types::CoreNetworkNetworkFunctionGroup>]
    #
    # @!attribute [rw] edges
    #   The edges within a core network.
    #   @return [Array<Types::CoreNetworkEdge>]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with a core network.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetwork AWS API Documentation
    #
    class CoreNetwork < Struct.new(
      :global_network_id,
      :core_network_id,
      :core_network_arn,
      :description,
      :created_at,
      :state,
      :segments,
      :network_function_groups,
      :edges,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details describing a core network change.
    #
    # @!attribute [rw] type
    #   The type of change.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The action to take for a core network.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The resource identifier.
    #   @return [String]
    #
    # @!attribute [rw] previous_values
    #   The previous values for a core network.
    #   @return [Types::CoreNetworkChangeValues]
    #
    # @!attribute [rw] new_values
    #   The new value for a core network
    #   @return [Types::CoreNetworkChangeValues]
    #
    # @!attribute [rw] identifier_path
    #   Uniquely identifies the path for a change within the changeset. For
    #   example, the `IdentifierPath` for a core network segment change
    #   might be `"CORE_NETWORK_SEGMENT/us-east-1/devsegment"`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkChange AWS API Documentation
    #
    class CoreNetworkChange < Struct.new(
      :type,
      :action,
      :identifier,
      :previous_values,
      :new_values,
      :identifier_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network change event. This can be a change to a
    # segment, attachment, route, etc.
    #
    # @!attribute [rw] type
    #   Describes the type of change event.
    #   @return [String]
    #
    # @!attribute [rw] action
    #   The action taken for the change event.
    #   @return [String]
    #
    # @!attribute [rw] identifier_path
    #   Uniquely identifies the path for a change within the changeset. For
    #   example, the `IdentifierPath` for a core network segment change
    #   might be `"CORE_NETWORK_SEGMENT/us-east-1/devsegment"`.
    #   @return [String]
    #
    # @!attribute [rw] event_time
    #   The timestamp for an event change in status.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The status of the core network change event.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   Details of the change event.
    #   @return [Types::CoreNetworkChangeEventValues]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkChangeEvent AWS API Documentation
    #
    class CoreNetworkChangeEvent < Struct.new(
      :type,
      :action,
      :identifier_path,
      :event_time,
      :status,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network change event.
    #
    # @!attribute [rw] edge_location
    #   The edge location for the core network change event.
    #   @return [String]
    #
    # @!attribute [rw] peer_edge_location
    #   The edge location of the peer in a core network change event.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_direction
    #   The routing policy direction (inbound/outbound) in a core network
    #   change event.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The segment name if the change event is associated with a segment.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The changed network function group name.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment if the change event is associated with an
    #   attachment.
    #   @return [String]
    #
    # @!attribute [rw] cidr
    #   For a `STATIC_ROUTE` event, this is the IP address.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_association_details
    #   The names of the routing policies and other association details in a
    #   core network change event.
    #   @return [Array<Types::RoutingPolicyAssociationDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkChangeEventValues AWS API Documentation
    #
    class CoreNetworkChangeEventValues < Struct.new(
      :edge_location,
      :peer_edge_location,
      :routing_policy_direction,
      :segment_name,
      :network_function_group_name,
      :attachment_id,
      :cidr,
      :routing_policy_association_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network change.
    #
    # @!attribute [rw] segment_name
    #   The names of the segments in a core network.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The network function group name if the change event is associated
    #   with a network function group.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   The Regions where edges are located in a core network.
    #   @return [Array<String>]
    #
    # @!attribute [rw] asn
    #   The ASN of a core network.
    #   @return [Integer]
    #
    # @!attribute [rw] cidr
    #   The IP addresses used for a core network.
    #   @return [String]
    #
    # @!attribute [rw] destination_identifier
    #   The ID of the destination.
    #   @return [String]
    #
    # @!attribute [rw] inside_cidr_blocks
    #   The inside IP addresses used for core network change values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] shared_segments
    #   The shared segments for a core network change value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] service_insertion_actions
    #   Describes the service insertion action.
    #   @return [Array<Types::ServiceInsertionAction>]
    #
    # @!attribute [rw] vpn_ecmp_support
    #   Indicates whether Equal Cost Multipath (ECMP) is enabled for the
    #   core network.
    #   @return [Boolean]
    #
    # @!attribute [rw] dns_support
    #   Indicates whether public DNS support is supported. The default is
    #   `true`.
    #   @return [Boolean]
    #
    # @!attribute [rw] security_group_referencing_support
    #   Indicates whether security group referencing is enabled for the core
    #   network.
    #   @return [Boolean]
    #
    # @!attribute [rw] routing_policy_direction
    #   The routing policy direction (inbound/outbound) in the core network
    #   change values.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy
    #   The routing policy configuration in the core network change values.
    #   @return [String]
    #
    # @!attribute [rw] peer_edge_locations
    #   The edge locations of peers in the core network change values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] attachment_id
    #   The attachment identifier in the core network change values.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_association_details
    #   The names of the routing policies and other association details in
    #   the core network change values.
    #   @return [Array<Types::RoutingPolicyAssociationDetail>]
    #
    # @!attribute [rw] multipath_resilience
    #   The change in multipath resilience configuration in the core network
    #   change values.
    #   @return [Types::MultipathResilienceChangeValues]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkChangeValues AWS API Documentation
    #
    class CoreNetworkChangeValues < Struct.new(
      :segment_name,
      :network_function_group_name,
      :edge_locations,
      :asn,
      :cidr,
      :destination_identifier,
      :inside_cidr_blocks,
      :shared_segments,
      :service_insertion_actions,
      :vpn_ecmp_support,
      :dns_support,
      :security_group_referencing_support,
      :routing_policy_direction,
      :routing_policy,
      :peer_edge_locations,
      :attachment_id,
      :routing_policy_association_details,
      :multipath_resilience)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network edge.
    #
    # @!attribute [rw] edge_location
    #   The Region where a core network edge is located.
    #   @return [String]
    #
    # @!attribute [rw] asn
    #   The ASN of a core network edge.
    #   @return [Integer]
    #
    # @!attribute [rw] inside_cidr_blocks
    #   The inside IP addresses used for core network edges.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkEdge AWS API Documentation
    #
    class CoreNetworkEdge < Struct.new(
      :edge_location,
      :asn,
      :inside_cidr_blocks)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network function group.
    #
    # @!attribute [rw] name
    #   The name of the network function group.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   The core network edge locations.
    #   @return [Array<String>]
    #
    # @!attribute [rw] segments
    #   The segments associated with the network function group.
    #   @return [Types::ServiceInsertionSegments]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkNetworkFunctionGroup AWS API Documentation
    #
    class CoreNetworkNetworkFunctionGroup < Struct.new(
      :name,
      :edge_locations,
      :segments)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network
    #
    # @!attribute [rw] core_network_id
    #   The ID of the core network.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The network function group name.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The location for the core network edge.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkNetworkFunctionGroupIdentifier AWS API Documentation
    #
    class CoreNetworkNetworkFunctionGroupIdentifier < Struct.new(
      :core_network_id,
      :network_function_group_name,
      :edge_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network policy. You can have only one LIVE Core
    # Policy.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] alias
    #   Whether a core network policy is the current LIVE policy or the most
    #   recently submitted policy.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a core network policy.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when a core network policy was created.
    #   @return [Time]
    #
    # @!attribute [rw] change_set_state
    #   The state of a core network policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_errors
    #   Describes any errors in a core network policy.
    #   @return [Array<Types::CoreNetworkPolicyError>]
    #
    # @!attribute [rw] policy_document
    #   Describes a core network policy.
    #   @return [String]
    #
    # @!attribute [rw] dry_run_state
    #   The state of the dry run for the policy version.
    #
    #   Possible values:
    #
    #   `PENDING` - The dry run is in progress.
    #
    #   `AVAILABLE` - The dry run results are ready.
    #
    #   `STALE` - The dry run no longer reflects the current state of the
    #   core network. To get current results, start a new dry run.
    #
    #   `FAILED` - The dry run failed. For the reason, see
    #   `DryRunFailureReason`.
    #   @return [String]
    #
    # @!attribute [rw] dry_run_updated_at
    #   The timestamp when the dry run state of the policy version was last
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] dry_run_failure_reason
    #   The reason that the dry run failed. The service returns this value
    #   only when `DryRunState` is `FAILED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkPolicy AWS API Documentation
    #
    class CoreNetworkPolicy < Struct.new(
      :core_network_id,
      :policy_version_id,
      :alias,
      :description,
      :created_at,
      :change_set_state,
      :policy_errors,
      :policy_document,
      :dry_run_state,
      :dry_run_updated_at,
      :dry_run_failure_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provides details about an error in a core network policy.
    #
    # @!attribute [rw] error_code
    #   The error code associated with a core network policy error.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message associated with a core network policy error code.
    #   @return [String]
    #
    # @!attribute [rw] path
    #   The JSON path where the error was discovered in the policy document.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkPolicyError AWS API Documentation
    #
    class CoreNetworkPolicyError < Struct.new(
      :error_code,
      :message,
      :path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network policy exception.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] errors
    #   Describes a core network policy exception.
    #   @return [Array<Types::CoreNetworkPolicyError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkPolicyException AWS API Documentation
    #
    class CoreNetworkPolicyException < Struct.new(
      :message,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network policy version.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] alias
    #   Whether a core network policy is the current policy or the most
    #   recently submitted policy.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a core network policy version.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when a core network policy version was created.
    #   @return [Time]
    #
    # @!attribute [rw] change_set_state
    #   The status of the policy version change set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkPolicyVersion AWS API Documentation
    #
    class CoreNetworkPolicyVersion < Struct.new(
      :core_network_id,
      :policy_version_id,
      :alias,
      :description,
      :created_at,
      :change_set_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Routing information for a core network, including route details and
    # BGP attributes.
    #
    # @!attribute [rw] prefix
    #   The IP prefix for the route.
    #   @return [String]
    #
    # @!attribute [rw] next_hop
    #   The next hop information for the route.
    #   @return [Types::RoutingInformationNextHop]
    #
    # @!attribute [rw] local_preference
    #   The BGP local preference value for the route.
    #   @return [String]
    #
    # @!attribute [rw] med
    #   The BGP Multi-Exit Discriminator (MED) value for the route.
    #   @return [String]
    #
    # @!attribute [rw] as_path
    #   The BGP AS path for the route.
    #   @return [Array<String>]
    #
    # @!attribute [rw] communities
    #   The BGP community values for the route.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkRoutingInformation AWS API Documentation
    #
    class CoreNetworkRoutingInformation < Struct.new(
      :prefix,
      :next_hop,
      :local_preference,
      :med,
      :as_path,
      :communities)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network segment, which are dedicated routes. Only
    # attachments within this segment can communicate with each other.
    #
    # @!attribute [rw] name
    #   The name of a core network segment.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   The Regions where the edges are located.
    #   @return [Array<String>]
    #
    # @!attribute [rw] shared_segments
    #   The shared segments of a core network.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkSegment AWS API Documentation
    #
    class CoreNetworkSegment < Struct.new(
      :name,
      :edge_locations,
      :shared_segments)
      SENSITIVE = []
      include Aws::Structure
    end

    # Returns details about a core network edge.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment edge.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Region where the segment edge is located.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkSegmentEdgeIdentifier AWS API Documentation
    #
    class CoreNetworkSegmentEdgeIdentifier < Struct.new(
      :core_network_id,
      :segment_name,
      :edge_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Returns summary information about a core network.
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_arn
    #   a core network ARN.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The global network ID.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The ID of the account owner.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of a core network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a core network.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value tags associated with a core network summary.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CoreNetworkSummary AWS API Documentation
    #
    class CoreNetworkSummary < Struct.new(
      :core_network_id,
      :core_network_arn,
      :global_network_id,
      :owner_account_id,
      :state,
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network where you want to create the attachment.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Region where the edge is located.
    #   @return [String]
    #
    # @!attribute [rw] transport_attachment_id
    #   The ID of the attachment between the two connections.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the Connect attachment for
    #   traffic routing decisions.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Connect
    #   attachment. NAT is supported only on Connect attachments that use
    #   the GRE tunnel protocol. Tunnel-less Connect attachments aren't
    #   supported. To enable NAT gateway support, you must also specify at
    #   least one NAT rule. If you don't specify a value, NAT gateway
    #   support is disabled. Only the core network owner can configure NAT
    #   on an attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules for the Connect attachment, up to 50 rules.
    #   @return [Array<Types::NatRuleRequest>]
    #
    # @!attribute [rw] options
    #   Options for creating an attachment.
    #   @return [Types::ConnectAttachmentOptions]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectAttachmentRequest AWS API Documentation
    #
    class CreateConnectAttachmentRequest < Struct.new(
      :core_network_id,
      :edge_location,
      :transport_attachment_id,
      :routing_policy_label,
      :nat_gateway_support,
      :nat_gateway_rules,
      :options,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_attachment
    #   The response to a Connect attachment request.
    #   @return [Types::ConnectAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectAttachmentResponse AWS API Documentation
    #
    class CreateConnectAttachmentResponse < Struct.new(
      :connect_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_attachment_id
    #   The ID of the connection attachment.
    #   @return [String]
    #
    # @!attribute [rw] core_network_address
    #   A Connect peer core network address. This only applies only when the
    #   protocol is `GRE`.
    #   @return [String]
    #
    # @!attribute [rw] peer_address
    #   The Connect peer address.
    #   @return [String]
    #
    # @!attribute [rw] bgp_options
    #   The Connect peer BGP options. This only applies only when the
    #   protocol is `GRE`.
    #   @return [Types::BgpOptions]
    #
    # @!attribute [rw] inside_cidr_blocks
    #   The inside IP addresses used for BGP peering.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   The tags associated with the peer request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] subnet_arn
    #   The subnet ARN for the Connect peer. This only applies only when the
    #   protocol is NO\_ENCAP.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectPeerRequest AWS API Documentation
    #
    class CreateConnectPeerRequest < Struct.new(
      :connect_attachment_id,
      :core_network_address,
      :peer_address,
      :bgp_options,
      :inside_cidr_blocks,
      :tags,
      :client_token,
      :subnet_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer
    #   The response to the request.
    #   @return [Types::ConnectPeer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectPeerResponse AWS API Documentation
    #
    class CreateConnectPeerResponse < Struct.new(
      :connect_peer)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the first device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] connected_device_id
    #   The ID of the second device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link for the first device.
    #   @return [String]
    #
    # @!attribute [rw] connected_link_id
    #   The ID of the link for the second device.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the connection.
    #
    #   Length Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectionRequest AWS API Documentation
    #
    class CreateConnectionRequest < Struct.new(
      :global_network_id,
      :device_id,
      :connected_device_id,
      :link_id,
      :connected_link_id,
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   Information about the connection.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateConnectionResponse AWS API Documentation
    #
    class CreateConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network to create the context store in.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the context store.
    #
    #   Constraints: Maximum length of 256 characters. Only printable ASCII
    #   characters are allowed.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the context store during creation.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateContextStoreRequest AWS API Documentation
    #
    class CreateContextStoreRequest < Struct.new(
      :global_network_id,
      :description,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store
    #   Information about the context store.
    #   @return [Types::ContextStore]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateContextStoreResponse AWS API Documentation
    #
    class CreateContextStoreResponse < Struct.new(
      :context_store)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network to associate with the prefix list.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of the prefix list to associate with the core network.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_alias
    #   An optional alias for the prefix list association.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetworkPrefixListAssociationRequest AWS API Documentation
    #
    class CreateCoreNetworkPrefixListAssociationRequest < Struct.new(
      :core_network_id,
      :prefix_list_arn,
      :prefix_list_alias,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network associated with the prefix list.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of the prefix list that was associated with the core
    #   network.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_alias
    #   The alias of the prefix list association, if provided.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetworkPrefixListAssociationResponse AWS API Documentation
    #
    class CreateCoreNetworkPrefixListAssociationResponse < Struct.new(
      :core_network_id,
      :prefix_list_arn,
      :prefix_list_alias)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network that a core network will be a part of.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of a core network.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Key-value tags associated with a core network request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] policy_document
    #   The policy document for creating a core network.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   The client token associated with a core network request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetworkRequest AWS API Documentation
    #
    class CreateCoreNetworkRequest < Struct.new(
      :global_network_id,
      :description,
      :tags,
      :policy_document,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network
    #   Returns details about a core network.
    #   @return [Types::CoreNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateCoreNetworkResponse AWS API Documentation
    #
    class CreateCoreNetworkResponse < Struct.new(
      :core_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] aws_location
    #   The Amazon Web Services location of the device, if applicable. For
    #   an on-premises device, you can omit this parameter.
    #   @return [Types::AWSLocation]
    #
    # @!attribute [rw] description
    #   A description of the device.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the device.
    #   @return [String]
    #
    # @!attribute [rw] vendor
    #   The vendor of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] model
    #   The model of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   The serial number of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location of the device.
    #   @return [Types::Location]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDeviceRequest AWS API Documentation
    #
    class CreateDeviceRequest < Struct.new(
      :global_network_id,
      :aws_location,
      :description,
      :type,
      :vendor,
      :model,
      :serial_number,
      :location,
      :site_id,
      :tags)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # @!attribute [rw] device
    #   Information about the device.
    #   @return [Types::Device]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDeviceResponse AWS API Documentation
    #
    class CreateDeviceResponse < Struct.new(
      :device)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the Cloud WAN core network that the Direct Connect gateway
    #   attachment should be attached to.
    #   @return [String]
    #
    # @!attribute [rw] direct_connect_gateway_arn
    #   The ARN of the Direct Connect gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the Direct Connect Gateway
    #   attachment for traffic routing decisions.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   One or more core network edge locations that the Direct Connect
    #   gateway attachment is associated with.
    #   @return [Array<String>]
    #
    # @!attribute [rw] nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Direct
    #   Connect gateway attachment. To enable NAT gateway support, you must
    #   also specify at least one NAT rule. If you don't specify a value,
    #   NAT gateway support is disabled. Only the core network owner can
    #   configure NAT on an attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Specifies whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules. System routes have a
    #   route type of `SYSTEM`. NAT is applied to traffic whether or not
    #   this option is enabled. The default is `true`.
    #   @return [Boolean]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules for the Direct Connect gateway attachment, up to 50
    #   rules.
    #   @return [Array<Types::NatRuleRequest>]
    #
    # @!attribute [rw] tags
    #   The key value tags to apply to the Direct Connect gateway attachment
    #   during creation.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   client token
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDirectConnectGatewayAttachmentRequest AWS API Documentation
    #
    class CreateDirectConnectGatewayAttachmentRequest < Struct.new(
      :core_network_id,
      :direct_connect_gateway_arn,
      :routing_policy_label,
      :edge_locations,
      :nat_gateway_support,
      :nat_system_route_support,
      :nat_gateway_rules,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] direct_connect_gateway_attachment
    #   Describes the details of a `CreateDirectConnectGatewayAttachment`
    #   request.
    #   @return [Types::DirectConnectGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateDirectConnectGatewayAttachmentResponse AWS API Documentation
    #
    class CreateDirectConnectGatewayAttachmentResponse < Struct.new(
      :direct_connect_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] description
    #   A description of the global network.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateGlobalNetworkRequest AWS API Documentation
    #
    class CreateGlobalNetworkRequest < Struct.new(
      :description,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network
    #   Information about the global network object.
    #   @return [Types::GlobalNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateGlobalNetworkResponse AWS API Documentation
    #
    class CreateGlobalNetworkResponse < Struct.new(
      :global_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the link.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the link.
    #
    #   Constraints: Maximum length of 128 characters. Cannot include the
    #   following characters: \| \\ ^
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The upload speed and download speed in Mbps.
    #   @return [Types::Bandwidth]
    #
    # @!attribute [rw] provider
    #   The provider of the link.
    #
    #   Constraints: Maximum length of 128 characters. Cannot include the
    #   following characters: \| \\ ^
    #   @return [String]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateLinkRequest AWS API Documentation
    #
    class CreateLinkRequest < Struct.new(
      :global_network_id,
      :description,
      :type,
      :bandwidth,
      :provider,
      :site_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link
    #   Information about the link.
    #   @return [Types::Link]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateLinkResponse AWS API Documentation
    #
    class CreateLinkResponse < Struct.new(
      :link)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the network scope. The name can be up to 128 characters
    #   long and can contain letters, numbers, and spaces, as well as the
    #   following characters: . \_ : / + = @ -
    #   @return [String]
    #
    # @!attribute [rw] access_mode
    #   How the network scope admits principals. Each principal must be the
    #   ID of an AWS account that has the AWS Network Manager service-linked
    #   role. With `ACCOUNTS`, the account can be any AWS account. With
    #   `ORGANIZATIONS`, the account that owns the network scope must be the
    #   management account or a delegated administrator for AWS Network
    #   Manager in its organization, and each principal must be an active
    #   member account of that organization. A delegated administrator
    #   can't add the management account. You choose the access mode when
    #   you create the network scope, and you can't change it.
    #   @return [String]
    #
    # @!attribute [rw] network_scope_regions
    #   The AWS Regions that the network scope covers. Each Region must be
    #   one where AWS Ops Agent for networking is available and can appear
    #   only once.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If you retry within 8 hours with the
    #   same client token and the same parameters, the operation returns the
    #   network scope that the first request created. If that network scope
    #   no longer exists, the operation returns `ConflictException`, and you
    #   need a new client token. If you reuse a client token with different
    #   parameters, the operation returns `ValidationException`. If you
    #   don't specify a client token, the AWS SDK generates one.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateNetworkScopeRequest AWS API Documentation
    #
    class CreateNetworkScopeRequest < Struct.new(
      :name,
      :access_mode,
      :network_scope_regions,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope
    #   Information about the network scope.
    #   @return [Types::NetworkScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateNetworkScopeResponse AWS API Documentation
    #
    class CreateNetworkScopeResponse < Struct.new(
      :network_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of your site.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The site location. This information is used for visualization in the
    #   Network Manager console. If you specify the address, the latitude
    #   and longitude are automatically calculated.
    #
    #   * `Address`: The physical address of the site.
    #
    #   * `Latitude`: The latitude of the site.
    #
    #   * `Longitude`: The longitude of the site.
    #   @return [Types::Location]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the resource during creation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSiteRequest AWS API Documentation
    #
    class CreateSiteRequest < Struct.new(
      :global_network_id,
      :description,
      :location,
      :tags)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # @!attribute [rw] site
    #   Information about the site.
    #   @return [Types::Site]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSiteResponse AWS API Documentation
    #
    class CreateSiteResponse < Struct.new(
      :site)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network where you're creating a site-to-site VPN
    #   attachment.
    #   @return [String]
    #
    # @!attribute [rw] vpn_connection_arn
    #   The ARN identifying the VPN attachment.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the Site-to-Site VPN attachment
    #   for traffic routing decisions.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the Site-to-Site
    #   VPN attachment. To enable NAT gateway support, you must also specify
    #   at least one NAT rule. If you don't specify a value, NAT gateway
    #   support is disabled. Only the core network owner can configure NAT
    #   on an attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Specifies whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules. System routes have a
    #   route type of `SYSTEM`. NAT is applied to traffic whether or not
    #   this option is enabled. The default is `true` for VPN connections
    #   that use BGP and `false` for VPN connections that use static
    #   routing. If the VPN connection uses static routing, you must specify
    #   `false` or omit this parameter.
    #   @return [Boolean]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules for the Site-to-Site VPN attachment, up to 50 rules.
    #   @return [Array<Types::NatRuleRequest>]
    #
    # @!attribute [rw] tags
    #   The tags associated with the request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSiteToSiteVpnAttachmentRequest AWS API Documentation
    #
    class CreateSiteToSiteVpnAttachmentRequest < Struct.new(
      :core_network_id,
      :vpn_connection_arn,
      :routing_policy_label,
      :nat_gateway_support,
      :nat_system_route_support,
      :nat_gateway_rules,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] site_to_site_vpn_attachment
    #   Details about a site-to-site VPN attachment.
    #   @return [Types::SiteToSiteVpnAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSiteToSiteVpnAttachmentResponse AWS API Documentation
    #
    class CreateSiteToSiteVpnAttachmentResponse < Struct.new(
      :site_to_site_vpn_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network to attach to the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] sse_connect_arn
    #   The ARN of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the attachment.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same client token, the operation returns the result
    #   of the original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectAttachmentRequest AWS API Documentation
    #
    class CreateSseConnectAttachmentRequest < Struct.new(
      :core_network_id,
      :sse_connect_arn,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_attachment
    #   Information about the SSE connect core network attachment.
    #   @return [Types::SseConnectAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectAttachmentResponse AWS API Documentation
    #
    class CreateSseConnectAttachmentResponse < Struct.new(
      :sse_connect_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] description
    #   A description of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] sse_regions
    #   The Regions where the SSE connect peers with the SSE provider. You
    #   must specify at least two Regions, and the SSE provider must be
    #   available in each Region.
    #   @return [Array<String>]
    #
    # @!attribute [rw] sse_vendor
    #   The SSE provider to connect to. You can't change the SSE provider
    #   after you create the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] sse_license_model
    #   How you subscribe to the SSE provider. Valid values:
    #
    #   * `BRING_YOUR_OWN_LICENSE` – You have an agreement directly with the
    #     SSE provider. This is the default.
    #
    #   * `AWS_MARKETPLACE` – You subscribed to the SSE provider through
    #     Amazon Web Services Marketplace.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the SSE connect.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same client token, the operation returns the result
    #   of the original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectRequest AWS API Documentation
    #
    class CreateSseConnectRequest < Struct.new(
      :description,
      :sse_regions,
      :sse_vendor,
      :sse_license_model,
      :dry_run,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect
    #   Information about the SSE connect.
    #   @return [Types::SseConnect]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectResponse AWS API Documentation
    #
    class CreateSseConnectResponse < Struct.new(
      :sse_connect)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The ARN of the transit gateway to attach.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #   @return [Boolean]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the attachment.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure that
    #   the operation completes no more than one time. If you retry a
    #   request with the same client token, the operation returns the result
    #   of the original request instead of creating another resource.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectTransitGatewayAttachmentRequest AWS API Documentation
    #
    class CreateSseConnectTransitGatewayAttachmentRequest < Struct.new(
      :sse_connect_id,
      :transit_gateway_arn,
      :dry_run,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachment
    #   Information about the SSE connect transit gateway attachment.
    #   @return [Types::SseConnectTransitGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateSseConnectTransitGatewayAttachmentResponse AWS API Documentation
    #
    class CreateSseConnectTransitGatewayAttachmentResponse < Struct.new(
      :sse_connect_transit_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The ARN of the transit gateway for the peering request.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayPeeringRequest AWS API Documentation
    #
    class CreateTransitGatewayPeeringRequest < Struct.new(
      :core_network_id,
      :transit_gateway_arn,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_peering
    #   Returns information about the transit gateway peering connection
    #   request.
    #   @return [Types::TransitGatewayPeering]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayPeeringResponse AWS API Documentation
    #
    class CreateTransitGatewayPeeringResponse < Struct.new(
      :transit_gateway_peering)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] peering_id
    #   The ID of the peer for the
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_route_table_arn
    #   The ARN of the transit gateway route table for the attachment
    #   request. For example, `"TransitGatewayRouteTableArn":
    #   "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the Transit Gateway route table
    #   attachment for traffic routing decisions.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayRouteTableAttachmentRequest AWS API Documentation
    #
    class CreateTransitGatewayRouteTableAttachmentRequest < Struct.new(
      :peering_id,
      :transit_gateway_route_table_arn,
      :routing_policy_label,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_route_table_attachment
    #   The route table associated with the create transit gateway route
    #   table attachment request.
    #   @return [Types::TransitGatewayRouteTableAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateTransitGatewayRouteTableAttachmentResponse AWS API Documentation
    #
    class CreateTransitGatewayRouteTableAttachmentResponse < Struct.new(
      :transit_gateway_route_table_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network for the VPC attachment.
    #   @return [String]
    #
    # @!attribute [rw] vpc_arn
    #   The ARN of the VPC.
    #   @return [String]
    #
    # @!attribute [rw] subnet_arns
    #   The subnet ARN of the VPC attachment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] options
    #   Options for the VPC attachment.
    #   @return [Types::VpcOptions]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the VPC attachment for traffic
    #   routing decisions.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   Specifies whether to enable NAT gateway support on the VPC
    #   attachment. To enable NAT gateway support, you must also specify at
    #   least one NAT rule. If you don't specify a value, NAT gateway
    #   support is disabled. Only the core network owner can configure NAT
    #   on an attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules for the VPC attachment, up to 50 rules.
    #   @return [Array<Types::NatRuleRequest>]
    #
    # @!attribute [rw] tags
    #   The key-value tags associated with the request.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateVpcAttachmentRequest AWS API Documentation
    #
    class CreateVpcAttachmentRequest < Struct.new(
      :core_network_id,
      :vpc_arn,
      :subnet_arns,
      :options,
      :routing_policy_label,
      :nat_gateway_support,
      :nat_gateway_rules,
      :tags,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_attachment
    #   Provides details about the VPC attachment.
    #   @return [Types::VpcAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CreateVpcAttachmentResponse AWS API Documentation
    #
    class CreateVpcAttachmentResponse < Struct.new(
      :vpc_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the association between a customer gateway, a device, and a
    # link.
    #
    # @!attribute [rw] customer_gateway_arn
    #   The Amazon Resource Name (ARN) of the customer gateway.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The association state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/CustomerGatewayAssociation AWS API Documentation
    #
    class CustomerGatewayAssociation < Struct.new(
      :customer_gateway_arn,
      :global_network_id,
      :device_id,
      :link_id,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteAttachmentRequest AWS API Documentation
    #
    class DeleteAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment
    #   Information about the deleted attachment.
    #   @return [Types::Attachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteAttachmentResponse AWS API Documentation
    #
    class DeleteAttachmentResponse < Struct.new(
      :attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer_id
    #   The ID of the deleted Connect peer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnectPeerRequest AWS API Documentation
    #
    class DeleteConnectPeerRequest < Struct.new(
      :connect_peer_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer
    #   Information about the deleted Connect peer.
    #   @return [Types::ConnectPeer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnectPeerResponse AWS API Documentation
    #
    class DeleteConnectPeerResponse < Struct.new(
      :connect_peer)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the connection.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnectionRequest AWS API Documentation
    #
    class DeleteConnectionRequest < Struct.new(
      :global_network_id,
      :connection_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   Information about the connection.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteConnectionResponse AWS API Documentation
    #
    class DeleteConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteContextStoreRequest AWS API Documentation
    #
    class DeleteContextStoreRequest < Struct.new(
      :context_store_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store
    #   Information about the context store.
    #   @return [Types::ContextStore]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteContextStoreResponse AWS API Documentation
    #
    class DeleteContextStoreResponse < Struct.new(
      :context_store)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network for the deleted policy.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The version ID of the deleted policy.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPolicyVersionRequest AWS API Documentation
    #
    class DeleteCoreNetworkPolicyVersionRequest < Struct.new(
      :core_network_id,
      :policy_version_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_policy
    #   Returns information about the deleted policy version.
    #   @return [Types::CoreNetworkPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPolicyVersionResponse AWS API Documentation
    #
    class DeleteCoreNetworkPolicyVersionResponse < Struct.new(
      :core_network_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network from which to delete the prefix list
    #   association.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of the prefix list to disassociate from the core network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPrefixListAssociationRequest AWS API Documentation
    #
    class DeleteCoreNetworkPrefixListAssociationRequest < Struct.new(
      :core_network_id,
      :prefix_list_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network from which the prefix list association
    #   was deleted.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of the prefix list that was disassociated from the core
    #   network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkPrefixListAssociationResponse AWS API Documentation
    #
    class DeleteCoreNetworkPrefixListAssociationResponse < Struct.new(
      :core_network_id,
      :prefix_list_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The network ID of the deleted core network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkRequest AWS API Documentation
    #
    class DeleteCoreNetworkRequest < Struct.new(
      :core_network_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network
    #   Information about the deleted core network.
    #   @return [Types::CoreNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteCoreNetworkResponse AWS API Documentation
    #
    class DeleteCoreNetworkResponse < Struct.new(
      :core_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteDeviceRequest AWS API Documentation
    #
    class DeleteDeviceRequest < Struct.new(
      :global_network_id,
      :device_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] device
    #   Information about the device.
    #   @return [Types::Device]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteDeviceResponse AWS API Documentation
    #
    class DeleteDeviceResponse < Struct.new(
      :device)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteGlobalNetworkRequest AWS API Documentation
    #
    class DeleteGlobalNetworkRequest < Struct.new(
      :global_network_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network
    #   Information about the global network.
    #   @return [Types::GlobalNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteGlobalNetworkResponse AWS API Documentation
    #
    class DeleteGlobalNetworkResponse < Struct.new(
      :global_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteLinkRequest AWS API Documentation
    #
    class DeleteLinkRequest < Struct.new(
      :global_network_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link
    #   Information about the link.
    #   @return [Types::Link]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteLinkResponse AWS API Documentation
    #
    class DeleteLinkResponse < Struct.new(
      :link)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteNetworkScopeRequest AWS API Documentation
    #
    class DeleteNetworkScopeRequest < Struct.new(
      :network_scope_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope
    #   Information about the network scope.
    #   @return [Types::NetworkScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteNetworkScopeResponse AWS API Documentation
    #
    class DeleteNetworkScopeResponse < Struct.new(
      :network_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] peering_id
    #   The ID of the peering connection to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeletePeeringRequest AWS API Documentation
    #
    class DeletePeeringRequest < Struct.new(
      :peering_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] peering
    #   Information about a deleted peering connection.
    #   @return [Types::Peering]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeletePeeringResponse AWS API Documentation
    #
    class DeletePeeringResponse < Struct.new(
      :peering)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the policy to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteResourcePolicyRequest AWS API Documentation
    #
    class DeleteResourcePolicyRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteResourcePolicyResponse AWS API Documentation
    #
    class DeleteResourcePolicyResponse < Aws::EmptyStructure; end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSiteRequest AWS API Documentation
    #
    class DeleteSiteRequest < Struct.new(
      :global_network_id,
      :site_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] site
    #   Information about the site.
    #   @return [Types::Site]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSiteResponse AWS API Documentation
    #
    class DeleteSiteResponse < Struct.new(
      :site)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect to delete.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnectRequest AWS API Documentation
    #
    class DeleteSseConnectRequest < Struct.new(
      :sse_connect_id,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect
    #   Information about the SSE connect.
    #   @return [Types::SseConnect]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnectResponse AWS API Documentation
    #
    class DeleteSseConnectResponse < Struct.new(
      :sse_connect)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment to delete.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnectTransitGatewayAttachmentRequest AWS API Documentation
    #
    class DeleteSseConnectTransitGatewayAttachmentRequest < Struct.new(
      :sse_connect_transit_gateway_attachment_id,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachment
    #   Information about the SSE connect transit gateway attachment.
    #   @return [Types::SseConnectTransitGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeleteSseConnectTransitGatewayAttachmentResponse AWS API Documentation
    #
    class DeleteSseConnectTransitGatewayAttachmentResponse < Struct.new(
      :sse_connect_transit_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeregisterTransitGatewayRequest AWS API Documentation
    #
    class DeregisterTransitGatewayRequest < Struct.new(
      :global_network_id,
      :transit_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_registration
    #   The transit gateway registration information.
    #   @return [Types::TransitGatewayRegistration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DeregisterTransitGatewayResponse AWS API Documentation
    #
    class DeregisterTransitGatewayResponse < Struct.new(
      :transit_gateway_registration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_ids
    #   The IDs of one or more global networks. The maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DescribeGlobalNetworksRequest AWS API Documentation
    #
    class DescribeGlobalNetworksRequest < Struct.new(
      :global_network_ids,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_networks
    #   Information about the global networks.
    #   @return [Array<Types::GlobalNetwork>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DescribeGlobalNetworksResponse AWS API Documentation
    #
    class DescribeGlobalNetworksResponse < Struct.new(
      :global_networks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a device.
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] device_arn
    #   The Amazon Resource Name (ARN) of the device.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] aws_location
    #   The Amazon Web Services location of the device.
    #   @return [Types::AWSLocation]
    #
    # @!attribute [rw] description
    #   The description of the device.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The device type.
    #   @return [String]
    #
    # @!attribute [rw] vendor
    #   The device vendor.
    #   @return [String]
    #
    # @!attribute [rw] model
    #   The device model.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   The device serial number.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The site location.
    #   @return [Types::Location]
    #
    # @!attribute [rw] site_id
    #   The site ID.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the site was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The device state.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags for the device.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Device AWS API Documentation
    #
    class Device < Struct.new(
      :device_id,
      :device_arn,
      :global_network_id,
      :aws_location,
      :description,
      :type,
      :vendor,
      :model,
      :serial_number,
      :location,
      :site_id,
      :created_at,
      :state,
      :tags)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # Describes a Direct Connect gateway attachment.
    #
    # @!attribute [rw] attachment
    #   Describes a core network attachment.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] direct_connect_gateway_arn
    #   The Direct Connect gateway attachment ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DirectConnectGatewayAttachment AWS API Documentation
    #
    class DirectConnectGatewayAttachment < Struct.new(
      :attachment,
      :direct_connect_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_id
    #   The ID of the Connect peer to disassociate from a device.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateConnectPeerRequest AWS API Documentation
    #
    class DisassociateConnectPeerRequest < Struct.new(
      :global_network_id,
      :connect_peer_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer_association
    #   Describes the Connect peer association.
    #   @return [Types::ConnectPeerAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateConnectPeerResponse AWS API Documentation
    #
    class DisassociateConnectPeerResponse < Struct.new(
      :connect_peer_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway to
    #   disassociate from the context store.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateContextStoreRequest AWS API Documentation
    #
    class DisassociateContextStoreRequest < Struct.new(
      :context_store_id,
      :transit_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_association
    #   Information about the context store association.
    #   @return [Types::ContextStoreAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateContextStoreResponse AWS API Documentation
    #
    class DisassociateContextStoreResponse < Struct.new(
      :context_store_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] customer_gateway_arn
    #   The Amazon Resource Name (ARN) of the customer gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateCustomerGatewayRequest AWS API Documentation
    #
    class DisassociateCustomerGatewayRequest < Struct.new(
      :global_network_id,
      :customer_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] customer_gateway_association
    #   Information about the customer gateway association.
    #   @return [Types::CustomerGatewayAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateCustomerGatewayResponse AWS API Documentation
    #
    class DisassociateCustomerGatewayResponse < Struct.new(
      :customer_gateway_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateLinkRequest AWS API Documentation
    #
    class DisassociateLinkRequest < Struct.new(
      :global_network_id,
      :device_id,
      :link_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link_association
    #   Information about the link association.
    #   @return [Types::LinkAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateLinkResponse AWS API Documentation
    #
    class DisassociateLinkResponse < Struct.new(
      :link_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope to disassociate the principal from.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal to disassociate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateNetworkScopePrincipalRequest AWS API Documentation
    #
    class DisassociateNetworkScopePrincipalRequest < Struct.new(
      :network_scope_id,
      :principal)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the principal, which is `DISASSOCIATING` while the
    #   principal is being removed.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the principal, if a reason
    #   applies. A reason is included only when the removal has already
    #   started and is blocked by a prerequisite that you must complete.
    #   @return [Types::NetworkScopePrincipalStateReason]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateNetworkScopePrincipalResponse AWS API Documentation
    #
    class DisassociateNetworkScopePrincipalResponse < Struct.new(
      :network_scope_id,
      :principal,
      :state,
      :state_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_connect_peer_arn
    #   The Amazon Resource Name (ARN) of the transit gateway Connect peer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateTransitGatewayConnectPeerRequest AWS API Documentation
    #
    class DisassociateTransitGatewayConnectPeerRequest < Struct.new(
      :global_network_id,
      :transit_gateway_connect_peer_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_connect_peer_association
    #   The transit gateway Connect peer association.
    #   @return [Types::TransitGatewayConnectPeerAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DisassociateTransitGatewayConnectPeerResponse AWS API Documentation
    #
    class DisassociateTransitGatewayConnectPeerResponse < Struct.new(
      :transit_gateway_connect_peer_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # You have the required permissions. You specified the `DryRun`
    # parameter, so the request didn't run.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/DryRunOperation AWS API Documentation
    #
    class DryRunOperation < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the edge that's used for the override.
    #
    # @!attribute [rw] edge_sets
    #   The list of edge locations.
    #   @return [Array<Array<String>>]
    #
    # @!attribute [rw] use_edge
    #   The edge that should be used when overriding the current edge order.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/EdgeOverride AWS API Documentation
    #
    class EdgeOverride < Struct.new(
      :edge_sets,
      :use_edge)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ExecuteCoreNetworkChangeSetRequest AWS API Documentation
    #
    class ExecuteCoreNetworkChangeSetRequest < Struct.new(
      :core_network_id,
      :policy_version_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ExecuteCoreNetworkChangeSetResponse AWS API Documentation
    #
    class ExecuteCoreNetworkChangeSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectAttachmentRequest AWS API Documentation
    #
    class GetConnectAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_attachment
    #   Details about the Connect attachment.
    #   @return [Types::ConnectAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectAttachmentResponse AWS API Documentation
    #
    class GetConnectAttachmentResponse < Struct.new(
      :connect_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] connect_peer_ids
    #   The IDs of the Connect peers.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeerAssociationsRequest AWS API Documentation
    #
    class GetConnectPeerAssociationsRequest < Struct.new(
      :global_network_id,
      :connect_peer_ids,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer_associations
    #   Displays a list of Connect peer associations.
    #   @return [Array<Types::ConnectPeerAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeerAssociationsResponse AWS API Documentation
    #
    class GetConnectPeerAssociationsResponse < Struct.new(
      :connect_peer_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer_id
    #   The ID of the Connect peer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeerRequest AWS API Documentation
    #
    class GetConnectPeerRequest < Struct.new(
      :connect_peer_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peer
    #   Returns information about a core network Connect peer.
    #   @return [Types::ConnectPeer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectPeerResponse AWS API Documentation
    #
    class GetConnectPeerResponse < Struct.new(
      :connect_peer)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] connection_ids
    #   One or more connection IDs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectionsRequest AWS API Documentation
    #
    class GetConnectionsRequest < Struct.new(
      :global_network_id,
      :connection_ids,
      :device_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connections
    #   Information about the connections.
    #   @return [Array<Types::Connection>]
    #
    # @!attribute [rw] next_token
    #   The token to use for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetConnectionsResponse AWS API Documentation
    #
    class GetConnectionsResponse < Struct.new(
      :connections,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStoreAssociationRequest AWS API Documentation
    #
    class GetContextStoreAssociationRequest < Struct.new(
      :context_store_id,
      :transit_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_association
    #   Information about the context store association.
    #   @return [Types::ContextStoreAssociation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStoreAssociationResponse AWS API Documentation
    #
    class GetContextStoreAssociationResponse < Struct.new(
      :context_store_association)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStoreRequest AWS API Documentation
    #
    class GetContextStoreRequest < Struct.new(
      :context_store_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store
    #   Information about the context store.
    #   @return [Types::ContextStore]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextStoreResponse AWS API Documentation
    #
    class GetContextStoreResponse < Struct.new(
      :context_store)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextVersionRequest AWS API Documentation
    #
    class GetContextVersionRequest < Struct.new(
      :context_store_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] version_id
    #   The current version of the context entries.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetContextVersionResponse AWS API Documentation
    #
    class GetContextVersionResponse < Struct.new(
      :version_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeEventsRequest AWS API Documentation
    #
    class GetCoreNetworkChangeEventsRequest < Struct.new(
      :core_network_id,
      :policy_version_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_change_events
    #   The response to `GetCoreNetworkChangeEventsRequest`.
    #   @return [Array<Types::CoreNetworkChangeEvent>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeEventsResponse AWS API Documentation
    #
    class GetCoreNetworkChangeEventsResponse < Struct.new(
      :core_network_change_events,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeSetRequest AWS API Documentation
    #
    class GetCoreNetworkChangeSetRequest < Struct.new(
      :core_network_id,
      :policy_version_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_changes
    #   Describes a core network changes.
    #   @return [Array<Types::CoreNetworkChange>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkChangeSetResponse AWS API Documentation
    #
    class GetCoreNetworkChangeSetResponse < Struct.new(
      :core_network_changes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of a core network policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] alias
    #   The alias of a core network policy
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkPolicyRequest AWS API Documentation
    #
    class GetCoreNetworkPolicyRequest < Struct.new(
      :core_network_id,
      :policy_version_id,
      :alias)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_policy
    #   The details about a core network policy.
    #   @return [Types::CoreNetworkPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkPolicyResponse AWS API Documentation
    #
    class GetCoreNetworkPolicyResponse < Struct.new(
      :core_network_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkRequest AWS API Documentation
    #
    class GetCoreNetworkRequest < Struct.new(
      :core_network_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network
    #   Details about a core network.
    #   @return [Types::CoreNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCoreNetworkResponse AWS API Documentation
    #
    class GetCoreNetworkResponse < Struct.new(
      :core_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] customer_gateway_arns
    #   One or more customer gateway Amazon Resource Names (ARNs). The
    #   maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCustomerGatewayAssociationsRequest AWS API Documentation
    #
    class GetCustomerGatewayAssociationsRequest < Struct.new(
      :global_network_id,
      :customer_gateway_arns,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] customer_gateway_associations
    #   The customer gateway associations.
    #   @return [Array<Types::CustomerGatewayAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetCustomerGatewayAssociationsResponse AWS API Documentation
    #
    class GetCustomerGatewayAssociationsResponse < Struct.new(
      :customer_gateway_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_ids
    #   One or more device IDs. The maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDevicesRequest AWS API Documentation
    #
    class GetDevicesRequest < Struct.new(
      :global_network_id,
      :device_ids,
      :site_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] devices
    #   The devices.
    #   @return [Array<Types::Device>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDevicesResponse AWS API Documentation
    #
    class GetDevicesResponse < Struct.new(
      :devices,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the Direct Connect gateway attachment that you want to see
    #   details about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDirectConnectGatewayAttachmentRequest AWS API Documentation
    #
    class GetDirectConnectGatewayAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] direct_connect_gateway_attachment
    #   Shows details about the Direct Connect gateway attachment.
    #   @return [Types::DirectConnectGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetDirectConnectGatewayAttachmentResponse AWS API Documentation
    #
    class GetDirectConnectGatewayAttachmentResponse < Struct.new(
      :direct_connect_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinkAssociationsRequest AWS API Documentation
    #
    class GetLinkAssociationsRequest < Struct.new(
      :global_network_id,
      :device_id,
      :link_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link_associations
    #   The link associations.
    #   @return [Array<Types::LinkAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinkAssociationsResponse AWS API Documentation
    #
    class GetLinkAssociationsResponse < Struct.new(
      :link_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] link_ids
    #   One or more link IDs. The maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The link type.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The link provider.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinksRequest AWS API Documentation
    #
    class GetLinksRequest < Struct.new(
      :global_network_id,
      :link_ids,
      :site_id,
      :type,
      :provider,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] links
    #   The links.
    #   @return [Array<Types::Link>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetLinksResponse AWS API Documentation
    #
    class GetLinksResponse < Struct.new(
      :links,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceCountsRequest AWS API Documentation
    #
    class GetNetworkResourceCountsRequest < Struct.new(
      :global_network_id,
      :resource_type,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_resource_counts
    #   The count of resources.
    #   @return [Array<Types::NetworkResourceCount>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceCountsResponse AWS API Documentation
    #
    class GetNetworkResourceCountsResponse < Struct.new(
      :network_resource_counts,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the registered gateway.
    #   @return [String]
    #
    # @!attribute [rw] aws_region
    #   The Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The Amazon Web Services account ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceRelationshipsRequest AWS API Documentation
    #
    class GetNetworkResourceRelationshipsRequest < Struct.new(
      :global_network_id,
      :core_network_id,
      :registered_gateway_arn,
      :aws_region,
      :account_id,
      :resource_type,
      :resource_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] relationships
    #   The resource relationships.
    #   @return [Array<Types::Relationship>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourceRelationshipsResponse AWS API Documentation
    #
    class GetNetworkResourceRelationshipsResponse < Struct.new(
      :relationships,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] aws_region
    #   The Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The Amazon Web Services account ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourcesRequest AWS API Documentation
    #
    class GetNetworkResourcesRequest < Struct.new(
      :global_network_id,
      :core_network_id,
      :registered_gateway_arn,
      :aws_region,
      :account_id,
      :resource_type,
      :resource_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_resources
    #   The network resources.
    #   @return [Array<Types::NetworkResource>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkResourcesResponse AWS API Documentation
    #
    class GetNetworkResourcesResponse < Struct.new(
      :network_resources,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] route_table_identifier
    #   The ID of the route table.
    #   @return [Types::RouteTableIdentifier]
    #
    # @!attribute [rw] exact_cidr_matches
    #   An exact CIDR block.
    #   @return [Array<String>]
    #
    # @!attribute [rw] longest_prefix_matches
    #   The most specific route that matches the traffic (longest prefix
    #   match).
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_of_matches
    #   The routes with a subnet that match the specified CIDR filter.
    #   @return [Array<String>]
    #
    # @!attribute [rw] supernet_of_matches
    #   The routes with a CIDR that encompasses the CIDR filter. Example: If
    #   you specify 10.0.1.0/30, then the result returns 10.0.1.0/29.
    #   @return [Array<String>]
    #
    # @!attribute [rw] prefix_list_ids
    #   The IDs of the prefix lists.
    #   @return [Array<String>]
    #
    # @!attribute [rw] states
    #   The route states.
    #   @return [Array<String>]
    #
    # @!attribute [rw] types
    #   The route types.
    #   @return [Array<String>]
    #
    # @!attribute [rw] destination_filters
    #   Filter by route table destination. Possible Values:
    #   TRANSIT\_GATEWAY\_ATTACHMENT\_ID, RESOURCE\_ID, or RESOURCE\_TYPE.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkRoutesRequest AWS API Documentation
    #
    class GetNetworkRoutesRequest < Struct.new(
      :global_network_id,
      :route_table_identifier,
      :exact_cidr_matches,
      :longest_prefix_matches,
      :subnet_of_matches,
      :supernet_of_matches,
      :prefix_list_ids,
      :states,
      :types,
      :destination_filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] route_table_arn
    #   The ARN of the route table.
    #   @return [String]
    #
    # @!attribute [rw] core_network_segment_edge
    #   Describes a core network segment edge.
    #   @return [Types::CoreNetworkSegmentEdgeIdentifier]
    #
    # @!attribute [rw] core_network_network_function_group
    #   Describes the network function group route table that the routes are
    #   from. This field is present only when you specify
    #   `CoreNetworkNetworkFunctionGroup` in `RouteTableIdentifier`.
    #   @return [Types::CoreNetworkNetworkFunctionGroupIdentifier]
    #
    # @!attribute [rw] route_table_type
    #   The route table type.
    #   @return [String]
    #
    # @!attribute [rw] route_table_timestamp
    #   The time when Network Manager last collected the routes in the route
    #   table.
    #   @return [Time]
    #
    # @!attribute [rw] network_routes
    #   The network routes.
    #   @return [Array<Types::NetworkRoute>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkRoutesResponse AWS API Documentation
    #
    class GetNetworkRoutesResponse < Struct.new(
      :route_table_arn,
      :core_network_segment_edge,
      :core_network_network_function_group,
      :route_table_type,
      :route_table_timestamp,
      :network_routes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope to describe.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkScopeRequest AWS API Documentation
    #
    class GetNetworkScopeRequest < Struct.new(
      :network_scope_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope
    #   Information about the network scope.
    #   @return [Types::NetworkScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkScopeResponse AWS API Documentation
    #
    class GetNetworkScopeResponse < Struct.new(
      :network_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] aws_region
    #   The Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The Amazon Web Services account ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type. The following are the supported resource types:
    #
    #   * `connect-peer`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `vpn-connection`
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkTelemetryRequest AWS API Documentation
    #
    class GetNetworkTelemetryRequest < Struct.new(
      :global_network_id,
      :core_network_id,
      :registered_gateway_arn,
      :aws_region,
      :account_id,
      :resource_type,
      :resource_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_telemetry
    #   The network telemetry.
    #   @return [Array<Types::NetworkTelemetry>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetNetworkTelemetryResponse AWS API Documentation
    #
    class GetNetworkTelemetryResponse < Struct.new(
      :network_telemetry,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetResourcePolicyRequest AWS API Documentation
    #
    class GetResourcePolicyRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy_document
    #   The resource policy document.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetResourcePolicyResponse AWS API Documentation
    #
    class GetResourcePolicyResponse < Struct.new(
      :policy_document)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] route_analysis_id
    #   The ID of the route analysis.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetRouteAnalysisRequest AWS API Documentation
    #
    class GetRouteAnalysisRequest < Struct.new(
      :global_network_id,
      :route_analysis_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] route_analysis
    #   The route analysis.
    #   @return [Types::RouteAnalysis]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetRouteAnalysisResponse AWS API Documentation
    #
    class GetRouteAnalysisResponse < Struct.new(
      :route_analysis)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSiteToSiteVpnAttachmentRequest AWS API Documentation
    #
    class GetSiteToSiteVpnAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] site_to_site_vpn_attachment
    #   Describes the site-to-site attachment.
    #   @return [Types::SiteToSiteVpnAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSiteToSiteVpnAttachmentResponse AWS API Documentation
    #
    class GetSiteToSiteVpnAttachmentResponse < Struct.new(
      :site_to_site_vpn_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] site_ids
    #   One or more site IDs. The maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSitesRequest AWS API Documentation
    #
    class GetSitesRequest < Struct.new(
      :global_network_id,
      :site_ids,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sites
    #   The sites.
    #   @return [Array<Types::Site>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSitesResponse AWS API Documentation
    #
    class GetSitesResponse < Struct.new(
      :sites,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectAttachmentRequest AWS API Documentation
    #
    class GetSseConnectAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_attachment
    #   Information about the SSE connect core network attachment.
    #   @return [Types::SseConnectAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectAttachmentResponse AWS API Documentation
    #
    class GetSseConnectAttachmentResponse < Struct.new(
      :sse_connect_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectRequest AWS API Documentation
    #
    class GetSseConnectRequest < Struct.new(
      :sse_connect_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect
    #   Information about the SSE connect.
    #   @return [Types::SseConnect]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectResponse AWS API Documentation
    #
    class GetSseConnectResponse < Struct.new(
      :sse_connect)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] region_name
    #   The Region to return routes for. The Region must be one of the
    #   Regions of the SSE connect or a Region where the SSE connect has an
    #   attachment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] destination_filters
    #   Filters the routes by route destination. A route matches a filter if
    #   any of its destinations has one of the filter values. If you specify
    #   more than one filter, a route must match all of them. The following
    #   filters are supported:
    #
    #   * `sse-connect-transit-gateway-attachment-id` – The ID of an SSE
    #     connect transit gateway attachment.
    #
    #   * `sse-connect-core-network-attachment-id` – The ID of an SSE
    #     connect core network attachment.
    #
    #   * `sse-region` – The Region of the SSE provider destination.
    #
    #   * `sse-vendor` – The SSE provider of the destination.
    #
    #   * `sse-route-type` – The type of SSE provider route, `DEFAULT` or
    #     `SNAT`.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] exact_cidr_matches
    #   Returns only the routes whose destination CIDR block exactly matches
    #   one of these CIDR blocks.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectRoutesRequest AWS API Documentation
    #
    class GetSseConnectRoutesRequest < Struct.new(
      :sse_connect_id,
      :region_name,
      :max_results,
      :next_token,
      :destination_filters,
      :exact_cidr_matches)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] routes
    #   The routes.
    #   @return [Array<Types::SseConnectRoute>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectRoutesResponse AWS API Documentation
    #
    class GetSseConnectRoutesResponse < Struct.new(
      :routes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectTransitGatewayAttachmentRequest AWS API Documentation
    #
    class GetSseConnectTransitGatewayAttachmentRequest < Struct.new(
      :sse_connect_transit_gateway_attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachment
    #   Information about the SSE connect transit gateway attachment.
    #   @return [Types::SseConnectTransitGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetSseConnectTransitGatewayAttachmentResponse AWS API Documentation
    #
    class GetSseConnectTransitGatewayAttachmentResponse < Struct.new(
      :sse_connect_transit_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_connect_peer_arns
    #   One or more transit gateway Connect peer Amazon Resource Names
    #   (ARNs).
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayConnectPeerAssociationsRequest AWS API Documentation
    #
    class GetTransitGatewayConnectPeerAssociationsRequest < Struct.new(
      :global_network_id,
      :transit_gateway_connect_peer_arns,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_connect_peer_associations
    #   Information about the transit gateway Connect peer associations.
    #   @return [Array<Types::TransitGatewayConnectPeerAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token to use for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayConnectPeerAssociationsResponse AWS API Documentation
    #
    class GetTransitGatewayConnectPeerAssociationsResponse < Struct.new(
      :transit_gateway_connect_peer_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] peering_id
    #   The ID of the peering request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayPeeringRequest AWS API Documentation
    #
    class GetTransitGatewayPeeringRequest < Struct.new(
      :peering_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_peering
    #   Returns information about a transit gateway peering.
    #   @return [Types::TransitGatewayPeering]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayPeeringResponse AWS API Documentation
    #
    class GetTransitGatewayPeeringResponse < Struct.new(
      :transit_gateway_peering)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arns
    #   The Amazon Resource Names (ARNs) of one or more transit gateways.
    #   The maximum is 10.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRegistrationsRequest AWS API Documentation
    #
    class GetTransitGatewayRegistrationsRequest < Struct.new(
      :global_network_id,
      :transit_gateway_arns,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_registrations
    #   The transit gateway registrations.
    #   @return [Array<Types::TransitGatewayRegistration>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRegistrationsResponse AWS API Documentation
    #
    class GetTransitGatewayRegistrationsResponse < Struct.new(
      :transit_gateway_registrations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the transit gateway route table attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRouteTableAttachmentRequest AWS API Documentation
    #
    class GetTransitGatewayRouteTableAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_route_table_attachment
    #   Returns information about the transit gateway route table
    #   attachment.
    #   @return [Types::TransitGatewayRouteTableAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetTransitGatewayRouteTableAttachmentResponse AWS API Documentation
    #
    class GetTransitGatewayRouteTableAttachmentResponse < Struct.new(
      :transit_gateway_route_table_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetVpcAttachmentRequest AWS API Documentation
    #
    class GetVpcAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_attachment
    #   Returns details about a VPC attachment.
    #   @return [Types::VpcAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GetVpcAttachmentResponse AWS API Documentation
    #
    class GetVpcAttachmentResponse < Struct.new(
      :vpc_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a global network. This is a single private network acting as
    # a high-level container for your network objects, including an Amazon
    # Web Services-managed Core Network.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] global_network_arn
    #   The Amazon Resource Name (ARN) of the global network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the global network.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the global network was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the global network.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags for the global network.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/GlobalNetwork AWS API Documentation
    #
    class GlobalNetwork < Struct.new(
      :global_network_id,
      :global_network_arn,
      :description,
      :created_at,
      :state,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request has failed due to an internal error.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Indicates when to retry the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a link.
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] link_arn
    #   The Amazon Resource Name (ARN) of the link.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the link.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the link.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The bandwidth for the link.
    #   @return [Types::Bandwidth]
    #
    # @!attribute [rw] provider
    #   The provider of the link.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The date and time that the link was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the link.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags for the link.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Link AWS API Documentation
    #
    class Link < Struct.new(
      :link_id,
      :link_arn,
      :global_network_id,
      :site_id,
      :description,
      :type,
      :bandwidth,
      :provider,
      :created_at,
      :state,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the association between a device and a link.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The device ID for the link association.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] link_association_state
    #   The state of the association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/LinkAssociation AWS API Documentation
    #
    class LinkAssociation < Struct.new(
      :global_network_id,
      :device_id,
      :link_id,
      :link_association_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network. Returns the NAT configurations of
    #   attachments in the core network that support NAT.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of an attachment. Returns the NAT configuration of the
    #   specified attachment. If you specify both an attachment ID and a
    #   core network ID, the attachment ID is used.
    #   @return [String]
    #
    # @!attribute [rw] filters
    #   The filters to apply to the results. Values for the same filter are
    #   joined with OR, and different filters are joined with AND. You can
    #   specify up to 10 filter values in total. The following filters are
    #   supported:
    #
    #   * `nat-gateway-support`: The state of NAT gateway support on the
    #     attachment, for example `ENABLED`.
    #
    #   * `nat-system-route-support`: Whether system routes are installed
    #     for the attachment, `true` or `false`.
    #
    #   * `rule-number`: The rule number of a NAT rule.
    #
    #   * `match-source-cidr`: The source CIDR block of a NAT rule. The
    #     value must exactly match the CIDR block of the rule.
    #
    #   * `nat-cidr`: The NAT CIDR block of a NAT rule. The value must
    #     exactly match the CIDR block of the rule.
    #
    #   * `nat-rule-state`: The state of a NAT rule, for example
    #     `ACTIVATED`.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentNatConfigurationsRequest AWS API Documentation
    #
    class ListAttachmentNatConfigurationsRequest < Struct.new(
      :core_network_id,
      :attachment_id,
      :filters,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_nat_configurations
    #   The NAT configurations of the attachments.
    #   @return [Array<Types::AttachmentNatConfiguration>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentNatConfigurationsResponse AWS API Documentation
    #
    class ListAttachmentNatConfigurationsResponse < Struct.new(
      :attachment_nat_configurations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network to list attachment routing policy
    #   associations for.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of a specific attachment to filter the routing policy
    #   associations.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentRoutingPolicyAssociationsRequest AWS API Documentation
    #
    class ListAttachmentRoutingPolicyAssociationsRequest < Struct.new(
      :core_network_id,
      :attachment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_routing_policy_associations
    #   The list of attachment routing policy associations.
    #   @return [Array<Types::AttachmentRoutingPolicyAssociationSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentRoutingPolicyAssociationsResponse AWS API Documentation
    #
    class ListAttachmentRoutingPolicyAssociationsResponse < Struct.new(
      :attachment_routing_policy_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] attachment_type
    #   The type of attachment.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The Region where the edge is located.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentsRequest AWS API Documentation
    #
    class ListAttachmentsRequest < Struct.new(
      :core_network_id,
      :attachment_type,
      :edge_location,
      :state,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachments
    #   Describes the list of attachments.
    #   @return [Array<Types::Attachment>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListAttachmentsResponse AWS API Documentation
    #
    class ListAttachmentsResponse < Struct.new(
      :attachments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] connect_attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListConnectPeersRequest AWS API Documentation
    #
    class ListConnectPeersRequest < Struct.new(
      :core_network_id,
      :connect_attachment_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connect_peers
    #   Describes the Connect peers.
    #   @return [Array<Types::ConnectPeerSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListConnectPeersResponse AWS API Documentation
    #
    class ListConnectPeersResponse < Struct.new(
      :connect_peers,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] from_version_id
    #   The version to return changes from. Specify a version returned by
    #   `ListContexts`, `GetContextVersion`, or the `ToVersionId` of a
    #   previous `ListContextChanges` request. If the version is no longer
    #   available, the request fails, and you must call `ListContexts` to
    #   get the current context entries.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextChangesRequest AWS API Documentation
    #
    class ListContextChangesRequest < Struct.new(
      :context_store_id,
      :from_version_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_changes
    #   The context entries that were added or removed.
    #   @return [Array<Types::ContextChange>]
    #
    # @!attribute [rw] from_version_id
    #   The version that the changes start from.
    #   @return [String]
    #
    # @!attribute [rw] to_version_id
    #   The version that the changes bring the context entries up to. To get
    #   later changes, specify this value as `FromVersionId` in your next
    #   request. All pages of the same request return the same version.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextChangesResponse AWS API Documentation
    #
    class ListContextChangesResponse < Struct.new(
      :context_changes,
      :from_version_id,
      :to_version_id,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStoreAssociationsRequest AWS API Documentation
    #
    class ListContextStoreAssociationsRequest < Struct.new(
      :context_store_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_associations
    #   The context store associations.
    #   @return [Array<Types::ContextStoreAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStoreAssociationsResponse AWS API Documentation
    #
    class ListContextStoreAssociationsResponse < Struct.new(
      :context_store_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of a global network. If you specify this parameter, only the
    #   context stores in the global network are returned.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStoresRequest AWS API Documentation
    #
    class ListContextStoresRequest < Struct.new(
      :global_network_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_stores
    #   The context stores.
    #   @return [Array<Types::ContextStore>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextStoresResponse AWS API Documentation
    #
    class ListContextStoresResponse < Struct.new(
      :context_stores,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextsRequest AWS API Documentation
    #
    class ListContextsRequest < Struct.new(
      :context_store_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contexts
    #   The context entries.
    #   @return [Array<Types::ContextEntry>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] version_id
    #   The version of the returned context entries. All pages of the same
    #   request return the same version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListContextsResponse AWS API Documentation
    #
    class ListContextsResponse < Struct.new(
      :contexts,
      :next_token,
      :version_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The edge location to return routes for.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment to return routes for. You must specify
    #   either `SegmentName` or `NetworkFunctionGroupName`, but not both.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The name of the network function group to return routes for. You
    #   must specify either `SegmentName` or `NetworkFunctionGroupName`, but
    #   not both.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version that the dry run was started for.
    #   @return [Integer]
    #
    # @!attribute [rw] exact_cidr_matches
    #   The Classless Inter-Domain Routing (CIDR) blocks that the routes
    #   must exactly match. You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] longest_prefix_matches
    #   The CIDR blocks for which to return the most specific route (longest
    #   prefix match). You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_of_matches
    #   The CIDR blocks that the CIDR blocks of the routes must be subnets
    #   of. You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] supernet_of_matches
    #   The CIDR blocks that the CIDR blocks of the routes must encompass.
    #   For example, if you specify 10.24.34.0/23, the results include
    #   10.24.34.0/22. You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] prefix_list_ids
    #   The IDs of the prefix lists that the routes must belong to. You can
    #   specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] states
    #   The states of the routes to return. You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] types
    #   The types of the routes to return. You can specify up to 10 values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] destination_filters
    #   Filters the routes by destination. Possible values:
    #   `TRANSIT_GATEWAY_ATTACHMENT_ID`, `RESOURCE_ID`, or `RESOURCE_TYPE`.
    #   You can specify up to 20 filters, with up to 20 values for each
    #   filter.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] dry_run_change_states
    #   The change states that the routes must have. For a description of
    #   each change state, see `NetworkRoute$DryRunChangeState`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] is_overlapping_route
    #   Specifies whether to return only overlapping routes.
    #   @return [Boolean]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkDryRunRoutesRequest AWS API Documentation
    #
    class ListCoreNetworkDryRunRoutesRequest < Struct.new(
      :core_network_id,
      :edge_location,
      :segment_name,
      :network_function_group_name,
      :policy_version_id,
      :exact_cidr_matches,
      :longest_prefix_matches,
      :subnet_of_matches,
      :supernet_of_matches,
      :prefix_list_ids,
      :states,
      :types,
      :destination_filters,
      :dry_run_change_states,
      :is_overlapping_route,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_routes
    #   The routes that the policy version produces.
    #   @return [Array<Types::NetworkRoute>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkDryRunRoutesResponse AWS API Documentation
    #
    class ListCoreNetworkDryRunRoutesResponse < Struct.new(
      :network_routes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPolicyVersionsRequest AWS API Documentation
    #
    class ListCoreNetworkPolicyVersionsRequest < Struct.new(
      :core_network_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_policy_versions
    #   Describes core network policy versions.
    #   @return [Array<Types::CoreNetworkPolicyVersion>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPolicyVersionsResponse AWS API Documentation
    #
    class ListCoreNetworkPolicyVersionsResponse < Struct.new(
      :core_network_policy_versions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network to list prefix list associations for.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of a specific prefix list to filter the associations.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPrefixListAssociationsRequest AWS API Documentation
    #
    class ListCoreNetworkPrefixListAssociationsRequest < Struct.new(
      :core_network_id,
      :prefix_list_arn,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] prefix_list_associations
    #   The list of prefix list associations for the core network.
    #   @return [Array<Types::PrefixListAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkPrefixListAssociationsResponse AWS API Documentation
    #
    class ListCoreNetworkPrefixListAssociationsResponse < Struct.new(
      :prefix_list_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network to retrieve routing information for.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment to filter routing information by.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The edge location to filter routing information by.
    #   @return [String]
    #
    # @!attribute [rw] next_hop_filters
    #   Filters to apply based on next hop information. Each filter value
    #   must exactly match the corresponding next hop value. Values for the
    #   same filter are joined with OR, and different filters are joined
    #   with AND. The following filters are supported:
    #
    #   * `core-network-attachment-id`: The ID of the core network
    #     attachment for the next hop, for example
    #     `attachment-0123456789abcdef0`.
    #
    #   * `segment-name`: The name of the segment for the next hop.
    #
    #   * `edge-location`: The edge location for the next hop, for example
    #     `us-east-1`.
    #
    #   * `resource-id`: The ID of the resource for the next hop.
    #
    #   * `resource-type`: The type of resource for the next hop. The
    #     possible values are `vpc`, `vpn`, `connect-peer`,
    #     `direct-connect-gateway`, `transit-gateway-route-table`,
    #     `attachment`, and `blackhole`.
    #
    #   * `ip-address`: The IP address of the next hop. For a Site-to-Site
    #     VPN next hop, this is the outside IP address of the AWS side of
    #     the VPN tunnel. For a Connect peer next hop, this is the core
    #     network BGP address of the Connect peer. The value must be a
    #     single IPv4 or IPv6 address.
    #
    #   You can specify up to 10 filter values in total across
    #   `NextHopFilters` and the other match parameters in the request. Each
    #   filter value can be up to 256 characters.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] exact_prefix_matches
    #   Exact prefix values to match when filtering routing information.
    #   @return [Array<String>]
    #
    # @!attribute [rw] longest_prefix_matches
    #   Filters routing information based on the longest prefix that matches
    #   each provided IP address.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subnet_of_matches
    #   Prefix values to filter routing information whose prefix is a subnet
    #   of the prefixes provided.
    #   @return [Array<String>]
    #
    # @!attribute [rw] supernet_of_matches
    #   Prefix values to filter routing information whose prefix is a
    #   supernet of the prefixes provided.
    #   @return [Array<String>]
    #
    # @!attribute [rw] local_preference_matches
    #   Local preference values to match when filtering routing information.
    #   @return [Array<String>]
    #
    # @!attribute [rw] exact_as_path_matches
    #   Exact AS path values to match when filtering routing information.
    #   @return [Array<String>]
    #
    # @!attribute [rw] med_matches
    #   Multi-Exit Discriminator (MED) values to match when filtering
    #   routing information.
    #   @return [Array<String>]
    #
    # @!attribute [rw] community_matches
    #   BGP community values to match when filtering routing information.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of routing information entries to return in a
    #   single page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkRoutingInformationRequest AWS API Documentation
    #
    class ListCoreNetworkRoutingInformationRequest < Struct.new(
      :core_network_id,
      :segment_name,
      :edge_location,
      :next_hop_filters,
      :exact_prefix_matches,
      :longest_prefix_matches,
      :subnet_of_matches,
      :supernet_of_matches,
      :local_preference_matches,
      :exact_as_path_matches,
      :med_matches,
      :community_matches,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_routing_information
    #   The list of routing information for the core network.
    #   @return [Array<Types::CoreNetworkRoutingInformation>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworkRoutingInformationResponse AWS API Documentation
    #
    class ListCoreNetworkRoutingInformationResponse < Struct.new(
      :core_network_routing_information,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworksRequest AWS API Documentation
    #
    class ListCoreNetworksRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_networks
    #   Describes the list of core networks.
    #   @return [Array<Types::CoreNetworkSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListCoreNetworksResponse AWS API Documentation
    #
    class ListCoreNetworksResponse < Struct.new(
      :core_networks,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] principals
    #   The principals to return. Only principals that are associated with
    #   the network scope are returned, so a page can contain fewer than
    #   `MaxResults` principals and still include a `NextToken`. You can
    #   specify from 1 to 100 principals.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return. Valid values are from 1 to
    #   500.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopePrincipalsRequest AWS API Documentation
    #
    class ListNetworkScopePrincipalsRequest < Struct.new(
      :network_scope_id,
      :principals,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_principals
    #   Information about the principals.
    #   @return [Array<Types::NetworkScopePrincipal>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopePrincipalsResponse AWS API Documentation
    #
    class ListNetworkScopePrincipalsResponse < Struct.new(
      :network_scope_principals,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return. Valid values are from 1 to
    #   500.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopesRequest AWS API Documentation
    #
    class ListNetworkScopesRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scopes
    #   Information about the network scopes.
    #   @return [Array<Types::NetworkScopeSummary>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListNetworkScopesResponse AWS API Documentation
    #
    class ListNetworkScopesResponse < Struct.new(
      :network_scopes,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListOrganizationServiceAccessStatusRequest AWS API Documentation
    #
    class ListOrganizationServiceAccessStatusRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] organization_status
    #   Displays the status of an Amazon Web Services Organization.
    #   @return [Types::OrganizationStatus]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListOrganizationServiceAccessStatusResponse AWS API Documentation
    #
    class ListOrganizationServiceAccessStatusResponse < Struct.new(
      :organization_status,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] peering_type
    #   Returns a list of a peering requests.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   Returns a list edge locations for the
    #   @return [String]
    #
    # @!attribute [rw] state
    #   Returns a list of the peering request states.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListPeeringsRequest AWS API Documentation
    #
    class ListPeeringsRequest < Struct.new(
      :core_network_id,
      :peering_type,
      :edge_location,
      :state,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] peerings
    #   Lists the transit gateway peerings for the `ListPeerings` request.
    #   @return [Array<Types::Peering>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListPeeringsResponse AWS API Documentation
    #
    class ListPeeringsResponse < Struct.new(
      :peerings,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_vendor
    #   The SSE provider.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSSERegionsRequest AWS API Documentation
    #
    class ListSSERegionsRequest < Struct.new(
      :sse_vendor,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] regions
    #   The Regions where the SSE provider is available.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSSERegionsResponse AWS API Documentation
    #
    class ListSSERegionsResponse < Struct.new(
      :regions,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of an SSE connect. If you specify this parameter, only the
    #   attachments of this SSE connect are returned.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnectTransitGatewayAttachmentsRequest AWS API Documentation
    #
    class ListSseConnectTransitGatewayAttachmentsRequest < Struct.new(
      :sse_connect_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_transit_gateway_attachments
    #   The SSE connect transit gateway attachments.
    #   @return [Array<Types::SseConnectTransitGatewayAttachment>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnectTransitGatewayAttachmentsResponse AWS API Documentation
    #
    class ListSseConnectTransitGatewayAttachmentsResponse < Struct.new(
      :sse_connect_transit_gateway_attachments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnectsRequest AWS API Documentation
    #
    class ListSseConnectsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connects
    #   The SSE connects.
    #   @return [Array<Types::SseConnect>]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListSseConnectsResponse AWS API Documentation
    #
    class ListSseConnectsResponse < Struct.new(
      :sse_connects,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tag_list
    #   The list of tags.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tag_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a location.
    #
    # @!attribute [rw] address
    #   The physical address.
    #   @return [String]
    #
    # @!attribute [rw] latitude
    #   The latitude.
    #   @return [String]
    #
    # @!attribute [rw] longitude
    #   The longitude.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Location AWS API Documentation
    #
    class Location < Struct.new(
      :address,
      :latitude,
      :longitude)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a change in multipath resilience.
    #
    # @!attribute [rw] mode
    #   The mode (best-effort/disabled) of multipath resilience.
    #   @return [String]
    #
    # @!attribute [rw] edge_sets
    #   A set of two edge locations.
    #   @return [Array<Array<String>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/MultipathResilienceChangeValues AWS API Documentation
    #
    class MultipathResilienceChangeValues < Struct.new(
      :mode,
      :edge_sets)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a NAT rule of an attachment.
    #
    # @!attribute [rw] rule_number
    #   The rule number. Rule numbers identify the rules of an attachment
    #   and don't set the order in which rules are evaluated.
    #   @return [Integer]
    #
    # @!attribute [rw] match_source_cidr
    #   The source CIDR block that the rule matches for traffic from the
    #   attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_cidr
    #   The CIDR block that matching source addresses are translated to.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the NAT rule. The possible values are the following:
    #
    #   * `CREATING`: The rule is being created.
    #
    #   * `MODIFYING`: The rule is being modified.
    #
    #   * `DELETING`: The rule is being deleted.
    #
    #   * `ACTIVATING`: NAT gateway support is being enabled, and the rule
    #     is being applied.
    #
    #   * `ACTIVATED`: NAT gateway support is enabled, and the rule is
    #     applied.
    #
    #   * `DEACTIVATING`: NAT gateway support is being disabled, and the
    #     rule is being removed from use.
    #
    #   * `DEACTIVATED`: NAT gateway support is disabled, and the rule
    #     isn't applied.
    #
    #   * `FAILED`: The attachment failed to be created, and the rule isn't
    #     applied.
    #
    #   * `PENDING_ATTACHMENT_ACCEPTANCE`: The attachment is pending
    #     acceptance. The rule is applied after the attachment is accepted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NatRule AWS API Documentation
    #
    class NatRule < Struct.new(
      :rule_number,
      :match_source_cidr,
      :nat_cidr,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a NAT rule to configure on an attachment. Source addresses
    # in the source CIDR block of traffic from the attachment are translated
    # to the same host addresses in the NAT CIDR block. Traffic to an
    # address in the NAT CIDR block is translated back to the matching
    # address in the source CIDR block.
    #
    # @!attribute [rw] rule_number
    #   The rule number, from 1 to 32766. Each rule number must be unique
    #   for the attachment.
    #   @return [Integer]
    #
    # @!attribute [rw] match_source_cidr
    #   The IPv4 CIDR block to match against the source address of traffic
    #   from the attachment. The CIDR block can't overlap with the
    #   multicast range (224.0.0.0/4).
    #   @return [String]
    #
    # @!attribute [rw] nat_cidr
    #   The IPv4 CIDR block to translate matching source addresses to. The
    #   prefix length must be the same as the prefix length of
    #   `MatchSourceCidr`. The CIDR block must be within a private (RFC
    #   1918) or shared address space (RFC 6598) range. The CIDR blocks of
    #   the NAT rules of an attachment can't overlap with each other.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NatRuleRequest AWS API Documentation
    #
    class NatRuleRequest < Struct.new(
      :rule_number,
      :match_source_cidr,
      :nat_cidr)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network function group for service insertion.
    #
    # @!attribute [rw] name
    #   The name of the network function group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkFunctionGroup AWS API Documentation
    #
    class NetworkFunctionGroup < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network resource.
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] aws_region
    #   The Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The Amazon Web Services account ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #
    #   The following are the supported resource types for Direct Connect:
    #
    #   * `dxcon`
    #
    #   * `dx-gateway`
    #
    #   * `dx-vif`
    #
    #   The following are the supported resource types for Network Manager:
    #
    #   * `attachment`
    #
    #   * `connect-peer`
    #
    #   * `connection`
    #
    #   * `core-network`
    #
    #   * `device`
    #
    #   * `link`
    #
    #   * `peering`
    #
    #   * `site`
    #
    #   The following are the supported resource types for Amazon VPC:
    #
    #   * `customer-gateway`
    #
    #   * `transit-gateway`
    #
    #   * `transit-gateway-attachment`
    #
    #   * `transit-gateway-connect-peer`
    #
    #   * `transit-gateway-route-table`
    #
    #   * `vpn-connection`
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   Information about the resource, in JSON format. Network Manager gets
    #   this information by describing the resource using its Describe API
    #   call.
    #   @return [String]
    #
    # @!attribute [rw] definition_timestamp
    #   The time that the resource definition was retrieved.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] metadata
    #   The resource metadata.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkResource AWS API Documentation
    #
    class NetworkResource < Struct.new(
      :registered_gateway_arn,
      :core_network_id,
      :aws_region,
      :account_id,
      :resource_type,
      :resource_id,
      :resource_arn,
      :definition,
      :definition_timestamp,
      :tags,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a resource count.
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] count
    #   The resource count.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkResourceCount AWS API Documentation
    #
    class NetworkResourceCount < Struct.new(
      :resource_type,
      :count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network resource.
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   Information about the resource, in JSON format. Network Manager gets
    #   this information by describing the resource using its Describe API
    #   call.
    #   @return [String]
    #
    # @!attribute [rw] name_tag
    #   The value for the Name tag.
    #   @return [String]
    #
    # @!attribute [rw] is_middlebox
    #   Indicates whether this is a middlebox appliance.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkResourceSummary AWS API Documentation
    #
    class NetworkResourceSummary < Struct.new(
      :registered_gateway_arn,
      :resource_arn,
      :resource_type,
      :definition,
      :name_tag,
      :is_middlebox)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network route.
    #
    # @!attribute [rw] destination_cidr_block
    #   A unique identifier for the route, such as a CIDR block.
    #   @return [String]
    #
    # @!attribute [rw] destinations
    #   The destinations.
    #   @return [Array<Types::NetworkRouteDestination>]
    #
    # @!attribute [rw] prefix_list_id
    #   The ID of the prefix list.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The route state. The possible values are `ACTIVE`, `BLACKHOLE`, and
    #   `PENDING_DEPLOYMENT`.
    #
    #   `PENDING_DEPLOYMENT` - The route might not be installed, because
    #   routing policies or service insertion act on an overlapping CIDR
    #   block. The route is resolved only after the policy version is
    #   deployed. Only `ListCoreNetworkDryRunRoutes` returns this value.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The route type. The possible values are `PROPAGATED`, `STATIC`, and
    #   `SYSTEM`. A `SYSTEM` route is installed by the core network for the
    #   NAT CIDR block of an attachment's NAT rule.
    #   @return [String]
    #
    # @!attribute [rw] is_overlapping_route
    #   Indicates whether the route overlaps with another route, so that the
    #   route used to forward traffic can't be determined. Only
    #   `ListCoreNetworkDryRunRoutes` returns this value.
    #   @return [Boolean]
    #
    # @!attribute [rw] dry_run_change_state
    #   How the route changes when the policy version is applied, compared
    #   to the current routes of the core network. Only
    #   `ListCoreNetworkDryRunRoutes` returns this value.
    #
    #   Possible values:
    #
    #   `ADDED` - The policy version adds the route.
    #
    #   `REMOVED` - The policy version removes the route.
    #
    #   `UPDATED` - The policy version changes the route.
    #
    #   `NO_CHANGES` - The policy version doesn't change the route.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkRoute AWS API Documentation
    #
    class NetworkRoute < Struct.new(
      :destination_cidr_block,
      :destinations,
      :prefix_list_id,
      :state,
      :type,
      :is_overlapping_route,
      :dry_run_change_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the destination of a network route.
    #
    # @!attribute [rw] core_network_attachment_id
    #   The ID of a core network attachment.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_attachment_id
    #   The ID of the transit gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment.
    #   @return [String]
    #
    # @!attribute [rw] network_function_group_name
    #   The network function group name associated with the destination.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The edge location for the network destination.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkRouteDestination AWS API Documentation
    #
    class NetworkRouteDestination < Struct.new(
      :core_network_attachment_id,
      :transit_gateway_attachment_id,
      :segment_name,
      :network_function_group_name,
      :edge_location,
      :resource_type,
      :resource_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network scope.
    #
    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] network_scope_arn
    #   The Amazon Resource Name (ARN) of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] access_mode
    #   How the network scope admits principals. Each principal must be the
    #   ID of an AWS account that has the AWS Network Manager service-linked
    #   role. With `ACCOUNTS`, the account can be any AWS account. With
    #   `ORGANIZATIONS`, the account that owns the network scope must be the
    #   management account or a delegated administrator for AWS Network
    #   Manager in its organization, and each principal must be an active
    #   member account of that organization. A delegated administrator
    #   can't add the management account. You choose the access mode when
    #   you create the network scope, and you can't change it.
    #   @return [String]
    #
    # @!attribute [rw] network_scope_regions
    #   The AWS Regions that the network scope covers.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state
    #   The state of the network scope. The possible values are the
    #   following:
    #
    #   * `PENDING`: The network scope is being created.
    #
    #   * `AVAILABLE`: The network scope is ready to use.
    #
    #   * `UPDATING`: A change to the Regions of the network scope is being
    #     applied.
    #
    #   * `DELETING`: The network scope is being deleted.
    #
    #   * `DELETED`: The network scope is deleted. `GetNetworkScope` and
    #     `ListNetworkScopes` return it for 2 hours.
    #
    #   * `FAILED`: A prerequisite that you must complete blocked the
    #     creation or the deletion of the network scope. The network scope
    #     isn't in use, `StateReason` describes what to complete, and
    #     deleting the network scope is the only way to leave this state. A
    #     change that's blocked by a prerequisite that you must complete
    #     leaves the network scope `AVAILABLE` with a `StateReason`. If a
    #     change fails for another reason, the network scope stays
    #     `UPDATING` while the change is retried.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the network scope. A `FAILED`
    #   network scope always has a reason. An `AVAILABLE` network scope has
    #   a reason when there's a prerequisite that you must complete. For an
    #   `AVAILABLE` network scope, the reason clears after you resolve the
    #   cause and the network scope is next checked. A `FAILED` network
    #   scope keeps its reason until you delete it.
    #   @return [Types::NetworkScopeStateReason]
    #
    # @!attribute [rw] created_at
    #   The date and time that the network scope was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkScope AWS API Documentation
    #
    class NetworkScope < Struct.new(
      :network_scope_id,
      :network_scope_arn,
      :name,
      :access_mode,
      :network_scope_regions,
      :state,
      :state_reason,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a principal associated with a network scope.
    #
    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] principal
    #   The principal.
    #   @return [String]
    #
    # @!attribute [rw] principal_regions
    #   The AWS Regions of the network scope. A principal always has all of
    #   the Regions of the network scope. If the account isn't covered in a
    #   Region for a reason that you must fix, `StateReason` says so.
    #   @return [Array<String>]
    #
    # @!attribute [rw] state
    #   The state of the principal. The possible values are the following:
    #
    #   * `ASSOCIATING`: The principal is being associated with the network
    #     scope.
    #
    #   * `ASSOCIATED`: The principal is associated with the network scope.
    #
    #   * `FAILED`: The principal isn't covered in any Region of the
    #     network scope. If you must fix the cause, `StateReason` describes
    #     it. The association is retried, and the principal becomes
    #     `ASSOCIATED` when it's covered in at least one Region.
    #
    #   * `DISASSOCIATING`: The principal is being disassociated from the
    #     network scope.
    #
    #   * `DISASSOCIATED`: The principal is disassociated from the network
    #     scope. The network scope then removes the principal, so
    #     `ListNetworkScopePrincipals` no longer returns it.
    #
    #   * `INACTIVE`: The principal no longer qualifies for the network
    #     scope, because the account left the organization or the network
    #     scope's owner lost its standing in the organization. The network
    #     scope keeps the principal but doesn't cover it, and `StateReason`
    #     describes the cause. The principal returns to `ASSOCIATING` when
    #     the cause is resolved. This state applies only to network scopes
    #     with the `ORGANIZATIONS` access mode.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the principal. A reason is
    #   always returned for a principal in the `INACTIVE` state. For a
    #   principal in the `FAILED` state, or in the `ASSOCIATED` state when
    #   it covers only some of the Regions of the network scope, a reason is
    #   returned when the cause is one that you must fix. A reason is also
    #   returned for a principal in the `DISASSOCIATING` state when you must
    #   complete a prerequisite to finish removing it.
    #   @return [Types::NetworkScopePrincipalStateReason]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkScopePrincipal AWS API Documentation
    #
    class NetworkScopePrincipal < Struct.new(
      :network_scope_id,
      :principal,
      :principal_regions,
      :state,
      :state_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a code and a message that describe why a network scope
    # principal is in its current state, for example why the account isn't
    # covered in a Region of the network scope.
    #
    # @!attribute [rw] code
    #   A stable code that identifies why the resource is in its current
    #   state. Branch on this value rather than on `Message`.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the reason, including details such
    #   as the action that was denied, the account, or the Region. Don't
    #   parse this value to determine state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkScopePrincipalStateReason AWS API Documentation
    #
    class NetworkScopePrincipalStateReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a code and a message that describe why a network scope is in
    # its current state.
    #
    # @!attribute [rw] code
    #   A stable code that identifies why the resource is in its current
    #   state. Branch on this value rather than on `Message`.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of the reason, including details such
    #   as the action that was denied, the account, or the Region. Don't
    #   parse this value to determine state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkScopeStateReason AWS API Documentation
    #
    class NetworkScopeStateReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a network scope returned by `ListNetworkScopes`.
    #
    # @!attribute [rw] network_scope_id
    #   The ID of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] network_scope_arn
    #   The Amazon Resource Name (ARN) of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the network scope.
    #   @return [String]
    #
    # @!attribute [rw] access_mode
    #   How the network scope admits principals. Each principal must be the
    #   ID of an AWS account that has the AWS Network Manager service-linked
    #   role. With `ACCOUNTS`, the account can be any AWS account. With
    #   `ORGANIZATIONS`, the account that owns the network scope must be the
    #   management account or a delegated administrator for AWS Network
    #   Manager in its organization, and each principal must be an active
    #   member account of that organization. A delegated administrator
    #   can't add the management account. You choose the access mode when
    #   you create the network scope, and you can't change it.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the network scope. To see the Regions of the network
    #   scope, call `GetNetworkScope`.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the network scope, if a reason
    #   applies.
    #   @return [Types::NetworkScopeStateReason]
    #
    # @!attribute [rw] created_at
    #   The date and time that the network scope was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkScopeSummary AWS API Documentation
    #
    class NetworkScopeSummary < Struct.new(
      :network_scope_id,
      :network_scope_arn,
      :name,
      :access_mode,
      :state,
      :state_reason,
      :created_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the telemetry information for a resource.
    #
    # @!attribute [rw] registered_gateway_arn
    #   The ARN of the gateway.
    #   @return [String]
    #
    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] aws_region
    #   The Amazon Web Services Region.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The Amazon Web Services account ID.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] address
    #   The address.
    #   @return [String]
    #
    # @!attribute [rw] health
    #   The connection health.
    #   @return [Types::ConnectionHealth]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/NetworkTelemetry AWS API Documentation
    #
    class NetworkTelemetry < Struct.new(
      :registered_gateway_arn,
      :core_network_id,
      :aws_region,
      :account_id,
      :resource_type,
      :resource_id,
      :resource_arn,
      :address,
      :health)
      SENSITIVE = []
      include Aws::Structure
    end

    # The status of an Amazon Web Services Organization and the accounts
    # within that organization.
    #
    # @!attribute [rw] organization_id
    #   The ID of an Amazon Web Services Organization.
    #   @return [String]
    #
    # @!attribute [rw] organization_aws_service_access_status
    #   The status of the organization's AWS service access. This will be
    #   `ENABLED` or `DISABLED`.
    #   @return [String]
    #
    # @!attribute [rw] slr_deployment_status
    #   The status of the SLR deployment for the account. This will be
    #   either `SUCCEEDED` or `IN_PROGRESS`.
    #   @return [String]
    #
    # @!attribute [rw] account_status_list
    #   The current service-linked role (SLR) deployment status for an
    #   Amazon Web Services Organization's accounts. This will be either
    #   `SUCCEEDED` or `IN_PROGRESS`.
    #   @return [Array<Types::AccountStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/OrganizationStatus AWS API Documentation
    #
    class OrganizationStatus < Struct.new(
      :organization_id,
      :organization_aws_service_access_status,
      :slr_deployment_status,
      :account_status_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a path component.
    #
    # @!attribute [rw] sequence
    #   The sequence number in the path. The destination is 0.
    #   @return [Integer]
    #
    # @!attribute [rw] resource
    #   The resource.
    #   @return [Types::NetworkResourceSummary]
    #
    # @!attribute [rw] destination_cidr_block
    #   The destination CIDR block in the route table.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PathComponent AWS API Documentation
    #
    class PathComponent < Struct.new(
      :sequence,
      :resource,
      :destination_cidr_block)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a peering connection.
    #
    # @!attribute [rw] core_network_id
    #   The ID of the core network for the peering request.
    #   @return [String]
    #
    # @!attribute [rw] core_network_arn
    #   The ARN of a core network.
    #   @return [String]
    #
    # @!attribute [rw] peering_id
    #   The ID of the peering attachment.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The ID of the account owner.
    #   @return [String]
    #
    # @!attribute [rw] peering_type
    #   The type of peering. This will be `TRANSIT_GATEWAY`.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The current state of the peering connection.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The edge location for the peer.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The resource ARN of the peer.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The list of key-value tags associated with the peering.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the attachment peer was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_modification_errors
    #   Describes the error associated with the peering request.
    #   @return [Array<Types::PeeringError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Peering AWS API Documentation
    #
    class Peering < Struct.new(
      :core_network_id,
      :core_network_arn,
      :peering_id,
      :owner_account_id,
      :peering_type,
      :state,
      :edge_location,
      :resource_arn,
      :tags,
      :created_at,
      :last_modification_errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an error associated with a peering request.
    #
    # @!attribute [rw] code
    #   The error code for the peering request.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message associated with the error `code`.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the requested peering resource.
    #   @return [String]
    #
    # @!attribute [rw] request_id
    #   The ID of the Peering request.
    #   @return [String]
    #
    # @!attribute [rw] missing_permissions_context
    #   Provides additional information about missing permissions for the
    #   peering error.
    #   @return [Types::PermissionsErrorContext]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PeeringError AWS API Documentation
    #
    class PeeringError < Struct.new(
      :code,
      :message,
      :resource_arn,
      :request_id,
      :missing_permissions_context)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes additional information about missing permissions.
    #
    # @!attribute [rw] missing_permission
    #   The missing permissions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PermissionsErrorContext AWS API Documentation
    #
    class PermissionsErrorContext < Struct.new(
      :missing_permission)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a prefix list association with a core network.
    #
    # @!attribute [rw] core_network_id
    #   The ID of the core network in the association.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_arn
    #   The ARN of the prefix list in the association.
    #   @return [String]
    #
    # @!attribute [rw] prefix_list_alias
    #   The alias of the prefix list in the association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PrefixListAssociation AWS API Documentation
    #
    class PrefixListAssociation < Struct.new(
      :core_network_id,
      :prefix_list_arn,
      :prefix_list_alias)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes proposed changes to a network function group.
    #
    # @!attribute [rw] tags
    #   The list of proposed changes to the key-value tags associated with
    #   the network function group.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] attachment_policy_rule_number
    #   The proposed new attachment policy rule number for the network
    #   function group.
    #   @return [Integer]
    #
    # @!attribute [rw] network_function_group_name
    #   The proposed name change for the network function group name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ProposedNetworkFunctionGroupChange AWS API Documentation
    #
    class ProposedNetworkFunctionGroupChange < Struct.new(
      :tags,
      :attachment_policy_rule_number,
      :network_function_group_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a proposed segment change. In some cases, the segment change
    # must first be evaluated and accepted.
    #
    # @!attribute [rw] tags
    #   The list of key-value tags that changed for the segment.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] attachment_policy_rule_number
    #   The rule number in the policy document that applies to this change.
    #   @return [Integer]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment to change.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ProposedSegmentChange AWS API Documentation
    #
    class ProposedSegmentChange < Struct.new(
      :tags,
      :attachment_policy_rule_number,
      :segment_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network containing the attachment.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment to apply the routing policy label to.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label to apply to the attachment.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutAttachmentRoutingPolicyLabelRequest AWS API Documentation
    #
    class PutAttachmentRoutingPolicyLabelRequest < Struct.new(
      :core_network_id,
      :attachment_id,
      :routing_policy_label,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network containing the attachment.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment that received the routing policy label.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label that was applied to the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutAttachmentRoutingPolicyLabelResponse AWS API Documentation
    #
    class PutAttachmentRoutingPolicyLabelResponse < Struct.new(
      :core_network_id,
      :attachment_id,
      :routing_policy_label)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_document
    #   The policy document.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   a core network policy description.
    #   @return [String]
    #
    # @!attribute [rw] latest_version_id
    #   The ID of a core network policy.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutCoreNetworkPolicyRequest AWS API Documentation
    #
    class PutCoreNetworkPolicyRequest < Struct.new(
      :core_network_id,
      :policy_document,
      :description,
      :latest_version_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_policy
    #   Describes the changed core network policy.
    #   @return [Types::CoreNetworkPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutCoreNetworkPolicyResponse AWS API Documentation
    #
    class PutCoreNetworkPolicyResponse < Struct.new(
      :core_network_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] policy_document
    #   The JSON resource policy document.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutResourcePolicyRequest AWS API Documentation
    #
    class PutResourcePolicyRequest < Struct.new(
      :policy_document,
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/PutResourcePolicyResponse AWS API Documentation
    #
    class PutResourcePolicyResponse < Aws::EmptyStructure; end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RegisterTransitGatewayRequest AWS API Documentation
    #
    class RegisterTransitGatewayRequest < Struct.new(
      :global_network_id,
      :transit_gateway_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] transit_gateway_registration
    #   Information about the transit gateway registration.
    #   @return [Types::TransitGatewayRegistration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RegisterTransitGatewayResponse AWS API Documentation
    #
    class RegisterTransitGatewayResponse < Struct.new(
      :transit_gateway_registration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RejectAttachmentRequest AWS API Documentation
    #
    class RejectAttachmentRequest < Struct.new(
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment
    #   Describes the rejected attachment request.
    #   @return [Types::Attachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RejectAttachmentResponse AWS API Documentation
    #
    class RejectAttachmentResponse < Struct.new(
      :attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a resource relationship.
    #
    # @!attribute [rw] from
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   The ARN of the resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Relationship AWS API Documentation
    #
    class Relationship < Struct.new(
      :from,
      :to)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network containing the attachment.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment to remove the routing policy label from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RemoveAttachmentRoutingPolicyLabelRequest AWS API Documentation
    #
    class RemoveAttachmentRoutingPolicyLabelRequest < Struct.new(
      :core_network_id,
      :attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network containing the attachment.
    #   @return [String]
    #
    # @!attribute [rw] attachment_id
    #   The ID of the attachment from which the routing policy label was
    #   removed.
    #   @return [String]
    #
    # @!attribute [rw] routing_policy_label
    #   The routing policy label that was removed from the attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RemoveAttachmentRoutingPolicyLabelResponse AWS API Documentation
    #
    class RemoveAttachmentRoutingPolicyLabelResponse < Struct.new(
      :core_network_id,
      :attachment_id,
      :routing_policy_label)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource could not be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] context
    #   The specified resource could not be found.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :context)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version to restore.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RestoreCoreNetworkPolicyVersionRequest AWS API Documentation
    #
    class RestoreCoreNetworkPolicyVersionRequest < Struct.new(
      :core_network_id,
      :policy_version_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_policy
    #   Describes the restored core network policy.
    #   @return [Types::CoreNetworkPolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RestoreCoreNetworkPolicyVersionResponse AWS API Documentation
    #
    class RestoreCoreNetworkPolicyVersionResponse < Struct.new(
      :core_network_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a route analysis.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The ID of the AWS account that created the route analysis.
    #   @return [String]
    #
    # @!attribute [rw] route_analysis_id
    #   The ID of the route analysis.
    #   @return [String]
    #
    # @!attribute [rw] start_timestamp
    #   The time that the analysis started.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The status of the route analysis.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source.
    #   @return [Types::RouteAnalysisEndpointOptions]
    #
    # @!attribute [rw] destination
    #   The destination.
    #   @return [Types::RouteAnalysisEndpointOptions]
    #
    # @!attribute [rw] include_return_path
    #   Indicates whether to analyze the return path. The return path is not
    #   analyzed if the forward path analysis does not succeed.
    #   @return [Boolean]
    #
    # @!attribute [rw] use_middleboxes
    #   Indicates whether to include the location of middlebox appliances in
    #   the route analysis.
    #   @return [Boolean]
    #
    # @!attribute [rw] forward_path
    #   The forward path.
    #   @return [Types::RouteAnalysisPath]
    #
    # @!attribute [rw] return_path
    #   The return path.
    #   @return [Types::RouteAnalysisPath]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteAnalysis AWS API Documentation
    #
    class RouteAnalysis < Struct.new(
      :global_network_id,
      :owner_account_id,
      :route_analysis_id,
      :start_timestamp,
      :status,
      :source,
      :destination,
      :include_return_path,
      :use_middleboxes,
      :forward_path,
      :return_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the status of an analysis at completion.
    #
    # @!attribute [rw] result_code
    #   The result of the analysis. If the status is `NOT_CONNECTED`, check
    #   the reason code.
    #   @return [String]
    #
    # @!attribute [rw] reason_code
    #   The reason code. Available only if a connection is not found.
    #
    #   * `BLACKHOLE_ROUTE_FOR_DESTINATION_FOUND` - Found a black hole route
    #     with the destination CIDR block.
    #
    #   * `CYCLIC_PATH_DETECTED` - Found the same resource multiple times
    #     while traversing the path.
    #
    #   * `INACTIVE_ROUTE_FOR_DESTINATION_FOUND` - Found an inactive route
    #     with the destination CIDR block.
    #
    #   * `MAX_HOPS_EXCEEDED` - Analysis exceeded 64 hops without finding
    #     the destination.
    #
    #   * `ROUTE_NOT_FOUND` - Cannot find a route table with the destination
    #     CIDR block.
    #
    #   * `TGW_ATTACH_ARN_NO_MATCH` - Found an attachment, but not with the
    #     correct destination ARN.
    #
    #   * `TGW_ATTACH_NOT_FOUND` - Cannot find an attachment.
    #
    #   * `TGW_ATTACH_NOT_IN_TGW` - Found an attachment, but not to the
    #     correct transit gateway.
    #
    #   * `TGW_ATTACH_STABLE_ROUTE_TABLE_NOT_FOUND` - The state of the route
    #     table association is not associated.
    #   @return [String]
    #
    # @!attribute [rw] reason_context
    #   Additional information about the path. Available only if a
    #   connection is not found.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteAnalysisCompletion AWS API Documentation
    #
    class RouteAnalysisCompletion < Struct.new(
      :result_code,
      :reason_code,
      :reason_context)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a source or a destination.
    #
    # @!attribute [rw] transit_gateway_attachment_arn
    #   The ARN of the transit gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The ARN of the transit gateway.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   The IP address.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteAnalysisEndpointOptions AWS API Documentation
    #
    class RouteAnalysisEndpointOptions < Struct.new(
      :transit_gateway_attachment_arn,
      :transit_gateway_arn,
      :ip_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a source or a destination.
    #
    # @!attribute [rw] transit_gateway_attachment_arn
    #   The ARN of the transit gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   The IP address.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteAnalysisEndpointOptionsSpecification AWS API Documentation
    #
    class RouteAnalysisEndpointOptionsSpecification < Struct.new(
      :transit_gateway_attachment_arn,
      :ip_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a route analysis path.
    #
    # @!attribute [rw] completion_status
    #   The status of the analysis at completion.
    #   @return [Types::RouteAnalysisCompletion]
    #
    # @!attribute [rw] path
    #   The route analysis path.
    #   @return [Array<Types::PathComponent>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteAnalysisPath AWS API Documentation
    #
    class RouteAnalysisPath < Struct.new(
      :completion_status,
      :path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a route table.
    #
    # @!attribute [rw] transit_gateway_route_table_arn
    #   The ARN of the transit gateway route table for the attachment
    #   request. For example, `"TransitGatewayRouteTableArn":
    #   "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    #   @return [String]
    #
    # @!attribute [rw] core_network_segment_edge
    #   The segment edge in a core network.
    #   @return [Types::CoreNetworkSegmentEdgeIdentifier]
    #
    # @!attribute [rw] core_network_network_function_group
    #   The route table identifier associated with the network function
    #   group.
    #   @return [Types::CoreNetworkNetworkFunctionGroupIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RouteTableIdentifier AWS API Documentation
    #
    class RouteTableIdentifier < Struct.new(
      :transit_gateway_route_table_arn,
      :core_network_segment_edge,
      :core_network_network_function_group)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the next hop for a route in the core network.
    #
    # @!attribute [rw] ip_address
    #   The IP address of the next hop.
    #   @return [String]
    #
    # @!attribute [rw] core_network_attachment_id
    #   The ID of the core network attachment for the next hop.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource for the next hop.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of resource for the next hop.
    #   @return [String]
    #
    # @!attribute [rw] segment_name
    #   The name of the segment for the next hop.
    #   @return [String]
    #
    # @!attribute [rw] edge_location
    #   The edge location for the next hop.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RoutingInformationNextHop AWS API Documentation
    #
    class RoutingInformationNextHop < Struct.new(
      :ip_address,
      :core_network_attachment_id,
      :resource_id,
      :resource_type,
      :segment_name,
      :edge_location)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a routing policy association.
    #
    # @!attribute [rw] routing_policy_names
    #   The names of the routing policies in the association.
    #   @return [Array<String>]
    #
    # @!attribute [rw] shared_segments
    #   The names of the segments that are shared with each other in the
    #   association.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/RoutingPolicyAssociationDetail AWS API Documentation
    #
    class RoutingPolicyAssociationDetail < Struct.new(
      :routing_policy_names,
      :shared_segments)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the action that the service insertion will take for any
    # segments associated with it.
    #
    # @!attribute [rw] action
    #   The action the service insertion takes for traffic. `send-via` sends
    #   east-west traffic between attachments. `send-to` sends north-south
    #   traffic to the security appliance, and then from that to either the
    #   Internet or to an on-premesis location.
    #   @return [String]
    #
    # @!attribute [rw] mode
    #   Describes the mode packets take for the `send-via` action. This is
    #   not used when the action is `send-to`. `dual-hop` packets traverse
    #   attachments in both the source to the destination core network
    #   edges. This mode requires that an inspection attachment must be
    #   present in all Regions of the service insertion-enabled segments.
    #   For `single-hop`, packets traverse a single intermediate inserted
    #   attachment. You can use `EdgeOverride` to specify a specific edge to
    #   use.
    #   @return [String]
    #
    # @!attribute [rw] when_sent_to
    #   The list of destination segments if the service insertion action is
    #   `send-via`.
    #   @return [Types::WhenSentTo]
    #
    # @!attribute [rw] via
    #   The list of network function groups and any edge overrides for the
    #   chosen service insertion action. Used for both `send-to` or
    #   `send-via`.
    #   @return [Types::Via]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ServiceInsertionAction AWS API Documentation
    #
    class ServiceInsertionAction < Struct.new(
      :action,
      :mode,
      :when_sent_to,
      :via)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the segments associated with the service insertion action.
    #
    # @!attribute [rw] send_via
    #   The list of segments associated with the `send-via` action.
    #   @return [Array<String>]
    #
    # @!attribute [rw] send_to
    #   The list of segments associated with the `send-to` action.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ServiceInsertionSegments AWS API Documentation
    #
    class ServiceInsertionSegments < Struct.new(
      :send_via,
      :send_to)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service limit was exceeded.
    #
    # @!attribute [rw] message
    #   The error message.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The resource type.
    #   @return [String]
    #
    # @!attribute [rw] limit_code
    #   The limit code.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The service code.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :limit_code,
      :service_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a site.
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @!attribute [rw] site_arn
    #   The Amazon Resource Name (ARN) of the site.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the site.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The location of the site.
    #   @return [Types::Location]
    #
    # @!attribute [rw] created_at
    #   The date and time that the site was created.
    #   @return [Time]
    #
    # @!attribute [rw] state
    #   The state of the site.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags for the site.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Site AWS API Documentation
    #
    class Site < Struct.new(
      :site_id,
      :site_arn,
      :global_network_id,
      :description,
      :location,
      :created_at,
      :state,
      :tags)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # Creates a site-to-site VPN attachment.
    #
    # @!attribute [rw] attachment
    #   Provides details about a site-to-site VPN attachment.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] vpn_connection_arn
    #   The ARN of the site-to-site VPN attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SiteToSiteVpnAttachment AWS API Documentation
    #
    class SiteToSiteVpnAttachment < Struct.new(
      :attachment,
      :vpn_connection_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an SSE connect, which connects your transit gateways or core
    # network to an SSE provider.
    #
    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] sse_connect_arn
    #   The ARN of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] sse_regions
    #   The Regions where the SSE connect peers with the SSE provider, and
    #   the peer health in each Region.
    #   @return [Array<Types::SseConnectSseRegion>]
    #
    # @!attribute [rw] attachment_regions
    #   The Regions where the SSE connect has attachments.
    #   @return [Array<Types::SseConnectAttachmentRegion>]
    #
    # @!attribute [rw] sse_vendor
    #   The SSE provider.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the SSE connect. Valid values:
    #
    #   * `CREATING` – The SSE connect is being created.
    #
    #   * `AVAILABLE` – The SSE connect is available for use.
    #
    #   * `UPDATING` – An update is in progress.
    #
    #   * `FAILED` – The operation didn't complete.
    #
    #   * `DELETING` – The SSE connect is being deleted.
    #
    #   * `DELETED` – The SSE connect was deleted.
    #   @return [String]
    #
    # @!attribute [rw] partner_link_status
    #   The status of the link between the SSE connect and your account with
    #   the SSE provider. The link status is separate from the state of the
    #   SSE connect. Link the SSE connect before you add attachments.
    #
    #   * `PENDING` – Account linking is in progress.
    #
    #   * `LINKED` – Account linking is complete.
    #
    #   * `NOT_LINKED` – The SSE connect isn't linked to an account with
    #     the SSE provider.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the SSE connect was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the SSE connect was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags associated with the SSE connect.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnect AWS API Documentation
    #
    class SseConnect < Struct.new(
      :sse_connect_id,
      :sse_connect_arn,
      :description,
      :sse_regions,
      :attachment_regions,
      :sse_vendor,
      :state,
      :partner_link_status,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an attachment between an SSE connect and a Cloud WAN core
    # network.
    #
    # @!attribute [rw] attachment
    #   The attachment details.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] sse_connect_arn
    #   The ARN of the SSE connect.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectAttachment AWS API Documentation
    #
    class SseConnectAttachment < Struct.new(
      :attachment,
      :sse_connect_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a Region where an SSE connect has attachments.
    #
    # @!attribute [rw] region_name
    #   The name of the Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectAttachmentRegion AWS API Documentation
    #
    class SseConnectAttachmentRegion < Struct.new(
      :region_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a route of an SSE connect.
    #
    # @!attribute [rw] destination_cidr_block
    #   The destination CIDR block of the route.
    #   @return [String]
    #
    # @!attribute [rw] destinations
    #   The destinations of the route.
    #   @return [Array<Types::SseConnectRouteDestination>]
    #
    # @!attribute [rw] source
    #   The source of the traffic that this route applies to. Valid values:
    #
    #   * `SSE` – Traffic that the SSE connect receives from the SSE
    #     provider.
    #
    #   * `ATTACHED_NETWORK` – Traffic that the SSE connect receives from an
    #     attached transit gateway or core network.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectRoute AWS API Documentation
    #
    class SseConnectRoute < Struct.new(
      :destination_cidr_block,
      :destinations,
      :source)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a destination of an SSE connect route. Exactly one of the
    # members is set.
    #
    # @!attribute [rw] sse_destination
    #   The SSE provider destination, if the route points to the SSE
    #   provider.
    #   @return [Types::SseRouteSseDestination]
    #
    # @!attribute [rw] transit_gateway_destination
    #   The transit gateway destination, if the route points to an SSE
    #   connect transit gateway attachment.
    #   @return [Types::SseRouteTransitGatewayDestination]
    #
    # @!attribute [rw] core_network_destination
    #   The core network destination, if the route points to an SSE connect
    #   core network attachment.
    #   @return [Types::SseRouteCoreNetworkDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectRouteDestination AWS API Documentation
    #
    class SseConnectRouteDestination < Struct.new(
      :sse_destination,
      :transit_gateway_destination,
      :core_network_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a Region where an SSE connect peers with the SSE provider.
    #
    # @!attribute [rw] region_name
    #   The name of the Region.
    #   @return [String]
    #
    # @!attribute [rw] peer_health_status
    #   The health of the connection between the SSE connect and the SSE
    #   provider in the Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectSseRegion AWS API Documentation
    #
    class SseConnectSseRegion < Struct.new(
      :region_name,
      :peer_health_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an attachment between an SSE connect and a transit gateway.
    #
    # @!attribute [rw] sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] sse_connect_transit_gateway_attachment_arn
    #   The ARN of the SSE connect transit gateway attachment.
    #   @return [String]
    #
    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect.
    #   @return [String]
    #
    # @!attribute [rw] owner_account_id
    #   The ID of the account that owns the attachment.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The ARN of the transit gateway.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_attachment_id
    #   The ID of the underlying transit gateway attachment. Use this ID to
    #   accept or reject the attachment and to configure transit gateway
    #   route table association and propagation.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the attachment. Valid values:
    #
    #   * `CREATING` – The attachment is being created.
    #
    #   * `PENDING_ATTACHMENT_ACCEPTANCE` – The transit gateway owner must
    #     accept the attachment.
    #
    #   * `AVAILABLE` – The attachment is available for routing.
    #
    #   * `UPDATING` – An update is in progress.
    #
    #   * `FAILED` – The attachment couldn't be created or updated.
    #
    #   * `REJECTED` – The transit gateway owner rejected the attachment.
    #
    #   * `DELETING` – The attachment is being deleted.
    #
    #   * `DELETED` – The attachment was deleted.
    #   @return [String]
    #
    # @!attribute [rw] state_reason
    #   The reason for the current state of the attachment, if available.
    #   @return [Types::SseConnectTransitGatewayAttachmentStateReason]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the attachment was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the attachment was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags associated with the attachment.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectTransitGatewayAttachment AWS API Documentation
    #
    class SseConnectTransitGatewayAttachment < Struct.new(
      :sse_connect_transit_gateway_attachment_id,
      :sse_connect_transit_gateway_attachment_arn,
      :sse_connect_id,
      :owner_account_id,
      :transit_gateway_arn,
      :transit_gateway_attachment_id,
      :state,
      :state_reason,
      :created_at,
      :updated_at,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the reason for the state of an SSE connect transit gateway
    # attachment.
    #
    # @!attribute [rw] code
    #   The reason code. `TRANSIT_GATEWAY_OWNER_REJECTED` means that the
    #   transit gateway owner rejected the attachment.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message that describes the reason for the state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseConnectTransitGatewayAttachmentStateReason AWS API Documentation
    #
    class SseConnectTransitGatewayAttachmentStateReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a core network route destination.
    #
    # @!attribute [rw] sse_connect_core_network_attachment_id
    #   The ID of the SSE connect core network attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseRouteCoreNetworkDestination AWS API Documentation
    #
    class SseRouteCoreNetworkDestination < Struct.new(
      :sse_connect_core_network_attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes an SSE provider route destination.
    #
    # @!attribute [rw] sse_region
    #   The Region of the SSE provider destination.
    #   @return [String]
    #
    # @!attribute [rw] sse_vendor
    #   The SSE provider.
    #   @return [String]
    #
    # @!attribute [rw] sse_route_type
    #   The type of SSE provider route. Valid values:
    #
    #   * `DEFAULT` – A default route that sends traffic from your network
    #     to the SSE provider.
    #
    #   * `SNAT` – A route for the source NAT (SNAT) prefixes that the SSE
    #     provider assigned to your account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseRouteSseDestination AWS API Documentation
    #
    class SseRouteSseDestination < Struct.new(
      :sse_region,
      :sse_vendor,
      :sse_route_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a transit gateway route destination.
    #
    # @!attribute [rw] sse_connect_transit_gateway_attachment_id
    #   The ID of the SSE connect transit gateway attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/SseRouteTransitGatewayDestination AWS API Documentation
    #
    class SseRouteTransitGatewayDestination < Struct.new(
      :sse_connect_transit_gateway_attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version for which to start the dry run.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   idempotency of the request. If a dry run is already in the `PENDING`
    #   state for the policy version, the service returns the current
    #   `DryRunState` of that dry run and doesn't start another dry run.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartCoreNetworkPolicyDryRunRequest AWS API Documentation
    #
    class StartCoreNetworkPolicyDryRunRequest < Struct.new(
      :core_network_id,
      :policy_version_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of the core network.
    #   @return [String]
    #
    # @!attribute [rw] policy_version_id
    #   The ID of the policy version.
    #   @return [Integer]
    #
    # @!attribute [rw] dry_run_state
    #   The state of the dry run.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartCoreNetworkPolicyDryRunResponse AWS API Documentation
    #
    class StartCoreNetworkPolicyDryRunResponse < Struct.new(
      :core_network_id,
      :policy_version_id,
      :dry_run_state)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] action
    #   The action to take for the update request. This can be either
    #   `ENABLE` or `DISABLE`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartOrganizationServiceAccessUpdateRequest AWS API Documentation
    #
    class StartOrganizationServiceAccessUpdateRequest < Struct.new(
      :action)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] organization_status
    #   The status of the service access update request for an Amazon Web
    #   Services Organization.
    #   @return [Types::OrganizationStatus]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartOrganizationServiceAccessUpdateResponse AWS API Documentation
    #
    class StartOrganizationServiceAccessUpdateResponse < Struct.new(
      :organization_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] source
    #   The source from which traffic originates.
    #   @return [Types::RouteAnalysisEndpointOptionsSpecification]
    #
    # @!attribute [rw] destination
    #   The destination.
    #   @return [Types::RouteAnalysisEndpointOptionsSpecification]
    #
    # @!attribute [rw] include_return_path
    #   Indicates whether to analyze the return path. The default is
    #   `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] use_middleboxes
    #   Indicates whether to include the location of middlebox appliances in
    #   the route analysis. The default is `false`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartRouteAnalysisRequest AWS API Documentation
    #
    class StartRouteAnalysisRequest < Struct.new(
      :global_network_id,
      :source,
      :destination,
      :include_return_path,
      :use_middleboxes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] route_analysis
    #   The route analysis.
    #   @return [Types::RouteAnalysis]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/StartRouteAnalysisResponse AWS API Documentation
    #
    class StartRouteAnalysisResponse < Struct.new(
      :route_analysis)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a tag.
    #
    # @!attribute [rw] key
    #   The tag key.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The tag value.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags to apply to the specified resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Indicates when to retry the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a transit gateway Connect peer association.
    #
    # @!attribute [rw] transit_gateway_connect_peer_arn
    #   The Amazon Resource Name (ARN) of the transit gateway Connect peer.
    #   @return [String]
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TransitGatewayConnectPeerAssociation AWS API Documentation
    #
    class TransitGatewayConnectPeerAssociation < Struct.new(
      :transit_gateway_connect_peer_arn,
      :global_network_id,
      :device_id,
      :link_id,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a transit gateway peering attachment.
    #
    # @!attribute [rw] peering
    #   Describes a transit gateway peer connection.
    #   @return [Types::Peering]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The ARN of the transit gateway.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_peering_attachment_id
    #   The ID of the transit gateway peering attachment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TransitGatewayPeering AWS API Documentation
    #
    class TransitGatewayPeering < Struct.new(
      :peering,
      :transit_gateway_arn,
      :transit_gateway_peering_attachment_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the registration of a transit gateway to a global network.
    #
    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_arn
    #   The Amazon Resource Name (ARN) of the transit gateway.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the transit gateway registration.
    #   @return [Types::TransitGatewayRegistrationStateReason]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TransitGatewayRegistration AWS API Documentation
    #
    class TransitGatewayRegistration < Struct.new(
      :global_network_id,
      :transit_gateway_arn,
      :state)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the status of a transit gateway registration.
    #
    # @!attribute [rw] code
    #   The code for the state reason.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message for the state reason.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TransitGatewayRegistrationStateReason AWS API Documentation
    #
    class TransitGatewayRegistrationStateReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a transit gateway route table attachment.
    #
    # @!attribute [rw] attachment
    #   Describes a core network attachment.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] peering_id
    #   The ID of the peering attachment.
    #   @return [String]
    #
    # @!attribute [rw] transit_gateway_route_table_arn
    #   The ARN of the transit gateway attachment route table. For example,
    #   `"TransitGatewayRouteTableArn":
    #   "arn:aws:ec2:us-west-2:123456789012:transit-gateway-route-table/tgw-rtb-9876543210123456"`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/TransitGatewayRouteTableAttachment AWS API Documentation
    #
    class TransitGatewayRouteTableAttachment < Struct.new(
      :attachment,
      :peering_id,
      :transit_gateway_route_table_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tag keys to remove from the specified resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment to update the NAT configuration for.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   Specifies whether to enable or disable NAT gateway support on the
    #   attachment. When you disable NAT gateway support, the attachment
    #   keeps its NAT rules but doesn't apply them. To enable NAT gateway
    #   support, the attachment must have at least one NAT rule, either
    #   specified in this request or already configured on the attachment.
    #   If you omit this parameter, NAT gateway support is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Specifies whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules. System routes have a
    #   route type of `SYSTEM`. NAT is applied to traffic whether or not
    #   this option is enabled. If you omit this parameter, the current
    #   value is unchanged.
    #   @return [Boolean]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The complete set of NAT rules for the attachment, up to 50 rules.
    #   The rules that you specify replace the existing rules of the
    #   attachment, matched by rule number. Existing rules that aren't
    #   included in the request are deleted. To delete all NAT rules,
    #   specify an empty list. You can delete all NAT rules only when NAT
    #   gateway support is disabled, or when you disable it in the same
    #   request. If you omit this parameter, the existing rules are
    #   unchanged.
    #   @return [Array<Types::NatRuleRequest>]
    #
    # @!attribute [rw] client_token
    #   The client token associated with the request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateAttachmentNatConfigurationRequest AWS API Documentation
    #
    class UpdateAttachmentNatConfigurationRequest < Struct.new(
      :attachment_id,
      :nat_gateway_support,
      :nat_system_route_support,
      :nat_gateway_rules,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] nat_gateway_support
    #   The state of NAT gateway support on the attachment. The transitional
    #   states `ENABLING` and `DISABLING` change to `ENABLED` or `DISABLED`
    #   after the update is applied. The state is
    #   `PENDING_ATTACHMENT_ACCEPTANCE` when NAT gateway support is enabled
    #   on an attachment that is pending acceptance.
    #   @return [String]
    #
    # @!attribute [rw] nat_system_route_support
    #   Indicates whether the core network installs system routes for the
    #   NAT CIDR blocks of the attachment's NAT rules.
    #   @return [Boolean]
    #
    # @!attribute [rw] nat_gateway_rules
    #   The NAT rules of the attachment, including rules that are being
    #   deleted.
    #   @return [Array<Types::NatRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateAttachmentNatConfigurationResponse AWS API Documentation
    #
    class UpdateAttachmentNatConfigurationResponse < Struct.new(
      :attachment_id,
      :nat_gateway_support,
      :nat_system_route_support,
      :nat_gateway_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] connection_id
    #   The ID of the connection.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link for the first device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] connected_link_id
    #   The ID of the link for the second device in the connection.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the connection.
    #
    #   Length Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateConnectionRequest AWS API Documentation
    #
    class UpdateConnectionRequest < Struct.new(
      :global_network_id,
      :connection_id,
      :link_id,
      :connected_link_id,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connection
    #   Information about the connection.
    #   @return [Types::Connection]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateConnectionResponse AWS API Documentation
    #
    class UpdateConnectionResponse < Struct.new(
      :connection)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store_id
    #   The ID of the context store.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description of the context store.
    #
    #   Constraints: Maximum length of 256 characters. Only printable ASCII
    #   characters are allowed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateContextStoreRequest AWS API Documentation
    #
    class UpdateContextStoreRequest < Struct.new(
      :context_store_id,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] context_store
    #   Information about the context store.
    #   @return [Types::ContextStore]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateContextStoreResponse AWS API Documentation
    #
    class UpdateContextStoreResponse < Struct.new(
      :context_store)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network_id
    #   The ID of a core network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The description of the update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateCoreNetworkRequest AWS API Documentation
    #
    class UpdateCoreNetworkRequest < Struct.new(
      :core_network_id,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] core_network
    #   Returns information about a core network update.
    #   @return [Types::CoreNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateCoreNetworkResponse AWS API Documentation
    #
    class UpdateCoreNetworkResponse < Struct.new(
      :core_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] device_id
    #   The ID of the device.
    #   @return [String]
    #
    # @!attribute [rw] aws_location
    #   The Amazon Web Services location of the device, if applicable. For
    #   an on-premises device, you can omit this parameter.
    #   @return [Types::AWSLocation]
    #
    # @!attribute [rw] description
    #   A description of the device.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the device.
    #   @return [String]
    #
    # @!attribute [rw] vendor
    #   The vendor of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] model
    #   The model of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   The serial number of the device.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   Describes a location.
    #   @return [Types::Location]
    #
    # @!attribute [rw] site_id
    #   The ID of the site.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDeviceRequest AWS API Documentation
    #
    class UpdateDeviceRequest < Struct.new(
      :global_network_id,
      :device_id,
      :aws_location,
      :description,
      :type,
      :vendor,
      :model,
      :serial_number,
      :location,
      :site_id)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # @!attribute [rw] device
    #   Information about the device.
    #   @return [Types::Device]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDeviceResponse AWS API Documentation
    #
    class UpdateDeviceResponse < Struct.new(
      :device)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the Direct Connect gateway attachment for the updated edge
    #   locations.
    #   @return [String]
    #
    # @!attribute [rw] edge_locations
    #   One or more edge locations to update for the Direct Connect gateway
    #   attachment. The updated array of edge locations overwrites the
    #   previous array of locations. `EdgeLocations` is only used for Direct
    #   Connect gateway attachments.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDirectConnectGatewayAttachmentRequest AWS API Documentation
    #
    class UpdateDirectConnectGatewayAttachmentRequest < Struct.new(
      :attachment_id,
      :edge_locations)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] direct_connect_gateway_attachment
    #   Returns details of the Direct Connect gateway attachment with the
    #   updated edge locations.
    #   @return [Types::DirectConnectGatewayAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateDirectConnectGatewayAttachmentResponse AWS API Documentation
    #
    class UpdateDirectConnectGatewayAttachmentResponse < Struct.new(
      :direct_connect_gateway_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of your global network.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the global network.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateGlobalNetworkRequest AWS API Documentation
    #
    class UpdateGlobalNetworkRequest < Struct.new(
      :global_network_id,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network
    #   Information about the global network object.
    #   @return [Types::GlobalNetwork]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateGlobalNetworkResponse AWS API Documentation
    #
    class UpdateGlobalNetworkResponse < Struct.new(
      :global_network)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] link_id
    #   The ID of the link.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the link.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the link.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @!attribute [rw] bandwidth
    #   The upload and download speed in Mbps.
    #   @return [Types::Bandwidth]
    #
    # @!attribute [rw] provider
    #   The provider of the link.
    #
    #   Constraints: Maximum length of 128 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateLinkRequest AWS API Documentation
    #
    class UpdateLinkRequest < Struct.new(
      :global_network_id,
      :link_id,
      :description,
      :type,
      :bandwidth,
      :provider)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] link
    #   Information about the link.
    #   @return [Types::Link]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateLinkResponse AWS API Documentation
    #
    class UpdateLinkResponse < Struct.new(
      :link)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   The resource metadata.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkResourceMetadataRequest AWS API Documentation
    #
    class UpdateNetworkResourceMetadataRequest < Struct.new(
      :global_network_id,
      :resource_arn,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the resource.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   The updated resource metadata.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkResourceMetadataResponse AWS API Documentation
    #
    class UpdateNetworkResourceMetadataResponse < Struct.new(
      :resource_arn,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope_id
    #   The ID of the network scope to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The new name of the network scope. The name can be up to 128
    #   characters long and can contain letters, numbers, and spaces, as
    #   well as the following characters: . \_ : / + = @ -. If you omit this
    #   parameter, the name is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] network_scope_regions
    #   The complete set of AWS Regions for the network scope. The Regions
    #   that you specify replace the existing Regions of the network scope.
    #   Each Region must be one where AWS Ops Agent for networking is
    #   available. If you omit this parameter, the Regions are unchanged.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkScopeRequest AWS API Documentation
    #
    class UpdateNetworkScopeRequest < Struct.new(
      :network_scope_id,
      :name,
      :network_scope_regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] network_scope
    #   Information about the network scope.
    #   @return [Types::NetworkScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateNetworkScopeResponse AWS API Documentation
    #
    class UpdateNetworkScopeResponse < Struct.new(
      :network_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] global_network_id
    #   The ID of the global network.
    #   @return [String]
    #
    # @!attribute [rw] site_id
    #   The ID of your site.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of your site.
    #
    #   Constraints: Maximum length of 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] location
    #   The site location:
    #
    #   * `Address`: The physical address of the site.
    #
    #   * `Latitude`: The latitude of the site.
    #
    #   * `Longitude`: The longitude of the site.
    #   @return [Types::Location]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSiteRequest AWS API Documentation
    #
    class UpdateSiteRequest < Struct.new(
      :global_network_id,
      :site_id,
      :description,
      :location)
      SENSITIVE = [:location]
      include Aws::Structure
    end

    # @!attribute [rw] site
    #   Information about the site.
    #   @return [Types::Site]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSiteResponse AWS API Documentation
    #
    class UpdateSiteResponse < Struct.new(
      :site)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect_id
    #   The ID of the SSE connect to update.
    #   @return [String]
    #
    # @!attribute [rw] sse_regions
    #   The complete list of Regions where the SSE connect peers with the
    #   SSE provider. This list replaces the current Regions. You must
    #   specify at least two Regions, and the SSE provider must be available
    #   in each Region. If you omit this parameter, the Regions are
    #   unchanged.
    #   @return [Array<String>]
    #
    # @!attribute [rw] description
    #   The new description of the SSE connect. If you omit this parameter,
    #   the description is unchanged.
    #   @return [String]
    #
    # @!attribute [rw] dry_run
    #   Checks whether you have the required permissions for the action,
    #   without actually making the request, and provides an error response.
    #   If you have the required permissions, the error response is
    #   `DryRunOperation`. Otherwise, it is `AccessDeniedException`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSseConnectRequest AWS API Documentation
    #
    class UpdateSseConnectRequest < Struct.new(
      :sse_connect_id,
      :sse_regions,
      :description,
      :dry_run)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] sse_connect
    #   Information about the SSE connect.
    #   @return [Types::SseConnect]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateSseConnectResponse AWS API Documentation
    #
    class UpdateSseConnectResponse < Struct.new(
      :sse_connect)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] attachment_id
    #   The ID of the attachment.
    #   @return [String]
    #
    # @!attribute [rw] add_subnet_arns
    #   Adds a subnet ARN to the VPC attachment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] remove_subnet_arns
    #   Removes a subnet ARN from the attachment.
    #   @return [Array<String>]
    #
    # @!attribute [rw] options
    #   Additional options for updating the VPC attachment.
    #   @return [Types::VpcOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateVpcAttachmentRequest AWS API Documentation
    #
    class UpdateVpcAttachmentRequest < Struct.new(
      :attachment_id,
      :add_subnet_arns,
      :remove_subnet_arns,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] vpc_attachment
    #   Describes the updated VPC attachment.
    #   @return [Types::VpcAttachment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/UpdateVpcAttachmentResponse AWS API Documentation
    #
    class UpdateVpcAttachmentResponse < Struct.new(
      :vpc_attachment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input fails to satisfy the constraints.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason for the error.
    #   @return [String]
    #
    # @!attribute [rw] fields
    #   The fields that caused the error, if applicable.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @!attribute [rw] reason_code
    #   A prerequisite that you must complete before you retry the request.
    #   Only the network scope operations return this value. Branch on this
    #   value rather than on `Message`. These are the same codes that a
    #   network scope and a network scope principal carry in `StateReason`,
    #   so a prerequisite that is missing when you make the request and one
    #   that is found to be missing later are reported the same way.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :fields,
      :reason_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a validation exception for a field.
    #
    # @!attribute [rw] name
    #   The name of the field.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The message for the field.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The list of network function groups and edge overrides for the service
    # insertion action. Used for both the `send-to` and `send-via` actions.
    #
    # @!attribute [rw] network_function_groups
    #   The list of network function groups associated with the service
    #   insertion action.
    #   @return [Array<Types::NetworkFunctionGroup>]
    #
    # @!attribute [rw] with_edge_overrides
    #   Describes any edge overrides. An edge override is a specific edge to
    #   be used for traffic.
    #   @return [Array<Types::EdgeOverride>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/Via AWS API Documentation
    #
    class Via < Struct.new(
      :network_function_groups,
      :with_edge_overrides)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes a VPC attachment.
    #
    # @!attribute [rw] attachment
    #   Provides details about the VPC attachment.
    #   @return [Types::Attachment]
    #
    # @!attribute [rw] subnet_arns
    #   The subnet ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] options
    #   Provides details about the VPC attachment.
    #   @return [Types::VpcOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/VpcAttachment AWS API Documentation
    #
    class VpcAttachment < Struct.new(
      :attachment,
      :subnet_arns,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Describes the VPC options.
    #
    # @!attribute [rw] ipv_6_support
    #   Indicates whether IPv6 is supported.
    #   @return [Boolean]
    #
    # @!attribute [rw] appliance_mode_support
    #   Indicates whether appliance mode is supported. If enabled, traffic
    #   flow between a source and destination use the same Availability Zone
    #   for the VPC attachment for the lifetime of that flow. The default
    #   value is `false`.
    #   @return [Boolean]
    #
    # @!attribute [rw] dns_support
    #   Indicates whether DNS is supported.
    #   @return [Boolean]
    #
    # @!attribute [rw] security_group_referencing_support
    #   Indicates whether security group referencing is enabled for this VPC
    #   attachment. The default is `true`. However, at the core network
    #   policy-level the default is set to `false`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/VpcOptions AWS API Documentation
    #
    class VpcOptions < Struct.new(
      :ipv_6_support,
      :appliance_mode_support,
      :dns_support,
      :security_group_referencing_support)
      SENSITIVE = []
      include Aws::Structure
    end

    # Displays a list of the destination segments. Used only when the
    # service insertion action is `send-to`.
    #
    # @!attribute [rw] when_sent_to_segments_list
    #   The list of destination segments when the service insertion action
    #   is `send-to`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/networkmanager-2019-07-05/WhenSentTo AWS API Documentation
    #
    class WhenSentTo < Struct.new(
      :when_sent_to_segments_list)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

