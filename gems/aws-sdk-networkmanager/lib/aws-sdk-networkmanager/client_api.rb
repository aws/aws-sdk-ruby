# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::NetworkManager
  # @api private
  module ClientApi

    include Seahorse::Model

    AWSAccountId = Shapes::StringShape.new(name: 'AWSAccountId')
    AWSLocation = Shapes::StructureShape.new(name: 'AWSLocation')
    AcceptAttachmentRequest = Shapes::StructureShape.new(name: 'AcceptAttachmentRequest')
    AcceptAttachmentResponse = Shapes::StructureShape.new(name: 'AcceptAttachmentResponse')
    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    AccountId = Shapes::StringShape.new(name: 'AccountId')
    AccountStatus = Shapes::StructureShape.new(name: 'AccountStatus')
    AccountStatusList = Shapes::ListShape.new(name: 'AccountStatusList')
    Action = Shapes::StringShape.new(name: 'Action')
    AssociateConnectPeerRequest = Shapes::StructureShape.new(name: 'AssociateConnectPeerRequest')
    AssociateConnectPeerResponse = Shapes::StructureShape.new(name: 'AssociateConnectPeerResponse')
    AssociateContextStoreRequest = Shapes::StructureShape.new(name: 'AssociateContextStoreRequest')
    AssociateContextStoreResponse = Shapes::StructureShape.new(name: 'AssociateContextStoreResponse')
    AssociateCustomerGatewayRequest = Shapes::StructureShape.new(name: 'AssociateCustomerGatewayRequest')
    AssociateCustomerGatewayResponse = Shapes::StructureShape.new(name: 'AssociateCustomerGatewayResponse')
    AssociateLinkRequest = Shapes::StructureShape.new(name: 'AssociateLinkRequest')
    AssociateLinkResponse = Shapes::StructureShape.new(name: 'AssociateLinkResponse')
    AssociateNetworkScopePrincipalRequest = Shapes::StructureShape.new(name: 'AssociateNetworkScopePrincipalRequest')
    AssociateNetworkScopePrincipalResponse = Shapes::StructureShape.new(name: 'AssociateNetworkScopePrincipalResponse')
    AssociateTransitGatewayConnectPeerRequest = Shapes::StructureShape.new(name: 'AssociateTransitGatewayConnectPeerRequest')
    AssociateTransitGatewayConnectPeerResponse = Shapes::StructureShape.new(name: 'AssociateTransitGatewayConnectPeerResponse')
    Attachment = Shapes::StructureShape.new(name: 'Attachment')
    AttachmentError = Shapes::StructureShape.new(name: 'AttachmentError')
    AttachmentErrorCode = Shapes::StringShape.new(name: 'AttachmentErrorCode')
    AttachmentErrorList = Shapes::ListShape.new(name: 'AttachmentErrorList')
    AttachmentId = Shapes::StringShape.new(name: 'AttachmentId')
    AttachmentList = Shapes::ListShape.new(name: 'AttachmentList')
    AttachmentNatConfiguration = Shapes::StructureShape.new(name: 'AttachmentNatConfiguration')
    AttachmentNatConfigurationList = Shapes::ListShape.new(name: 'AttachmentNatConfigurationList')
    AttachmentRoutingPolicyAssociationSummary = Shapes::StructureShape.new(name: 'AttachmentRoutingPolicyAssociationSummary')
    AttachmentRoutingPolicyAssociationsList = Shapes::ListShape.new(name: 'AttachmentRoutingPolicyAssociationsList')
    AttachmentState = Shapes::StringShape.new(name: 'AttachmentState')
    AttachmentType = Shapes::StringShape.new(name: 'AttachmentType')
    Bandwidth = Shapes::StructureShape.new(name: 'Bandwidth')
    BgpOptions = Shapes::StructureShape.new(name: 'BgpOptions')
    Boolean = Shapes::BooleanShape.new(name: 'Boolean')
    BoxedBoolean = Shapes::BooleanShape.new(name: 'BoxedBoolean')
    ChangeAction = Shapes::StringShape.new(name: 'ChangeAction')
    ChangeSetState = Shapes::StringShape.new(name: 'ChangeSetState')
    ChangeStatus = Shapes::StringShape.new(name: 'ChangeStatus')
    ChangeType = Shapes::StringShape.new(name: 'ChangeType')
    ClientToken = Shapes::StringShape.new(name: 'ClientToken')
    ConflictException = Shapes::StructureShape.new(name: 'ConflictException')
    ConnectAttachment = Shapes::StructureShape.new(name: 'ConnectAttachment')
    ConnectAttachmentOptions = Shapes::StructureShape.new(name: 'ConnectAttachmentOptions')
    ConnectPeer = Shapes::StructureShape.new(name: 'ConnectPeer')
    ConnectPeerAssociation = Shapes::StructureShape.new(name: 'ConnectPeerAssociation')
    ConnectPeerAssociationList = Shapes::ListShape.new(name: 'ConnectPeerAssociationList')
    ConnectPeerAssociationState = Shapes::StringShape.new(name: 'ConnectPeerAssociationState')
    ConnectPeerBgpConfiguration = Shapes::StructureShape.new(name: 'ConnectPeerBgpConfiguration')
    ConnectPeerBgpConfigurationList = Shapes::ListShape.new(name: 'ConnectPeerBgpConfigurationList')
    ConnectPeerConfiguration = Shapes::StructureShape.new(name: 'ConnectPeerConfiguration')
    ConnectPeerError = Shapes::StructureShape.new(name: 'ConnectPeerError')
    ConnectPeerErrorCode = Shapes::StringShape.new(name: 'ConnectPeerErrorCode')
    ConnectPeerErrorList = Shapes::ListShape.new(name: 'ConnectPeerErrorList')
    ConnectPeerId = Shapes::StringShape.new(name: 'ConnectPeerId')
    ConnectPeerIdList = Shapes::ListShape.new(name: 'ConnectPeerIdList')
    ConnectPeerState = Shapes::StringShape.new(name: 'ConnectPeerState')
    ConnectPeerSummary = Shapes::StructureShape.new(name: 'ConnectPeerSummary')
    ConnectPeerSummaryList = Shapes::ListShape.new(name: 'ConnectPeerSummaryList')
    Connection = Shapes::StructureShape.new(name: 'Connection')
    ConnectionArn = Shapes::StringShape.new(name: 'ConnectionArn')
    ConnectionHealth = Shapes::StructureShape.new(name: 'ConnectionHealth')
    ConnectionId = Shapes::StringShape.new(name: 'ConnectionId')
    ConnectionIdList = Shapes::ListShape.new(name: 'ConnectionIdList')
    ConnectionList = Shapes::ListShape.new(name: 'ConnectionList')
    ConnectionState = Shapes::StringShape.new(name: 'ConnectionState')
    ConnectionStatus = Shapes::StringShape.new(name: 'ConnectionStatus')
    ConnectionType = Shapes::StringShape.new(name: 'ConnectionType')
    ConstrainedString = Shapes::StringShape.new(name: 'ConstrainedString')
    ConstrainedStringList = Shapes::ListShape.new(name: 'ConstrainedStringList')
    ContextChange = Shapes::StructureShape.new(name: 'ContextChange')
    ContextChangeList = Shapes::ListShape.new(name: 'ContextChangeList')
    ContextChangeType = Shapes::StringShape.new(name: 'ContextChangeType')
    ContextEntry = Shapes::StructureShape.new(name: 'ContextEntry')
    ContextList = Shapes::ListShape.new(name: 'ContextList')
    ContextStore = Shapes::StructureShape.new(name: 'ContextStore')
    ContextStoreArn = Shapes::StringShape.new(name: 'ContextStoreArn')
    ContextStoreAssociation = Shapes::StructureShape.new(name: 'ContextStoreAssociation')
    ContextStoreAssociationList = Shapes::ListShape.new(name: 'ContextStoreAssociationList')
    ContextStoreAssociationState = Shapes::StringShape.new(name: 'ContextStoreAssociationState')
    ContextStoreId = Shapes::StringShape.new(name: 'ContextStoreId')
    ContextStoreList = Shapes::ListShape.new(name: 'ContextStoreList')
    ContextStoreState = Shapes::StringShape.new(name: 'ContextStoreState')
    CoreNetwork = Shapes::StructureShape.new(name: 'CoreNetwork')
    CoreNetworkArn = Shapes::StringShape.new(name: 'CoreNetworkArn')
    CoreNetworkChange = Shapes::StructureShape.new(name: 'CoreNetworkChange')
    CoreNetworkChangeEvent = Shapes::StructureShape.new(name: 'CoreNetworkChangeEvent')
    CoreNetworkChangeEventList = Shapes::ListShape.new(name: 'CoreNetworkChangeEventList')
    CoreNetworkChangeEventValues = Shapes::StructureShape.new(name: 'CoreNetworkChangeEventValues')
    CoreNetworkChangeList = Shapes::ListShape.new(name: 'CoreNetworkChangeList')
    CoreNetworkChangeValues = Shapes::StructureShape.new(name: 'CoreNetworkChangeValues')
    CoreNetworkEdge = Shapes::StructureShape.new(name: 'CoreNetworkEdge')
    CoreNetworkEdgeList = Shapes::ListShape.new(name: 'CoreNetworkEdgeList')
    CoreNetworkId = Shapes::StringShape.new(name: 'CoreNetworkId')
    CoreNetworkNetworkFunctionGroup = Shapes::StructureShape.new(name: 'CoreNetworkNetworkFunctionGroup')
    CoreNetworkNetworkFunctionGroupIdentifier = Shapes::StructureShape.new(name: 'CoreNetworkNetworkFunctionGroupIdentifier')
    CoreNetworkNetworkFunctionGroupList = Shapes::ListShape.new(name: 'CoreNetworkNetworkFunctionGroupList')
    CoreNetworkPolicy = Shapes::StructureShape.new(name: 'CoreNetworkPolicy')
    CoreNetworkPolicyAlias = Shapes::StringShape.new(name: 'CoreNetworkPolicyAlias')
    CoreNetworkPolicyDocument = Shapes::StringShape.new(name: 'CoreNetworkPolicyDocument')
    CoreNetworkPolicyError = Shapes::StructureShape.new(name: 'CoreNetworkPolicyError')
    CoreNetworkPolicyErrorList = Shapes::ListShape.new(name: 'CoreNetworkPolicyErrorList')
    CoreNetworkPolicyException = Shapes::StructureShape.new(name: 'CoreNetworkPolicyException')
    CoreNetworkPolicyVersion = Shapes::StructureShape.new(name: 'CoreNetworkPolicyVersion')
    CoreNetworkPolicyVersionList = Shapes::ListShape.new(name: 'CoreNetworkPolicyVersionList')
    CoreNetworkRoutingInformation = Shapes::StructureShape.new(name: 'CoreNetworkRoutingInformation')
    CoreNetworkRoutingInformationList = Shapes::ListShape.new(name: 'CoreNetworkRoutingInformationList')
    CoreNetworkSegment = Shapes::StructureShape.new(name: 'CoreNetworkSegment')
    CoreNetworkSegmentEdgeIdentifier = Shapes::StructureShape.new(name: 'CoreNetworkSegmentEdgeIdentifier')
    CoreNetworkSegmentList = Shapes::ListShape.new(name: 'CoreNetworkSegmentList')
    CoreNetworkState = Shapes::StringShape.new(name: 'CoreNetworkState')
    CoreNetworkSummary = Shapes::StructureShape.new(name: 'CoreNetworkSummary')
    CoreNetworkSummaryList = Shapes::ListShape.new(name: 'CoreNetworkSummaryList')
    CreateConnectAttachmentRequest = Shapes::StructureShape.new(name: 'CreateConnectAttachmentRequest')
    CreateConnectAttachmentResponse = Shapes::StructureShape.new(name: 'CreateConnectAttachmentResponse')
    CreateConnectPeerRequest = Shapes::StructureShape.new(name: 'CreateConnectPeerRequest')
    CreateConnectPeerResponse = Shapes::StructureShape.new(name: 'CreateConnectPeerResponse')
    CreateConnectionRequest = Shapes::StructureShape.new(name: 'CreateConnectionRequest')
    CreateConnectionResponse = Shapes::StructureShape.new(name: 'CreateConnectionResponse')
    CreateContextStoreRequest = Shapes::StructureShape.new(name: 'CreateContextStoreRequest')
    CreateContextStoreResponse = Shapes::StructureShape.new(name: 'CreateContextStoreResponse')
    CreateCoreNetworkPrefixListAssociationRequest = Shapes::StructureShape.new(name: 'CreateCoreNetworkPrefixListAssociationRequest')
    CreateCoreNetworkPrefixListAssociationResponse = Shapes::StructureShape.new(name: 'CreateCoreNetworkPrefixListAssociationResponse')
    CreateCoreNetworkRequest = Shapes::StructureShape.new(name: 'CreateCoreNetworkRequest')
    CreateCoreNetworkResponse = Shapes::StructureShape.new(name: 'CreateCoreNetworkResponse')
    CreateDeviceRequest = Shapes::StructureShape.new(name: 'CreateDeviceRequest')
    CreateDeviceResponse = Shapes::StructureShape.new(name: 'CreateDeviceResponse')
    CreateDirectConnectGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'CreateDirectConnectGatewayAttachmentRequest')
    CreateDirectConnectGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'CreateDirectConnectGatewayAttachmentResponse')
    CreateGlobalNetworkRequest = Shapes::StructureShape.new(name: 'CreateGlobalNetworkRequest')
    CreateGlobalNetworkResponse = Shapes::StructureShape.new(name: 'CreateGlobalNetworkResponse')
    CreateLinkRequest = Shapes::StructureShape.new(name: 'CreateLinkRequest')
    CreateLinkResponse = Shapes::StructureShape.new(name: 'CreateLinkResponse')
    CreateNetworkScopeRequest = Shapes::StructureShape.new(name: 'CreateNetworkScopeRequest')
    CreateNetworkScopeResponse = Shapes::StructureShape.new(name: 'CreateNetworkScopeResponse')
    CreateSiteRequest = Shapes::StructureShape.new(name: 'CreateSiteRequest')
    CreateSiteResponse = Shapes::StructureShape.new(name: 'CreateSiteResponse')
    CreateSiteToSiteVpnAttachmentRequest = Shapes::StructureShape.new(name: 'CreateSiteToSiteVpnAttachmentRequest')
    CreateSiteToSiteVpnAttachmentResponse = Shapes::StructureShape.new(name: 'CreateSiteToSiteVpnAttachmentResponse')
    CreateSseConnectAttachmentRequest = Shapes::StructureShape.new(name: 'CreateSseConnectAttachmentRequest')
    CreateSseConnectAttachmentResponse = Shapes::StructureShape.new(name: 'CreateSseConnectAttachmentResponse')
    CreateSseConnectRequest = Shapes::StructureShape.new(name: 'CreateSseConnectRequest')
    CreateSseConnectResponse = Shapes::StructureShape.new(name: 'CreateSseConnectResponse')
    CreateSseConnectTransitGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'CreateSseConnectTransitGatewayAttachmentRequest')
    CreateSseConnectTransitGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'CreateSseConnectTransitGatewayAttachmentResponse')
    CreateTransitGatewayPeeringRequest = Shapes::StructureShape.new(name: 'CreateTransitGatewayPeeringRequest')
    CreateTransitGatewayPeeringResponse = Shapes::StructureShape.new(name: 'CreateTransitGatewayPeeringResponse')
    CreateTransitGatewayRouteTableAttachmentRequest = Shapes::StructureShape.new(name: 'CreateTransitGatewayRouteTableAttachmentRequest')
    CreateTransitGatewayRouteTableAttachmentResponse = Shapes::StructureShape.new(name: 'CreateTransitGatewayRouteTableAttachmentResponse')
    CreateVpcAttachmentRequest = Shapes::StructureShape.new(name: 'CreateVpcAttachmentRequest')
    CreateVpcAttachmentResponse = Shapes::StructureShape.new(name: 'CreateVpcAttachmentResponse')
    CustomerGatewayArn = Shapes::StringShape.new(name: 'CustomerGatewayArn')
    CustomerGatewayArnList = Shapes::ListShape.new(name: 'CustomerGatewayArnList')
    CustomerGatewayAssociation = Shapes::StructureShape.new(name: 'CustomerGatewayAssociation')
    CustomerGatewayAssociationList = Shapes::ListShape.new(name: 'CustomerGatewayAssociationList')
    CustomerGatewayAssociationState = Shapes::StringShape.new(name: 'CustomerGatewayAssociationState')
    DateTime = Shapes::TimestampShape.new(name: 'DateTime')
    DeleteAttachmentRequest = Shapes::StructureShape.new(name: 'DeleteAttachmentRequest')
    DeleteAttachmentResponse = Shapes::StructureShape.new(name: 'DeleteAttachmentResponse')
    DeleteConnectPeerRequest = Shapes::StructureShape.new(name: 'DeleteConnectPeerRequest')
    DeleteConnectPeerResponse = Shapes::StructureShape.new(name: 'DeleteConnectPeerResponse')
    DeleteConnectionRequest = Shapes::StructureShape.new(name: 'DeleteConnectionRequest')
    DeleteConnectionResponse = Shapes::StructureShape.new(name: 'DeleteConnectionResponse')
    DeleteContextStoreRequest = Shapes::StructureShape.new(name: 'DeleteContextStoreRequest')
    DeleteContextStoreResponse = Shapes::StructureShape.new(name: 'DeleteContextStoreResponse')
    DeleteCoreNetworkPolicyVersionRequest = Shapes::StructureShape.new(name: 'DeleteCoreNetworkPolicyVersionRequest')
    DeleteCoreNetworkPolicyVersionResponse = Shapes::StructureShape.new(name: 'DeleteCoreNetworkPolicyVersionResponse')
    DeleteCoreNetworkPrefixListAssociationRequest = Shapes::StructureShape.new(name: 'DeleteCoreNetworkPrefixListAssociationRequest')
    DeleteCoreNetworkPrefixListAssociationResponse = Shapes::StructureShape.new(name: 'DeleteCoreNetworkPrefixListAssociationResponse')
    DeleteCoreNetworkRequest = Shapes::StructureShape.new(name: 'DeleteCoreNetworkRequest')
    DeleteCoreNetworkResponse = Shapes::StructureShape.new(name: 'DeleteCoreNetworkResponse')
    DeleteDeviceRequest = Shapes::StructureShape.new(name: 'DeleteDeviceRequest')
    DeleteDeviceResponse = Shapes::StructureShape.new(name: 'DeleteDeviceResponse')
    DeleteGlobalNetworkRequest = Shapes::StructureShape.new(name: 'DeleteGlobalNetworkRequest')
    DeleteGlobalNetworkResponse = Shapes::StructureShape.new(name: 'DeleteGlobalNetworkResponse')
    DeleteLinkRequest = Shapes::StructureShape.new(name: 'DeleteLinkRequest')
    DeleteLinkResponse = Shapes::StructureShape.new(name: 'DeleteLinkResponse')
    DeleteNetworkScopeRequest = Shapes::StructureShape.new(name: 'DeleteNetworkScopeRequest')
    DeleteNetworkScopeResponse = Shapes::StructureShape.new(name: 'DeleteNetworkScopeResponse')
    DeletePeeringRequest = Shapes::StructureShape.new(name: 'DeletePeeringRequest')
    DeletePeeringResponse = Shapes::StructureShape.new(name: 'DeletePeeringResponse')
    DeleteResourcePolicyRequest = Shapes::StructureShape.new(name: 'DeleteResourcePolicyRequest')
    DeleteResourcePolicyResponse = Shapes::StructureShape.new(name: 'DeleteResourcePolicyResponse')
    DeleteSiteRequest = Shapes::StructureShape.new(name: 'DeleteSiteRequest')
    DeleteSiteResponse = Shapes::StructureShape.new(name: 'DeleteSiteResponse')
    DeleteSseConnectRequest = Shapes::StructureShape.new(name: 'DeleteSseConnectRequest')
    DeleteSseConnectResponse = Shapes::StructureShape.new(name: 'DeleteSseConnectResponse')
    DeleteSseConnectTransitGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'DeleteSseConnectTransitGatewayAttachmentRequest')
    DeleteSseConnectTransitGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'DeleteSseConnectTransitGatewayAttachmentResponse')
    DeregisterTransitGatewayRequest = Shapes::StructureShape.new(name: 'DeregisterTransitGatewayRequest')
    DeregisterTransitGatewayResponse = Shapes::StructureShape.new(name: 'DeregisterTransitGatewayResponse')
    DescribeGlobalNetworksRequest = Shapes::StructureShape.new(name: 'DescribeGlobalNetworksRequest')
    DescribeGlobalNetworksResponse = Shapes::StructureShape.new(name: 'DescribeGlobalNetworksResponse')
    Device = Shapes::StructureShape.new(name: 'Device')
    DeviceArn = Shapes::StringShape.new(name: 'DeviceArn')
    DeviceId = Shapes::StringShape.new(name: 'DeviceId')
    DeviceIdList = Shapes::ListShape.new(name: 'DeviceIdList')
    DeviceList = Shapes::ListShape.new(name: 'DeviceList')
    DeviceState = Shapes::StringShape.new(name: 'DeviceState')
    DirectConnectGatewayArn = Shapes::StringShape.new(name: 'DirectConnectGatewayArn')
    DirectConnectGatewayAttachment = Shapes::StructureShape.new(name: 'DirectConnectGatewayAttachment')
    DisassociateConnectPeerRequest = Shapes::StructureShape.new(name: 'DisassociateConnectPeerRequest')
    DisassociateConnectPeerResponse = Shapes::StructureShape.new(name: 'DisassociateConnectPeerResponse')
    DisassociateContextStoreRequest = Shapes::StructureShape.new(name: 'DisassociateContextStoreRequest')
    DisassociateContextStoreResponse = Shapes::StructureShape.new(name: 'DisassociateContextStoreResponse')
    DisassociateCustomerGatewayRequest = Shapes::StructureShape.new(name: 'DisassociateCustomerGatewayRequest')
    DisassociateCustomerGatewayResponse = Shapes::StructureShape.new(name: 'DisassociateCustomerGatewayResponse')
    DisassociateLinkRequest = Shapes::StructureShape.new(name: 'DisassociateLinkRequest')
    DisassociateLinkResponse = Shapes::StructureShape.new(name: 'DisassociateLinkResponse')
    DisassociateNetworkScopePrincipalRequest = Shapes::StructureShape.new(name: 'DisassociateNetworkScopePrincipalRequest')
    DisassociateNetworkScopePrincipalResponse = Shapes::StructureShape.new(name: 'DisassociateNetworkScopePrincipalResponse')
    DisassociateTransitGatewayConnectPeerRequest = Shapes::StructureShape.new(name: 'DisassociateTransitGatewayConnectPeerRequest')
    DisassociateTransitGatewayConnectPeerResponse = Shapes::StructureShape.new(name: 'DisassociateTransitGatewayConnectPeerResponse')
    DryRunChangeState = Shapes::StringShape.new(name: 'DryRunChangeState')
    DryRunFilterMap = Shapes::MapShape.new(name: 'DryRunFilterMap')
    DryRunFilterValues = Shapes::ListShape.new(name: 'DryRunFilterValues')
    DryRunOperation = Shapes::StructureShape.new(name: 'DryRunOperation')
    DryRunRouteChangeStateList = Shapes::ListShape.new(name: 'DryRunRouteChangeStateList')
    DryRunRouteFilterList = Shapes::ListShape.new(name: 'DryRunRouteFilterList')
    DryRunRouteStateList = Shapes::ListShape.new(name: 'DryRunRouteStateList')
    DryRunRouteTypeList = Shapes::ListShape.new(name: 'DryRunRouteTypeList')
    DryRunState = Shapes::StringShape.new(name: 'DryRunState')
    EdgeOverride = Shapes::StructureShape.new(name: 'EdgeOverride')
    EdgeSet = Shapes::ListShape.new(name: 'EdgeSet')
    EdgeSetList = Shapes::ListShape.new(name: 'EdgeSetList')
    ErrorReasonCode = Shapes::StringShape.new(name: 'ErrorReasonCode')
    ExceptionContextKey = Shapes::StringShape.new(name: 'ExceptionContextKey')
    ExceptionContextMap = Shapes::MapShape.new(name: 'ExceptionContextMap')
    ExceptionContextValue = Shapes::StringShape.new(name: 'ExceptionContextValue')
    ExecuteCoreNetworkChangeSetRequest = Shapes::StructureShape.new(name: 'ExecuteCoreNetworkChangeSetRequest')
    ExecuteCoreNetworkChangeSetResponse = Shapes::StructureShape.new(name: 'ExecuteCoreNetworkChangeSetResponse')
    ExternalRegionCode = Shapes::StringShape.new(name: 'ExternalRegionCode')
    ExternalRegionCodeList = Shapes::ListShape.new(name: 'ExternalRegionCodeList')
    FilterMap = Shapes::MapShape.new(name: 'FilterMap')
    FilterName = Shapes::StringShape.new(name: 'FilterName')
    FilterValue = Shapes::StringShape.new(name: 'FilterValue')
    FilterValues = Shapes::ListShape.new(name: 'FilterValues')
    GetConnectAttachmentRequest = Shapes::StructureShape.new(name: 'GetConnectAttachmentRequest')
    GetConnectAttachmentResponse = Shapes::StructureShape.new(name: 'GetConnectAttachmentResponse')
    GetConnectPeerAssociationsRequest = Shapes::StructureShape.new(name: 'GetConnectPeerAssociationsRequest')
    GetConnectPeerAssociationsResponse = Shapes::StructureShape.new(name: 'GetConnectPeerAssociationsResponse')
    GetConnectPeerRequest = Shapes::StructureShape.new(name: 'GetConnectPeerRequest')
    GetConnectPeerResponse = Shapes::StructureShape.new(name: 'GetConnectPeerResponse')
    GetConnectionsRequest = Shapes::StructureShape.new(name: 'GetConnectionsRequest')
    GetConnectionsResponse = Shapes::StructureShape.new(name: 'GetConnectionsResponse')
    GetContextStoreAssociationRequest = Shapes::StructureShape.new(name: 'GetContextStoreAssociationRequest')
    GetContextStoreAssociationResponse = Shapes::StructureShape.new(name: 'GetContextStoreAssociationResponse')
    GetContextStoreRequest = Shapes::StructureShape.new(name: 'GetContextStoreRequest')
    GetContextStoreResponse = Shapes::StructureShape.new(name: 'GetContextStoreResponse')
    GetContextVersionRequest = Shapes::StructureShape.new(name: 'GetContextVersionRequest')
    GetContextVersionResponse = Shapes::StructureShape.new(name: 'GetContextVersionResponse')
    GetCoreNetworkChangeEventsRequest = Shapes::StructureShape.new(name: 'GetCoreNetworkChangeEventsRequest')
    GetCoreNetworkChangeEventsResponse = Shapes::StructureShape.new(name: 'GetCoreNetworkChangeEventsResponse')
    GetCoreNetworkChangeSetRequest = Shapes::StructureShape.new(name: 'GetCoreNetworkChangeSetRequest')
    GetCoreNetworkChangeSetResponse = Shapes::StructureShape.new(name: 'GetCoreNetworkChangeSetResponse')
    GetCoreNetworkPolicyRequest = Shapes::StructureShape.new(name: 'GetCoreNetworkPolicyRequest')
    GetCoreNetworkPolicyResponse = Shapes::StructureShape.new(name: 'GetCoreNetworkPolicyResponse')
    GetCoreNetworkRequest = Shapes::StructureShape.new(name: 'GetCoreNetworkRequest')
    GetCoreNetworkResponse = Shapes::StructureShape.new(name: 'GetCoreNetworkResponse')
    GetCustomerGatewayAssociationsRequest = Shapes::StructureShape.new(name: 'GetCustomerGatewayAssociationsRequest')
    GetCustomerGatewayAssociationsResponse = Shapes::StructureShape.new(name: 'GetCustomerGatewayAssociationsResponse')
    GetDevicesRequest = Shapes::StructureShape.new(name: 'GetDevicesRequest')
    GetDevicesResponse = Shapes::StructureShape.new(name: 'GetDevicesResponse')
    GetDirectConnectGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'GetDirectConnectGatewayAttachmentRequest')
    GetDirectConnectGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'GetDirectConnectGatewayAttachmentResponse')
    GetLinkAssociationsRequest = Shapes::StructureShape.new(name: 'GetLinkAssociationsRequest')
    GetLinkAssociationsResponse = Shapes::StructureShape.new(name: 'GetLinkAssociationsResponse')
    GetLinksRequest = Shapes::StructureShape.new(name: 'GetLinksRequest')
    GetLinksResponse = Shapes::StructureShape.new(name: 'GetLinksResponse')
    GetNetworkResourceCountsRequest = Shapes::StructureShape.new(name: 'GetNetworkResourceCountsRequest')
    GetNetworkResourceCountsResponse = Shapes::StructureShape.new(name: 'GetNetworkResourceCountsResponse')
    GetNetworkResourceRelationshipsRequest = Shapes::StructureShape.new(name: 'GetNetworkResourceRelationshipsRequest')
    GetNetworkResourceRelationshipsResponse = Shapes::StructureShape.new(name: 'GetNetworkResourceRelationshipsResponse')
    GetNetworkResourcesRequest = Shapes::StructureShape.new(name: 'GetNetworkResourcesRequest')
    GetNetworkResourcesResponse = Shapes::StructureShape.new(name: 'GetNetworkResourcesResponse')
    GetNetworkRoutesRequest = Shapes::StructureShape.new(name: 'GetNetworkRoutesRequest')
    GetNetworkRoutesResponse = Shapes::StructureShape.new(name: 'GetNetworkRoutesResponse')
    GetNetworkScopeRequest = Shapes::StructureShape.new(name: 'GetNetworkScopeRequest')
    GetNetworkScopeResponse = Shapes::StructureShape.new(name: 'GetNetworkScopeResponse')
    GetNetworkTelemetryRequest = Shapes::StructureShape.new(name: 'GetNetworkTelemetryRequest')
    GetNetworkTelemetryResponse = Shapes::StructureShape.new(name: 'GetNetworkTelemetryResponse')
    GetResourcePolicyRequest = Shapes::StructureShape.new(name: 'GetResourcePolicyRequest')
    GetResourcePolicyResponse = Shapes::StructureShape.new(name: 'GetResourcePolicyResponse')
    GetRouteAnalysisRequest = Shapes::StructureShape.new(name: 'GetRouteAnalysisRequest')
    GetRouteAnalysisResponse = Shapes::StructureShape.new(name: 'GetRouteAnalysisResponse')
    GetSiteToSiteVpnAttachmentRequest = Shapes::StructureShape.new(name: 'GetSiteToSiteVpnAttachmentRequest')
    GetSiteToSiteVpnAttachmentResponse = Shapes::StructureShape.new(name: 'GetSiteToSiteVpnAttachmentResponse')
    GetSitesRequest = Shapes::StructureShape.new(name: 'GetSitesRequest')
    GetSitesResponse = Shapes::StructureShape.new(name: 'GetSitesResponse')
    GetSseConnectAttachmentRequest = Shapes::StructureShape.new(name: 'GetSseConnectAttachmentRequest')
    GetSseConnectAttachmentResponse = Shapes::StructureShape.new(name: 'GetSseConnectAttachmentResponse')
    GetSseConnectRequest = Shapes::StructureShape.new(name: 'GetSseConnectRequest')
    GetSseConnectResponse = Shapes::StructureShape.new(name: 'GetSseConnectResponse')
    GetSseConnectRoutesRequest = Shapes::StructureShape.new(name: 'GetSseConnectRoutesRequest')
    GetSseConnectRoutesResponse = Shapes::StructureShape.new(name: 'GetSseConnectRoutesResponse')
    GetSseConnectTransitGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'GetSseConnectTransitGatewayAttachmentRequest')
    GetSseConnectTransitGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'GetSseConnectTransitGatewayAttachmentResponse')
    GetTransitGatewayConnectPeerAssociationsRequest = Shapes::StructureShape.new(name: 'GetTransitGatewayConnectPeerAssociationsRequest')
    GetTransitGatewayConnectPeerAssociationsResponse = Shapes::StructureShape.new(name: 'GetTransitGatewayConnectPeerAssociationsResponse')
    GetTransitGatewayPeeringRequest = Shapes::StructureShape.new(name: 'GetTransitGatewayPeeringRequest')
    GetTransitGatewayPeeringResponse = Shapes::StructureShape.new(name: 'GetTransitGatewayPeeringResponse')
    GetTransitGatewayRegistrationsRequest = Shapes::StructureShape.new(name: 'GetTransitGatewayRegistrationsRequest')
    GetTransitGatewayRegistrationsResponse = Shapes::StructureShape.new(name: 'GetTransitGatewayRegistrationsResponse')
    GetTransitGatewayRouteTableAttachmentRequest = Shapes::StructureShape.new(name: 'GetTransitGatewayRouteTableAttachmentRequest')
    GetTransitGatewayRouteTableAttachmentResponse = Shapes::StructureShape.new(name: 'GetTransitGatewayRouteTableAttachmentResponse')
    GetVpcAttachmentRequest = Shapes::StructureShape.new(name: 'GetVpcAttachmentRequest')
    GetVpcAttachmentResponse = Shapes::StructureShape.new(name: 'GetVpcAttachmentResponse')
    GlobalNetwork = Shapes::StructureShape.new(name: 'GlobalNetwork')
    GlobalNetworkArn = Shapes::StringShape.new(name: 'GlobalNetworkArn')
    GlobalNetworkId = Shapes::StringShape.new(name: 'GlobalNetworkId')
    GlobalNetworkIdList = Shapes::ListShape.new(name: 'GlobalNetworkIdList')
    GlobalNetworkList = Shapes::ListShape.new(name: 'GlobalNetworkList')
    GlobalNetworkState = Shapes::StringShape.new(name: 'GlobalNetworkState')
    IPAddress = Shapes::StringShape.new(name: 'IPAddress')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    Link = Shapes::StructureShape.new(name: 'Link')
    LinkArn = Shapes::StringShape.new(name: 'LinkArn')
    LinkAssociation = Shapes::StructureShape.new(name: 'LinkAssociation')
    LinkAssociationList = Shapes::ListShape.new(name: 'LinkAssociationList')
    LinkAssociationState = Shapes::StringShape.new(name: 'LinkAssociationState')
    LinkId = Shapes::StringShape.new(name: 'LinkId')
    LinkIdList = Shapes::ListShape.new(name: 'LinkIdList')
    LinkList = Shapes::ListShape.new(name: 'LinkList')
    LinkState = Shapes::StringShape.new(name: 'LinkState')
    ListAttachmentNatConfigurationsRequest = Shapes::StructureShape.new(name: 'ListAttachmentNatConfigurationsRequest')
    ListAttachmentNatConfigurationsResponse = Shapes::StructureShape.new(name: 'ListAttachmentNatConfigurationsResponse')
    ListAttachmentRoutingPolicyAssociationsRequest = Shapes::StructureShape.new(name: 'ListAttachmentRoutingPolicyAssociationsRequest')
    ListAttachmentRoutingPolicyAssociationsResponse = Shapes::StructureShape.new(name: 'ListAttachmentRoutingPolicyAssociationsResponse')
    ListAttachmentsRequest = Shapes::StructureShape.new(name: 'ListAttachmentsRequest')
    ListAttachmentsResponse = Shapes::StructureShape.new(name: 'ListAttachmentsResponse')
    ListConnectPeersRequest = Shapes::StructureShape.new(name: 'ListConnectPeersRequest')
    ListConnectPeersResponse = Shapes::StructureShape.new(name: 'ListConnectPeersResponse')
    ListContextChangesRequest = Shapes::StructureShape.new(name: 'ListContextChangesRequest')
    ListContextChangesResponse = Shapes::StructureShape.new(name: 'ListContextChangesResponse')
    ListContextStoreAssociationsRequest = Shapes::StructureShape.new(name: 'ListContextStoreAssociationsRequest')
    ListContextStoreAssociationsResponse = Shapes::StructureShape.new(name: 'ListContextStoreAssociationsResponse')
    ListContextStoresRequest = Shapes::StructureShape.new(name: 'ListContextStoresRequest')
    ListContextStoresResponse = Shapes::StructureShape.new(name: 'ListContextStoresResponse')
    ListContextsRequest = Shapes::StructureShape.new(name: 'ListContextsRequest')
    ListContextsResponse = Shapes::StructureShape.new(name: 'ListContextsResponse')
    ListCoreNetworkDryRunRoutesRequest = Shapes::StructureShape.new(name: 'ListCoreNetworkDryRunRoutesRequest')
    ListCoreNetworkDryRunRoutesResponse = Shapes::StructureShape.new(name: 'ListCoreNetworkDryRunRoutesResponse')
    ListCoreNetworkPolicyVersionsRequest = Shapes::StructureShape.new(name: 'ListCoreNetworkPolicyVersionsRequest')
    ListCoreNetworkPolicyVersionsResponse = Shapes::StructureShape.new(name: 'ListCoreNetworkPolicyVersionsResponse')
    ListCoreNetworkPrefixListAssociationsRequest = Shapes::StructureShape.new(name: 'ListCoreNetworkPrefixListAssociationsRequest')
    ListCoreNetworkPrefixListAssociationsResponse = Shapes::StructureShape.new(name: 'ListCoreNetworkPrefixListAssociationsResponse')
    ListCoreNetworkRoutingInformationRequest = Shapes::StructureShape.new(name: 'ListCoreNetworkRoutingInformationRequest')
    ListCoreNetworkRoutingInformationResponse = Shapes::StructureShape.new(name: 'ListCoreNetworkRoutingInformationResponse')
    ListCoreNetworksRequest = Shapes::StructureShape.new(name: 'ListCoreNetworksRequest')
    ListCoreNetworksResponse = Shapes::StructureShape.new(name: 'ListCoreNetworksResponse')
    ListNetworkScopePrincipalsRequest = Shapes::StructureShape.new(name: 'ListNetworkScopePrincipalsRequest')
    ListNetworkScopePrincipalsResponse = Shapes::StructureShape.new(name: 'ListNetworkScopePrincipalsResponse')
    ListNetworkScopesRequest = Shapes::StructureShape.new(name: 'ListNetworkScopesRequest')
    ListNetworkScopesResponse = Shapes::StructureShape.new(name: 'ListNetworkScopesResponse')
    ListOrganizationServiceAccessStatusRequest = Shapes::StructureShape.new(name: 'ListOrganizationServiceAccessStatusRequest')
    ListOrganizationServiceAccessStatusResponse = Shapes::StructureShape.new(name: 'ListOrganizationServiceAccessStatusResponse')
    ListPeeringsRequest = Shapes::StructureShape.new(name: 'ListPeeringsRequest')
    ListPeeringsResponse = Shapes::StructureShape.new(name: 'ListPeeringsResponse')
    ListSSERegionsRequest = Shapes::StructureShape.new(name: 'ListSSERegionsRequest')
    ListSSERegionsResponse = Shapes::StructureShape.new(name: 'ListSSERegionsResponse')
    ListSseConnectTransitGatewayAttachmentsRequest = Shapes::StructureShape.new(name: 'ListSseConnectTransitGatewayAttachmentsRequest')
    ListSseConnectTransitGatewayAttachmentsResponse = Shapes::StructureShape.new(name: 'ListSseConnectTransitGatewayAttachmentsResponse')
    ListSseConnectsRequest = Shapes::StructureShape.new(name: 'ListSseConnectsRequest')
    ListSseConnectsResponse = Shapes::StructureShape.new(name: 'ListSseConnectsResponse')
    ListTagsForResourceRequest = Shapes::StructureShape.new(name: 'ListTagsForResourceRequest')
    ListTagsForResourceResponse = Shapes::StructureShape.new(name: 'ListTagsForResourceResponse')
    Location = Shapes::StructureShape.new(name: 'Location')
    Long = Shapes::IntegerShape.new(name: 'Long')
    MaxResults = Shapes::IntegerShape.new(name: 'MaxResults')
    MultipathResilienceChangeValues = Shapes::StructureShape.new(name: 'MultipathResilienceChangeValues')
    MultipathResilienceMode = Shapes::StringShape.new(name: 'MultipathResilienceMode')
    NatGatewaySupportState = Shapes::StringShape.new(name: 'NatGatewaySupportState')
    NatGatewaySupportValue = Shapes::StringShape.new(name: 'NatGatewaySupportValue')
    NatRule = Shapes::StructureShape.new(name: 'NatRule')
    NatRuleList = Shapes::ListShape.new(name: 'NatRuleList')
    NatRuleNumber = Shapes::IntegerShape.new(name: 'NatRuleNumber')
    NatRuleRequest = Shapes::StructureShape.new(name: 'NatRuleRequest')
    NatRuleRequestList = Shapes::ListShape.new(name: 'NatRuleRequestList')
    NatRuleState = Shapes::StringShape.new(name: 'NatRuleState')
    NetworkFunctionGroup = Shapes::StructureShape.new(name: 'NetworkFunctionGroup')
    NetworkFunctionGroupList = Shapes::ListShape.new(name: 'NetworkFunctionGroupList')
    NetworkFunctionGroupName = Shapes::StringShape.new(name: 'NetworkFunctionGroupName')
    NetworkResource = Shapes::StructureShape.new(name: 'NetworkResource')
    NetworkResourceCount = Shapes::StructureShape.new(name: 'NetworkResourceCount')
    NetworkResourceCountList = Shapes::ListShape.new(name: 'NetworkResourceCountList')
    NetworkResourceList = Shapes::ListShape.new(name: 'NetworkResourceList')
    NetworkResourceMetadataMap = Shapes::MapShape.new(name: 'NetworkResourceMetadataMap')
    NetworkResourceSummary = Shapes::StructureShape.new(name: 'NetworkResourceSummary')
    NetworkRoute = Shapes::StructureShape.new(name: 'NetworkRoute')
    NetworkRouteDestination = Shapes::StructureShape.new(name: 'NetworkRouteDestination')
    NetworkRouteDestinationList = Shapes::ListShape.new(name: 'NetworkRouteDestinationList')
    NetworkRouteList = Shapes::ListShape.new(name: 'NetworkRouteList')
    NetworkScope = Shapes::StructureShape.new(name: 'NetworkScope')
    NetworkScopeAccessMode = Shapes::StringShape.new(name: 'NetworkScopeAccessMode')
    NetworkScopeArn = Shapes::StringShape.new(name: 'NetworkScopeArn')
    NetworkScopeId = Shapes::StringShape.new(name: 'NetworkScopeId')
    NetworkScopePrincipal = Shapes::StructureShape.new(name: 'NetworkScopePrincipal')
    NetworkScopePrincipalList = Shapes::ListShape.new(name: 'NetworkScopePrincipalList')
    NetworkScopePrincipalState = Shapes::StringShape.new(name: 'NetworkScopePrincipalState')
    NetworkScopePrincipalStateReason = Shapes::StructureShape.new(name: 'NetworkScopePrincipalStateReason')
    NetworkScopePrincipalStateReasonCode = Shapes::StringShape.new(name: 'NetworkScopePrincipalStateReasonCode')
    NetworkScopeRegionList = Shapes::ListShape.new(name: 'NetworkScopeRegionList')
    NetworkScopeState = Shapes::StringShape.new(name: 'NetworkScopeState')
    NetworkScopeStateReason = Shapes::StructureShape.new(name: 'NetworkScopeStateReason')
    NetworkScopeStateReasonCode = Shapes::StringShape.new(name: 'NetworkScopeStateReasonCode')
    NetworkScopeSummary = Shapes::StructureShape.new(name: 'NetworkScopeSummary')
    NetworkScopeSummaryList = Shapes::ListShape.new(name: 'NetworkScopeSummaryList')
    NetworkTelemetry = Shapes::StructureShape.new(name: 'NetworkTelemetry')
    NetworkTelemetryList = Shapes::ListShape.new(name: 'NetworkTelemetryList')
    NextToken = Shapes::StringShape.new(name: 'NextToken')
    OrganizationAwsServiceAccessStatus = Shapes::StringShape.new(name: 'OrganizationAwsServiceAccessStatus')
    OrganizationId = Shapes::StringShape.new(name: 'OrganizationId')
    OrganizationStatus = Shapes::StructureShape.new(name: 'OrganizationStatus')
    PathComponent = Shapes::StructureShape.new(name: 'PathComponent')
    PathComponentList = Shapes::ListShape.new(name: 'PathComponentList')
    Peering = Shapes::StructureShape.new(name: 'Peering')
    PeeringError = Shapes::StructureShape.new(name: 'PeeringError')
    PeeringErrorCode = Shapes::StringShape.new(name: 'PeeringErrorCode')
    PeeringErrorList = Shapes::ListShape.new(name: 'PeeringErrorList')
    PeeringId = Shapes::StringShape.new(name: 'PeeringId')
    PeeringList = Shapes::ListShape.new(name: 'PeeringList')
    PeeringState = Shapes::StringShape.new(name: 'PeeringState')
    PeeringType = Shapes::StringShape.new(name: 'PeeringType')
    PermissionsErrorContext = Shapes::StructureShape.new(name: 'PermissionsErrorContext')
    PrefixListArn = Shapes::StringShape.new(name: 'PrefixListArn')
    PrefixListAssociation = Shapes::StructureShape.new(name: 'PrefixListAssociation')
    PrefixListAssociationList = Shapes::ListShape.new(name: 'PrefixListAssociationList')
    Principal = Shapes::StringShape.new(name: 'Principal')
    PrincipalList = Shapes::ListShape.new(name: 'PrincipalList')
    ProposedNetworkFunctionGroupChange = Shapes::StructureShape.new(name: 'ProposedNetworkFunctionGroupChange')
    ProposedSegmentChange = Shapes::StructureShape.new(name: 'ProposedSegmentChange')
    PutAttachmentRoutingPolicyLabelRequest = Shapes::StructureShape.new(name: 'PutAttachmentRoutingPolicyLabelRequest')
    PutAttachmentRoutingPolicyLabelResponse = Shapes::StructureShape.new(name: 'PutAttachmentRoutingPolicyLabelResponse')
    PutCoreNetworkPolicyRequest = Shapes::StructureShape.new(name: 'PutCoreNetworkPolicyRequest')
    PutCoreNetworkPolicyResponse = Shapes::StructureShape.new(name: 'PutCoreNetworkPolicyResponse')
    PutResourcePolicyRequest = Shapes::StructureShape.new(name: 'PutResourcePolicyRequest')
    PutResourcePolicyResponse = Shapes::StructureShape.new(name: 'PutResourcePolicyResponse')
    ReasonContextKey = Shapes::StringShape.new(name: 'ReasonContextKey')
    ReasonContextMap = Shapes::MapShape.new(name: 'ReasonContextMap')
    ReasonContextValue = Shapes::StringShape.new(name: 'ReasonContextValue')
    RegisterTransitGatewayRequest = Shapes::StructureShape.new(name: 'RegisterTransitGatewayRequest')
    RegisterTransitGatewayResponse = Shapes::StructureShape.new(name: 'RegisterTransitGatewayResponse')
    RejectAttachmentRequest = Shapes::StructureShape.new(name: 'RejectAttachmentRequest')
    RejectAttachmentResponse = Shapes::StructureShape.new(name: 'RejectAttachmentResponse')
    Relationship = Shapes::StructureShape.new(name: 'Relationship')
    RelationshipList = Shapes::ListShape.new(name: 'RelationshipList')
    RemoveAttachmentRoutingPolicyLabelRequest = Shapes::StructureShape.new(name: 'RemoveAttachmentRoutingPolicyLabelRequest')
    RemoveAttachmentRoutingPolicyLabelResponse = Shapes::StructureShape.new(name: 'RemoveAttachmentRoutingPolicyLabelResponse')
    ResourceArn = Shapes::StringShape.new(name: 'ResourceArn')
    ResourceName = Shapes::StringShape.new(name: 'ResourceName')
    ResourceNotFoundException = Shapes::StructureShape.new(name: 'ResourceNotFoundException')
    ResourcePolicyDocument = Shapes::StringShape.new(name: 'ResourcePolicyDocument')
    RestoreCoreNetworkPolicyVersionRequest = Shapes::StructureShape.new(name: 'RestoreCoreNetworkPolicyVersionRequest')
    RestoreCoreNetworkPolicyVersionResponse = Shapes::StructureShape.new(name: 'RestoreCoreNetworkPolicyVersionResponse')
    RetryAfterSeconds = Shapes::IntegerShape.new(name: 'RetryAfterSeconds')
    RouteAnalysis = Shapes::StructureShape.new(name: 'RouteAnalysis')
    RouteAnalysisCompletion = Shapes::StructureShape.new(name: 'RouteAnalysisCompletion')
    RouteAnalysisCompletionReasonCode = Shapes::StringShape.new(name: 'RouteAnalysisCompletionReasonCode')
    RouteAnalysisCompletionResultCode = Shapes::StringShape.new(name: 'RouteAnalysisCompletionResultCode')
    RouteAnalysisEndpointOptions = Shapes::StructureShape.new(name: 'RouteAnalysisEndpointOptions')
    RouteAnalysisEndpointOptionsSpecification = Shapes::StructureShape.new(name: 'RouteAnalysisEndpointOptionsSpecification')
    RouteAnalysisPath = Shapes::StructureShape.new(name: 'RouteAnalysisPath')
    RouteAnalysisStatus = Shapes::StringShape.new(name: 'RouteAnalysisStatus')
    RouteState = Shapes::StringShape.new(name: 'RouteState')
    RouteStateList = Shapes::ListShape.new(name: 'RouteStateList')
    RouteTableIdentifier = Shapes::StructureShape.new(name: 'RouteTableIdentifier')
    RouteTableType = Shapes::StringShape.new(name: 'RouteTableType')
    RouteType = Shapes::StringShape.new(name: 'RouteType')
    RouteTypeList = Shapes::ListShape.new(name: 'RouteTypeList')
    RoutingInformationNextHop = Shapes::StructureShape.new(name: 'RoutingInformationNextHop')
    RoutingPolicyAssociationDetail = Shapes::StructureShape.new(name: 'RoutingPolicyAssociationDetail')
    RoutingPolicyAssociationDetailsList = Shapes::ListShape.new(name: 'RoutingPolicyAssociationDetailsList')
    RoutingPolicyDirection = Shapes::StringShape.new(name: 'RoutingPolicyDirection')
    SLRDeploymentStatus = Shapes::StringShape.new(name: 'SLRDeploymentStatus')
    SegmentActionServiceInsertion = Shapes::StringShape.new(name: 'SegmentActionServiceInsertion')
    SendViaMode = Shapes::StringShape.new(name: 'SendViaMode')
    ServerSideString = Shapes::StringShape.new(name: 'ServerSideString')
    ServiceInsertionAction = Shapes::StructureShape.new(name: 'ServiceInsertionAction')
    ServiceInsertionActionList = Shapes::ListShape.new(name: 'ServiceInsertionActionList')
    ServiceInsertionSegments = Shapes::StructureShape.new(name: 'ServiceInsertionSegments')
    ServiceQuotaExceededException = Shapes::StructureShape.new(name: 'ServiceQuotaExceededException')
    Site = Shapes::StructureShape.new(name: 'Site')
    SiteArn = Shapes::StringShape.new(name: 'SiteArn')
    SiteId = Shapes::StringShape.new(name: 'SiteId')
    SiteIdList = Shapes::ListShape.new(name: 'SiteIdList')
    SiteList = Shapes::ListShape.new(name: 'SiteList')
    SiteState = Shapes::StringShape.new(name: 'SiteState')
    SiteToSiteVpnAttachment = Shapes::StructureShape.new(name: 'SiteToSiteVpnAttachment')
    SseConnect = Shapes::StructureShape.new(name: 'SseConnect')
    SseConnectArn = Shapes::StringShape.new(name: 'SseConnectArn')
    SseConnectAttachment = Shapes::StructureShape.new(name: 'SseConnectAttachment')
    SseConnectAttachmentRegion = Shapes::StructureShape.new(name: 'SseConnectAttachmentRegion')
    SseConnectAttachmentRegionList = Shapes::ListShape.new(name: 'SseConnectAttachmentRegionList')
    SseConnectId = Shapes::StringShape.new(name: 'SseConnectId')
    SseConnectList = Shapes::ListShape.new(name: 'SseConnectList')
    SseConnectPartnerLinkStatus = Shapes::StringShape.new(name: 'SseConnectPartnerLinkStatus')
    SseConnectPeerHealthStatus = Shapes::StringShape.new(name: 'SseConnectPeerHealthStatus')
    SseConnectRoute = Shapes::StructureShape.new(name: 'SseConnectRoute')
    SseConnectRouteCidrMatchList = Shapes::ListShape.new(name: 'SseConnectRouteCidrMatchList')
    SseConnectRouteDestination = Shapes::StructureShape.new(name: 'SseConnectRouteDestination')
    SseConnectRouteDestinationFilterMap = Shapes::MapShape.new(name: 'SseConnectRouteDestinationFilterMap')
    SseConnectRouteDestinationList = Shapes::ListShape.new(name: 'SseConnectRouteDestinationList')
    SseConnectRouteFilterValues = Shapes::ListShape.new(name: 'SseConnectRouteFilterValues')
    SseConnectRouteList = Shapes::ListShape.new(name: 'SseConnectRouteList')
    SseConnectRouteSource = Shapes::StringShape.new(name: 'SseConnectRouteSource')
    SseConnectSseRegion = Shapes::StructureShape.new(name: 'SseConnectSseRegion')
    SseConnectState = Shapes::StringShape.new(name: 'SseConnectState')
    SseConnectTransitGatewayAttachment = Shapes::StructureShape.new(name: 'SseConnectTransitGatewayAttachment')
    SseConnectTransitGatewayAttachmentArn = Shapes::StringShape.new(name: 'SseConnectTransitGatewayAttachmentArn')
    SseConnectTransitGatewayAttachmentId = Shapes::StringShape.new(name: 'SseConnectTransitGatewayAttachmentId')
    SseConnectTransitGatewayAttachmentList = Shapes::ListShape.new(name: 'SseConnectTransitGatewayAttachmentList')
    SseConnectTransitGatewayAttachmentState = Shapes::StringShape.new(name: 'SseConnectTransitGatewayAttachmentState')
    SseConnectTransitGatewayAttachmentStateReason = Shapes::StructureShape.new(name: 'SseConnectTransitGatewayAttachmentStateReason')
    SseConnectTransitGatewayAttachmentStateReasonCode = Shapes::StringShape.new(name: 'SseConnectTransitGatewayAttachmentStateReasonCode')
    SseLicenseModel = Shapes::StringShape.new(name: 'SseLicenseModel')
    SseRegionList = Shapes::ListShape.new(name: 'SseRegionList')
    SseRegionNameList = Shapes::ListShape.new(name: 'SseRegionNameList')
    SseRouteCoreNetworkDestination = Shapes::StructureShape.new(name: 'SseRouteCoreNetworkDestination')
    SseRouteSseDestination = Shapes::StructureShape.new(name: 'SseRouteSseDestination')
    SseRouteTransitGatewayDestination = Shapes::StructureShape.new(name: 'SseRouteTransitGatewayDestination')
    SseRouteType = Shapes::StringShape.new(name: 'SseRouteType')
    SseVendor = Shapes::StringShape.new(name: 'SseVendor')
    StartCoreNetworkPolicyDryRunRequest = Shapes::StructureShape.new(name: 'StartCoreNetworkPolicyDryRunRequest')
    StartCoreNetworkPolicyDryRunResponse = Shapes::StructureShape.new(name: 'StartCoreNetworkPolicyDryRunResponse')
    StartOrganizationServiceAccessUpdateRequest = Shapes::StructureShape.new(name: 'StartOrganizationServiceAccessUpdateRequest')
    StartOrganizationServiceAccessUpdateResponse = Shapes::StructureShape.new(name: 'StartOrganizationServiceAccessUpdateResponse')
    StartRouteAnalysisRequest = Shapes::StructureShape.new(name: 'StartRouteAnalysisRequest')
    StartRouteAnalysisResponse = Shapes::StructureShape.new(name: 'StartRouteAnalysisResponse')
    SubnetArn = Shapes::StringShape.new(name: 'SubnetArn')
    SubnetArnList = Shapes::ListShape.new(name: 'SubnetArnList')
    Tag = Shapes::StructureShape.new(name: 'Tag')
    TagKey = Shapes::StringShape.new(name: 'TagKey')
    TagKeyList = Shapes::ListShape.new(name: 'TagKeyList')
    TagList = Shapes::ListShape.new(name: 'TagList')
    TagResourceRequest = Shapes::StructureShape.new(name: 'TagResourceRequest')
    TagResourceResponse = Shapes::StructureShape.new(name: 'TagResourceResponse')
    TagValue = Shapes::StringShape.new(name: 'TagValue')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')
    TransitGatewayArn = Shapes::StringShape.new(name: 'TransitGatewayArn')
    TransitGatewayArnList = Shapes::ListShape.new(name: 'TransitGatewayArnList')
    TransitGatewayAttachmentArn = Shapes::StringShape.new(name: 'TransitGatewayAttachmentArn')
    TransitGatewayAttachmentId = Shapes::StringShape.new(name: 'TransitGatewayAttachmentId')
    TransitGatewayConnectPeerArn = Shapes::StringShape.new(name: 'TransitGatewayConnectPeerArn')
    TransitGatewayConnectPeerArnList = Shapes::ListShape.new(name: 'TransitGatewayConnectPeerArnList')
    TransitGatewayConnectPeerAssociation = Shapes::StructureShape.new(name: 'TransitGatewayConnectPeerAssociation')
    TransitGatewayConnectPeerAssociationList = Shapes::ListShape.new(name: 'TransitGatewayConnectPeerAssociationList')
    TransitGatewayConnectPeerAssociationState = Shapes::StringShape.new(name: 'TransitGatewayConnectPeerAssociationState')
    TransitGatewayPeering = Shapes::StructureShape.new(name: 'TransitGatewayPeering')
    TransitGatewayPeeringAttachmentId = Shapes::StringShape.new(name: 'TransitGatewayPeeringAttachmentId')
    TransitGatewayRegistration = Shapes::StructureShape.new(name: 'TransitGatewayRegistration')
    TransitGatewayRegistrationList = Shapes::ListShape.new(name: 'TransitGatewayRegistrationList')
    TransitGatewayRegistrationState = Shapes::StringShape.new(name: 'TransitGatewayRegistrationState')
    TransitGatewayRegistrationStateReason = Shapes::StructureShape.new(name: 'TransitGatewayRegistrationStateReason')
    TransitGatewayRouteTableArn = Shapes::StringShape.new(name: 'TransitGatewayRouteTableArn')
    TransitGatewayRouteTableAttachment = Shapes::StructureShape.new(name: 'TransitGatewayRouteTableAttachment')
    TunnelProtocol = Shapes::StringShape.new(name: 'TunnelProtocol')
    UntagResourceRequest = Shapes::StructureShape.new(name: 'UntagResourceRequest')
    UntagResourceResponse = Shapes::StructureShape.new(name: 'UntagResourceResponse')
    UpdateAttachmentNatConfigurationRequest = Shapes::StructureShape.new(name: 'UpdateAttachmentNatConfigurationRequest')
    UpdateAttachmentNatConfigurationResponse = Shapes::StructureShape.new(name: 'UpdateAttachmentNatConfigurationResponse')
    UpdateConnectionRequest = Shapes::StructureShape.new(name: 'UpdateConnectionRequest')
    UpdateConnectionResponse = Shapes::StructureShape.new(name: 'UpdateConnectionResponse')
    UpdateContextStoreRequest = Shapes::StructureShape.new(name: 'UpdateContextStoreRequest')
    UpdateContextStoreResponse = Shapes::StructureShape.new(name: 'UpdateContextStoreResponse')
    UpdateCoreNetworkRequest = Shapes::StructureShape.new(name: 'UpdateCoreNetworkRequest')
    UpdateCoreNetworkResponse = Shapes::StructureShape.new(name: 'UpdateCoreNetworkResponse')
    UpdateDeviceRequest = Shapes::StructureShape.new(name: 'UpdateDeviceRequest')
    UpdateDeviceResponse = Shapes::StructureShape.new(name: 'UpdateDeviceResponse')
    UpdateDirectConnectGatewayAttachmentRequest = Shapes::StructureShape.new(name: 'UpdateDirectConnectGatewayAttachmentRequest')
    UpdateDirectConnectGatewayAttachmentResponse = Shapes::StructureShape.new(name: 'UpdateDirectConnectGatewayAttachmentResponse')
    UpdateGlobalNetworkRequest = Shapes::StructureShape.new(name: 'UpdateGlobalNetworkRequest')
    UpdateGlobalNetworkResponse = Shapes::StructureShape.new(name: 'UpdateGlobalNetworkResponse')
    UpdateLinkRequest = Shapes::StructureShape.new(name: 'UpdateLinkRequest')
    UpdateLinkResponse = Shapes::StructureShape.new(name: 'UpdateLinkResponse')
    UpdateNetworkResourceMetadataRequest = Shapes::StructureShape.new(name: 'UpdateNetworkResourceMetadataRequest')
    UpdateNetworkResourceMetadataResponse = Shapes::StructureShape.new(name: 'UpdateNetworkResourceMetadataResponse')
    UpdateNetworkScopeRequest = Shapes::StructureShape.new(name: 'UpdateNetworkScopeRequest')
    UpdateNetworkScopeResponse = Shapes::StructureShape.new(name: 'UpdateNetworkScopeResponse')
    UpdateSiteRequest = Shapes::StructureShape.new(name: 'UpdateSiteRequest')
    UpdateSiteResponse = Shapes::StructureShape.new(name: 'UpdateSiteResponse')
    UpdateSseConnectRequest = Shapes::StructureShape.new(name: 'UpdateSseConnectRequest')
    UpdateSseConnectResponse = Shapes::StructureShape.new(name: 'UpdateSseConnectResponse')
    UpdateVpcAttachmentRequest = Shapes::StructureShape.new(name: 'UpdateVpcAttachmentRequest')
    UpdateVpcAttachmentResponse = Shapes::StructureShape.new(name: 'UpdateVpcAttachmentResponse')
    ValidationException = Shapes::StructureShape.new(name: 'ValidationException')
    ValidationExceptionField = Shapes::StructureShape.new(name: 'ValidationExceptionField')
    ValidationExceptionFieldList = Shapes::ListShape.new(name: 'ValidationExceptionFieldList')
    ValidationExceptionReason = Shapes::StringShape.new(name: 'ValidationExceptionReason')
    Via = Shapes::StructureShape.new(name: 'Via')
    VpcArn = Shapes::StringShape.new(name: 'VpcArn')
    VpcAttachment = Shapes::StructureShape.new(name: 'VpcAttachment')
    VpcOptions = Shapes::StructureShape.new(name: 'VpcOptions')
    VpnConnectionArn = Shapes::StringShape.new(name: 'VpnConnectionArn')
    WhenSentTo = Shapes::StructureShape.new(name: 'WhenSentTo')
    WhenSentToSegmentsList = Shapes::ListShape.new(name: 'WhenSentToSegmentsList')
    WithEdgeOverridesList = Shapes::ListShape.new(name: 'WithEdgeOverridesList')

    AWSLocation.add_member(:zone, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Zone"))
    AWSLocation.add_member(:subnet_arn, Shapes::ShapeRef.new(shape: SubnetArn, location_name: "SubnetArn"))
    AWSLocation.struct_class = Types::AWSLocation

    AcceptAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    AcceptAttachmentRequest.struct_class = Types::AcceptAttachmentRequest

    AcceptAttachmentResponse.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    AcceptAttachmentResponse.struct_class = Types::AcceptAttachmentResponse

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    AccessDeniedException.add_member(:reason_code, Shapes::ShapeRef.new(shape: ErrorReasonCode, location_name: "ReasonCode"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    AccountStatus.add_member(:account_id, Shapes::ShapeRef.new(shape: AccountId, location_name: "AccountId"))
    AccountStatus.add_member(:slr_deployment_status, Shapes::ShapeRef.new(shape: SLRDeploymentStatus, location_name: "SLRDeploymentStatus"))
    AccountStatus.struct_class = Types::AccountStatus

    AccountStatusList.member = Shapes::ShapeRef.new(shape: AccountStatus)

    AssociateConnectPeerRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    AssociateConnectPeerRequest.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, required: true, location_name: "ConnectPeerId"))
    AssociateConnectPeerRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "DeviceId"))
    AssociateConnectPeerRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    AssociateConnectPeerRequest.struct_class = Types::AssociateConnectPeerRequest

    AssociateConnectPeerResponse.add_member(:connect_peer_association, Shapes::ShapeRef.new(shape: ConnectPeerAssociation, location_name: "ConnectPeerAssociation"))
    AssociateConnectPeerResponse.struct_class = Types::AssociateConnectPeerResponse

    AssociateContextStoreRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    AssociateContextStoreRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    AssociateContextStoreRequest.struct_class = Types::AssociateContextStoreRequest

    AssociateContextStoreResponse.add_member(:context_store_association, Shapes::ShapeRef.new(shape: ContextStoreAssociation, location_name: "ContextStoreAssociation"))
    AssociateContextStoreResponse.struct_class = Types::AssociateContextStoreResponse

    AssociateCustomerGatewayRequest.add_member(:customer_gateway_arn, Shapes::ShapeRef.new(shape: CustomerGatewayArn, required: true, location_name: "CustomerGatewayArn"))
    AssociateCustomerGatewayRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    AssociateCustomerGatewayRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "DeviceId"))
    AssociateCustomerGatewayRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    AssociateCustomerGatewayRequest.struct_class = Types::AssociateCustomerGatewayRequest

    AssociateCustomerGatewayResponse.add_member(:customer_gateway_association, Shapes::ShapeRef.new(shape: CustomerGatewayAssociation, location_name: "CustomerGatewayAssociation"))
    AssociateCustomerGatewayResponse.struct_class = Types::AssociateCustomerGatewayResponse

    AssociateLinkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    AssociateLinkRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "DeviceId"))
    AssociateLinkRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, required: true, location_name: "LinkId"))
    AssociateLinkRequest.struct_class = Types::AssociateLinkRequest

    AssociateLinkResponse.add_member(:link_association, Shapes::ShapeRef.new(shape: LinkAssociation, location_name: "LinkAssociation"))
    AssociateLinkResponse.struct_class = Types::AssociateLinkResponse

    AssociateNetworkScopePrincipalRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    AssociateNetworkScopePrincipalRequest.add_member(:principal, Shapes::ShapeRef.new(shape: Principal, required: true, location_name: "Principal"))
    AssociateNetworkScopePrincipalRequest.struct_class = Types::AssociateNetworkScopePrincipalRequest

    AssociateNetworkScopePrincipalResponse.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location_name: "NetworkScopeId"))
    AssociateNetworkScopePrincipalResponse.add_member(:principal, Shapes::ShapeRef.new(shape: Principal, required: true, location_name: "Principal"))
    AssociateNetworkScopePrincipalResponse.add_member(:principal_regions, Shapes::ShapeRef.new(shape: NetworkScopeRegionList, required: true, location_name: "PrincipalRegions"))
    AssociateNetworkScopePrincipalResponse.add_member(:state, Shapes::ShapeRef.new(shape: NetworkScopePrincipalState, required: true, location_name: "State"))
    AssociateNetworkScopePrincipalResponse.add_member(:state_reason, Shapes::ShapeRef.new(shape: NetworkScopePrincipalStateReason, location_name: "StateReason"))
    AssociateNetworkScopePrincipalResponse.struct_class = Types::AssociateNetworkScopePrincipalResponse

    AssociateTransitGatewayConnectPeerRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    AssociateTransitGatewayConnectPeerRequest.add_member(:transit_gateway_connect_peer_arn, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerArn, required: true, location_name: "TransitGatewayConnectPeerArn"))
    AssociateTransitGatewayConnectPeerRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "DeviceId"))
    AssociateTransitGatewayConnectPeerRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    AssociateTransitGatewayConnectPeerRequest.struct_class = Types::AssociateTransitGatewayConnectPeerRequest

    AssociateTransitGatewayConnectPeerResponse.add_member(:transit_gateway_connect_peer_association, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerAssociation, location_name: "TransitGatewayConnectPeerAssociation"))
    AssociateTransitGatewayConnectPeerResponse.struct_class = Types::AssociateTransitGatewayConnectPeerResponse

    Attachment.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    Attachment.add_member(:core_network_arn, Shapes::ShapeRef.new(shape: CoreNetworkArn, location_name: "CoreNetworkArn"))
    Attachment.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    Attachment.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "OwnerAccountId"))
    Attachment.add_member(:attachment_type, Shapes::ShapeRef.new(shape: AttachmentType, location_name: "AttachmentType"))
    Attachment.add_member(:state, Shapes::ShapeRef.new(shape: AttachmentState, location_name: "State"))
    Attachment.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    Attachment.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "EdgeLocations"))
    Attachment.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    Attachment.add_member(:attachment_policy_rule_number, Shapes::ShapeRef.new(shape: Integer, location_name: "AttachmentPolicyRuleNumber"))
    Attachment.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    Attachment.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: NetworkFunctionGroupName, location_name: "NetworkFunctionGroupName"))
    Attachment.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportState, location_name: "NatGatewaySupport"))
    Attachment.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    Attachment.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Attachment.add_member(:proposed_segment_change, Shapes::ShapeRef.new(shape: ProposedSegmentChange, location_name: "ProposedSegmentChange"))
    Attachment.add_member(:proposed_network_function_group_change, Shapes::ShapeRef.new(shape: ProposedNetworkFunctionGroupChange, location_name: "ProposedNetworkFunctionGroupChange"))
    Attachment.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Attachment.add_member(:updated_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "UpdatedAt"))
    Attachment.add_member(:last_modification_errors, Shapes::ShapeRef.new(shape: AttachmentErrorList, location_name: "LastModificationErrors"))
    Attachment.struct_class = Types::Attachment

    AttachmentError.add_member(:code, Shapes::ShapeRef.new(shape: AttachmentErrorCode, location_name: "Code"))
    AttachmentError.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    AttachmentError.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    AttachmentError.add_member(:request_id, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "RequestId"))
    AttachmentError.struct_class = Types::AttachmentError

    AttachmentErrorList.member = Shapes::ShapeRef.new(shape: AttachmentError)

    AttachmentList.member = Shapes::ShapeRef.new(shape: Attachment)

    AttachmentNatConfiguration.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    AttachmentNatConfiguration.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportState, location_name: "NatGatewaySupport"))
    AttachmentNatConfiguration.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    AttachmentNatConfiguration.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleList, location_name: "NatGatewayRules"))
    AttachmentNatConfiguration.struct_class = Types::AttachmentNatConfiguration

    AttachmentNatConfigurationList.member = Shapes::ShapeRef.new(shape: AttachmentNatConfiguration)

    AttachmentRoutingPolicyAssociationSummary.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    AttachmentRoutingPolicyAssociationSummary.add_member(:pending_routing_policies, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "PendingRoutingPolicies"))
    AttachmentRoutingPolicyAssociationSummary.add_member(:associated_routing_policies, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "AssociatedRoutingPolicies"))
    AttachmentRoutingPolicyAssociationSummary.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    AttachmentRoutingPolicyAssociationSummary.struct_class = Types::AttachmentRoutingPolicyAssociationSummary

    AttachmentRoutingPolicyAssociationsList.member = Shapes::ShapeRef.new(shape: AttachmentRoutingPolicyAssociationSummary)

    Bandwidth.add_member(:upload_speed, Shapes::ShapeRef.new(shape: Integer, location_name: "UploadSpeed"))
    Bandwidth.add_member(:download_speed, Shapes::ShapeRef.new(shape: Integer, location_name: "DownloadSpeed"))
    Bandwidth.struct_class = Types::Bandwidth

    BgpOptions.add_member(:peer_asn, Shapes::ShapeRef.new(shape: Long, location_name: "PeerAsn"))
    BgpOptions.struct_class = Types::BgpOptions

    ConflictException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ConflictException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ResourceId"))
    ConflictException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ResourceType"))
    ConflictException.struct_class = Types::ConflictException

    ConnectAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    ConnectAttachment.add_member(:transport_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "TransportAttachmentId"))
    ConnectAttachment.add_member(:options, Shapes::ShapeRef.new(shape: ConnectAttachmentOptions, location_name: "Options"))
    ConnectAttachment.struct_class = Types::ConnectAttachment

    ConnectAttachmentOptions.add_member(:protocol, Shapes::ShapeRef.new(shape: TunnelProtocol, location_name: "Protocol"))
    ConnectAttachmentOptions.struct_class = Types::ConnectAttachmentOptions

    ConnectPeer.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    ConnectPeer.add_member(:connect_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "ConnectAttachmentId"))
    ConnectPeer.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, location_name: "ConnectPeerId"))
    ConnectPeer.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    ConnectPeer.add_member(:state, Shapes::ShapeRef.new(shape: ConnectPeerState, location_name: "State"))
    ConnectPeer.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    ConnectPeer.add_member(:configuration, Shapes::ShapeRef.new(shape: ConnectPeerConfiguration, location_name: "Configuration"))
    ConnectPeer.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ConnectPeer.add_member(:subnet_arn, Shapes::ShapeRef.new(shape: SubnetArn, location_name: "SubnetArn"))
    ConnectPeer.add_member(:last_modification_errors, Shapes::ShapeRef.new(shape: ConnectPeerErrorList, location_name: "LastModificationErrors"))
    ConnectPeer.struct_class = Types::ConnectPeer

    ConnectPeerAssociation.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, location_name: "ConnectPeerId"))
    ConnectPeerAssociation.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    ConnectPeerAssociation.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    ConnectPeerAssociation.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    ConnectPeerAssociation.add_member(:state, Shapes::ShapeRef.new(shape: ConnectPeerAssociationState, location_name: "State"))
    ConnectPeerAssociation.struct_class = Types::ConnectPeerAssociation

    ConnectPeerAssociationList.member = Shapes::ShapeRef.new(shape: ConnectPeerAssociation)

    ConnectPeerBgpConfiguration.add_member(:core_network_asn, Shapes::ShapeRef.new(shape: Long, location_name: "CoreNetworkAsn"))
    ConnectPeerBgpConfiguration.add_member(:peer_asn, Shapes::ShapeRef.new(shape: Long, location_name: "PeerAsn"))
    ConnectPeerBgpConfiguration.add_member(:core_network_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "CoreNetworkAddress"))
    ConnectPeerBgpConfiguration.add_member(:peer_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "PeerAddress"))
    ConnectPeerBgpConfiguration.struct_class = Types::ConnectPeerBgpConfiguration

    ConnectPeerBgpConfigurationList.member = Shapes::ShapeRef.new(shape: ConnectPeerBgpConfiguration)

    ConnectPeerConfiguration.add_member(:core_network_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "CoreNetworkAddress"))
    ConnectPeerConfiguration.add_member(:peer_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "PeerAddress"))
    ConnectPeerConfiguration.add_member(:inside_cidr_blocks, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "InsideCidrBlocks"))
    ConnectPeerConfiguration.add_member(:protocol, Shapes::ShapeRef.new(shape: TunnelProtocol, location_name: "Protocol"))
    ConnectPeerConfiguration.add_member(:bgp_configurations, Shapes::ShapeRef.new(shape: ConnectPeerBgpConfigurationList, location_name: "BgpConfigurations"))
    ConnectPeerConfiguration.struct_class = Types::ConnectPeerConfiguration

    ConnectPeerError.add_member(:code, Shapes::ShapeRef.new(shape: ConnectPeerErrorCode, location_name: "Code"))
    ConnectPeerError.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    ConnectPeerError.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    ConnectPeerError.add_member(:request_id, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "RequestId"))
    ConnectPeerError.struct_class = Types::ConnectPeerError

    ConnectPeerErrorList.member = Shapes::ShapeRef.new(shape: ConnectPeerError)

    ConnectPeerIdList.member = Shapes::ShapeRef.new(shape: ConnectPeerId)

    ConnectPeerSummary.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    ConnectPeerSummary.add_member(:connect_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "ConnectAttachmentId"))
    ConnectPeerSummary.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, location_name: "ConnectPeerId"))
    ConnectPeerSummary.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    ConnectPeerSummary.add_member(:connect_peer_state, Shapes::ShapeRef.new(shape: ConnectPeerState, location_name: "ConnectPeerState"))
    ConnectPeerSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    ConnectPeerSummary.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ConnectPeerSummary.add_member(:subnet_arn, Shapes::ShapeRef.new(shape: SubnetArn, location_name: "SubnetArn"))
    ConnectPeerSummary.struct_class = Types::ConnectPeerSummary

    ConnectPeerSummaryList.member = Shapes::ShapeRef.new(shape: ConnectPeerSummary)

    Connection.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, location_name: "ConnectionId"))
    Connection.add_member(:connection_arn, Shapes::ShapeRef.new(shape: ConnectionArn, location_name: "ConnectionArn"))
    Connection.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    Connection.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    Connection.add_member(:connected_device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "ConnectedDeviceId"))
    Connection.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    Connection.add_member(:connected_link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "ConnectedLinkId"))
    Connection.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    Connection.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Connection.add_member(:state, Shapes::ShapeRef.new(shape: ConnectionState, location_name: "State"))
    Connection.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Connection.struct_class = Types::Connection

    ConnectionHealth.add_member(:type, Shapes::ShapeRef.new(shape: ConnectionType, location_name: "Type"))
    ConnectionHealth.add_member(:status, Shapes::ShapeRef.new(shape: ConnectionStatus, location_name: "Status"))
    ConnectionHealth.add_member(:timestamp, Shapes::ShapeRef.new(shape: DateTime, location_name: "Timestamp"))
    ConnectionHealth.struct_class = Types::ConnectionHealth

    ConnectionIdList.member = Shapes::ShapeRef.new(shape: ConnectionId)

    ConnectionList.member = Shapes::ShapeRef.new(shape: Connection)

    ConstrainedStringList.member = Shapes::ShapeRef.new(shape: ConstrainedString)

    ContextChange.add_member(:change_type, Shapes::ShapeRef.new(shape: ContextChangeType, location_name: "ChangeType"))
    ContextChange.add_member(:context, Shapes::ShapeRef.new(shape: ContextEntry, location_name: "Context"))
    ContextChange.struct_class = Types::ContextChange

    ContextChangeList.member = Shapes::ShapeRef.new(shape: ContextChange)

    ContextEntry.add_member(:context_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ContextId"))
    ContextEntry.add_member(:context_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ContextType"))
    ContextEntry.add_member(:segment_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentType"))
    ContextEntry.add_member(:public_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "PublicId"))
    ContextEntry.add_member(:region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "Region"))
    ContextEntry.add_member(:availability_zone, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "AvailabilityZone"))
    ContextEntry.add_member(:attachment_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "AttachmentType"))
    ContextEntry.struct_class = Types::ContextEntry

    ContextList.member = Shapes::ShapeRef.new(shape: ContextEntry)

    ContextStore.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    ContextStore.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, location_name: "ContextStoreId"))
    ContextStore.add_member(:context_store_arn, Shapes::ShapeRef.new(shape: ContextStoreArn, location_name: "ContextStoreArn"))
    ContextStore.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    ContextStore.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    ContextStore.add_member(:state, Shapes::ShapeRef.new(shape: ContextStoreState, location_name: "State"))
    ContextStore.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ContextStore.struct_class = Types::ContextStore

    ContextStoreAssociation.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, location_name: "ContextStoreId"))
    ContextStoreAssociation.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    ContextStoreAssociation.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    ContextStoreAssociation.add_member(:state, Shapes::ShapeRef.new(shape: ContextStoreAssociationState, location_name: "State"))
    ContextStoreAssociation.struct_class = Types::ContextStoreAssociation

    ContextStoreAssociationList.member = Shapes::ShapeRef.new(shape: ContextStoreAssociation)

    ContextStoreList.member = Shapes::ShapeRef.new(shape: ContextStore)

    CoreNetwork.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    CoreNetwork.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetwork.add_member(:core_network_arn, Shapes::ShapeRef.new(shape: CoreNetworkArn, location_name: "CoreNetworkArn"))
    CoreNetwork.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CoreNetwork.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    CoreNetwork.add_member(:state, Shapes::ShapeRef.new(shape: CoreNetworkState, location_name: "State"))
    CoreNetwork.add_member(:segments, Shapes::ShapeRef.new(shape: CoreNetworkSegmentList, location_name: "Segments"))
    CoreNetwork.add_member(:network_function_groups, Shapes::ShapeRef.new(shape: CoreNetworkNetworkFunctionGroupList, location_name: "NetworkFunctionGroups"))
    CoreNetwork.add_member(:edges, Shapes::ShapeRef.new(shape: CoreNetworkEdgeList, location_name: "Edges"))
    CoreNetwork.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CoreNetwork.struct_class = Types::CoreNetwork

    CoreNetworkChange.add_member(:type, Shapes::ShapeRef.new(shape: ChangeType, location_name: "Type"))
    CoreNetworkChange.add_member(:action, Shapes::ShapeRef.new(shape: ChangeAction, location_name: "Action"))
    CoreNetworkChange.add_member(:identifier, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Identifier"))
    CoreNetworkChange.add_member(:previous_values, Shapes::ShapeRef.new(shape: CoreNetworkChangeValues, location_name: "PreviousValues"))
    CoreNetworkChange.add_member(:new_values, Shapes::ShapeRef.new(shape: CoreNetworkChangeValues, location_name: "NewValues"))
    CoreNetworkChange.add_member(:identifier_path, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "IdentifierPath"))
    CoreNetworkChange.struct_class = Types::CoreNetworkChange

    CoreNetworkChangeEvent.add_member(:type, Shapes::ShapeRef.new(shape: ChangeType, location_name: "Type"))
    CoreNetworkChangeEvent.add_member(:action, Shapes::ShapeRef.new(shape: ChangeAction, location_name: "Action"))
    CoreNetworkChangeEvent.add_member(:identifier_path, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "IdentifierPath"))
    CoreNetworkChangeEvent.add_member(:event_time, Shapes::ShapeRef.new(shape: DateTime, location_name: "EventTime"))
    CoreNetworkChangeEvent.add_member(:status, Shapes::ShapeRef.new(shape: ChangeStatus, location_name: "Status"))
    CoreNetworkChangeEvent.add_member(:values, Shapes::ShapeRef.new(shape: CoreNetworkChangeEventValues, location_name: "Values"))
    CoreNetworkChangeEvent.struct_class = Types::CoreNetworkChangeEvent

    CoreNetworkChangeEventList.member = Shapes::ShapeRef.new(shape: CoreNetworkChangeEvent)

    CoreNetworkChangeEventValues.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    CoreNetworkChangeEventValues.add_member(:peer_edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "PeerEdgeLocation", metadata: {"box" => true}))
    CoreNetworkChangeEventValues.add_member(:routing_policy_direction, Shapes::ShapeRef.new(shape: RoutingPolicyDirection, location_name: "RoutingPolicyDirection", metadata: {"box" => true}))
    CoreNetworkChangeEventValues.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    CoreNetworkChangeEventValues.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    CoreNetworkChangeEventValues.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    CoreNetworkChangeEventValues.add_member(:cidr, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Cidr"))
    CoreNetworkChangeEventValues.add_member(:routing_policy_association_details, Shapes::ShapeRef.new(shape: RoutingPolicyAssociationDetailsList, location_name: "RoutingPolicyAssociationDetails", metadata: {"box" => true}))
    CoreNetworkChangeEventValues.struct_class = Types::CoreNetworkChangeEventValues

    CoreNetworkChangeList.member = Shapes::ShapeRef.new(shape: CoreNetworkChange)

    CoreNetworkChangeValues.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    CoreNetworkChangeValues.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    CoreNetworkChangeValues.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "EdgeLocations"))
    CoreNetworkChangeValues.add_member(:asn, Shapes::ShapeRef.new(shape: Long, location_name: "Asn"))
    CoreNetworkChangeValues.add_member(:cidr, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Cidr"))
    CoreNetworkChangeValues.add_member(:destination_identifier, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "DestinationIdentifier"))
    CoreNetworkChangeValues.add_member(:inside_cidr_blocks, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "InsideCidrBlocks"))
    CoreNetworkChangeValues.add_member(:shared_segments, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SharedSegments"))
    CoreNetworkChangeValues.add_member(:service_insertion_actions, Shapes::ShapeRef.new(shape: ServiceInsertionActionList, location_name: "ServiceInsertionActions"))
    CoreNetworkChangeValues.add_member(:vpn_ecmp_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "VpnEcmpSupport"))
    CoreNetworkChangeValues.add_member(:dns_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "DnsSupport"))
    CoreNetworkChangeValues.add_member(:security_group_referencing_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "SecurityGroupReferencingSupport"))
    CoreNetworkChangeValues.add_member(:routing_policy_direction, Shapes::ShapeRef.new(shape: RoutingPolicyDirection, location_name: "RoutingPolicyDirection", metadata: {"box" => true}))
    CoreNetworkChangeValues.add_member(:routing_policy, Shapes::ShapeRef.new(shape: CoreNetworkPolicyDocument, location_name: "RoutingPolicy", metadata: {"box" => true}))
    CoreNetworkChangeValues.add_member(:peer_edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "PeerEdgeLocations", metadata: {"box" => true}))
    CoreNetworkChangeValues.add_member(:attachment_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "AttachmentId", metadata: {"box" => true}))
    CoreNetworkChangeValues.add_member(:routing_policy_association_details, Shapes::ShapeRef.new(shape: RoutingPolicyAssociationDetailsList, location_name: "RoutingPolicyAssociationDetails", metadata: {"box" => true}))
    CoreNetworkChangeValues.add_member(:multipath_resilience, Shapes::ShapeRef.new(shape: MultipathResilienceChangeValues, location_name: "MultipathResilience", metadata: {"box" => true}))
    CoreNetworkChangeValues.struct_class = Types::CoreNetworkChangeValues

    CoreNetworkEdge.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    CoreNetworkEdge.add_member(:asn, Shapes::ShapeRef.new(shape: Long, location_name: "Asn"))
    CoreNetworkEdge.add_member(:inside_cidr_blocks, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "InsideCidrBlocks"))
    CoreNetworkEdge.struct_class = Types::CoreNetworkEdge

    CoreNetworkEdgeList.member = Shapes::ShapeRef.new(shape: CoreNetworkEdge)

    CoreNetworkNetworkFunctionGroup.add_member(:name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Name"))
    CoreNetworkNetworkFunctionGroup.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "EdgeLocations"))
    CoreNetworkNetworkFunctionGroup.add_member(:segments, Shapes::ShapeRef.new(shape: ServiceInsertionSegments, location_name: "Segments"))
    CoreNetworkNetworkFunctionGroup.struct_class = Types::CoreNetworkNetworkFunctionGroup

    CoreNetworkNetworkFunctionGroupIdentifier.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetworkNetworkFunctionGroupIdentifier.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    CoreNetworkNetworkFunctionGroupIdentifier.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    CoreNetworkNetworkFunctionGroupIdentifier.struct_class = Types::CoreNetworkNetworkFunctionGroupIdentifier

    CoreNetworkNetworkFunctionGroupList.member = Shapes::ShapeRef.new(shape: CoreNetworkNetworkFunctionGroup)

    CoreNetworkPolicy.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetworkPolicy.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, location_name: "PolicyVersionId"))
    CoreNetworkPolicy.add_member(:alias, Shapes::ShapeRef.new(shape: CoreNetworkPolicyAlias, location_name: "Alias"))
    CoreNetworkPolicy.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CoreNetworkPolicy.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    CoreNetworkPolicy.add_member(:change_set_state, Shapes::ShapeRef.new(shape: ChangeSetState, location_name: "ChangeSetState"))
    CoreNetworkPolicy.add_member(:policy_errors, Shapes::ShapeRef.new(shape: CoreNetworkPolicyErrorList, location_name: "PolicyErrors"))
    CoreNetworkPolicy.add_member(:policy_document, Shapes::ShapeRef.new(shape: CoreNetworkPolicyDocument, location_name: "PolicyDocument", metadata: {"jsonvalue" => true}))
    CoreNetworkPolicy.add_member(:dry_run_state, Shapes::ShapeRef.new(shape: DryRunState, location_name: "DryRunState"))
    CoreNetworkPolicy.add_member(:dry_run_updated_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "DryRunUpdatedAt"))
    CoreNetworkPolicy.add_member(:dry_run_failure_reason, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "DryRunFailureReason"))
    CoreNetworkPolicy.struct_class = Types::CoreNetworkPolicy

    CoreNetworkPolicyError.add_member(:error_code, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ErrorCode"))
    CoreNetworkPolicyError.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    CoreNetworkPolicyError.add_member(:path, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Path"))
    CoreNetworkPolicyError.struct_class = Types::CoreNetworkPolicyError

    CoreNetworkPolicyErrorList.member = Shapes::ShapeRef.new(shape: CoreNetworkPolicyError)

    CoreNetworkPolicyException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    CoreNetworkPolicyException.add_member(:errors, Shapes::ShapeRef.new(shape: CoreNetworkPolicyErrorList, location_name: "Errors"))
    CoreNetworkPolicyException.struct_class = Types::CoreNetworkPolicyException

    CoreNetworkPolicyVersion.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetworkPolicyVersion.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, location_name: "PolicyVersionId"))
    CoreNetworkPolicyVersion.add_member(:alias, Shapes::ShapeRef.new(shape: CoreNetworkPolicyAlias, location_name: "Alias"))
    CoreNetworkPolicyVersion.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CoreNetworkPolicyVersion.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    CoreNetworkPolicyVersion.add_member(:change_set_state, Shapes::ShapeRef.new(shape: ChangeSetState, location_name: "ChangeSetState"))
    CoreNetworkPolicyVersion.struct_class = Types::CoreNetworkPolicyVersion

    CoreNetworkPolicyVersionList.member = Shapes::ShapeRef.new(shape: CoreNetworkPolicyVersion)

    CoreNetworkRoutingInformation.add_member(:prefix, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Prefix"))
    CoreNetworkRoutingInformation.add_member(:next_hop, Shapes::ShapeRef.new(shape: RoutingInformationNextHop, location_name: "NextHop"))
    CoreNetworkRoutingInformation.add_member(:local_preference, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "LocalPreference"))
    CoreNetworkRoutingInformation.add_member(:med, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Med"))
    CoreNetworkRoutingInformation.add_member(:as_path, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "AsPath"))
    CoreNetworkRoutingInformation.add_member(:communities, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "Communities"))
    CoreNetworkRoutingInformation.struct_class = Types::CoreNetworkRoutingInformation

    CoreNetworkRoutingInformationList.member = Shapes::ShapeRef.new(shape: CoreNetworkRoutingInformation)

    CoreNetworkSegment.add_member(:name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Name"))
    CoreNetworkSegment.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "EdgeLocations"))
    CoreNetworkSegment.add_member(:shared_segments, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SharedSegments"))
    CoreNetworkSegment.struct_class = Types::CoreNetworkSegment

    CoreNetworkSegmentEdgeIdentifier.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetworkSegmentEdgeIdentifier.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    CoreNetworkSegmentEdgeIdentifier.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    CoreNetworkSegmentEdgeIdentifier.struct_class = Types::CoreNetworkSegmentEdgeIdentifier

    CoreNetworkSegmentList.member = Shapes::ShapeRef.new(shape: CoreNetworkSegment)

    CoreNetworkSummary.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CoreNetworkSummary.add_member(:core_network_arn, Shapes::ShapeRef.new(shape: CoreNetworkArn, location_name: "CoreNetworkArn"))
    CoreNetworkSummary.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    CoreNetworkSummary.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "OwnerAccountId"))
    CoreNetworkSummary.add_member(:state, Shapes::ShapeRef.new(shape: CoreNetworkState, location_name: "State"))
    CoreNetworkSummary.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CoreNetworkSummary.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CoreNetworkSummary.struct_class = Types::CoreNetworkSummary

    CoreNetworkSummaryList.member = Shapes::ShapeRef.new(shape: CoreNetworkSummary)

    CreateConnectAttachmentRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateConnectAttachmentRequest.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, required: true, location_name: "EdgeLocation"))
    CreateConnectAttachmentRequest.add_member(:transport_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location_name: "TransportAttachmentId"))
    CreateConnectAttachmentRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    CreateConnectAttachmentRequest.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportValue, location_name: "NatGatewaySupport"))
    CreateConnectAttachmentRequest.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleRequestList, location_name: "NatGatewayRules"))
    CreateConnectAttachmentRequest.add_member(:options, Shapes::ShapeRef.new(shape: ConnectAttachmentOptions, required: true, location_name: "Options"))
    CreateConnectAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateConnectAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateConnectAttachmentRequest.struct_class = Types::CreateConnectAttachmentRequest

    CreateConnectAttachmentResponse.add_member(:connect_attachment, Shapes::ShapeRef.new(shape: ConnectAttachment, location_name: "ConnectAttachment"))
    CreateConnectAttachmentResponse.struct_class = Types::CreateConnectAttachmentResponse

    CreateConnectPeerRequest.add_member(:connect_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location_name: "ConnectAttachmentId"))
    CreateConnectPeerRequest.add_member(:core_network_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "CoreNetworkAddress"))
    CreateConnectPeerRequest.add_member(:peer_address, Shapes::ShapeRef.new(shape: IPAddress, required: true, location_name: "PeerAddress"))
    CreateConnectPeerRequest.add_member(:bgp_options, Shapes::ShapeRef.new(shape: BgpOptions, location_name: "BgpOptions"))
    CreateConnectPeerRequest.add_member(:inside_cidr_blocks, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "InsideCidrBlocks"))
    CreateConnectPeerRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateConnectPeerRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateConnectPeerRequest.add_member(:subnet_arn, Shapes::ShapeRef.new(shape: SubnetArn, location_name: "SubnetArn"))
    CreateConnectPeerRequest.struct_class = Types::CreateConnectPeerRequest

    CreateConnectPeerResponse.add_member(:connect_peer, Shapes::ShapeRef.new(shape: ConnectPeer, location_name: "ConnectPeer"))
    CreateConnectPeerResponse.struct_class = Types::CreateConnectPeerResponse

    CreateConnectionRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    CreateConnectionRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "DeviceId"))
    CreateConnectionRequest.add_member(:connected_device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location_name: "ConnectedDeviceId"))
    CreateConnectionRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    CreateConnectionRequest.add_member(:connected_link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "ConnectedLinkId"))
    CreateConnectionRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateConnectionRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateConnectionRequest.struct_class = Types::CreateConnectionRequest

    CreateConnectionResponse.add_member(:connection, Shapes::ShapeRef.new(shape: Connection, location_name: "Connection"))
    CreateConnectionResponse.struct_class = Types::CreateConnectionResponse

    CreateContextStoreRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    CreateContextStoreRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateContextStoreRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateContextStoreRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateContextStoreRequest.struct_class = Types::CreateContextStoreRequest

    CreateContextStoreResponse.add_member(:context_store, Shapes::ShapeRef.new(shape: ContextStore, location_name: "ContextStore"))
    CreateContextStoreResponse.struct_class = Types::CreateContextStoreResponse

    CreateCoreNetworkPrefixListAssociationRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateCoreNetworkPrefixListAssociationRequest.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, required: true, location_name: "PrefixListArn"))
    CreateCoreNetworkPrefixListAssociationRequest.add_member(:prefix_list_alias, Shapes::ShapeRef.new(shape: ConstrainedString, required: true, location_name: "PrefixListAlias"))
    CreateCoreNetworkPrefixListAssociationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateCoreNetworkPrefixListAssociationRequest.struct_class = Types::CreateCoreNetworkPrefixListAssociationRequest

    CreateCoreNetworkPrefixListAssociationResponse.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    CreateCoreNetworkPrefixListAssociationResponse.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, location_name: "PrefixListArn"))
    CreateCoreNetworkPrefixListAssociationResponse.add_member(:prefix_list_alias, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "PrefixListAlias"))
    CreateCoreNetworkPrefixListAssociationResponse.struct_class = Types::CreateCoreNetworkPrefixListAssociationResponse

    CreateCoreNetworkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location_name: "GlobalNetworkId"))
    CreateCoreNetworkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateCoreNetworkRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateCoreNetworkRequest.add_member(:policy_document, Shapes::ShapeRef.new(shape: CoreNetworkPolicyDocument, location_name: "PolicyDocument"))
    CreateCoreNetworkRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateCoreNetworkRequest.struct_class = Types::CreateCoreNetworkRequest

    CreateCoreNetworkResponse.add_member(:core_network, Shapes::ShapeRef.new(shape: CoreNetwork, location_name: "CoreNetwork"))
    CreateCoreNetworkResponse.struct_class = Types::CreateCoreNetworkResponse

    CreateDeviceRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    CreateDeviceRequest.add_member(:aws_location, Shapes::ShapeRef.new(shape: AWSLocation, location_name: "AWSLocation"))
    CreateDeviceRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateDeviceRequest.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    CreateDeviceRequest.add_member(:vendor, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Vendor"))
    CreateDeviceRequest.add_member(:model, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Model"))
    CreateDeviceRequest.add_member(:serial_number, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SerialNumber"))
    CreateDeviceRequest.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    CreateDeviceRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location_name: "SiteId"))
    CreateDeviceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateDeviceRequest.struct_class = Types::CreateDeviceRequest

    CreateDeviceResponse.add_member(:device, Shapes::ShapeRef.new(shape: Device, location_name: "Device"))
    CreateDeviceResponse.struct_class = Types::CreateDeviceResponse

    CreateDirectConnectGatewayAttachmentRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:direct_connect_gateway_arn, Shapes::ShapeRef.new(shape: DirectConnectGatewayArn, required: true, location_name: "DirectConnectGatewayArn"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, required: true, location_name: "EdgeLocations"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportValue, location_name: "NatGatewaySupport"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleRequestList, location_name: "NatGatewayRules"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateDirectConnectGatewayAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateDirectConnectGatewayAttachmentRequest.struct_class = Types::CreateDirectConnectGatewayAttachmentRequest

    CreateDirectConnectGatewayAttachmentResponse.add_member(:direct_connect_gateway_attachment, Shapes::ShapeRef.new(shape: DirectConnectGatewayAttachment, location_name: "DirectConnectGatewayAttachment"))
    CreateDirectConnectGatewayAttachmentResponse.struct_class = Types::CreateDirectConnectGatewayAttachmentResponse

    CreateGlobalNetworkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateGlobalNetworkRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateGlobalNetworkRequest.struct_class = Types::CreateGlobalNetworkRequest

    CreateGlobalNetworkResponse.add_member(:global_network, Shapes::ShapeRef.new(shape: GlobalNetwork, location_name: "GlobalNetwork"))
    CreateGlobalNetworkResponse.struct_class = Types::CreateGlobalNetworkResponse

    CreateLinkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    CreateLinkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateLinkRequest.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    CreateLinkRequest.add_member(:bandwidth, Shapes::ShapeRef.new(shape: Bandwidth, required: true, location_name: "Bandwidth"))
    CreateLinkRequest.add_member(:provider, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Provider"))
    CreateLinkRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, required: true, location_name: "SiteId"))
    CreateLinkRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateLinkRequest.struct_class = Types::CreateLinkRequest

    CreateLinkResponse.add_member(:link, Shapes::ShapeRef.new(shape: Link, location_name: "Link"))
    CreateLinkResponse.struct_class = Types::CreateLinkResponse

    CreateNetworkScopeRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "Name"))
    CreateNetworkScopeRequest.add_member(:access_mode, Shapes::ShapeRef.new(shape: NetworkScopeAccessMode, required: true, location_name: "AccessMode"))
    CreateNetworkScopeRequest.add_member(:network_scope_regions, Shapes::ShapeRef.new(shape: NetworkScopeRegionList, required: true, location_name: "NetworkScopeRegions"))
    CreateNetworkScopeRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateNetworkScopeRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateNetworkScopeRequest.struct_class = Types::CreateNetworkScopeRequest

    CreateNetworkScopeResponse.add_member(:network_scope, Shapes::ShapeRef.new(shape: NetworkScope, required: true, location_name: "NetworkScope"))
    CreateNetworkScopeResponse.struct_class = Types::CreateNetworkScopeResponse

    CreateSiteRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    CreateSiteRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateSiteRequest.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    CreateSiteRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateSiteRequest.struct_class = Types::CreateSiteRequest

    CreateSiteResponse.add_member(:site, Shapes::ShapeRef.new(shape: Site, location_name: "Site"))
    CreateSiteResponse.struct_class = Types::CreateSiteResponse

    CreateSiteToSiteVpnAttachmentRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:vpn_connection_arn, Shapes::ShapeRef.new(shape: VpnConnectionArn, required: true, location_name: "VpnConnectionArn"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportValue, location_name: "NatGatewaySupport"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleRequestList, location_name: "NatGatewayRules"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateSiteToSiteVpnAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateSiteToSiteVpnAttachmentRequest.struct_class = Types::CreateSiteToSiteVpnAttachmentRequest

    CreateSiteToSiteVpnAttachmentResponse.add_member(:site_to_site_vpn_attachment, Shapes::ShapeRef.new(shape: SiteToSiteVpnAttachment, location_name: "SiteToSiteVpnAttachment"))
    CreateSiteToSiteVpnAttachmentResponse.struct_class = Types::CreateSiteToSiteVpnAttachmentResponse

    CreateSseConnectAttachmentRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateSseConnectAttachmentRequest.add_member(:sse_connect_arn, Shapes::ShapeRef.new(shape: SseConnectArn, required: true, location_name: "SseConnectArn"))
    CreateSseConnectAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateSseConnectAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateSseConnectAttachmentRequest.struct_class = Types::CreateSseConnectAttachmentRequest

    CreateSseConnectAttachmentResponse.add_member(:sse_connect_attachment, Shapes::ShapeRef.new(shape: SseConnectAttachment, location_name: "SseConnectAttachment"))
    CreateSseConnectAttachmentResponse.struct_class = Types::CreateSseConnectAttachmentResponse

    CreateSseConnectRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    CreateSseConnectRequest.add_member(:sse_regions, Shapes::ShapeRef.new(shape: SseRegionNameList, required: true, location_name: "SseRegions"))
    CreateSseConnectRequest.add_member(:sse_vendor, Shapes::ShapeRef.new(shape: SseVendor, required: true, location_name: "SseVendor"))
    CreateSseConnectRequest.add_member(:sse_license_model, Shapes::ShapeRef.new(shape: SseLicenseModel, location_name: "SseLicenseModel"))
    CreateSseConnectRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location_name: "DryRun", metadata: {"box" => true}))
    CreateSseConnectRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateSseConnectRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateSseConnectRequest.struct_class = Types::CreateSseConnectRequest

    CreateSseConnectResponse.add_member(:sse_connect, Shapes::ShapeRef.new(shape: SseConnect, location_name: "SseConnect"))
    CreateSseConnectResponse.struct_class = Types::CreateSseConnectResponse

    CreateSseConnectTransitGatewayAttachmentRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, required: true, location_name: "SseConnectId"))
    CreateSseConnectTransitGatewayAttachmentRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location_name: "TransitGatewayArn"))
    CreateSseConnectTransitGatewayAttachmentRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location_name: "DryRun", metadata: {"box" => true}))
    CreateSseConnectTransitGatewayAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateSseConnectTransitGatewayAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateSseConnectTransitGatewayAttachmentRequest.struct_class = Types::CreateSseConnectTransitGatewayAttachmentRequest

    CreateSseConnectTransitGatewayAttachmentResponse.add_member(:sse_connect_transit_gateway_attachment, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachment, location_name: "SseConnectTransitGatewayAttachment"))
    CreateSseConnectTransitGatewayAttachmentResponse.struct_class = Types::CreateSseConnectTransitGatewayAttachmentResponse

    CreateTransitGatewayPeeringRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateTransitGatewayPeeringRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location_name: "TransitGatewayArn"))
    CreateTransitGatewayPeeringRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateTransitGatewayPeeringRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateTransitGatewayPeeringRequest.struct_class = Types::CreateTransitGatewayPeeringRequest

    CreateTransitGatewayPeeringResponse.add_member(:transit_gateway_peering, Shapes::ShapeRef.new(shape: TransitGatewayPeering, location_name: "TransitGatewayPeering"))
    CreateTransitGatewayPeeringResponse.struct_class = Types::CreateTransitGatewayPeeringResponse

    CreateTransitGatewayRouteTableAttachmentRequest.add_member(:peering_id, Shapes::ShapeRef.new(shape: PeeringId, required: true, location_name: "PeeringId"))
    CreateTransitGatewayRouteTableAttachmentRequest.add_member(:transit_gateway_route_table_arn, Shapes::ShapeRef.new(shape: TransitGatewayRouteTableArn, required: true, location_name: "TransitGatewayRouteTableArn"))
    CreateTransitGatewayRouteTableAttachmentRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    CreateTransitGatewayRouteTableAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateTransitGatewayRouteTableAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateTransitGatewayRouteTableAttachmentRequest.struct_class = Types::CreateTransitGatewayRouteTableAttachmentRequest

    CreateTransitGatewayRouteTableAttachmentResponse.add_member(:transit_gateway_route_table_attachment, Shapes::ShapeRef.new(shape: TransitGatewayRouteTableAttachment, location_name: "TransitGatewayRouteTableAttachment"))
    CreateTransitGatewayRouteTableAttachmentResponse.struct_class = Types::CreateTransitGatewayRouteTableAttachmentResponse

    CreateVpcAttachmentRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    CreateVpcAttachmentRequest.add_member(:vpc_arn, Shapes::ShapeRef.new(shape: VpcArn, required: true, location_name: "VpcArn"))
    CreateVpcAttachmentRequest.add_member(:subnet_arns, Shapes::ShapeRef.new(shape: SubnetArnList, required: true, location_name: "SubnetArns"))
    CreateVpcAttachmentRequest.add_member(:options, Shapes::ShapeRef.new(shape: VpcOptions, location_name: "Options"))
    CreateVpcAttachmentRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    CreateVpcAttachmentRequest.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportValue, location_name: "NatGatewaySupport"))
    CreateVpcAttachmentRequest.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleRequestList, location_name: "NatGatewayRules"))
    CreateVpcAttachmentRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    CreateVpcAttachmentRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    CreateVpcAttachmentRequest.struct_class = Types::CreateVpcAttachmentRequest

    CreateVpcAttachmentResponse.add_member(:vpc_attachment, Shapes::ShapeRef.new(shape: VpcAttachment, location_name: "VpcAttachment"))
    CreateVpcAttachmentResponse.struct_class = Types::CreateVpcAttachmentResponse

    CustomerGatewayArnList.member = Shapes::ShapeRef.new(shape: CustomerGatewayArn)

    CustomerGatewayAssociation.add_member(:customer_gateway_arn, Shapes::ShapeRef.new(shape: CustomerGatewayArn, location_name: "CustomerGatewayArn"))
    CustomerGatewayAssociation.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    CustomerGatewayAssociation.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    CustomerGatewayAssociation.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    CustomerGatewayAssociation.add_member(:state, Shapes::ShapeRef.new(shape: CustomerGatewayAssociationState, location_name: "State"))
    CustomerGatewayAssociation.struct_class = Types::CustomerGatewayAssociation

    CustomerGatewayAssociationList.member = Shapes::ShapeRef.new(shape: CustomerGatewayAssociation)

    DeleteAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    DeleteAttachmentRequest.struct_class = Types::DeleteAttachmentRequest

    DeleteAttachmentResponse.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    DeleteAttachmentResponse.struct_class = Types::DeleteAttachmentResponse

    DeleteConnectPeerRequest.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, required: true, location: "uri", location_name: "connectPeerId"))
    DeleteConnectPeerRequest.struct_class = Types::DeleteConnectPeerRequest

    DeleteConnectPeerResponse.add_member(:connect_peer, Shapes::ShapeRef.new(shape: ConnectPeer, location_name: "ConnectPeer"))
    DeleteConnectPeerResponse.struct_class = Types::DeleteConnectPeerResponse

    DeleteConnectionRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeleteConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location: "uri", location_name: "connectionId"))
    DeleteConnectionRequest.struct_class = Types::DeleteConnectionRequest

    DeleteConnectionResponse.add_member(:connection, Shapes::ShapeRef.new(shape: Connection, location_name: "Connection"))
    DeleteConnectionResponse.struct_class = Types::DeleteConnectionResponse

    DeleteContextStoreRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    DeleteContextStoreRequest.struct_class = Types::DeleteContextStoreRequest

    DeleteContextStoreResponse.add_member(:context_store, Shapes::ShapeRef.new(shape: ContextStore, location_name: "ContextStore"))
    DeleteContextStoreResponse.struct_class = Types::DeleteContextStoreResponse

    DeleteCoreNetworkPolicyVersionRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    DeleteCoreNetworkPolicyVersionRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    DeleteCoreNetworkPolicyVersionRequest.struct_class = Types::DeleteCoreNetworkPolicyVersionRequest

    DeleteCoreNetworkPolicyVersionResponse.add_member(:core_network_policy, Shapes::ShapeRef.new(shape: CoreNetworkPolicy, location_name: "CoreNetworkPolicy"))
    DeleteCoreNetworkPolicyVersionResponse.struct_class = Types::DeleteCoreNetworkPolicyVersionResponse

    DeleteCoreNetworkPrefixListAssociationRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    DeleteCoreNetworkPrefixListAssociationRequest.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, required: true, location: "uri", location_name: "prefixListArn"))
    DeleteCoreNetworkPrefixListAssociationRequest.struct_class = Types::DeleteCoreNetworkPrefixListAssociationRequest

    DeleteCoreNetworkPrefixListAssociationResponse.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    DeleteCoreNetworkPrefixListAssociationResponse.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, location_name: "PrefixListArn"))
    DeleteCoreNetworkPrefixListAssociationResponse.struct_class = Types::DeleteCoreNetworkPrefixListAssociationResponse

    DeleteCoreNetworkRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    DeleteCoreNetworkRequest.struct_class = Types::DeleteCoreNetworkRequest

    DeleteCoreNetworkResponse.add_member(:core_network, Shapes::ShapeRef.new(shape: CoreNetwork, location_name: "CoreNetwork"))
    DeleteCoreNetworkResponse.struct_class = Types::DeleteCoreNetworkResponse

    DeleteDeviceRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeleteDeviceRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location: "uri", location_name: "deviceId"))
    DeleteDeviceRequest.struct_class = Types::DeleteDeviceRequest

    DeleteDeviceResponse.add_member(:device, Shapes::ShapeRef.new(shape: Device, location_name: "Device"))
    DeleteDeviceResponse.struct_class = Types::DeleteDeviceResponse

    DeleteGlobalNetworkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeleteGlobalNetworkRequest.struct_class = Types::DeleteGlobalNetworkRequest

    DeleteGlobalNetworkResponse.add_member(:global_network, Shapes::ShapeRef.new(shape: GlobalNetwork, location_name: "GlobalNetwork"))
    DeleteGlobalNetworkResponse.struct_class = Types::DeleteGlobalNetworkResponse

    DeleteLinkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeleteLinkRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, required: true, location: "uri", location_name: "linkId"))
    DeleteLinkRequest.struct_class = Types::DeleteLinkRequest

    DeleteLinkResponse.add_member(:link, Shapes::ShapeRef.new(shape: Link, location_name: "Link"))
    DeleteLinkResponse.struct_class = Types::DeleteLinkResponse

    DeleteNetworkScopeRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    DeleteNetworkScopeRequest.struct_class = Types::DeleteNetworkScopeRequest

    DeleteNetworkScopeResponse.add_member(:network_scope, Shapes::ShapeRef.new(shape: NetworkScope, required: true, location_name: "NetworkScope"))
    DeleteNetworkScopeResponse.struct_class = Types::DeleteNetworkScopeResponse

    DeletePeeringRequest.add_member(:peering_id, Shapes::ShapeRef.new(shape: PeeringId, required: true, location: "uri", location_name: "peeringId"))
    DeletePeeringRequest.struct_class = Types::DeletePeeringRequest

    DeletePeeringResponse.add_member(:peering, Shapes::ShapeRef.new(shape: Peering, location_name: "Peering"))
    DeletePeeringResponse.struct_class = Types::DeletePeeringResponse

    DeleteResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    DeleteResourcePolicyRequest.struct_class = Types::DeleteResourcePolicyRequest

    DeleteResourcePolicyResponse.struct_class = Types::DeleteResourcePolicyResponse

    DeleteSiteRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeleteSiteRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, required: true, location: "uri", location_name: "siteId"))
    DeleteSiteRequest.struct_class = Types::DeleteSiteRequest

    DeleteSiteResponse.add_member(:site, Shapes::ShapeRef.new(shape: Site, location_name: "Site"))
    DeleteSiteResponse.struct_class = Types::DeleteSiteResponse

    DeleteSseConnectRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, required: true, location: "uri", location_name: "SseConnectId"))
    DeleteSseConnectRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location: "querystring", location_name: "dryRun", metadata: {"box" => true}))
    DeleteSseConnectRequest.struct_class = Types::DeleteSseConnectRequest

    DeleteSseConnectResponse.add_member(:sse_connect, Shapes::ShapeRef.new(shape: SseConnect, location_name: "SseConnect"))
    DeleteSseConnectResponse.struct_class = Types::DeleteSseConnectResponse

    DeleteSseConnectTransitGatewayAttachmentRequest.add_member(:sse_connect_transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentId, required: true, location: "uri", location_name: "SseConnectTransitGatewayAttachmentId"))
    DeleteSseConnectTransitGatewayAttachmentRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location: "querystring", location_name: "dryRun", metadata: {"box" => true}))
    DeleteSseConnectTransitGatewayAttachmentRequest.struct_class = Types::DeleteSseConnectTransitGatewayAttachmentRequest

    DeleteSseConnectTransitGatewayAttachmentResponse.add_member(:sse_connect_transit_gateway_attachment, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachment, location_name: "SseConnectTransitGatewayAttachment"))
    DeleteSseConnectTransitGatewayAttachmentResponse.struct_class = Types::DeleteSseConnectTransitGatewayAttachmentResponse

    DeregisterTransitGatewayRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DeregisterTransitGatewayRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location: "uri", location_name: "transitGatewayArn"))
    DeregisterTransitGatewayRequest.struct_class = Types::DeregisterTransitGatewayRequest

    DeregisterTransitGatewayResponse.add_member(:transit_gateway_registration, Shapes::ShapeRef.new(shape: TransitGatewayRegistration, location_name: "TransitGatewayRegistration"))
    DeregisterTransitGatewayResponse.struct_class = Types::DeregisterTransitGatewayResponse

    DescribeGlobalNetworksRequest.add_member(:global_network_ids, Shapes::ShapeRef.new(shape: GlobalNetworkIdList, location: "querystring", location_name: "globalNetworkIds"))
    DescribeGlobalNetworksRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    DescribeGlobalNetworksRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    DescribeGlobalNetworksRequest.struct_class = Types::DescribeGlobalNetworksRequest

    DescribeGlobalNetworksResponse.add_member(:global_networks, Shapes::ShapeRef.new(shape: GlobalNetworkList, location_name: "GlobalNetworks"))
    DescribeGlobalNetworksResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    DescribeGlobalNetworksResponse.struct_class = Types::DescribeGlobalNetworksResponse

    Device.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    Device.add_member(:device_arn, Shapes::ShapeRef.new(shape: DeviceArn, location_name: "DeviceArn"))
    Device.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    Device.add_member(:aws_location, Shapes::ShapeRef.new(shape: AWSLocation, location_name: "AWSLocation"))
    Device.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    Device.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    Device.add_member(:vendor, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Vendor"))
    Device.add_member(:model, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Model"))
    Device.add_member(:serial_number, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SerialNumber"))
    Device.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    Device.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location_name: "SiteId"))
    Device.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Device.add_member(:state, Shapes::ShapeRef.new(shape: DeviceState, location_name: "State"))
    Device.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Device.struct_class = Types::Device

    DeviceIdList.member = Shapes::ShapeRef.new(shape: DeviceId)

    DeviceList.member = Shapes::ShapeRef.new(shape: Device)

    DirectConnectGatewayAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    DirectConnectGatewayAttachment.add_member(:direct_connect_gateway_arn, Shapes::ShapeRef.new(shape: DirectConnectGatewayArn, location_name: "DirectConnectGatewayArn"))
    DirectConnectGatewayAttachment.struct_class = Types::DirectConnectGatewayAttachment

    DisassociateConnectPeerRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DisassociateConnectPeerRequest.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, required: true, location: "uri", location_name: "connectPeerId"))
    DisassociateConnectPeerRequest.struct_class = Types::DisassociateConnectPeerRequest

    DisassociateConnectPeerResponse.add_member(:connect_peer_association, Shapes::ShapeRef.new(shape: ConnectPeerAssociation, location_name: "ConnectPeerAssociation"))
    DisassociateConnectPeerResponse.struct_class = Types::DisassociateConnectPeerResponse

    DisassociateContextStoreRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    DisassociateContextStoreRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location: "uri", location_name: "transitGatewayArn"))
    DisassociateContextStoreRequest.struct_class = Types::DisassociateContextStoreRequest

    DisassociateContextStoreResponse.add_member(:context_store_association, Shapes::ShapeRef.new(shape: ContextStoreAssociation, location_name: "ContextStoreAssociation"))
    DisassociateContextStoreResponse.struct_class = Types::DisassociateContextStoreResponse

    DisassociateCustomerGatewayRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DisassociateCustomerGatewayRequest.add_member(:customer_gateway_arn, Shapes::ShapeRef.new(shape: CustomerGatewayArn, required: true, location: "uri", location_name: "customerGatewayArn"))
    DisassociateCustomerGatewayRequest.struct_class = Types::DisassociateCustomerGatewayRequest

    DisassociateCustomerGatewayResponse.add_member(:customer_gateway_association, Shapes::ShapeRef.new(shape: CustomerGatewayAssociation, location_name: "CustomerGatewayAssociation"))
    DisassociateCustomerGatewayResponse.struct_class = Types::DisassociateCustomerGatewayResponse

    DisassociateLinkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DisassociateLinkRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location: "querystring", location_name: "deviceId"))
    DisassociateLinkRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, required: true, location: "querystring", location_name: "linkId"))
    DisassociateLinkRequest.struct_class = Types::DisassociateLinkRequest

    DisassociateLinkResponse.add_member(:link_association, Shapes::ShapeRef.new(shape: LinkAssociation, location_name: "LinkAssociation"))
    DisassociateLinkResponse.struct_class = Types::DisassociateLinkResponse

    DisassociateNetworkScopePrincipalRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    DisassociateNetworkScopePrincipalRequest.add_member(:principal, Shapes::ShapeRef.new(shape: Principal, required: true, location: "uri", location_name: "principal"))
    DisassociateNetworkScopePrincipalRequest.struct_class = Types::DisassociateNetworkScopePrincipalRequest

    DisassociateNetworkScopePrincipalResponse.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location_name: "NetworkScopeId"))
    DisassociateNetworkScopePrincipalResponse.add_member(:principal, Shapes::ShapeRef.new(shape: Principal, required: true, location_name: "Principal"))
    DisassociateNetworkScopePrincipalResponse.add_member(:state, Shapes::ShapeRef.new(shape: NetworkScopePrincipalState, required: true, location_name: "State"))
    DisassociateNetworkScopePrincipalResponse.add_member(:state_reason, Shapes::ShapeRef.new(shape: NetworkScopePrincipalStateReason, location_name: "StateReason"))
    DisassociateNetworkScopePrincipalResponse.struct_class = Types::DisassociateNetworkScopePrincipalResponse

    DisassociateTransitGatewayConnectPeerRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    DisassociateTransitGatewayConnectPeerRequest.add_member(:transit_gateway_connect_peer_arn, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerArn, required: true, location: "uri", location_name: "transitGatewayConnectPeerArn"))
    DisassociateTransitGatewayConnectPeerRequest.struct_class = Types::DisassociateTransitGatewayConnectPeerRequest

    DisassociateTransitGatewayConnectPeerResponse.add_member(:transit_gateway_connect_peer_association, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerAssociation, location_name: "TransitGatewayConnectPeerAssociation"))
    DisassociateTransitGatewayConnectPeerResponse.struct_class = Types::DisassociateTransitGatewayConnectPeerResponse

    DryRunFilterMap.key = Shapes::ShapeRef.new(shape: FilterName)
    DryRunFilterMap.value = Shapes::ShapeRef.new(shape: DryRunFilterValues)

    DryRunFilterValues.member = Shapes::ShapeRef.new(shape: FilterValue)

    DryRunOperation.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    DryRunOperation.struct_class = Types::DryRunOperation

    DryRunRouteChangeStateList.member = Shapes::ShapeRef.new(shape: DryRunChangeState)

    DryRunRouteFilterList.member = Shapes::ShapeRef.new(shape: ConstrainedString)

    DryRunRouteStateList.member = Shapes::ShapeRef.new(shape: RouteState)

    DryRunRouteTypeList.member = Shapes::ShapeRef.new(shape: RouteType)

    EdgeOverride.add_member(:edge_sets, Shapes::ShapeRef.new(shape: EdgeSetList, location_name: "EdgeSets"))
    EdgeOverride.add_member(:use_edge, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "UseEdge"))
    EdgeOverride.struct_class = Types::EdgeOverride

    EdgeSet.member = Shapes::ShapeRef.new(shape: ConstrainedString)

    EdgeSetList.member = Shapes::ShapeRef.new(shape: EdgeSet)

    ExceptionContextMap.key = Shapes::ShapeRef.new(shape: ExceptionContextKey)
    ExceptionContextMap.value = Shapes::ShapeRef.new(shape: ExceptionContextValue)

    ExecuteCoreNetworkChangeSetRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ExecuteCoreNetworkChangeSetRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    ExecuteCoreNetworkChangeSetRequest.struct_class = Types::ExecuteCoreNetworkChangeSetRequest

    ExecuteCoreNetworkChangeSetResponse.struct_class = Types::ExecuteCoreNetworkChangeSetResponse

    ExternalRegionCodeList.member = Shapes::ShapeRef.new(shape: ExternalRegionCode)

    FilterMap.key = Shapes::ShapeRef.new(shape: FilterName)
    FilterMap.value = Shapes::ShapeRef.new(shape: FilterValues)

    FilterValues.member = Shapes::ShapeRef.new(shape: FilterValue)

    GetConnectAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetConnectAttachmentRequest.struct_class = Types::GetConnectAttachmentRequest

    GetConnectAttachmentResponse.add_member(:connect_attachment, Shapes::ShapeRef.new(shape: ConnectAttachment, location_name: "ConnectAttachment"))
    GetConnectAttachmentResponse.struct_class = Types::GetConnectAttachmentResponse

    GetConnectPeerAssociationsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetConnectPeerAssociationsRequest.add_member(:connect_peer_ids, Shapes::ShapeRef.new(shape: ConnectPeerIdList, location: "querystring", location_name: "connectPeerIds"))
    GetConnectPeerAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetConnectPeerAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetConnectPeerAssociationsRequest.struct_class = Types::GetConnectPeerAssociationsRequest

    GetConnectPeerAssociationsResponse.add_member(:connect_peer_associations, Shapes::ShapeRef.new(shape: ConnectPeerAssociationList, location_name: "ConnectPeerAssociations"))
    GetConnectPeerAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetConnectPeerAssociationsResponse.struct_class = Types::GetConnectPeerAssociationsResponse

    GetConnectPeerRequest.add_member(:connect_peer_id, Shapes::ShapeRef.new(shape: ConnectPeerId, required: true, location: "uri", location_name: "connectPeerId"))
    GetConnectPeerRequest.struct_class = Types::GetConnectPeerRequest

    GetConnectPeerResponse.add_member(:connect_peer, Shapes::ShapeRef.new(shape: ConnectPeer, location_name: "ConnectPeer"))
    GetConnectPeerResponse.struct_class = Types::GetConnectPeerResponse

    GetConnectionsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetConnectionsRequest.add_member(:connection_ids, Shapes::ShapeRef.new(shape: ConnectionIdList, location: "querystring", location_name: "connectionIds"))
    GetConnectionsRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location: "querystring", location_name: "deviceId"))
    GetConnectionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetConnectionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetConnectionsRequest.struct_class = Types::GetConnectionsRequest

    GetConnectionsResponse.add_member(:connections, Shapes::ShapeRef.new(shape: ConnectionList, location_name: "Connections"))
    GetConnectionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetConnectionsResponse.struct_class = Types::GetConnectionsResponse

    GetContextStoreAssociationRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    GetContextStoreAssociationRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location: "uri", location_name: "transitGatewayArn"))
    GetContextStoreAssociationRequest.struct_class = Types::GetContextStoreAssociationRequest

    GetContextStoreAssociationResponse.add_member(:context_store_association, Shapes::ShapeRef.new(shape: ContextStoreAssociation, location_name: "ContextStoreAssociation"))
    GetContextStoreAssociationResponse.struct_class = Types::GetContextStoreAssociationResponse

    GetContextStoreRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    GetContextStoreRequest.struct_class = Types::GetContextStoreRequest

    GetContextStoreResponse.add_member(:context_store, Shapes::ShapeRef.new(shape: ContextStore, location_name: "ContextStore"))
    GetContextStoreResponse.struct_class = Types::GetContextStoreResponse

    GetContextVersionRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    GetContextVersionRequest.struct_class = Types::GetContextVersionRequest

    GetContextVersionResponse.add_member(:version_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "VersionId"))
    GetContextVersionResponse.struct_class = Types::GetContextVersionResponse

    GetCoreNetworkChangeEventsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    GetCoreNetworkChangeEventsRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    GetCoreNetworkChangeEventsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetCoreNetworkChangeEventsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetCoreNetworkChangeEventsRequest.struct_class = Types::GetCoreNetworkChangeEventsRequest

    GetCoreNetworkChangeEventsResponse.add_member(:core_network_change_events, Shapes::ShapeRef.new(shape: CoreNetworkChangeEventList, location_name: "CoreNetworkChangeEvents"))
    GetCoreNetworkChangeEventsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetCoreNetworkChangeEventsResponse.struct_class = Types::GetCoreNetworkChangeEventsResponse

    GetCoreNetworkChangeSetRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    GetCoreNetworkChangeSetRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    GetCoreNetworkChangeSetRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetCoreNetworkChangeSetRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetCoreNetworkChangeSetRequest.struct_class = Types::GetCoreNetworkChangeSetRequest

    GetCoreNetworkChangeSetResponse.add_member(:core_network_changes, Shapes::ShapeRef.new(shape: CoreNetworkChangeList, location_name: "CoreNetworkChanges"))
    GetCoreNetworkChangeSetResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetCoreNetworkChangeSetResponse.struct_class = Types::GetCoreNetworkChangeSetResponse

    GetCoreNetworkPolicyRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    GetCoreNetworkPolicyRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, location: "querystring", location_name: "policyVersionId"))
    GetCoreNetworkPolicyRequest.add_member(:alias, Shapes::ShapeRef.new(shape: CoreNetworkPolicyAlias, location: "querystring", location_name: "alias"))
    GetCoreNetworkPolicyRequest.struct_class = Types::GetCoreNetworkPolicyRequest

    GetCoreNetworkPolicyResponse.add_member(:core_network_policy, Shapes::ShapeRef.new(shape: CoreNetworkPolicy, location_name: "CoreNetworkPolicy"))
    GetCoreNetworkPolicyResponse.struct_class = Types::GetCoreNetworkPolicyResponse

    GetCoreNetworkRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    GetCoreNetworkRequest.struct_class = Types::GetCoreNetworkRequest

    GetCoreNetworkResponse.add_member(:core_network, Shapes::ShapeRef.new(shape: CoreNetwork, location_name: "CoreNetwork"))
    GetCoreNetworkResponse.struct_class = Types::GetCoreNetworkResponse

    GetCustomerGatewayAssociationsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetCustomerGatewayAssociationsRequest.add_member(:customer_gateway_arns, Shapes::ShapeRef.new(shape: CustomerGatewayArnList, location: "querystring", location_name: "customerGatewayArns"))
    GetCustomerGatewayAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetCustomerGatewayAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetCustomerGatewayAssociationsRequest.struct_class = Types::GetCustomerGatewayAssociationsRequest

    GetCustomerGatewayAssociationsResponse.add_member(:customer_gateway_associations, Shapes::ShapeRef.new(shape: CustomerGatewayAssociationList, location_name: "CustomerGatewayAssociations"))
    GetCustomerGatewayAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetCustomerGatewayAssociationsResponse.struct_class = Types::GetCustomerGatewayAssociationsResponse

    GetDevicesRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetDevicesRequest.add_member(:device_ids, Shapes::ShapeRef.new(shape: DeviceIdList, location: "querystring", location_name: "deviceIds"))
    GetDevicesRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location: "querystring", location_name: "siteId"))
    GetDevicesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetDevicesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetDevicesRequest.struct_class = Types::GetDevicesRequest

    GetDevicesResponse.add_member(:devices, Shapes::ShapeRef.new(shape: DeviceList, location_name: "Devices"))
    GetDevicesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetDevicesResponse.struct_class = Types::GetDevicesResponse

    GetDirectConnectGatewayAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetDirectConnectGatewayAttachmentRequest.struct_class = Types::GetDirectConnectGatewayAttachmentRequest

    GetDirectConnectGatewayAttachmentResponse.add_member(:direct_connect_gateway_attachment, Shapes::ShapeRef.new(shape: DirectConnectGatewayAttachment, location_name: "DirectConnectGatewayAttachment"))
    GetDirectConnectGatewayAttachmentResponse.struct_class = Types::GetDirectConnectGatewayAttachmentResponse

    GetLinkAssociationsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetLinkAssociationsRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location: "querystring", location_name: "deviceId"))
    GetLinkAssociationsRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location: "querystring", location_name: "linkId"))
    GetLinkAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetLinkAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetLinkAssociationsRequest.struct_class = Types::GetLinkAssociationsRequest

    GetLinkAssociationsResponse.add_member(:link_associations, Shapes::ShapeRef.new(shape: LinkAssociationList, location_name: "LinkAssociations"))
    GetLinkAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetLinkAssociationsResponse.struct_class = Types::GetLinkAssociationsResponse

    GetLinksRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetLinksRequest.add_member(:link_ids, Shapes::ShapeRef.new(shape: LinkIdList, location: "querystring", location_name: "linkIds"))
    GetLinksRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location: "querystring", location_name: "siteId"))
    GetLinksRequest.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "type"))
    GetLinksRequest.add_member(:provider, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "provider"))
    GetLinksRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetLinksRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetLinksRequest.struct_class = Types::GetLinksRequest

    GetLinksResponse.add_member(:links, Shapes::ShapeRef.new(shape: LinkList, location_name: "Links"))
    GetLinksResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetLinksResponse.struct_class = Types::GetLinksResponse

    GetNetworkResourceCountsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetNetworkResourceCountsRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "resourceType"))
    GetNetworkResourceCountsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetNetworkResourceCountsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetNetworkResourceCountsRequest.struct_class = Types::GetNetworkResourceCountsRequest

    GetNetworkResourceCountsResponse.add_member(:network_resource_counts, Shapes::ShapeRef.new(shape: NetworkResourceCountList, location_name: "NetworkResourceCounts"))
    GetNetworkResourceCountsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkResourceCountsResponse.struct_class = Types::GetNetworkResourceCountsResponse

    GetNetworkResourceRelationshipsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetNetworkResourceRelationshipsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    GetNetworkResourceRelationshipsRequest.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "registeredGatewayArn"))
    GetNetworkResourceRelationshipsRequest.add_member(:aws_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location: "querystring", location_name: "awsRegion"))
    GetNetworkResourceRelationshipsRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location: "querystring", location_name: "accountId"))
    GetNetworkResourceRelationshipsRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "resourceType"))
    GetNetworkResourceRelationshipsRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "resourceArn"))
    GetNetworkResourceRelationshipsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetNetworkResourceRelationshipsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetNetworkResourceRelationshipsRequest.struct_class = Types::GetNetworkResourceRelationshipsRequest

    GetNetworkResourceRelationshipsResponse.add_member(:relationships, Shapes::ShapeRef.new(shape: RelationshipList, location_name: "Relationships"))
    GetNetworkResourceRelationshipsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkResourceRelationshipsResponse.struct_class = Types::GetNetworkResourceRelationshipsResponse

    GetNetworkResourcesRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetNetworkResourcesRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    GetNetworkResourcesRequest.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "registeredGatewayArn"))
    GetNetworkResourcesRequest.add_member(:aws_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location: "querystring", location_name: "awsRegion"))
    GetNetworkResourcesRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location: "querystring", location_name: "accountId"))
    GetNetworkResourcesRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "resourceType"))
    GetNetworkResourcesRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "resourceArn"))
    GetNetworkResourcesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetNetworkResourcesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetNetworkResourcesRequest.struct_class = Types::GetNetworkResourcesRequest

    GetNetworkResourcesResponse.add_member(:network_resources, Shapes::ShapeRef.new(shape: NetworkResourceList, location_name: "NetworkResources"))
    GetNetworkResourcesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkResourcesResponse.struct_class = Types::GetNetworkResourcesResponse

    GetNetworkRoutesRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetNetworkRoutesRequest.add_member(:route_table_identifier, Shapes::ShapeRef.new(shape: RouteTableIdentifier, required: true, location_name: "RouteTableIdentifier"))
    GetNetworkRoutesRequest.add_member(:exact_cidr_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "ExactCidrMatches"))
    GetNetworkRoutesRequest.add_member(:longest_prefix_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "LongestPrefixMatches"))
    GetNetworkRoutesRequest.add_member(:subnet_of_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SubnetOfMatches"))
    GetNetworkRoutesRequest.add_member(:supernet_of_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SupernetOfMatches"))
    GetNetworkRoutesRequest.add_member(:prefix_list_ids, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "PrefixListIds"))
    GetNetworkRoutesRequest.add_member(:states, Shapes::ShapeRef.new(shape: RouteStateList, location_name: "States"))
    GetNetworkRoutesRequest.add_member(:types, Shapes::ShapeRef.new(shape: RouteTypeList, location_name: "Types"))
    GetNetworkRoutesRequest.add_member(:destination_filters, Shapes::ShapeRef.new(shape: FilterMap, location_name: "DestinationFilters"))
    GetNetworkRoutesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "MaxResults"))
    GetNetworkRoutesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkRoutesRequest.struct_class = Types::GetNetworkRoutesRequest

    GetNetworkRoutesResponse.add_member(:route_table_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "RouteTableArn"))
    GetNetworkRoutesResponse.add_member(:core_network_segment_edge, Shapes::ShapeRef.new(shape: CoreNetworkSegmentEdgeIdentifier, location_name: "CoreNetworkSegmentEdge"))
    GetNetworkRoutesResponse.add_member(:core_network_network_function_group, Shapes::ShapeRef.new(shape: CoreNetworkNetworkFunctionGroupIdentifier, location_name: "CoreNetworkNetworkFunctionGroup"))
    GetNetworkRoutesResponse.add_member(:route_table_type, Shapes::ShapeRef.new(shape: RouteTableType, location_name: "RouteTableType"))
    GetNetworkRoutesResponse.add_member(:route_table_timestamp, Shapes::ShapeRef.new(shape: DateTime, location_name: "RouteTableTimestamp"))
    GetNetworkRoutesResponse.add_member(:network_routes, Shapes::ShapeRef.new(shape: NetworkRouteList, location_name: "NetworkRoutes"))
    GetNetworkRoutesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkRoutesResponse.struct_class = Types::GetNetworkRoutesResponse

    GetNetworkScopeRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    GetNetworkScopeRequest.struct_class = Types::GetNetworkScopeRequest

    GetNetworkScopeResponse.add_member(:network_scope, Shapes::ShapeRef.new(shape: NetworkScope, required: true, location_name: "NetworkScope"))
    GetNetworkScopeResponse.struct_class = Types::GetNetworkScopeResponse

    GetNetworkTelemetryRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetNetworkTelemetryRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    GetNetworkTelemetryRequest.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "registeredGatewayArn"))
    GetNetworkTelemetryRequest.add_member(:aws_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location: "querystring", location_name: "awsRegion"))
    GetNetworkTelemetryRequest.add_member(:account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location: "querystring", location_name: "accountId"))
    GetNetworkTelemetryRequest.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location: "querystring", location_name: "resourceType"))
    GetNetworkTelemetryRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location: "querystring", location_name: "resourceArn"))
    GetNetworkTelemetryRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetNetworkTelemetryRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetNetworkTelemetryRequest.struct_class = Types::GetNetworkTelemetryRequest

    GetNetworkTelemetryResponse.add_member(:network_telemetry, Shapes::ShapeRef.new(shape: NetworkTelemetryList, location_name: "NetworkTelemetry"))
    GetNetworkTelemetryResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetNetworkTelemetryResponse.struct_class = Types::GetNetworkTelemetryResponse

    GetResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    GetResourcePolicyRequest.struct_class = Types::GetResourcePolicyRequest

    GetResourcePolicyResponse.add_member(:policy_document, Shapes::ShapeRef.new(shape: ResourcePolicyDocument, location_name: "PolicyDocument", metadata: {"jsonvalue" => true}))
    GetResourcePolicyResponse.struct_class = Types::GetResourcePolicyResponse

    GetRouteAnalysisRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetRouteAnalysisRequest.add_member(:route_analysis_id, Shapes::ShapeRef.new(shape: ConstrainedString, required: true, location: "uri", location_name: "routeAnalysisId"))
    GetRouteAnalysisRequest.struct_class = Types::GetRouteAnalysisRequest

    GetRouteAnalysisResponse.add_member(:route_analysis, Shapes::ShapeRef.new(shape: RouteAnalysis, location_name: "RouteAnalysis"))
    GetRouteAnalysisResponse.struct_class = Types::GetRouteAnalysisResponse

    GetSiteToSiteVpnAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetSiteToSiteVpnAttachmentRequest.struct_class = Types::GetSiteToSiteVpnAttachmentRequest

    GetSiteToSiteVpnAttachmentResponse.add_member(:site_to_site_vpn_attachment, Shapes::ShapeRef.new(shape: SiteToSiteVpnAttachment, location_name: "SiteToSiteVpnAttachment"))
    GetSiteToSiteVpnAttachmentResponse.struct_class = Types::GetSiteToSiteVpnAttachmentResponse

    GetSitesRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetSitesRequest.add_member(:site_ids, Shapes::ShapeRef.new(shape: SiteIdList, location: "querystring", location_name: "siteIds"))
    GetSitesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetSitesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetSitesRequest.struct_class = Types::GetSitesRequest

    GetSitesResponse.add_member(:sites, Shapes::ShapeRef.new(shape: SiteList, location_name: "Sites"))
    GetSitesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetSitesResponse.struct_class = Types::GetSitesResponse

    GetSseConnectAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetSseConnectAttachmentRequest.struct_class = Types::GetSseConnectAttachmentRequest

    GetSseConnectAttachmentResponse.add_member(:sse_connect_attachment, Shapes::ShapeRef.new(shape: SseConnectAttachment, location_name: "SseConnectAttachment"))
    GetSseConnectAttachmentResponse.struct_class = Types::GetSseConnectAttachmentResponse

    GetSseConnectRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, required: true, location: "uri", location_name: "SseConnectId"))
    GetSseConnectRequest.struct_class = Types::GetSseConnectRequest

    GetSseConnectResponse.add_member(:sse_connect, Shapes::ShapeRef.new(shape: SseConnect, location_name: "SseConnect"))
    GetSseConnectResponse.struct_class = Types::GetSseConnectResponse

    GetSseConnectRoutesRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, required: true, location: "uri", location_name: "SseConnectId"))
    GetSseConnectRoutesRequest.add_member(:region_name, Shapes::ShapeRef.new(shape: ExternalRegionCode, required: true, location_name: "RegionName"))
    GetSseConnectRoutesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "MaxResults"))
    GetSseConnectRoutesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetSseConnectRoutesRequest.add_member(:destination_filters, Shapes::ShapeRef.new(shape: SseConnectRouteDestinationFilterMap, location_name: "DestinationFilters"))
    GetSseConnectRoutesRequest.add_member(:exact_cidr_matches, Shapes::ShapeRef.new(shape: SseConnectRouteCidrMatchList, location_name: "ExactCidrMatches"))
    GetSseConnectRoutesRequest.struct_class = Types::GetSseConnectRoutesRequest

    GetSseConnectRoutesResponse.add_member(:routes, Shapes::ShapeRef.new(shape: SseConnectRouteList, required: true, location_name: "Routes"))
    GetSseConnectRoutesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetSseConnectRoutesResponse.struct_class = Types::GetSseConnectRoutesResponse

    GetSseConnectTransitGatewayAttachmentRequest.add_member(:sse_connect_transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentId, required: true, location: "uri", location_name: "SseConnectTransitGatewayAttachmentId"))
    GetSseConnectTransitGatewayAttachmentRequest.struct_class = Types::GetSseConnectTransitGatewayAttachmentRequest

    GetSseConnectTransitGatewayAttachmentResponse.add_member(:sse_connect_transit_gateway_attachment, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachment, location_name: "SseConnectTransitGatewayAttachment"))
    GetSseConnectTransitGatewayAttachmentResponse.struct_class = Types::GetSseConnectTransitGatewayAttachmentResponse

    GetTransitGatewayConnectPeerAssociationsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetTransitGatewayConnectPeerAssociationsRequest.add_member(:transit_gateway_connect_peer_arns, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerArnList, location: "querystring", location_name: "transitGatewayConnectPeerArns"))
    GetTransitGatewayConnectPeerAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetTransitGatewayConnectPeerAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetTransitGatewayConnectPeerAssociationsRequest.struct_class = Types::GetTransitGatewayConnectPeerAssociationsRequest

    GetTransitGatewayConnectPeerAssociationsResponse.add_member(:transit_gateway_connect_peer_associations, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerAssociationList, location_name: "TransitGatewayConnectPeerAssociations"))
    GetTransitGatewayConnectPeerAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetTransitGatewayConnectPeerAssociationsResponse.struct_class = Types::GetTransitGatewayConnectPeerAssociationsResponse

    GetTransitGatewayPeeringRequest.add_member(:peering_id, Shapes::ShapeRef.new(shape: PeeringId, required: true, location: "uri", location_name: "peeringId"))
    GetTransitGatewayPeeringRequest.struct_class = Types::GetTransitGatewayPeeringRequest

    GetTransitGatewayPeeringResponse.add_member(:transit_gateway_peering, Shapes::ShapeRef.new(shape: TransitGatewayPeering, location_name: "TransitGatewayPeering"))
    GetTransitGatewayPeeringResponse.struct_class = Types::GetTransitGatewayPeeringResponse

    GetTransitGatewayRegistrationsRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    GetTransitGatewayRegistrationsRequest.add_member(:transit_gateway_arns, Shapes::ShapeRef.new(shape: TransitGatewayArnList, location: "querystring", location_name: "transitGatewayArns"))
    GetTransitGatewayRegistrationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    GetTransitGatewayRegistrationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    GetTransitGatewayRegistrationsRequest.struct_class = Types::GetTransitGatewayRegistrationsRequest

    GetTransitGatewayRegistrationsResponse.add_member(:transit_gateway_registrations, Shapes::ShapeRef.new(shape: TransitGatewayRegistrationList, location_name: "TransitGatewayRegistrations"))
    GetTransitGatewayRegistrationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    GetTransitGatewayRegistrationsResponse.struct_class = Types::GetTransitGatewayRegistrationsResponse

    GetTransitGatewayRouteTableAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetTransitGatewayRouteTableAttachmentRequest.struct_class = Types::GetTransitGatewayRouteTableAttachmentRequest

    GetTransitGatewayRouteTableAttachmentResponse.add_member(:transit_gateway_route_table_attachment, Shapes::ShapeRef.new(shape: TransitGatewayRouteTableAttachment, location_name: "TransitGatewayRouteTableAttachment"))
    GetTransitGatewayRouteTableAttachmentResponse.struct_class = Types::GetTransitGatewayRouteTableAttachmentResponse

    GetVpcAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    GetVpcAttachmentRequest.struct_class = Types::GetVpcAttachmentRequest

    GetVpcAttachmentResponse.add_member(:vpc_attachment, Shapes::ShapeRef.new(shape: VpcAttachment, location_name: "VpcAttachment"))
    GetVpcAttachmentResponse.struct_class = Types::GetVpcAttachmentResponse

    GlobalNetwork.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    GlobalNetwork.add_member(:global_network_arn, Shapes::ShapeRef.new(shape: GlobalNetworkArn, location_name: "GlobalNetworkArn"))
    GlobalNetwork.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    GlobalNetwork.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    GlobalNetwork.add_member(:state, Shapes::ShapeRef.new(shape: GlobalNetworkState, location_name: "State"))
    GlobalNetwork.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    GlobalNetwork.struct_class = Types::GlobalNetwork

    GlobalNetworkIdList.member = Shapes::ShapeRef.new(shape: GlobalNetworkId)

    GlobalNetworkList.member = Shapes::ShapeRef.new(shape: GlobalNetwork)

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: RetryAfterSeconds, location: "header", location_name: "Retry-After"))
    InternalServerException.struct_class = Types::InternalServerException

    Link.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    Link.add_member(:link_arn, Shapes::ShapeRef.new(shape: LinkArn, location_name: "LinkArn"))
    Link.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    Link.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location_name: "SiteId"))
    Link.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    Link.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    Link.add_member(:bandwidth, Shapes::ShapeRef.new(shape: Bandwidth, location_name: "Bandwidth"))
    Link.add_member(:provider, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Provider"))
    Link.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Link.add_member(:state, Shapes::ShapeRef.new(shape: LinkState, location_name: "State"))
    Link.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Link.struct_class = Types::Link

    LinkAssociation.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    LinkAssociation.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    LinkAssociation.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    LinkAssociation.add_member(:link_association_state, Shapes::ShapeRef.new(shape: LinkAssociationState, location_name: "LinkAssociationState"))
    LinkAssociation.struct_class = Types::LinkAssociation

    LinkAssociationList.member = Shapes::ShapeRef.new(shape: LinkAssociation)

    LinkIdList.member = Shapes::ShapeRef.new(shape: LinkId)

    LinkList.member = Shapes::ShapeRef.new(shape: Link)

    ListAttachmentNatConfigurationsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    ListAttachmentNatConfigurationsRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    ListAttachmentNatConfigurationsRequest.add_member(:filters, Shapes::ShapeRef.new(shape: FilterMap, location_name: "Filters"))
    ListAttachmentNatConfigurationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location_name: "MaxResults"))
    ListAttachmentNatConfigurationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAttachmentNatConfigurationsRequest.struct_class = Types::ListAttachmentNatConfigurationsRequest

    ListAttachmentNatConfigurationsResponse.add_member(:attachment_nat_configurations, Shapes::ShapeRef.new(shape: AttachmentNatConfigurationList, required: true, location_name: "AttachmentNatConfigurations"))
    ListAttachmentNatConfigurationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAttachmentNatConfigurationsResponse.struct_class = Types::ListAttachmentNatConfigurationsResponse

    ListAttachmentRoutingPolicyAssociationsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ListAttachmentRoutingPolicyAssociationsRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location: "querystring", location_name: "attachmentId"))
    ListAttachmentRoutingPolicyAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAttachmentRoutingPolicyAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAttachmentRoutingPolicyAssociationsRequest.struct_class = Types::ListAttachmentRoutingPolicyAssociationsRequest

    ListAttachmentRoutingPolicyAssociationsResponse.add_member(:attachment_routing_policy_associations, Shapes::ShapeRef.new(shape: AttachmentRoutingPolicyAssociationsList, location_name: "AttachmentRoutingPolicyAssociations"))
    ListAttachmentRoutingPolicyAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAttachmentRoutingPolicyAssociationsResponse.struct_class = Types::ListAttachmentRoutingPolicyAssociationsResponse

    ListAttachmentsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    ListAttachmentsRequest.add_member(:attachment_type, Shapes::ShapeRef.new(shape: AttachmentType, location: "querystring", location_name: "attachmentType"))
    ListAttachmentsRequest.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location: "querystring", location_name: "edgeLocation"))
    ListAttachmentsRequest.add_member(:state, Shapes::ShapeRef.new(shape: AttachmentState, location: "querystring", location_name: "state"))
    ListAttachmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListAttachmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListAttachmentsRequest.struct_class = Types::ListAttachmentsRequest

    ListAttachmentsResponse.add_member(:attachments, Shapes::ShapeRef.new(shape: AttachmentList, location_name: "Attachments"))
    ListAttachmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListAttachmentsResponse.struct_class = Types::ListAttachmentsResponse

    ListConnectPeersRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    ListConnectPeersRequest.add_member(:connect_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location: "querystring", location_name: "connectAttachmentId"))
    ListConnectPeersRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListConnectPeersRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListConnectPeersRequest.struct_class = Types::ListConnectPeersRequest

    ListConnectPeersResponse.add_member(:connect_peers, Shapes::ShapeRef.new(shape: ConnectPeerSummaryList, location_name: "ConnectPeers"))
    ListConnectPeersResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListConnectPeersResponse.struct_class = Types::ListConnectPeersResponse

    ListContextChangesRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    ListContextChangesRequest.add_member(:from_version_id, Shapes::ShapeRef.new(shape: ConstrainedString, required: true, location: "querystring", location_name: "fromVersionId"))
    ListContextChangesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListContextChangesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListContextChangesRequest.struct_class = Types::ListContextChangesRequest

    ListContextChangesResponse.add_member(:context_changes, Shapes::ShapeRef.new(shape: ContextChangeList, location_name: "ContextChanges"))
    ListContextChangesResponse.add_member(:from_version_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "FromVersionId"))
    ListContextChangesResponse.add_member(:to_version_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ToVersionId"))
    ListContextChangesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListContextChangesResponse.struct_class = Types::ListContextChangesResponse

    ListContextStoreAssociationsRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    ListContextStoreAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListContextStoreAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListContextStoreAssociationsRequest.struct_class = Types::ListContextStoreAssociationsRequest

    ListContextStoreAssociationsResponse.add_member(:context_store_associations, Shapes::ShapeRef.new(shape: ContextStoreAssociationList, location_name: "ContextStoreAssociations"))
    ListContextStoreAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListContextStoreAssociationsResponse.struct_class = Types::ListContextStoreAssociationsResponse

    ListContextStoresRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location: "querystring", location_name: "globalNetworkId"))
    ListContextStoresRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListContextStoresRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListContextStoresRequest.struct_class = Types::ListContextStoresRequest

    ListContextStoresResponse.add_member(:context_stores, Shapes::ShapeRef.new(shape: ContextStoreList, location_name: "ContextStores"))
    ListContextStoresResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListContextStoresResponse.struct_class = Types::ListContextStoresResponse

    ListContextsRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    ListContextsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListContextsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListContextsRequest.struct_class = Types::ListContextsRequest

    ListContextsResponse.add_member(:contexts, Shapes::ShapeRef.new(shape: ContextList, location_name: "Contexts"))
    ListContextsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListContextsResponse.add_member(:version_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "VersionId"))
    ListContextsResponse.struct_class = Types::ListContextsResponse

    ListCoreNetworkDryRunRoutesRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, required: true, location_name: "EdgeLocation"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location_name: "PolicyVersionId"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:exact_cidr_matches, Shapes::ShapeRef.new(shape: DryRunRouteFilterList, location_name: "ExactCidrMatches"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:longest_prefix_matches, Shapes::ShapeRef.new(shape: DryRunRouteFilterList, location_name: "LongestPrefixMatches"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:subnet_of_matches, Shapes::ShapeRef.new(shape: DryRunRouteFilterList, location_name: "SubnetOfMatches"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:supernet_of_matches, Shapes::ShapeRef.new(shape: DryRunRouteFilterList, location_name: "SupernetOfMatches"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:prefix_list_ids, Shapes::ShapeRef.new(shape: DryRunRouteFilterList, location_name: "PrefixListIds"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:states, Shapes::ShapeRef.new(shape: DryRunRouteStateList, location_name: "States"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:types, Shapes::ShapeRef.new(shape: DryRunRouteTypeList, location_name: "Types"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:destination_filters, Shapes::ShapeRef.new(shape: DryRunFilterMap, location_name: "DestinationFilters"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:dry_run_change_states, Shapes::ShapeRef.new(shape: DryRunRouteChangeStateList, location_name: "DryRunChangeStates"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:is_overlapping_route, Shapes::ShapeRef.new(shape: Boolean, location_name: "IsOverlappingRoute"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCoreNetworkDryRunRoutesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCoreNetworkDryRunRoutesRequest.struct_class = Types::ListCoreNetworkDryRunRoutesRequest

    ListCoreNetworkDryRunRoutesResponse.add_member(:network_routes, Shapes::ShapeRef.new(shape: NetworkRouteList, location_name: "NetworkRoutes"))
    ListCoreNetworkDryRunRoutesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCoreNetworkDryRunRoutesResponse.struct_class = Types::ListCoreNetworkDryRunRoutesResponse

    ListCoreNetworkPolicyVersionsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ListCoreNetworkPolicyVersionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCoreNetworkPolicyVersionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCoreNetworkPolicyVersionsRequest.struct_class = Types::ListCoreNetworkPolicyVersionsRequest

    ListCoreNetworkPolicyVersionsResponse.add_member(:core_network_policy_versions, Shapes::ShapeRef.new(shape: CoreNetworkPolicyVersionList, location_name: "CoreNetworkPolicyVersions"))
    ListCoreNetworkPolicyVersionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCoreNetworkPolicyVersionsResponse.struct_class = Types::ListCoreNetworkPolicyVersionsResponse

    ListCoreNetworkPrefixListAssociationsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ListCoreNetworkPrefixListAssociationsRequest.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, location: "querystring", location_name: "prefixListArn"))
    ListCoreNetworkPrefixListAssociationsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCoreNetworkPrefixListAssociationsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCoreNetworkPrefixListAssociationsRequest.struct_class = Types::ListCoreNetworkPrefixListAssociationsRequest

    ListCoreNetworkPrefixListAssociationsResponse.add_member(:prefix_list_associations, Shapes::ShapeRef.new(shape: PrefixListAssociationList, location_name: "PrefixListAssociations"))
    ListCoreNetworkPrefixListAssociationsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCoreNetworkPrefixListAssociationsResponse.struct_class = Types::ListCoreNetworkPrefixListAssociationsResponse

    ListCoreNetworkRoutingInformationRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    ListCoreNetworkRoutingInformationRequest.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, required: true, location_name: "SegmentName"))
    ListCoreNetworkRoutingInformationRequest.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, required: true, location_name: "EdgeLocation"))
    ListCoreNetworkRoutingInformationRequest.add_member(:next_hop_filters, Shapes::ShapeRef.new(shape: FilterMap, location_name: "NextHopFilters"))
    ListCoreNetworkRoutingInformationRequest.add_member(:exact_prefix_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "ExactPrefixMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:longest_prefix_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "LongestPrefixMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:subnet_of_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SubnetOfMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:supernet_of_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SupernetOfMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:local_preference_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "LocalPreferenceMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:exact_as_path_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "ExactAsPathMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:med_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "MedMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:community_matches, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "CommunityMatches"))
    ListCoreNetworkRoutingInformationRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCoreNetworkRoutingInformationRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCoreNetworkRoutingInformationRequest.struct_class = Types::ListCoreNetworkRoutingInformationRequest

    ListCoreNetworkRoutingInformationResponse.add_member(:core_network_routing_information, Shapes::ShapeRef.new(shape: CoreNetworkRoutingInformationList, location_name: "CoreNetworkRoutingInformation"))
    ListCoreNetworkRoutingInformationResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCoreNetworkRoutingInformationResponse.struct_class = Types::ListCoreNetworkRoutingInformationResponse

    ListCoreNetworksRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListCoreNetworksRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListCoreNetworksRequest.struct_class = Types::ListCoreNetworksRequest

    ListCoreNetworksResponse.add_member(:core_networks, Shapes::ShapeRef.new(shape: CoreNetworkSummaryList, location_name: "CoreNetworks"))
    ListCoreNetworksResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListCoreNetworksResponse.struct_class = Types::ListCoreNetworksResponse

    ListNetworkScopePrincipalsRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    ListNetworkScopePrincipalsRequest.add_member(:principals, Shapes::ShapeRef.new(shape: PrincipalList, location: "querystring", location_name: "principals"))
    ListNetworkScopePrincipalsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListNetworkScopePrincipalsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListNetworkScopePrincipalsRequest.struct_class = Types::ListNetworkScopePrincipalsRequest

    ListNetworkScopePrincipalsResponse.add_member(:network_scope_principals, Shapes::ShapeRef.new(shape: NetworkScopePrincipalList, required: true, location_name: "NetworkScopePrincipals"))
    ListNetworkScopePrincipalsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListNetworkScopePrincipalsResponse.struct_class = Types::ListNetworkScopePrincipalsResponse

    ListNetworkScopesRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListNetworkScopesRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListNetworkScopesRequest.struct_class = Types::ListNetworkScopesRequest

    ListNetworkScopesResponse.add_member(:network_scopes, Shapes::ShapeRef.new(shape: NetworkScopeSummaryList, required: true, location_name: "NetworkScopes"))
    ListNetworkScopesResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListNetworkScopesResponse.struct_class = Types::ListNetworkScopesResponse

    ListOrganizationServiceAccessStatusRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListOrganizationServiceAccessStatusRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListOrganizationServiceAccessStatusRequest.struct_class = Types::ListOrganizationServiceAccessStatusRequest

    ListOrganizationServiceAccessStatusResponse.add_member(:organization_status, Shapes::ShapeRef.new(shape: OrganizationStatus, location_name: "OrganizationStatus"))
    ListOrganizationServiceAccessStatusResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListOrganizationServiceAccessStatusResponse.struct_class = Types::ListOrganizationServiceAccessStatusResponse

    ListPeeringsRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location: "querystring", location_name: "coreNetworkId"))
    ListPeeringsRequest.add_member(:peering_type, Shapes::ShapeRef.new(shape: PeeringType, location: "querystring", location_name: "peeringType"))
    ListPeeringsRequest.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location: "querystring", location_name: "edgeLocation"))
    ListPeeringsRequest.add_member(:state, Shapes::ShapeRef.new(shape: PeeringState, location: "querystring", location_name: "state"))
    ListPeeringsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListPeeringsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListPeeringsRequest.struct_class = Types::ListPeeringsRequest

    ListPeeringsResponse.add_member(:peerings, Shapes::ShapeRef.new(shape: PeeringList, location_name: "Peerings"))
    ListPeeringsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListPeeringsResponse.struct_class = Types::ListPeeringsResponse

    ListSSERegionsRequest.add_member(:sse_vendor, Shapes::ShapeRef.new(shape: SseVendor, required: true, location: "querystring", location_name: "sseVendor"))
    ListSSERegionsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListSSERegionsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListSSERegionsRequest.struct_class = Types::ListSSERegionsRequest

    ListSSERegionsResponse.add_member(:regions, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, required: true, location_name: "Regions"))
    ListSSERegionsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListSSERegionsResponse.struct_class = Types::ListSSERegionsResponse

    ListSseConnectTransitGatewayAttachmentsRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, location: "querystring", location_name: "sseConnectId"))
    ListSseConnectTransitGatewayAttachmentsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListSseConnectTransitGatewayAttachmentsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListSseConnectTransitGatewayAttachmentsRequest.struct_class = Types::ListSseConnectTransitGatewayAttachmentsRequest

    ListSseConnectTransitGatewayAttachmentsResponse.add_member(:sse_connect_transit_gateway_attachments, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentList, required: true, location_name: "SseConnectTransitGatewayAttachments"))
    ListSseConnectTransitGatewayAttachmentsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListSseConnectTransitGatewayAttachmentsResponse.struct_class = Types::ListSseConnectTransitGatewayAttachmentsResponse

    ListSseConnectsRequest.add_member(:max_results, Shapes::ShapeRef.new(shape: MaxResults, location: "querystring", location_name: "maxResults"))
    ListSseConnectsRequest.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location: "querystring", location_name: "nextToken"))
    ListSseConnectsRequest.struct_class = Types::ListSseConnectsRequest

    ListSseConnectsResponse.add_member(:sse_connects, Shapes::ShapeRef.new(shape: SseConnectList, required: true, location_name: "SseConnects"))
    ListSseConnectsResponse.add_member(:next_token, Shapes::ShapeRef.new(shape: NextToken, location_name: "NextToken"))
    ListSseConnectsResponse.struct_class = Types::ListSseConnectsResponse

    ListTagsForResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn", metadata: {"contextParam" => {"name" => "ResourceARN"}}))
    ListTagsForResourceRequest.struct_class = Types::ListTagsForResourceRequest

    ListTagsForResourceResponse.add_member(:tag_list, Shapes::ShapeRef.new(shape: TagList, location_name: "TagList"))
    ListTagsForResourceResponse.struct_class = Types::ListTagsForResourceResponse

    Location.add_member(:address, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Address"))
    Location.add_member(:latitude, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Latitude"))
    Location.add_member(:longitude, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Longitude"))
    Location.struct_class = Types::Location

    MultipathResilienceChangeValues.add_member(:mode, Shapes::ShapeRef.new(shape: MultipathResilienceMode, location_name: "Mode"))
    MultipathResilienceChangeValues.add_member(:edge_sets, Shapes::ShapeRef.new(shape: EdgeSetList, location_name: "EdgeSets", metadata: {"box" => true}))
    MultipathResilienceChangeValues.struct_class = Types::MultipathResilienceChangeValues

    NatRule.add_member(:rule_number, Shapes::ShapeRef.new(shape: NatRuleNumber, location_name: "RuleNumber"))
    NatRule.add_member(:match_source_cidr, Shapes::ShapeRef.new(shape: IPAddress, location_name: "MatchSourceCidr"))
    NatRule.add_member(:nat_cidr, Shapes::ShapeRef.new(shape: IPAddress, location_name: "NatCidr"))
    NatRule.add_member(:state, Shapes::ShapeRef.new(shape: NatRuleState, location_name: "State"))
    NatRule.struct_class = Types::NatRule

    NatRuleList.member = Shapes::ShapeRef.new(shape: NatRule)

    NatRuleRequest.add_member(:rule_number, Shapes::ShapeRef.new(shape: NatRuleNumber, required: true, location_name: "RuleNumber"))
    NatRuleRequest.add_member(:match_source_cidr, Shapes::ShapeRef.new(shape: IPAddress, required: true, location_name: "MatchSourceCidr"))
    NatRuleRequest.add_member(:nat_cidr, Shapes::ShapeRef.new(shape: IPAddress, required: true, location_name: "NatCidr"))
    NatRuleRequest.struct_class = Types::NatRuleRequest

    NatRuleRequestList.member = Shapes::ShapeRef.new(shape: NatRuleRequest)

    NetworkFunctionGroup.add_member(:name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Name"))
    NetworkFunctionGroup.struct_class = Types::NetworkFunctionGroup

    NetworkFunctionGroupList.member = Shapes::ShapeRef.new(shape: NetworkFunctionGroup)

    NetworkResource.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "RegisteredGatewayArn"))
    NetworkResource.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    NetworkResource.add_member(:aws_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "AwsRegion"))
    NetworkResource.add_member(:account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "AccountId"))
    NetworkResource.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    NetworkResource.add_member(:resource_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceId"))
    NetworkResource.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    NetworkResource.add_member(:definition, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Definition"))
    NetworkResource.add_member(:definition_timestamp, Shapes::ShapeRef.new(shape: DateTime, location_name: "DefinitionTimestamp"))
    NetworkResource.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    NetworkResource.add_member(:metadata, Shapes::ShapeRef.new(shape: NetworkResourceMetadataMap, location_name: "Metadata"))
    NetworkResource.struct_class = Types::NetworkResource

    NetworkResourceCount.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    NetworkResourceCount.add_member(:count, Shapes::ShapeRef.new(shape: Integer, location_name: "Count"))
    NetworkResourceCount.struct_class = Types::NetworkResourceCount

    NetworkResourceCountList.member = Shapes::ShapeRef.new(shape: NetworkResourceCount)

    NetworkResourceList.member = Shapes::ShapeRef.new(shape: NetworkResource)

    NetworkResourceMetadataMap.key = Shapes::ShapeRef.new(shape: ConstrainedString)
    NetworkResourceMetadataMap.value = Shapes::ShapeRef.new(shape: ConstrainedString)

    NetworkResourceSummary.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "RegisteredGatewayArn"))
    NetworkResourceSummary.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    NetworkResourceSummary.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    NetworkResourceSummary.add_member(:definition, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Definition"))
    NetworkResourceSummary.add_member(:name_tag, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NameTag"))
    NetworkResourceSummary.add_member(:is_middlebox, Shapes::ShapeRef.new(shape: Boolean, location_name: "IsMiddlebox"))
    NetworkResourceSummary.struct_class = Types::NetworkResourceSummary

    NetworkRoute.add_member(:destination_cidr_block, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "DestinationCidrBlock"))
    NetworkRoute.add_member(:destinations, Shapes::ShapeRef.new(shape: NetworkRouteDestinationList, location_name: "Destinations"))
    NetworkRoute.add_member(:prefix_list_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "PrefixListId"))
    NetworkRoute.add_member(:state, Shapes::ShapeRef.new(shape: RouteState, location_name: "State"))
    NetworkRoute.add_member(:type, Shapes::ShapeRef.new(shape: RouteType, location_name: "Type"))
    NetworkRoute.add_member(:is_overlapping_route, Shapes::ShapeRef.new(shape: Boolean, location_name: "IsOverlappingRoute"))
    NetworkRoute.add_member(:dry_run_change_state, Shapes::ShapeRef.new(shape: DryRunChangeState, location_name: "DryRunChangeState"))
    NetworkRoute.struct_class = Types::NetworkRoute

    NetworkRouteDestination.add_member(:core_network_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "CoreNetworkAttachmentId"))
    NetworkRouteDestination.add_member(:transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: TransitGatewayAttachmentId, location_name: "TransitGatewayAttachmentId"))
    NetworkRouteDestination.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    NetworkRouteDestination.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    NetworkRouteDestination.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    NetworkRouteDestination.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    NetworkRouteDestination.add_member(:resource_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceId"))
    NetworkRouteDestination.struct_class = Types::NetworkRouteDestination

    NetworkRouteDestinationList.member = Shapes::ShapeRef.new(shape: NetworkRouteDestination)

    NetworkRouteList.member = Shapes::ShapeRef.new(shape: NetworkRoute)

    NetworkScope.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location_name: "NetworkScopeId"))
    NetworkScope.add_member(:network_scope_arn, Shapes::ShapeRef.new(shape: NetworkScopeArn, required: true, location_name: "NetworkScopeArn"))
    NetworkScope.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "Name"))
    NetworkScope.add_member(:access_mode, Shapes::ShapeRef.new(shape: NetworkScopeAccessMode, required: true, location_name: "AccessMode"))
    NetworkScope.add_member(:network_scope_regions, Shapes::ShapeRef.new(shape: NetworkScopeRegionList, required: true, location_name: "NetworkScopeRegions"))
    NetworkScope.add_member(:state, Shapes::ShapeRef.new(shape: NetworkScopeState, required: true, location_name: "State"))
    NetworkScope.add_member(:state_reason, Shapes::ShapeRef.new(shape: NetworkScopeStateReason, location_name: "StateReason"))
    NetworkScope.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, required: true, location_name: "CreatedAt"))
    NetworkScope.struct_class = Types::NetworkScope

    NetworkScopePrincipal.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location_name: "NetworkScopeId"))
    NetworkScopePrincipal.add_member(:principal, Shapes::ShapeRef.new(shape: Principal, required: true, location_name: "Principal"))
    NetworkScopePrincipal.add_member(:principal_regions, Shapes::ShapeRef.new(shape: NetworkScopeRegionList, required: true, location_name: "PrincipalRegions"))
    NetworkScopePrincipal.add_member(:state, Shapes::ShapeRef.new(shape: NetworkScopePrincipalState, required: true, location_name: "State"))
    NetworkScopePrincipal.add_member(:state_reason, Shapes::ShapeRef.new(shape: NetworkScopePrincipalStateReason, location_name: "StateReason"))
    NetworkScopePrincipal.struct_class = Types::NetworkScopePrincipal

    NetworkScopePrincipalList.member = Shapes::ShapeRef.new(shape: NetworkScopePrincipal)

    NetworkScopePrincipalStateReason.add_member(:code, Shapes::ShapeRef.new(shape: NetworkScopePrincipalStateReasonCode, location_name: "Code"))
    NetworkScopePrincipalStateReason.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    NetworkScopePrincipalStateReason.struct_class = Types::NetworkScopePrincipalStateReason

    NetworkScopeRegionList.member = Shapes::ShapeRef.new(shape: ExternalRegionCode)

    NetworkScopeStateReason.add_member(:code, Shapes::ShapeRef.new(shape: NetworkScopeStateReasonCode, location_name: "Code"))
    NetworkScopeStateReason.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    NetworkScopeStateReason.struct_class = Types::NetworkScopeStateReason

    NetworkScopeSummary.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location_name: "NetworkScopeId"))
    NetworkScopeSummary.add_member(:network_scope_arn, Shapes::ShapeRef.new(shape: NetworkScopeArn, required: true, location_name: "NetworkScopeArn"))
    NetworkScopeSummary.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, required: true, location_name: "Name"))
    NetworkScopeSummary.add_member(:access_mode, Shapes::ShapeRef.new(shape: NetworkScopeAccessMode, required: true, location_name: "AccessMode"))
    NetworkScopeSummary.add_member(:state, Shapes::ShapeRef.new(shape: NetworkScopeState, required: true, location_name: "State"))
    NetworkScopeSummary.add_member(:state_reason, Shapes::ShapeRef.new(shape: NetworkScopeStateReason, location_name: "StateReason"))
    NetworkScopeSummary.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, required: true, location_name: "CreatedAt"))
    NetworkScopeSummary.struct_class = Types::NetworkScopeSummary

    NetworkScopeSummaryList.member = Shapes::ShapeRef.new(shape: NetworkScopeSummary)

    NetworkTelemetry.add_member(:registered_gateway_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "RegisteredGatewayArn"))
    NetworkTelemetry.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    NetworkTelemetry.add_member(:aws_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "AwsRegion"))
    NetworkTelemetry.add_member(:account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "AccountId"))
    NetworkTelemetry.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    NetworkTelemetry.add_member(:resource_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceId"))
    NetworkTelemetry.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    NetworkTelemetry.add_member(:address, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Address"))
    NetworkTelemetry.add_member(:health, Shapes::ShapeRef.new(shape: ConnectionHealth, location_name: "Health"))
    NetworkTelemetry.struct_class = Types::NetworkTelemetry

    NetworkTelemetryList.member = Shapes::ShapeRef.new(shape: NetworkTelemetry)

    OrganizationStatus.add_member(:organization_id, Shapes::ShapeRef.new(shape: OrganizationId, location_name: "OrganizationId"))
    OrganizationStatus.add_member(:organization_aws_service_access_status, Shapes::ShapeRef.new(shape: OrganizationAwsServiceAccessStatus, location_name: "OrganizationAwsServiceAccessStatus"))
    OrganizationStatus.add_member(:slr_deployment_status, Shapes::ShapeRef.new(shape: SLRDeploymentStatus, location_name: "SLRDeploymentStatus"))
    OrganizationStatus.add_member(:account_status_list, Shapes::ShapeRef.new(shape: AccountStatusList, location_name: "AccountStatusList"))
    OrganizationStatus.struct_class = Types::OrganizationStatus

    PathComponent.add_member(:sequence, Shapes::ShapeRef.new(shape: Integer, location_name: "Sequence"))
    PathComponent.add_member(:resource, Shapes::ShapeRef.new(shape: NetworkResourceSummary, location_name: "Resource"))
    PathComponent.add_member(:destination_cidr_block, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "DestinationCidrBlock"))
    PathComponent.struct_class = Types::PathComponent

    PathComponentList.member = Shapes::ShapeRef.new(shape: PathComponent)

    Peering.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    Peering.add_member(:core_network_arn, Shapes::ShapeRef.new(shape: CoreNetworkArn, location_name: "CoreNetworkArn"))
    Peering.add_member(:peering_id, Shapes::ShapeRef.new(shape: PeeringId, location_name: "PeeringId"))
    Peering.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "OwnerAccountId"))
    Peering.add_member(:peering_type, Shapes::ShapeRef.new(shape: PeeringType, location_name: "PeeringType"))
    Peering.add_member(:state, Shapes::ShapeRef.new(shape: PeeringState, location_name: "State"))
    Peering.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    Peering.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    Peering.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Peering.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Peering.add_member(:last_modification_errors, Shapes::ShapeRef.new(shape: PeeringErrorList, location_name: "LastModificationErrors"))
    Peering.struct_class = Types::Peering

    PeeringError.add_member(:code, Shapes::ShapeRef.new(shape: PeeringErrorCode, location_name: "Code"))
    PeeringError.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    PeeringError.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    PeeringError.add_member(:request_id, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "RequestId"))
    PeeringError.add_member(:missing_permissions_context, Shapes::ShapeRef.new(shape: PermissionsErrorContext, location_name: "MissingPermissionsContext"))
    PeeringError.struct_class = Types::PeeringError

    PeeringErrorList.member = Shapes::ShapeRef.new(shape: PeeringError)

    PeeringList.member = Shapes::ShapeRef.new(shape: Peering)

    PermissionsErrorContext.add_member(:missing_permission, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "MissingPermission"))
    PermissionsErrorContext.struct_class = Types::PermissionsErrorContext

    PrefixListAssociation.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    PrefixListAssociation.add_member(:prefix_list_arn, Shapes::ShapeRef.new(shape: PrefixListArn, location_name: "PrefixListArn"))
    PrefixListAssociation.add_member(:prefix_list_alias, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "PrefixListAlias"))
    PrefixListAssociation.struct_class = Types::PrefixListAssociation

    PrefixListAssociationList.member = Shapes::ShapeRef.new(shape: PrefixListAssociation)

    PrincipalList.member = Shapes::ShapeRef.new(shape: Principal)

    ProposedNetworkFunctionGroupChange.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ProposedNetworkFunctionGroupChange.add_member(:attachment_policy_rule_number, Shapes::ShapeRef.new(shape: Integer, location_name: "AttachmentPolicyRuleNumber"))
    ProposedNetworkFunctionGroupChange.add_member(:network_function_group_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "NetworkFunctionGroupName"))
    ProposedNetworkFunctionGroupChange.struct_class = Types::ProposedNetworkFunctionGroupChange

    ProposedSegmentChange.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    ProposedSegmentChange.add_member(:attachment_policy_rule_number, Shapes::ShapeRef.new(shape: Integer, location_name: "AttachmentPolicyRuleNumber"))
    ProposedSegmentChange.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    ProposedSegmentChange.struct_class = Types::ProposedSegmentChange

    PutAttachmentRoutingPolicyLabelRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location_name: "CoreNetworkId"))
    PutAttachmentRoutingPolicyLabelRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location_name: "AttachmentId"))
    PutAttachmentRoutingPolicyLabelRequest.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, required: true, location_name: "RoutingPolicyLabel"))
    PutAttachmentRoutingPolicyLabelRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    PutAttachmentRoutingPolicyLabelRequest.struct_class = Types::PutAttachmentRoutingPolicyLabelRequest

    PutAttachmentRoutingPolicyLabelResponse.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    PutAttachmentRoutingPolicyLabelResponse.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    PutAttachmentRoutingPolicyLabelResponse.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    PutAttachmentRoutingPolicyLabelResponse.struct_class = Types::PutAttachmentRoutingPolicyLabelResponse

    PutCoreNetworkPolicyRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    PutCoreNetworkPolicyRequest.add_member(:policy_document, Shapes::ShapeRef.new(shape: CoreNetworkPolicyDocument, required: true, location_name: "PolicyDocument", metadata: {"jsonvalue" => true}))
    PutCoreNetworkPolicyRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    PutCoreNetworkPolicyRequest.add_member(:latest_version_id, Shapes::ShapeRef.new(shape: Integer, location_name: "LatestVersionId"))
    PutCoreNetworkPolicyRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    PutCoreNetworkPolicyRequest.struct_class = Types::PutCoreNetworkPolicyRequest

    PutCoreNetworkPolicyResponse.add_member(:core_network_policy, Shapes::ShapeRef.new(shape: CoreNetworkPolicy, location_name: "CoreNetworkPolicy"))
    PutCoreNetworkPolicyResponse.struct_class = Types::PutCoreNetworkPolicyResponse

    PutResourcePolicyRequest.add_member(:policy_document, Shapes::ShapeRef.new(shape: ResourcePolicyDocument, required: true, location_name: "PolicyDocument", metadata: {"jsonvalue" => true}))
    PutResourcePolicyRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    PutResourcePolicyRequest.struct_class = Types::PutResourcePolicyRequest

    PutResourcePolicyResponse.struct_class = Types::PutResourcePolicyResponse

    ReasonContextMap.key = Shapes::ShapeRef.new(shape: ReasonContextKey)
    ReasonContextMap.value = Shapes::ShapeRef.new(shape: ReasonContextValue)

    RegisterTransitGatewayRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    RegisterTransitGatewayRequest.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, required: true, location_name: "TransitGatewayArn"))
    RegisterTransitGatewayRequest.struct_class = Types::RegisterTransitGatewayRequest

    RegisterTransitGatewayResponse.add_member(:transit_gateway_registration, Shapes::ShapeRef.new(shape: TransitGatewayRegistration, location_name: "TransitGatewayRegistration"))
    RegisterTransitGatewayResponse.struct_class = Types::RegisterTransitGatewayResponse

    RejectAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    RejectAttachmentRequest.struct_class = Types::RejectAttachmentRequest

    RejectAttachmentResponse.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    RejectAttachmentResponse.struct_class = Types::RejectAttachmentResponse

    Relationship.add_member(:from, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "From"))
    Relationship.add_member(:to, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "To"))
    Relationship.struct_class = Types::Relationship

    RelationshipList.member = Shapes::ShapeRef.new(shape: Relationship)

    RemoveAttachmentRoutingPolicyLabelRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    RemoveAttachmentRoutingPolicyLabelRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    RemoveAttachmentRoutingPolicyLabelRequest.struct_class = Types::RemoveAttachmentRoutingPolicyLabelRequest

    RemoveAttachmentRoutingPolicyLabelResponse.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    RemoveAttachmentRoutingPolicyLabelResponse.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    RemoveAttachmentRoutingPolicyLabelResponse.add_member(:routing_policy_label, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RoutingPolicyLabel"))
    RemoveAttachmentRoutingPolicyLabelResponse.struct_class = Types::RemoveAttachmentRoutingPolicyLabelResponse

    ResourceNotFoundException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ResourceNotFoundException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ResourceId"))
    ResourceNotFoundException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ResourceType"))
    ResourceNotFoundException.add_member(:context, Shapes::ShapeRef.new(shape: ExceptionContextMap, location_name: "Context"))
    ResourceNotFoundException.struct_class = Types::ResourceNotFoundException

    RestoreCoreNetworkPolicyVersionRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    RestoreCoreNetworkPolicyVersionRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    RestoreCoreNetworkPolicyVersionRequest.struct_class = Types::RestoreCoreNetworkPolicyVersionRequest

    RestoreCoreNetworkPolicyVersionResponse.add_member(:core_network_policy, Shapes::ShapeRef.new(shape: CoreNetworkPolicy, location_name: "CoreNetworkPolicy"))
    RestoreCoreNetworkPolicyVersionResponse.struct_class = Types::RestoreCoreNetworkPolicyVersionResponse

    RouteAnalysis.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    RouteAnalysis.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "OwnerAccountId"))
    RouteAnalysis.add_member(:route_analysis_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "RouteAnalysisId"))
    RouteAnalysis.add_member(:start_timestamp, Shapes::ShapeRef.new(shape: DateTime, location_name: "StartTimestamp"))
    RouteAnalysis.add_member(:status, Shapes::ShapeRef.new(shape: RouteAnalysisStatus, location_name: "Status"))
    RouteAnalysis.add_member(:source, Shapes::ShapeRef.new(shape: RouteAnalysisEndpointOptions, location_name: "Source"))
    RouteAnalysis.add_member(:destination, Shapes::ShapeRef.new(shape: RouteAnalysisEndpointOptions, location_name: "Destination"))
    RouteAnalysis.add_member(:include_return_path, Shapes::ShapeRef.new(shape: Boolean, location_name: "IncludeReturnPath"))
    RouteAnalysis.add_member(:use_middleboxes, Shapes::ShapeRef.new(shape: Boolean, location_name: "UseMiddleboxes"))
    RouteAnalysis.add_member(:forward_path, Shapes::ShapeRef.new(shape: RouteAnalysisPath, location_name: "ForwardPath"))
    RouteAnalysis.add_member(:return_path, Shapes::ShapeRef.new(shape: RouteAnalysisPath, location_name: "ReturnPath"))
    RouteAnalysis.struct_class = Types::RouteAnalysis

    RouteAnalysisCompletion.add_member(:result_code, Shapes::ShapeRef.new(shape: RouteAnalysisCompletionResultCode, location_name: "ResultCode"))
    RouteAnalysisCompletion.add_member(:reason_code, Shapes::ShapeRef.new(shape: RouteAnalysisCompletionReasonCode, location_name: "ReasonCode"))
    RouteAnalysisCompletion.add_member(:reason_context, Shapes::ShapeRef.new(shape: ReasonContextMap, location_name: "ReasonContext"))
    RouteAnalysisCompletion.struct_class = Types::RouteAnalysisCompletion

    RouteAnalysisEndpointOptions.add_member(:transit_gateway_attachment_arn, Shapes::ShapeRef.new(shape: TransitGatewayAttachmentArn, location_name: "TransitGatewayAttachmentArn"))
    RouteAnalysisEndpointOptions.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    RouteAnalysisEndpointOptions.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IpAddress"))
    RouteAnalysisEndpointOptions.struct_class = Types::RouteAnalysisEndpointOptions

    RouteAnalysisEndpointOptionsSpecification.add_member(:transit_gateway_attachment_arn, Shapes::ShapeRef.new(shape: TransitGatewayAttachmentArn, location_name: "TransitGatewayAttachmentArn"))
    RouteAnalysisEndpointOptionsSpecification.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IpAddress"))
    RouteAnalysisEndpointOptionsSpecification.struct_class = Types::RouteAnalysisEndpointOptionsSpecification

    RouteAnalysisPath.add_member(:completion_status, Shapes::ShapeRef.new(shape: RouteAnalysisCompletion, location_name: "CompletionStatus"))
    RouteAnalysisPath.add_member(:path, Shapes::ShapeRef.new(shape: PathComponentList, location_name: "Path"))
    RouteAnalysisPath.struct_class = Types::RouteAnalysisPath

    RouteStateList.member = Shapes::ShapeRef.new(shape: RouteState)

    RouteTableIdentifier.add_member(:transit_gateway_route_table_arn, Shapes::ShapeRef.new(shape: TransitGatewayRouteTableArn, location_name: "TransitGatewayRouteTableArn"))
    RouteTableIdentifier.add_member(:core_network_segment_edge, Shapes::ShapeRef.new(shape: CoreNetworkSegmentEdgeIdentifier, location_name: "CoreNetworkSegmentEdge"))
    RouteTableIdentifier.add_member(:core_network_network_function_group, Shapes::ShapeRef.new(shape: CoreNetworkNetworkFunctionGroupIdentifier, location_name: "CoreNetworkNetworkFunctionGroup"))
    RouteTableIdentifier.struct_class = Types::RouteTableIdentifier

    RouteTypeList.member = Shapes::ShapeRef.new(shape: RouteType)

    RoutingInformationNextHop.add_member(:ip_address, Shapes::ShapeRef.new(shape: IPAddress, location_name: "IpAddress"))
    RoutingInformationNextHop.add_member(:core_network_attachment_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "CoreNetworkAttachmentId"))
    RoutingInformationNextHop.add_member(:resource_id, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceId"))
    RoutingInformationNextHop.add_member(:resource_type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "ResourceType"))
    RoutingInformationNextHop.add_member(:segment_name, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SegmentName"))
    RoutingInformationNextHop.add_member(:edge_location, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "EdgeLocation"))
    RoutingInformationNextHop.struct_class = Types::RoutingInformationNextHop

    RoutingPolicyAssociationDetail.add_member(:routing_policy_names, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "RoutingPolicyNames"))
    RoutingPolicyAssociationDetail.add_member(:shared_segments, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SharedSegments", metadata: {"box" => true}))
    RoutingPolicyAssociationDetail.struct_class = Types::RoutingPolicyAssociationDetail

    RoutingPolicyAssociationDetailsList.member = Shapes::ShapeRef.new(shape: RoutingPolicyAssociationDetail)

    ServiceInsertionAction.add_member(:action, Shapes::ShapeRef.new(shape: SegmentActionServiceInsertion, location_name: "Action"))
    ServiceInsertionAction.add_member(:mode, Shapes::ShapeRef.new(shape: SendViaMode, location_name: "Mode"))
    ServiceInsertionAction.add_member(:when_sent_to, Shapes::ShapeRef.new(shape: WhenSentTo, location_name: "WhenSentTo"))
    ServiceInsertionAction.add_member(:via, Shapes::ShapeRef.new(shape: Via, location_name: "Via"))
    ServiceInsertionAction.struct_class = Types::ServiceInsertionAction

    ServiceInsertionActionList.member = Shapes::ShapeRef.new(shape: ServiceInsertionAction)

    ServiceInsertionSegments.add_member(:send_via, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SendVia"))
    ServiceInsertionSegments.add_member(:send_to, Shapes::ShapeRef.new(shape: ConstrainedStringList, location_name: "SendTo"))
    ServiceInsertionSegments.struct_class = Types::ServiceInsertionSegments

    ServiceQuotaExceededException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ServiceQuotaExceededException.add_member(:resource_id, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "ResourceId"))
    ServiceQuotaExceededException.add_member(:resource_type, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "ResourceType"))
    ServiceQuotaExceededException.add_member(:limit_code, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "LimitCode"))
    ServiceQuotaExceededException.add_member(:service_code, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "ServiceCode"))
    ServiceQuotaExceededException.struct_class = Types::ServiceQuotaExceededException

    Site.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location_name: "SiteId"))
    Site.add_member(:site_arn, Shapes::ShapeRef.new(shape: SiteArn, location_name: "SiteArn"))
    Site.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    Site.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    Site.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    Site.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    Site.add_member(:state, Shapes::ShapeRef.new(shape: SiteState, location_name: "State"))
    Site.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    Site.struct_class = Types::Site

    SiteIdList.member = Shapes::ShapeRef.new(shape: SiteId)

    SiteList.member = Shapes::ShapeRef.new(shape: Site)

    SiteToSiteVpnAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    SiteToSiteVpnAttachment.add_member(:vpn_connection_arn, Shapes::ShapeRef.new(shape: VpnConnectionArn, location_name: "VpnConnectionArn"))
    SiteToSiteVpnAttachment.struct_class = Types::SiteToSiteVpnAttachment

    SseConnect.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, location_name: "SseConnectId"))
    SseConnect.add_member(:sse_connect_arn, Shapes::ShapeRef.new(shape: SseConnectArn, location_name: "SseConnectArn"))
    SseConnect.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    SseConnect.add_member(:sse_regions, Shapes::ShapeRef.new(shape: SseRegionList, location_name: "SseRegions"))
    SseConnect.add_member(:attachment_regions, Shapes::ShapeRef.new(shape: SseConnectAttachmentRegionList, location_name: "AttachmentRegions"))
    SseConnect.add_member(:sse_vendor, Shapes::ShapeRef.new(shape: SseVendor, location_name: "SseVendor"))
    SseConnect.add_member(:state, Shapes::ShapeRef.new(shape: SseConnectState, location_name: "State"))
    SseConnect.add_member(:partner_link_status, Shapes::ShapeRef.new(shape: SseConnectPartnerLinkStatus, location_name: "PartnerLinkStatus"))
    SseConnect.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    SseConnect.add_member(:updated_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "UpdatedAt"))
    SseConnect.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    SseConnect.struct_class = Types::SseConnect

    SseConnectAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    SseConnectAttachment.add_member(:sse_connect_arn, Shapes::ShapeRef.new(shape: SseConnectArn, location_name: "SseConnectArn"))
    SseConnectAttachment.struct_class = Types::SseConnectAttachment

    SseConnectAttachmentRegion.add_member(:region_name, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "RegionName"))
    SseConnectAttachmentRegion.struct_class = Types::SseConnectAttachmentRegion

    SseConnectAttachmentRegionList.member = Shapes::ShapeRef.new(shape: SseConnectAttachmentRegion)

    SseConnectList.member = Shapes::ShapeRef.new(shape: SseConnect)

    SseConnectRoute.add_member(:destination_cidr_block, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "DestinationCidrBlock"))
    SseConnectRoute.add_member(:destinations, Shapes::ShapeRef.new(shape: SseConnectRouteDestinationList, location_name: "Destinations"))
    SseConnectRoute.add_member(:source, Shapes::ShapeRef.new(shape: SseConnectRouteSource, location_name: "Source"))
    SseConnectRoute.struct_class = Types::SseConnectRoute

    SseConnectRouteCidrMatchList.member = Shapes::ShapeRef.new(shape: ConstrainedString)

    SseConnectRouteDestination.add_member(:sse_destination, Shapes::ShapeRef.new(shape: SseRouteSseDestination, location_name: "SseDestination"))
    SseConnectRouteDestination.add_member(:transit_gateway_destination, Shapes::ShapeRef.new(shape: SseRouteTransitGatewayDestination, location_name: "TransitGatewayDestination"))
    SseConnectRouteDestination.add_member(:core_network_destination, Shapes::ShapeRef.new(shape: SseRouteCoreNetworkDestination, location_name: "CoreNetworkDestination"))
    SseConnectRouteDestination.struct_class = Types::SseConnectRouteDestination

    SseConnectRouteDestinationFilterMap.key = Shapes::ShapeRef.new(shape: FilterName)
    SseConnectRouteDestinationFilterMap.value = Shapes::ShapeRef.new(shape: SseConnectRouteFilterValues)

    SseConnectRouteDestinationList.member = Shapes::ShapeRef.new(shape: SseConnectRouteDestination)

    SseConnectRouteFilterValues.member = Shapes::ShapeRef.new(shape: FilterValue)

    SseConnectRouteList.member = Shapes::ShapeRef.new(shape: SseConnectRoute)

    SseConnectSseRegion.add_member(:region_name, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "RegionName"))
    SseConnectSseRegion.add_member(:peer_health_status, Shapes::ShapeRef.new(shape: SseConnectPeerHealthStatus, location_name: "PeerHealthStatus"))
    SseConnectSseRegion.struct_class = Types::SseConnectSseRegion

    SseConnectTransitGatewayAttachment.add_member(:sse_connect_transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentId, location_name: "SseConnectTransitGatewayAttachmentId"))
    SseConnectTransitGatewayAttachment.add_member(:sse_connect_transit_gateway_attachment_arn, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentArn, location_name: "SseConnectTransitGatewayAttachmentArn"))
    SseConnectTransitGatewayAttachment.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, location_name: "SseConnectId"))
    SseConnectTransitGatewayAttachment.add_member(:owner_account_id, Shapes::ShapeRef.new(shape: AWSAccountId, location_name: "OwnerAccountId"))
    SseConnectTransitGatewayAttachment.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    SseConnectTransitGatewayAttachment.add_member(:transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: TransitGatewayAttachmentId, location_name: "TransitGatewayAttachmentId"))
    SseConnectTransitGatewayAttachment.add_member(:state, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentState, location_name: "State"))
    SseConnectTransitGatewayAttachment.add_member(:state_reason, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentStateReason, location_name: "StateReason"))
    SseConnectTransitGatewayAttachment.add_member(:created_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "CreatedAt"))
    SseConnectTransitGatewayAttachment.add_member(:updated_at, Shapes::ShapeRef.new(shape: DateTime, location_name: "UpdatedAt"))
    SseConnectTransitGatewayAttachment.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, location_name: "Tags"))
    SseConnectTransitGatewayAttachment.struct_class = Types::SseConnectTransitGatewayAttachment

    SseConnectTransitGatewayAttachmentList.member = Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachment)

    SseConnectTransitGatewayAttachmentStateReason.add_member(:code, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentStateReasonCode, location_name: "Code"))
    SseConnectTransitGatewayAttachmentStateReason.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, location_name: "Message"))
    SseConnectTransitGatewayAttachmentStateReason.struct_class = Types::SseConnectTransitGatewayAttachmentStateReason

    SseRegionList.member = Shapes::ShapeRef.new(shape: SseConnectSseRegion)

    SseRegionNameList.member = Shapes::ShapeRef.new(shape: ExternalRegionCode)

    SseRouteCoreNetworkDestination.add_member(:sse_connect_core_network_attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "SseConnectCoreNetworkAttachmentId"))
    SseRouteCoreNetworkDestination.struct_class = Types::SseRouteCoreNetworkDestination

    SseRouteSseDestination.add_member(:sse_region, Shapes::ShapeRef.new(shape: ExternalRegionCode, location_name: "SseRegion"))
    SseRouteSseDestination.add_member(:sse_vendor, Shapes::ShapeRef.new(shape: SseVendor, location_name: "SseVendor"))
    SseRouteSseDestination.add_member(:sse_route_type, Shapes::ShapeRef.new(shape: SseRouteType, location_name: "SseRouteType"))
    SseRouteSseDestination.struct_class = Types::SseRouteSseDestination

    SseRouteTransitGatewayDestination.add_member(:sse_connect_transit_gateway_attachment_id, Shapes::ShapeRef.new(shape: SseConnectTransitGatewayAttachmentId, location_name: "SseConnectTransitGatewayAttachmentId"))
    SseRouteTransitGatewayDestination.struct_class = Types::SseRouteTransitGatewayDestination

    StartCoreNetworkPolicyDryRunRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    StartCoreNetworkPolicyDryRunRequest.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, required: true, location: "uri", location_name: "policyVersionId"))
    StartCoreNetworkPolicyDryRunRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    StartCoreNetworkPolicyDryRunRequest.struct_class = Types::StartCoreNetworkPolicyDryRunRequest

    StartCoreNetworkPolicyDryRunResponse.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, location_name: "CoreNetworkId"))
    StartCoreNetworkPolicyDryRunResponse.add_member(:policy_version_id, Shapes::ShapeRef.new(shape: Integer, location_name: "PolicyVersionId"))
    StartCoreNetworkPolicyDryRunResponse.add_member(:dry_run_state, Shapes::ShapeRef.new(shape: DryRunState, location_name: "DryRunState"))
    StartCoreNetworkPolicyDryRunResponse.struct_class = Types::StartCoreNetworkPolicyDryRunResponse

    StartOrganizationServiceAccessUpdateRequest.add_member(:action, Shapes::ShapeRef.new(shape: Action, required: true, location_name: "Action"))
    StartOrganizationServiceAccessUpdateRequest.struct_class = Types::StartOrganizationServiceAccessUpdateRequest

    StartOrganizationServiceAccessUpdateResponse.add_member(:organization_status, Shapes::ShapeRef.new(shape: OrganizationStatus, location_name: "OrganizationStatus"))
    StartOrganizationServiceAccessUpdateResponse.struct_class = Types::StartOrganizationServiceAccessUpdateResponse

    StartRouteAnalysisRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    StartRouteAnalysisRequest.add_member(:source, Shapes::ShapeRef.new(shape: RouteAnalysisEndpointOptionsSpecification, required: true, location_name: "Source"))
    StartRouteAnalysisRequest.add_member(:destination, Shapes::ShapeRef.new(shape: RouteAnalysisEndpointOptionsSpecification, required: true, location_name: "Destination"))
    StartRouteAnalysisRequest.add_member(:include_return_path, Shapes::ShapeRef.new(shape: Boolean, location_name: "IncludeReturnPath"))
    StartRouteAnalysisRequest.add_member(:use_middleboxes, Shapes::ShapeRef.new(shape: Boolean, location_name: "UseMiddleboxes"))
    StartRouteAnalysisRequest.struct_class = Types::StartRouteAnalysisRequest

    StartRouteAnalysisResponse.add_member(:route_analysis, Shapes::ShapeRef.new(shape: RouteAnalysis, location_name: "RouteAnalysis"))
    StartRouteAnalysisResponse.struct_class = Types::StartRouteAnalysisResponse

    SubnetArnList.member = Shapes::ShapeRef.new(shape: SubnetArn)

    Tag.add_member(:key, Shapes::ShapeRef.new(shape: TagKey, location_name: "Key"))
    Tag.add_member(:value, Shapes::ShapeRef.new(shape: TagValue, location_name: "Value"))
    Tag.struct_class = Types::Tag

    TagKeyList.member = Shapes::ShapeRef.new(shape: TagKey)

    TagList.member = Shapes::ShapeRef.new(shape: Tag)

    TagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn", metadata: {"contextParam" => {"name" => "ResourceARN"}}))
    TagResourceRequest.add_member(:tags, Shapes::ShapeRef.new(shape: TagList, required: true, location_name: "Tags"))
    TagResourceRequest.struct_class = Types::TagResourceRequest

    TagResourceResponse.struct_class = Types::TagResourceResponse

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: RetryAfterSeconds, location: "header", location_name: "Retry-After"))
    ThrottlingException.struct_class = Types::ThrottlingException

    TransitGatewayArnList.member = Shapes::ShapeRef.new(shape: TransitGatewayArn)

    TransitGatewayConnectPeerArnList.member = Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerArn)

    TransitGatewayConnectPeerAssociation.add_member(:transit_gateway_connect_peer_arn, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerArn, location_name: "TransitGatewayConnectPeerArn"))
    TransitGatewayConnectPeerAssociation.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    TransitGatewayConnectPeerAssociation.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, location_name: "DeviceId"))
    TransitGatewayConnectPeerAssociation.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    TransitGatewayConnectPeerAssociation.add_member(:state, Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerAssociationState, location_name: "State"))
    TransitGatewayConnectPeerAssociation.struct_class = Types::TransitGatewayConnectPeerAssociation

    TransitGatewayConnectPeerAssociationList.member = Shapes::ShapeRef.new(shape: TransitGatewayConnectPeerAssociation)

    TransitGatewayPeering.add_member(:peering, Shapes::ShapeRef.new(shape: Peering, location_name: "Peering"))
    TransitGatewayPeering.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    TransitGatewayPeering.add_member(:transit_gateway_peering_attachment_id, Shapes::ShapeRef.new(shape: TransitGatewayPeeringAttachmentId, location_name: "TransitGatewayPeeringAttachmentId"))
    TransitGatewayPeering.struct_class = Types::TransitGatewayPeering

    TransitGatewayRegistration.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, location_name: "GlobalNetworkId"))
    TransitGatewayRegistration.add_member(:transit_gateway_arn, Shapes::ShapeRef.new(shape: TransitGatewayArn, location_name: "TransitGatewayArn"))
    TransitGatewayRegistration.add_member(:state, Shapes::ShapeRef.new(shape: TransitGatewayRegistrationStateReason, location_name: "State"))
    TransitGatewayRegistration.struct_class = Types::TransitGatewayRegistration

    TransitGatewayRegistrationList.member = Shapes::ShapeRef.new(shape: TransitGatewayRegistration)

    TransitGatewayRegistrationStateReason.add_member(:code, Shapes::ShapeRef.new(shape: TransitGatewayRegistrationState, location_name: "Code"))
    TransitGatewayRegistrationStateReason.add_member(:message, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Message"))
    TransitGatewayRegistrationStateReason.struct_class = Types::TransitGatewayRegistrationStateReason

    TransitGatewayRouteTableAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    TransitGatewayRouteTableAttachment.add_member(:peering_id, Shapes::ShapeRef.new(shape: PeeringId, location_name: "PeeringId"))
    TransitGatewayRouteTableAttachment.add_member(:transit_gateway_route_table_arn, Shapes::ShapeRef.new(shape: TransitGatewayRouteTableArn, location_name: "TransitGatewayRouteTableArn"))
    TransitGatewayRouteTableAttachment.struct_class = Types::TransitGatewayRouteTableAttachment

    UntagResourceRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn", metadata: {"contextParam" => {"name" => "ResourceARN"}}))
    UntagResourceRequest.add_member(:tag_keys, Shapes::ShapeRef.new(shape: TagKeyList, required: true, location: "querystring", location_name: "tagKeys"))
    UntagResourceRequest.struct_class = Types::UntagResourceRequest

    UntagResourceResponse.struct_class = Types::UntagResourceResponse

    UpdateAttachmentNatConfigurationRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    UpdateAttachmentNatConfigurationRequest.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportValue, location_name: "NatGatewaySupport"))
    UpdateAttachmentNatConfigurationRequest.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    UpdateAttachmentNatConfigurationRequest.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleRequestList, location_name: "NatGatewayRules"))
    UpdateAttachmentNatConfigurationRequest.add_member(:client_token, Shapes::ShapeRef.new(shape: ClientToken, location_name: "ClientToken", metadata: {"idempotencyToken" => true}))
    UpdateAttachmentNatConfigurationRequest.struct_class = Types::UpdateAttachmentNatConfigurationRequest

    UpdateAttachmentNatConfigurationResponse.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, location_name: "AttachmentId"))
    UpdateAttachmentNatConfigurationResponse.add_member(:nat_gateway_support, Shapes::ShapeRef.new(shape: NatGatewaySupportState, location_name: "NatGatewaySupport"))
    UpdateAttachmentNatConfigurationResponse.add_member(:nat_system_route_support, Shapes::ShapeRef.new(shape: BoxedBoolean, location_name: "NatSystemRouteSupport"))
    UpdateAttachmentNatConfigurationResponse.add_member(:nat_gateway_rules, Shapes::ShapeRef.new(shape: NatRuleList, location_name: "NatGatewayRules"))
    UpdateAttachmentNatConfigurationResponse.struct_class = Types::UpdateAttachmentNatConfigurationResponse

    UpdateConnectionRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateConnectionRequest.add_member(:connection_id, Shapes::ShapeRef.new(shape: ConnectionId, required: true, location: "uri", location_name: "connectionId"))
    UpdateConnectionRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "LinkId"))
    UpdateConnectionRequest.add_member(:connected_link_id, Shapes::ShapeRef.new(shape: LinkId, location_name: "ConnectedLinkId"))
    UpdateConnectionRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateConnectionRequest.struct_class = Types::UpdateConnectionRequest

    UpdateConnectionResponse.add_member(:connection, Shapes::ShapeRef.new(shape: Connection, location_name: "Connection"))
    UpdateConnectionResponse.struct_class = Types::UpdateConnectionResponse

    UpdateContextStoreRequest.add_member(:context_store_id, Shapes::ShapeRef.new(shape: ContextStoreId, required: true, location: "uri", location_name: "contextStoreId"))
    UpdateContextStoreRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateContextStoreRequest.struct_class = Types::UpdateContextStoreRequest

    UpdateContextStoreResponse.add_member(:context_store, Shapes::ShapeRef.new(shape: ContextStore, location_name: "ContextStore"))
    UpdateContextStoreResponse.struct_class = Types::UpdateContextStoreResponse

    UpdateCoreNetworkRequest.add_member(:core_network_id, Shapes::ShapeRef.new(shape: CoreNetworkId, required: true, location: "uri", location_name: "coreNetworkId"))
    UpdateCoreNetworkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateCoreNetworkRequest.struct_class = Types::UpdateCoreNetworkRequest

    UpdateCoreNetworkResponse.add_member(:core_network, Shapes::ShapeRef.new(shape: CoreNetwork, location_name: "CoreNetwork"))
    UpdateCoreNetworkResponse.struct_class = Types::UpdateCoreNetworkResponse

    UpdateDeviceRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateDeviceRequest.add_member(:device_id, Shapes::ShapeRef.new(shape: DeviceId, required: true, location: "uri", location_name: "deviceId"))
    UpdateDeviceRequest.add_member(:aws_location, Shapes::ShapeRef.new(shape: AWSLocation, location_name: "AWSLocation"))
    UpdateDeviceRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateDeviceRequest.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    UpdateDeviceRequest.add_member(:vendor, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Vendor"))
    UpdateDeviceRequest.add_member(:model, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Model"))
    UpdateDeviceRequest.add_member(:serial_number, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "SerialNumber"))
    UpdateDeviceRequest.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    UpdateDeviceRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, location_name: "SiteId"))
    UpdateDeviceRequest.struct_class = Types::UpdateDeviceRequest

    UpdateDeviceResponse.add_member(:device, Shapes::ShapeRef.new(shape: Device, location_name: "Device"))
    UpdateDeviceResponse.struct_class = Types::UpdateDeviceResponse

    UpdateDirectConnectGatewayAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    UpdateDirectConnectGatewayAttachmentRequest.add_member(:edge_locations, Shapes::ShapeRef.new(shape: ExternalRegionCodeList, location_name: "EdgeLocations"))
    UpdateDirectConnectGatewayAttachmentRequest.struct_class = Types::UpdateDirectConnectGatewayAttachmentRequest

    UpdateDirectConnectGatewayAttachmentResponse.add_member(:direct_connect_gateway_attachment, Shapes::ShapeRef.new(shape: DirectConnectGatewayAttachment, location_name: "DirectConnectGatewayAttachment"))
    UpdateDirectConnectGatewayAttachmentResponse.struct_class = Types::UpdateDirectConnectGatewayAttachmentResponse

    UpdateGlobalNetworkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateGlobalNetworkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateGlobalNetworkRequest.struct_class = Types::UpdateGlobalNetworkRequest

    UpdateGlobalNetworkResponse.add_member(:global_network, Shapes::ShapeRef.new(shape: GlobalNetwork, location_name: "GlobalNetwork"))
    UpdateGlobalNetworkResponse.struct_class = Types::UpdateGlobalNetworkResponse

    UpdateLinkRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateLinkRequest.add_member(:link_id, Shapes::ShapeRef.new(shape: LinkId, required: true, location: "uri", location_name: "linkId"))
    UpdateLinkRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateLinkRequest.add_member(:type, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Type"))
    UpdateLinkRequest.add_member(:bandwidth, Shapes::ShapeRef.new(shape: Bandwidth, location_name: "Bandwidth"))
    UpdateLinkRequest.add_member(:provider, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Provider"))
    UpdateLinkRequest.struct_class = Types::UpdateLinkRequest

    UpdateLinkResponse.add_member(:link, Shapes::ShapeRef.new(shape: Link, location_name: "Link"))
    UpdateLinkResponse.struct_class = Types::UpdateLinkResponse

    UpdateNetworkResourceMetadataRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateNetworkResourceMetadataRequest.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, required: true, location: "uri", location_name: "resourceArn"))
    UpdateNetworkResourceMetadataRequest.add_member(:metadata, Shapes::ShapeRef.new(shape: NetworkResourceMetadataMap, required: true, location_name: "Metadata"))
    UpdateNetworkResourceMetadataRequest.struct_class = Types::UpdateNetworkResourceMetadataRequest

    UpdateNetworkResourceMetadataResponse.add_member(:resource_arn, Shapes::ShapeRef.new(shape: ResourceArn, location_name: "ResourceArn"))
    UpdateNetworkResourceMetadataResponse.add_member(:metadata, Shapes::ShapeRef.new(shape: NetworkResourceMetadataMap, location_name: "Metadata"))
    UpdateNetworkResourceMetadataResponse.struct_class = Types::UpdateNetworkResourceMetadataResponse

    UpdateNetworkScopeRequest.add_member(:network_scope_id, Shapes::ShapeRef.new(shape: NetworkScopeId, required: true, location: "uri", location_name: "networkScopeId"))
    UpdateNetworkScopeRequest.add_member(:name, Shapes::ShapeRef.new(shape: ResourceName, location_name: "Name"))
    UpdateNetworkScopeRequest.add_member(:network_scope_regions, Shapes::ShapeRef.new(shape: NetworkScopeRegionList, location_name: "NetworkScopeRegions"))
    UpdateNetworkScopeRequest.struct_class = Types::UpdateNetworkScopeRequest

    UpdateNetworkScopeResponse.add_member(:network_scope, Shapes::ShapeRef.new(shape: NetworkScope, required: true, location_name: "NetworkScope"))
    UpdateNetworkScopeResponse.struct_class = Types::UpdateNetworkScopeResponse

    UpdateSiteRequest.add_member(:global_network_id, Shapes::ShapeRef.new(shape: GlobalNetworkId, required: true, location: "uri", location_name: "globalNetworkId"))
    UpdateSiteRequest.add_member(:site_id, Shapes::ShapeRef.new(shape: SiteId, required: true, location: "uri", location_name: "siteId"))
    UpdateSiteRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateSiteRequest.add_member(:location, Shapes::ShapeRef.new(shape: Location, location_name: "Location"))
    UpdateSiteRequest.struct_class = Types::UpdateSiteRequest

    UpdateSiteResponse.add_member(:site, Shapes::ShapeRef.new(shape: Site, location_name: "Site"))
    UpdateSiteResponse.struct_class = Types::UpdateSiteResponse

    UpdateSseConnectRequest.add_member(:sse_connect_id, Shapes::ShapeRef.new(shape: SseConnectId, required: true, location: "uri", location_name: "SseConnectId"))
    UpdateSseConnectRequest.add_member(:sse_regions, Shapes::ShapeRef.new(shape: SseRegionNameList, location_name: "SseRegions"))
    UpdateSseConnectRequest.add_member(:description, Shapes::ShapeRef.new(shape: ConstrainedString, location_name: "Description"))
    UpdateSseConnectRequest.add_member(:dry_run, Shapes::ShapeRef.new(shape: Boolean, location_name: "DryRun", metadata: {"box" => true}))
    UpdateSseConnectRequest.struct_class = Types::UpdateSseConnectRequest

    UpdateSseConnectResponse.add_member(:sse_connect, Shapes::ShapeRef.new(shape: SseConnect, location_name: "SseConnect"))
    UpdateSseConnectResponse.struct_class = Types::UpdateSseConnectResponse

    UpdateVpcAttachmentRequest.add_member(:attachment_id, Shapes::ShapeRef.new(shape: AttachmentId, required: true, location: "uri", location_name: "attachmentId"))
    UpdateVpcAttachmentRequest.add_member(:add_subnet_arns, Shapes::ShapeRef.new(shape: SubnetArnList, location_name: "AddSubnetArns"))
    UpdateVpcAttachmentRequest.add_member(:remove_subnet_arns, Shapes::ShapeRef.new(shape: SubnetArnList, location_name: "RemoveSubnetArns"))
    UpdateVpcAttachmentRequest.add_member(:options, Shapes::ShapeRef.new(shape: VpcOptions, location_name: "Options"))
    UpdateVpcAttachmentRequest.struct_class = Types::UpdateVpcAttachmentRequest

    UpdateVpcAttachmentResponse.add_member(:vpc_attachment, Shapes::ShapeRef.new(shape: VpcAttachment, location_name: "VpcAttachment"))
    UpdateVpcAttachmentResponse.struct_class = Types::UpdateVpcAttachmentResponse

    ValidationException.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ValidationException.add_member(:reason, Shapes::ShapeRef.new(shape: ValidationExceptionReason, location_name: "Reason"))
    ValidationException.add_member(:fields, Shapes::ShapeRef.new(shape: ValidationExceptionFieldList, location_name: "Fields"))
    ValidationException.add_member(:reason_code, Shapes::ShapeRef.new(shape: ErrorReasonCode, location_name: "ReasonCode"))
    ValidationException.struct_class = Types::ValidationException

    ValidationExceptionField.add_member(:name, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Name"))
    ValidationExceptionField.add_member(:message, Shapes::ShapeRef.new(shape: ServerSideString, required: true, location_name: "Message"))
    ValidationExceptionField.struct_class = Types::ValidationExceptionField

    ValidationExceptionFieldList.member = Shapes::ShapeRef.new(shape: ValidationExceptionField)

    Via.add_member(:network_function_groups, Shapes::ShapeRef.new(shape: NetworkFunctionGroupList, location_name: "NetworkFunctionGroups"))
    Via.add_member(:with_edge_overrides, Shapes::ShapeRef.new(shape: WithEdgeOverridesList, location_name: "WithEdgeOverrides"))
    Via.struct_class = Types::Via

    VpcAttachment.add_member(:attachment, Shapes::ShapeRef.new(shape: Attachment, location_name: "Attachment"))
    VpcAttachment.add_member(:subnet_arns, Shapes::ShapeRef.new(shape: SubnetArnList, location_name: "SubnetArns"))
    VpcAttachment.add_member(:options, Shapes::ShapeRef.new(shape: VpcOptions, location_name: "Options"))
    VpcAttachment.struct_class = Types::VpcAttachment

    VpcOptions.add_member(:ipv_6_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "Ipv6Support"))
    VpcOptions.add_member(:appliance_mode_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "ApplianceModeSupport"))
    VpcOptions.add_member(:dns_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "DnsSupport"))
    VpcOptions.add_member(:security_group_referencing_support, Shapes::ShapeRef.new(shape: Boolean, location_name: "SecurityGroupReferencingSupport"))
    VpcOptions.struct_class = Types::VpcOptions

    WhenSentTo.add_member(:when_sent_to_segments_list, Shapes::ShapeRef.new(shape: WhenSentToSegmentsList, location_name: "WhenSentToSegmentsList"))
    WhenSentTo.struct_class = Types::WhenSentTo

    WhenSentToSegmentsList.member = Shapes::ShapeRef.new(shape: ConstrainedString)

    WithEdgeOverridesList.member = Shapes::ShapeRef.new(shape: EdgeOverride)


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2019-07-05"

      api.metadata = {
        "apiVersion" => "2019-07-05",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "networkmanager",
        "jsonVersion" => "1.1",
        "protocol" => "rest-json",
        "protocols" => ["rest-json"],
        "serviceAbbreviation" => "NetworkManager",
        "serviceFullName" => "AWS Network Manager",
        "serviceId" => "NetworkManager",
        "signatureVersion" => "v4",
        "signingName" => "networkmanager",
        "uid" => "networkmanager-2019-07-05",
      }

      api.add_operation(:accept_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AcceptAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/attachments/{attachmentId}/accept"
        o.input = Shapes::ShapeRef.new(shape: AcceptAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: AcceptAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateConnectPeer"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connect-peer-associations"
        o.input = Shapes::ShapeRef.new(shape: AssociateConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateContextStore"
        o.http_method = "POST"
        o.http_request_uri = "/context-stores/{contextStoreId}/associations"
        o.input = Shapes::ShapeRef.new(shape: AssociateContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_customer_gateway, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateCustomerGateway"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/customer-gateway-associations"
        o.input = Shapes::ShapeRef.new(shape: AssociateCustomerGatewayRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateCustomerGatewayResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_link, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateLink"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/link-associations"
        o.input = Shapes::ShapeRef.new(shape: AssociateLinkRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateLinkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_network_scope_principal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateNetworkScopePrincipal"
        o.http_method = "POST"
        o.http_request_uri = "/network-scopes/{networkScopeId}/principals"
        o.input = Shapes::ShapeRef.new(shape: AssociateNetworkScopePrincipalRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateNetworkScopePrincipalResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:associate_transit_gateway_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "AssociateTransitGatewayConnectPeer"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-connect-peer-associations"
        o.input = Shapes::ShapeRef.new(shape: AssociateTransitGatewayConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: AssociateTransitGatewayConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_connect_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateConnectAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/connect-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateConnectAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateConnectAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateConnectPeer"
        o.http_method = "POST"
        o.http_request_uri = "/connect-peers"
        o.input = Shapes::ShapeRef.new(shape: CreateConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateConnection"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connections"
        o.input = Shapes::ShapeRef.new(shape: CreateConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateContextStore"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/context-stores"
        o.input = Shapes::ShapeRef.new(shape: CreateContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_core_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCoreNetwork"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks"
        o.input = Shapes::ShapeRef.new(shape: CreateCoreNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCoreNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: CoreNetworkPolicyException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_core_network_prefix_list_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateCoreNetworkPrefixListAssociation"
        o.http_method = "POST"
        o.http_request_uri = "/prefix-list"
        o.input = Shapes::ShapeRef.new(shape: CreateCoreNetworkPrefixListAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateCoreNetworkPrefixListAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_device, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDevice"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/devices"
        o.input = Shapes::ShapeRef.new(shape: CreateDeviceRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDeviceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_direct_connect_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateDirectConnectGatewayAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/direct-connect-gateway-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateDirectConnectGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateDirectConnectGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_global_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateGlobalNetwork"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks"
        o.input = Shapes::ShapeRef.new(shape: CreateGlobalNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateGlobalNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_link, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateLink"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/links"
        o.input = Shapes::ShapeRef.new(shape: CreateLinkRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateLinkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_network_scope, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateNetworkScope"
        o.http_method = "POST"
        o.http_request_uri = "/network-scopes"
        o.input = Shapes::ShapeRef.new(shape: CreateNetworkScopeRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateNetworkScopeResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_site, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSite"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/sites"
        o.input = Shapes::ShapeRef.new(shape: CreateSiteRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSiteResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_site_to_site_vpn_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSiteToSiteVpnAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/site-to-site-vpn-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateSiteToSiteVpnAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSiteToSiteVpnAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_sse_connect, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSseConnect"
        o.http_method = "POST"
        o.http_request_uri = "/sse-connects"
        o.input = Shapes::ShapeRef.new(shape: CreateSseConnectRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSseConnectResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: DryRunOperation)
      end)

      api.add_operation(:create_sse_connect_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSseConnectAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/sse-connect-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateSseConnectAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSseConnectAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_sse_connect_transit_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateSseConnectTransitGatewayAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/sse-connect-tgw-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateSseConnectTransitGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateSseConnectTransitGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: DryRunOperation)
      end)

      api.add_operation(:create_transit_gateway_peering, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTransitGatewayPeering"
        o.http_method = "POST"
        o.http_request_uri = "/transit-gateway-peerings"
        o.input = Shapes::ShapeRef.new(shape: CreateTransitGatewayPeeringRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateTransitGatewayPeeringResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_transit_gateway_route_table_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateTransitGatewayRouteTableAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/transit-gateway-route-table-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateTransitGatewayRouteTableAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateTransitGatewayRouteTableAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:create_vpc_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "CreateVpcAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/vpc-attachments"
        o.input = Shapes::ShapeRef.new(shape: CreateVpcAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: CreateVpcAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteAttachment"
        o.http_method = "DELETE"
        o.http_request_uri = "/attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteConnectPeer"
        o.http_method = "DELETE"
        o.http_request_uri = "/connect-peers/{connectPeerId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteConnection"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connections/{connectionId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteContextStore"
        o.http_method = "DELETE"
        o.http_request_uri = "/context-stores/{contextStoreId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_core_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCoreNetwork"
        o.http_method = "DELETE"
        o.http_request_uri = "/core-networks/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCoreNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCoreNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_core_network_policy_version, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCoreNetworkPolicyVersion"
        o.http_method = "DELETE"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy-versions/{policyVersionId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCoreNetworkPolicyVersionRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCoreNetworkPolicyVersionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:delete_core_network_prefix_list_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteCoreNetworkPrefixListAssociation"
        o.http_method = "DELETE"
        o.http_request_uri = "/prefix-list/{prefixListArn}/core-network/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteCoreNetworkPrefixListAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteCoreNetworkPrefixListAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_device, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteDevice"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/devices/{deviceId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteDeviceRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteDeviceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_global_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteGlobalNetwork"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteGlobalNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteGlobalNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_link, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteLink"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/links/{linkId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteLinkRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteLinkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_network_scope, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteNetworkScope"
        o.http_method = "DELETE"
        o.http_request_uri = "/network-scopes/{networkScopeId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteNetworkScopeRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteNetworkScopeResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_peering, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeletePeering"
        o.http_method = "DELETE"
        o.http_request_uri = "/peerings/{peeringId}"
        o.input = Shapes::ShapeRef.new(shape: DeletePeeringRequest)
        o.output = Shapes::ShapeRef.new(shape: DeletePeeringResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteResourcePolicy"
        o.http_method = "DELETE"
        o.http_request_uri = "/resource-policy/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: DeleteResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_site, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteSite"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/sites/{siteId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteSiteRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteSiteResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:delete_sse_connect, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteSseConnect"
        o.http_method = "DELETE"
        o.http_request_uri = "/sse-connects/{SseConnectId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteSseConnectRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteSseConnectResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: DryRunOperation)
      end)

      api.add_operation(:delete_sse_connect_transit_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeleteSseConnectTransitGatewayAttachment"
        o.http_method = "DELETE"
        o.http_request_uri = "/sse-connect-tgw-attachments/{SseConnectTransitGatewayAttachmentId}"
        o.input = Shapes::ShapeRef.new(shape: DeleteSseConnectTransitGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: DeleteSseConnectTransitGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: DryRunOperation)
      end)

      api.add_operation(:deregister_transit_gateway, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DeregisterTransitGateway"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-registrations/{transitGatewayArn}"
        o.input = Shapes::ShapeRef.new(shape: DeregisterTransitGatewayRequest)
        o.output = Shapes::ShapeRef.new(shape: DeregisterTransitGatewayResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:describe_global_networks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DescribeGlobalNetworks"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks"
        o.input = Shapes::ShapeRef.new(shape: DescribeGlobalNetworksRequest)
        o.output = Shapes::ShapeRef.new(shape: DescribeGlobalNetworksResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:disassociate_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateConnectPeer"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connect-peer-associations/{connectPeerId}"
        o.input = Shapes::ShapeRef.new(shape: DisassociateConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateContextStore"
        o.http_method = "DELETE"
        o.http_request_uri = "/context-stores/{contextStoreId}/associations/{transitGatewayArn}"
        o.input = Shapes::ShapeRef.new(shape: DisassociateContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_customer_gateway, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateCustomerGateway"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/customer-gateway-associations/{customerGatewayArn}"
        o.input = Shapes::ShapeRef.new(shape: DisassociateCustomerGatewayRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateCustomerGatewayResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_link, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateLink"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/link-associations"
        o.input = Shapes::ShapeRef.new(shape: DisassociateLinkRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateLinkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_network_scope_principal, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateNetworkScopePrincipal"
        o.http_method = "DELETE"
        o.http_request_uri = "/network-scopes/{networkScopeId}/principals/{principal}"
        o.input = Shapes::ShapeRef.new(shape: DisassociateNetworkScopePrincipalRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateNetworkScopePrincipalResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:disassociate_transit_gateway_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "DisassociateTransitGatewayConnectPeer"
        o.http_method = "DELETE"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-connect-peer-associations/{transitGatewayConnectPeerArn}"
        o.input = Shapes::ShapeRef.new(shape: DisassociateTransitGatewayConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: DisassociateTransitGatewayConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:execute_core_network_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ExecuteCoreNetworkChangeSet"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-change-sets/{policyVersionId}/execute"
        o.input = Shapes::ShapeRef.new(shape: ExecuteCoreNetworkChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: ExecuteCoreNetworkChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:get_connect_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConnectAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/connect-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetConnectAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConnectAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_connect_peer, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConnectPeer"
        o.http_method = "GET"
        o.http_request_uri = "/connect-peers/{connectPeerId}"
        o.input = Shapes::ShapeRef.new(shape: GetConnectPeerRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConnectPeerResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_connect_peer_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConnectPeerAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connect-peer-associations"
        o.input = Shapes::ShapeRef.new(shape: GetConnectPeerAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConnectPeerAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_connections, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetConnections"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connections"
        o.input = Shapes::ShapeRef.new(shape: GetConnectionsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetConnectionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContextStore"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}"
        o.input = Shapes::ShapeRef.new(shape: GetContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: GetContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_context_store_association, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContextStoreAssociation"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}/associations/{transitGatewayArn}"
        o.input = Shapes::ShapeRef.new(shape: GetContextStoreAssociationRequest)
        o.output = Shapes::ShapeRef.new(shape: GetContextStoreAssociationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_context_version, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetContextVersion"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}/context-version"
        o.input = Shapes::ShapeRef.new(shape: GetContextVersionRequest)
        o.output = Shapes::ShapeRef.new(shape: GetContextVersionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_core_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCoreNetwork"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: GetCoreNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCoreNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_core_network_change_events, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCoreNetworkChangeEvents"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-change-events/{policyVersionId}"
        o.input = Shapes::ShapeRef.new(shape: GetCoreNetworkChangeEventsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCoreNetworkChangeEventsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_core_network_change_set, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCoreNetworkChangeSet"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-change-sets/{policyVersionId}"
        o.input = Shapes::ShapeRef.new(shape: GetCoreNetworkChangeSetRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCoreNetworkChangeSetResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_core_network_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCoreNetworkPolicy"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy"
        o.input = Shapes::ShapeRef.new(shape: GetCoreNetworkPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCoreNetworkPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_customer_gateway_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetCustomerGatewayAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/customer-gateway-associations"
        o.input = Shapes::ShapeRef.new(shape: GetCustomerGatewayAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetCustomerGatewayAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_devices, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDevices"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/devices"
        o.input = Shapes::ShapeRef.new(shape: GetDevicesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDevicesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_direct_connect_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetDirectConnectGatewayAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/direct-connect-gateway-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetDirectConnectGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetDirectConnectGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_link_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLinkAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/link-associations"
        o.input = Shapes::ShapeRef.new(shape: GetLinkAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLinkAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_links, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetLinks"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/links"
        o.input = Shapes::ShapeRef.new(shape: GetLinksRequest)
        o.output = Shapes::ShapeRef.new(shape: GetLinksResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_network_resource_counts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkResourceCounts"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-resource-count"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkResourceCountsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkResourceCountsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_network_resource_relationships, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkResourceRelationships"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-resource-relationships"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkResourceRelationshipsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkResourceRelationshipsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_network_resources, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkResources"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-resources"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkResourcesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkResourcesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_network_routes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkRoutes"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-routes"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkRoutesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkRoutesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_network_scope, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkScope"
        o.http_method = "GET"
        o.http_request_uri = "/network-scopes/{networkScopeId}"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkScopeRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkScopeResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_network_telemetry, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetNetworkTelemetry"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-telemetry"
        o.input = Shapes::ShapeRef.new(shape: GetNetworkTelemetryRequest)
        o.output = Shapes::ShapeRef.new(shape: GetNetworkTelemetryResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetResourcePolicy"
        o.http_method = "GET"
        o.http_request_uri = "/resource-policy/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: GetResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: GetResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_route_analysis, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetRouteAnalysis"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/route-analyses/{routeAnalysisId}"
        o.input = Shapes::ShapeRef.new(shape: GetRouteAnalysisRequest)
        o.output = Shapes::ShapeRef.new(shape: GetRouteAnalysisResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_site_to_site_vpn_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSiteToSiteVpnAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/site-to-site-vpn-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetSiteToSiteVpnAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSiteToSiteVpnAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_sites, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSites"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/sites"
        o.input = Shapes::ShapeRef.new(shape: GetSitesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSitesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_sse_connect, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSseConnect"
        o.http_method = "GET"
        o.http_request_uri = "/sse-connects/{SseConnectId}"
        o.input = Shapes::ShapeRef.new(shape: GetSseConnectRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSseConnectResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_sse_connect_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSseConnectAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/sse-connect-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetSseConnectAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSseConnectAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_sse_connect_routes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSseConnectRoutes"
        o.http_method = "POST"
        o.http_request_uri = "/sse-connects/{SseConnectId}/routes"
        o.input = Shapes::ShapeRef.new(shape: GetSseConnectRoutesRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSseConnectRoutesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_sse_connect_transit_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSseConnectTransitGatewayAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/sse-connect-tgw-attachments/{SseConnectTransitGatewayAttachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetSseConnectTransitGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetSseConnectTransitGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_transit_gateway_connect_peer_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTransitGatewayConnectPeerAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-connect-peer-associations"
        o.input = Shapes::ShapeRef.new(shape: GetTransitGatewayConnectPeerAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTransitGatewayConnectPeerAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_transit_gateway_peering, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTransitGatewayPeering"
        o.http_method = "GET"
        o.http_request_uri = "/transit-gateway-peerings/{peeringId}"
        o.input = Shapes::ShapeRef.new(shape: GetTransitGatewayPeeringRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTransitGatewayPeeringResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_transit_gateway_registrations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTransitGatewayRegistrations"
        o.http_method = "GET"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-registrations"
        o.input = Shapes::ShapeRef.new(shape: GetTransitGatewayRegistrationsRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTransitGatewayRegistrationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:get_transit_gateway_route_table_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetTransitGatewayRouteTableAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/transit-gateway-route-table-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetTransitGatewayRouteTableAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetTransitGatewayRouteTableAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:get_vpc_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetVpcAttachment"
        o.http_method = "GET"
        o.http_request_uri = "/vpc-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: GetVpcAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: GetVpcAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:list_attachment_nat_configurations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAttachmentNatConfigurations"
        o.http_method = "POST"
        o.http_request_uri = "/nat-configurations"
        o.input = Shapes::ShapeRef.new(shape: ListAttachmentNatConfigurationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAttachmentNatConfigurationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_attachment_routing_policy_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAttachmentRoutingPolicyAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/routing-policy-label/core-network/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: ListAttachmentRoutingPolicyAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAttachmentRoutingPolicyAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_attachments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListAttachments"
        o.http_method = "GET"
        o.http_request_uri = "/attachments"
        o.input = Shapes::ShapeRef.new(shape: ListAttachmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListAttachmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_connect_peers, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListConnectPeers"
        o.http_method = "GET"
        o.http_request_uri = "/connect-peers"
        o.input = Shapes::ShapeRef.new(shape: ListConnectPeersRequest)
        o.output = Shapes::ShapeRef.new(shape: ListConnectPeersResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_context_changes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContextChanges"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}/context-changes"
        o.input = Shapes::ShapeRef.new(shape: ListContextChangesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContextChangesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_context_store_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContextStoreAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}/associations"
        o.input = Shapes::ShapeRef.new(shape: ListContextStoreAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContextStoreAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_context_stores, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContextStores"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores"
        o.input = Shapes::ShapeRef.new(shape: ListContextStoresRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContextStoresResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_contexts, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListContexts"
        o.http_method = "GET"
        o.http_request_uri = "/context-stores/{contextStoreId}/contexts"
        o.input = Shapes::ShapeRef.new(shape: ListContextsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListContextsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_core_network_dry_run_routes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCoreNetworkDryRunRoutes"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-dry-run-routes"
        o.input = Shapes::ShapeRef.new(shape: ListCoreNetworkDryRunRoutesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCoreNetworkDryRunRoutesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_core_network_policy_versions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCoreNetworkPolicyVersions"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy-versions"
        o.input = Shapes::ShapeRef.new(shape: ListCoreNetworkPolicyVersionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCoreNetworkPolicyVersionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_core_network_prefix_list_associations, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCoreNetworkPrefixListAssociations"
        o.http_method = "GET"
        o.http_request_uri = "/prefix-list/core-network/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: ListCoreNetworkPrefixListAssociationsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCoreNetworkPrefixListAssociationsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_core_network_routing_information, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCoreNetworkRoutingInformation"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-routing-information"
        o.input = Shapes::ShapeRef.new(shape: ListCoreNetworkRoutingInformationRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCoreNetworkRoutingInformationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_core_networks, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListCoreNetworks"
        o.http_method = "GET"
        o.http_request_uri = "/core-networks"
        o.input = Shapes::ShapeRef.new(shape: ListCoreNetworksRequest)
        o.output = Shapes::ShapeRef.new(shape: ListCoreNetworksResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_network_scope_principals, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListNetworkScopePrincipals"
        o.http_method = "GET"
        o.http_request_uri = "/network-scopes/{networkScopeId}/principals"
        o.input = Shapes::ShapeRef.new(shape: ListNetworkScopePrincipalsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListNetworkScopePrincipalsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_network_scopes, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListNetworkScopes"
        o.http_method = "GET"
        o.http_request_uri = "/network-scopes"
        o.input = Shapes::ShapeRef.new(shape: ListNetworkScopesRequest)
        o.output = Shapes::ShapeRef.new(shape: ListNetworkScopesResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_organization_service_access_status, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListOrganizationServiceAccessStatus"
        o.http_method = "GET"
        o.http_request_uri = "/organizations/service-access"
        o.input = Shapes::ShapeRef.new(shape: ListOrganizationServiceAccessStatusRequest)
        o.output = Shapes::ShapeRef.new(shape: ListOrganizationServiceAccessStatusResponse)
      end)

      api.add_operation(:list_peerings, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListPeerings"
        o.http_method = "GET"
        o.http_request_uri = "/peerings"
        o.input = Shapes::ShapeRef.new(shape: ListPeeringsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListPeeringsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_sse_regions, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSSERegions"
        o.http_method = "GET"
        o.http_request_uri = "/sse-regions"
        o.input = Shapes::ShapeRef.new(shape: ListSSERegionsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSSERegionsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_sse_connect_transit_gateway_attachments, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSseConnectTransitGatewayAttachments"
        o.http_method = "GET"
        o.http_request_uri = "/sse-connect-tgw-attachments"
        o.input = Shapes::ShapeRef.new(shape: ListSseConnectTransitGatewayAttachmentsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSseConnectTransitGatewayAttachmentsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_sse_connects, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListSseConnects"
        o.http_method = "GET"
        o.http_request_uri = "/sse-connects"
        o.input = Shapes::ShapeRef.new(shape: ListSseConnectsRequest)
        o.output = Shapes::ShapeRef.new(shape: ListSseConnectsResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o[:pager] = Aws::Pager.new(
          limit_key: "max_results",
          tokens: {
            "next_token" => "next_token"
          }
        )
      end)

      api.add_operation(:list_tags_for_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "ListTagsForResource"
        o.http_method = "GET"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: ListTagsForResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: ListTagsForResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_attachment_routing_policy_label, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutAttachmentRoutingPolicyLabel"
        o.http_method = "POST"
        o.http_request_uri = "/routing-policy-label"
        o.input = Shapes::ShapeRef.new(shape: PutAttachmentRoutingPolicyLabelRequest)
        o.output = Shapes::ShapeRef.new(shape: PutAttachmentRoutingPolicyLabelResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:put_core_network_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutCoreNetworkPolicy"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy"
        o.input = Shapes::ShapeRef.new(shape: PutCoreNetworkPolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: PutCoreNetworkPolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: CoreNetworkPolicyException)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:put_resource_policy, Seahorse::Model::Operation.new.tap do |o|
        o.name = "PutResourcePolicy"
        o.http_method = "POST"
        o.http_request_uri = "/resource-policy/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: PutResourcePolicyRequest)
        o.output = Shapes::ShapeRef.new(shape: PutResourcePolicyResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:register_transit_gateway, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RegisterTransitGateway"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/transit-gateway-registrations"
        o.input = Shapes::ShapeRef.new(shape: RegisterTransitGatewayRequest)
        o.output = Shapes::ShapeRef.new(shape: RegisterTransitGatewayResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:reject_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RejectAttachment"
        o.http_method = "POST"
        o.http_request_uri = "/attachments/{attachmentId}/reject"
        o.input = Shapes::ShapeRef.new(shape: RejectAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: RejectAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:remove_attachment_routing_policy_label, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RemoveAttachmentRoutingPolicyLabel"
        o.http_method = "DELETE"
        o.http_request_uri = "/routing-policy-label/core-network/{coreNetworkId}/attachment/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: RemoveAttachmentRoutingPolicyLabelRequest)
        o.output = Shapes::ShapeRef.new(shape: RemoveAttachmentRoutingPolicyLabelResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:restore_core_network_policy_version, Seahorse::Model::Operation.new.tap do |o|
        o.name = "RestoreCoreNetworkPolicyVersion"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy-versions/{policyVersionId}/restore"
        o.input = Shapes::ShapeRef.new(shape: RestoreCoreNetworkPolicyVersionRequest)
        o.output = Shapes::ShapeRef.new(shape: RestoreCoreNetworkPolicyVersionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
      end)

      api.add_operation(:start_core_network_policy_dry_run, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartCoreNetworkPolicyDryRun"
        o.http_method = "POST"
        o.http_request_uri = "/core-networks/{coreNetworkId}/core-network-policy-versions/{policyVersionId}/dry-run"
        o.input = Shapes::ShapeRef.new(shape: StartCoreNetworkPolicyDryRunRequest)
        o.output = Shapes::ShapeRef.new(shape: StartCoreNetworkPolicyDryRunResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_organization_service_access_update, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartOrganizationServiceAccessUpdate"
        o.http_method = "POST"
        o.http_request_uri = "/organizations/service-access"
        o.input = Shapes::ShapeRef.new(shape: StartOrganizationServiceAccessUpdateRequest)
        o.output = Shapes::ShapeRef.new(shape: StartOrganizationServiceAccessUpdateResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:start_route_analysis, Seahorse::Model::Operation.new.tap do |o|
        o.name = "StartRouteAnalysis"
        o.http_method = "POST"
        o.http_request_uri = "/global-networks/{globalNetworkId}/route-analyses"
        o.input = Shapes::ShapeRef.new(shape: StartRouteAnalysisRequest)
        o.output = Shapes::ShapeRef.new(shape: StartRouteAnalysisResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:tag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "TagResource"
        o.http_method = "POST"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: TagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: TagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:untag_resource, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UntagResource"
        o.http_method = "DELETE"
        o.http_request_uri = "/tags/{resourceArn}"
        o.input = Shapes::ShapeRef.new(shape: UntagResourceRequest)
        o.output = Shapes::ShapeRef.new(shape: UntagResourceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_attachment_nat_configuration, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateAttachmentNatConfiguration"
        o.http_method = "PATCH"
        o.http_request_uri = "/attachments/{attachmentId}/nat-configuration"
        o.input = Shapes::ShapeRef.new(shape: UpdateAttachmentNatConfigurationRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateAttachmentNatConfigurationResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_connection, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateConnection"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}/connections/{connectionId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateConnectionRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateConnectionResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_context_store, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateContextStore"
        o.http_method = "PATCH"
        o.http_request_uri = "/context-stores/{contextStoreId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateContextStoreRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateContextStoreResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_core_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateCoreNetwork"
        o.http_method = "PATCH"
        o.http_request_uri = "/core-networks/{coreNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateCoreNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateCoreNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_device, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDevice"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}/devices/{deviceId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateDeviceRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateDeviceResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_direct_connect_gateway_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateDirectConnectGatewayAttachment"
        o.http_method = "PATCH"
        o.http_request_uri = "/direct-connect-gateway-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateDirectConnectGatewayAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateDirectConnectGatewayAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_global_network, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateGlobalNetwork"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateGlobalNetworkRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateGlobalNetworkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_link, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateLink"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}/links/{linkId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateLinkRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateLinkResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ServiceQuotaExceededException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_network_resource_metadata, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateNetworkResourceMetadata"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}/network-resources/{resourceArn}/metadata"
        o.input = Shapes::ShapeRef.new(shape: UpdateNetworkResourceMetadataRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateNetworkResourceMetadataResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_network_scope, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateNetworkScope"
        o.http_method = "PATCH"
        o.http_request_uri = "/network-scopes/{networkScopeId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateNetworkScopeRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateNetworkScopeResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_site, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateSite"
        o.http_method = "PATCH"
        o.http_request_uri = "/global-networks/{globalNetworkId}/sites/{siteId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateSiteRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateSiteResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)

      api.add_operation(:update_sse_connect, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateSseConnect"
        o.http_method = "PATCH"
        o.http_request_uri = "/sse-connects/{SseConnectId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateSseConnectRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateSseConnectResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
        o.errors << Shapes::ShapeRef.new(shape: DryRunOperation)
      end)

      api.add_operation(:update_vpc_attachment, Seahorse::Model::Operation.new.tap do |o|
        o.name = "UpdateVpcAttachment"
        o.http_method = "PATCH"
        o.http_request_uri = "/vpc-attachments/{attachmentId}"
        o.input = Shapes::ShapeRef.new(shape: UpdateVpcAttachmentRequest)
        o.output = Shapes::ShapeRef.new(shape: UpdateVpcAttachmentResponse)
        o.errors << Shapes::ShapeRef.new(shape: ValidationException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: ResourceNotFoundException)
        o.errors << Shapes::ShapeRef.new(shape: ConflictException)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
