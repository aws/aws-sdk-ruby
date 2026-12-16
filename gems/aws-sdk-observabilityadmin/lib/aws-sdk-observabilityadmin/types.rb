# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::ObservabilityAdmin
  module Types

    # Indicates you don't have permissions to perform the requested
    # operation. The user or role that is making the request must have at
    # least one IAM permissions policy attached that grants the required
    # permissions. For more information, see [Access management for Amazon
    # Web Services resources][1] in the IAM user guide.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/IAM/latest/UserGuide/access.html
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] amzn_error_type
    #   The name of the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :amzn_error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Condition that matches based on the specific WAF action taken on the
    # request.
    #
    # @!attribute [rw] action
    #   The WAF action to match against (ALLOW, BLOCK, COUNT, CAPTCHA,
    #   CHALLENGE, EXCLUDED\_AS\_COUNT).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ActionCondition AWS API Documentation
    #
    class ActionCondition < Struct.new(
      :action)
      SENSITIVE = []
      include Aws::Structure
    end

    # Advanced event selectors let you create fine-grained selectors for
    # management, data, and network activity events.
    #
    # @!attribute [rw] name
    #   An optional, descriptive name for an advanced event selector, such
    #   as "Log data events for only two S3 buckets".
    #   @return [String]
    #
    # @!attribute [rw] field_selectors
    #   Contains all selector statements in an advanced event selector.
    #   @return [Array<Types::AdvancedFieldSelector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AdvancedEventSelector AWS API Documentation
    #
    class AdvancedEventSelector < Struct.new(
      :name,
      :field_selectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines criteria for selecting resources based on field values.
    #
    # @!attribute [rw] field
    #   The name of the field to use for selection.
    #   @return [String]
    #
    # @!attribute [rw] equals
    #   Matches if the field value equals the specified value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] starts_with
    #   Matches if the field value starts with the specified value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] ends_with
    #   Matches if the field value ends with the specified value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] not_equals
    #   Matches if the field value does not equal the specified value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] not_starts_with
    #   Matches if the field value does not start with the specified value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] not_ends_with
    #   Matches if the field value does not end with the specified value.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AdvancedFieldSelector AWS API Documentation
    #
    class AdvancedFieldSelector < Struct.new(
      :field,
      :equals,
      :starts_with,
      :ends_with,
      :not_equals,
      :not_starts_with,
      :not_ends_with)
      SENSITIVE = []
      include Aws::Structure
    end

    # Selects every Azure subscription that Azure role-based access control
    # (Azure RBAC) allows the connector to read. Subscriptions that the
    # connector can read later are included automatically.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AllSubscriptions AWS API Documentation
    #
    class AllSubscriptions < Aws::EmptyStructure; end

    # Configuration for Flow Log Storage Accounts that the setup creates,
    # one in each Region that ingests Flow Logs.
    #
    # @!attribute [rw] retention_days
    #   The number of days that the created Storage Accounts keep Flow Logs.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureAwsManagedFlowLogs AWS API Documentation
    #
    class AzureAwsManagedFlowLogs < Struct.new(
      :retention_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration of a connector to Microsoft Azure.
    #
    # @!attribute [rw] tenant_identifier
    #   The ID of the Microsoft Entra ID tenant.
    #   @return [String]
    #
    # @!attribute [rw] client_identifier
    #   The application (client) ID of the Azure app registration. The app
    #   registration must have a federated identity credential that trusts
    #   the Amazon Web Services OpenID Connect (OIDC) issuer for your
    #   account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureConnectorConfiguration AWS API Documentation
    #
    class AzureConnectorConfiguration < Struct.new(
      :tenant_identifier,
      :client_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # The type of Azure resource to list. Specify one type.
    #
    # @note AzureConnectorQuery is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] management_groups
    #   Lists Azure management groups.
    #   @return [Types::AzureManagementGroupsQuery]
    #
    # @!attribute [rw] subscriptions
    #   Lists Azure subscriptions.
    #   @return [Types::AzureSubscriptionsQuery]
    #
    # @!attribute [rw] resource_types
    #   Lists the Azure resource types that have resources in scope.
    #   @return [Types::AzureResourceTypesQuery]
    #
    # @!attribute [rw] regions
    #   Lists the Azure Regions that have resources in scope.
    #   @return [Types::AzureRegionsQuery]
    #
    # @!attribute [rw] resource_ids
    #   Lists Azure resources.
    #   @return [Types::AzureResourceIdsQuery]
    #
    # @!attribute [rw] event_hubs
    #   Lists Azure Event Hubs.
    #   @return [Types::AzureEventHubsQuery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureConnectorQuery AWS API Documentation
    #
    class AzureConnectorQuery < Struct.new(
      :management_groups,
      :subscriptions,
      :resource_types,
      :regions,
      :resource_ids,
      :event_hubs,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ManagementGroups < AzureConnectorQuery; end
      class Subscriptions < AzureConnectorQuery; end
      class ResourceTypes < AzureConnectorQuery; end
      class Regions < AzureConnectorQuery; end
      class ResourceIds < AzureConnectorQuery; end
      class EventHubs < AzureConnectorQuery; end
      class Unknown < AzureConnectorQuery; end
    end

    # The results of an Azure discovery query. The populated member matches
    # the member of the query.
    #
    # @note AzureConnectorQueryResults is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AzureConnectorQueryResults corresponding to the set member.
    #
    # @!attribute [rw] management_groups
    #   The Azure management groups.
    #   @return [Array<Types::AzureManagementGroupSummary>]
    #
    # @!attribute [rw] subscriptions
    #   The Azure subscriptions.
    #   @return [Array<Types::AzureSubscriptionSummary>]
    #
    # @!attribute [rw] resource_types
    #   The Azure resource types.
    #   @return [Array<String>]
    #
    # @!attribute [rw] regions
    #   The Azure Regions.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resource_ids
    #   The Azure resources.
    #   @return [Array<Types::AzureResourceIdentifierSummary>]
    #
    # @!attribute [rw] event_hubs
    #   The Azure Event Hubs.
    #   @return [Array<Types::AzureEventHubSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureConnectorQueryResults AWS API Documentation
    #
    class AzureConnectorQueryResults < Struct.new(
      :management_groups,
      :subscriptions,
      :resource_types,
      :regions,
      :resource_ids,
      :event_hubs,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ManagementGroups < AzureConnectorQueryResults; end
      class Subscriptions < AzureConnectorQueryResults; end
      class ResourceTypes < AzureConnectorQueryResults; end
      class Regions < AzureConnectorQueryResults; end
      class ResourceIds < AzureConnectorQueryResults; end
      class EventHubs < AzureConnectorQueryResults; end
      class Unknown < AzureConnectorQueryResults; end
    end

    # Configuration for existing Azure Storage Accounts that already receive
    # your Flow Logs.
    #
    # @!attribute [rw] storage_accounts
    #   The Storage Accounts that store your Flow Logs, listed by Azure
    #   Region. Each Region can appear only once, and each Storage Account
    #   can appear only once across all Regions.
    #   @return [Array<Types::AzureFlowLogStorageAccountScope>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureCustomerManagedFlowLogs AWS API Documentation
    #
    class AzureCustomerManagedFlowLogs < Struct.new(
      :storage_accounts)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration of the Azure Event Hubs that the setup creates to
    # deliver resource logs.
    #
    # @!attribute [rw] tier
    #   The Event Hubs namespace tier.
    #   @return [String]
    #
    # @!attribute [rw] partition_count
    #   The number of partitions in each Event Hub. The Standard tier allows
    #   1–32 partitions and the Premium tier allows 1–100. On the Standard
    #   tier, you can't change this value after the setup creates the Event
    #   Hub.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureEventHubConfiguration AWS API Documentation
    #
    class AzureEventHubConfiguration < Struct.new(
      :tier,
      :partition_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Azure Event Hub.
    #
    # @!attribute [rw] resource_id
    #   The Azure Resource Manager ID of the Event Hub.
    #   @return [String]
    #
    # @!attribute [rw] event_hub_name
    #   The name of the Event Hub.
    #   @return [String]
    #
    # @!attribute [rw] namespace_name
    #   The name of the Event Hubs namespace that contains the Event Hub.
    #   @return [String]
    #
    # @!attribute [rw] fully_qualified_namespace
    #   The fully qualified host name of the Event Hubs namespace, for
    #   example `<namespace>.servicebus.windows.net`. The suffix differs in
    #   sovereign clouds.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Azure Region of the Event Hub, for example `eastus`.
    #   @return [String]
    #
    # @!attribute [rw] subscription_id
    #   The Azure subscription that contains the Event Hub.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureEventHubSummary AWS API Documentation
    #
    class AzureEventHubSummary < Struct.new(
      :resource_id,
      :event_hub_name,
      :namespace_name,
      :fully_qualified_namespace,
      :region,
      :subscription_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists Azure Event Hubs.
    #
    # @!attribute [rw] scope
    #   Limits the query to a management group or to specific subscriptions.
    #   @return [Types::AzureQueryScope]
    #
    # @!attribute [rw] namespace_name
    #   Limits the results to Event Hubs in this namespace.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   Limits the results to one Azure Region, for example `eastus`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureEventHubsQuery AWS API Documentation
    #
    class AzureEventHubsQuery < Struct.new(
      :scope,
      :namespace_name,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Azure Storage Accounts in one Azure Region that store Flow Logs.
    #
    # @!attribute [rw] region
    #   The Azure Region of the Storage Accounts, for example `eastus`.
    #   @return [String]
    #
    # @!attribute [rw] storage_account_ids
    #   The Azure Resource Manager IDs of the Storage Accounts.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureFlowLogStorageAccountScope AWS API Documentation
    #
    class AzureFlowLogStorageAccountScope < Struct.new(
      :region,
      :storage_account_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # The location of your Flow Logs: your existing Storage Accounts, or
    # Storage Accounts that the setup creates. Specify one.
    #
    # @note AzureFlowLogsInfrastructure is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AzureFlowLogsInfrastructure is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AzureFlowLogsInfrastructure corresponding to the set member.
    #
    # @!attribute [rw] customer_managed
    #   Use your existing Storage Accounts that already store Flow Logs.
    #   @return [Types::AzureCustomerManagedFlowLogs]
    #
    # @!attribute [rw] aws_managed
    #   Create one Storage Account in each Azure Region that ingests Flow
    #   Logs, in the subscription specified by `SubscriptionId`.
    #   @return [Types::AzureAwsManagedFlowLogs]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureFlowLogsInfrastructure AWS API Documentation
    #
    class AzureFlowLogsInfrastructure < Struct.new(
      :customer_managed,
      :aws_managed,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CustomerManaged < AzureFlowLogsInfrastructure; end
      class AwsManaged < AzureFlowLogsInfrastructure; end
      class Unknown < AzureFlowLogsInfrastructure; end
    end

    # The choices for the Azure infrastructure that the setup creates.
    #
    # @!attribute [rw] subscription_id
    #   The Azure subscription in which the setup creates the Event Hubs
    #   namespaces and, for `AwsManaged` Flow Logs, the Storage Accounts.
    #   You must specify this value if an `AzureScopeItem` collects
    #   `ResourceLogs`, or if you specify `EventHubs` or `AwsManaged` Flow
    #   Logs.
    #   @return [String]
    #
    # @!attribute [rw] event_hubs
    #   The Event Hubs configuration. Specify exactly one entry, which
    #   applies to the Event Hubs in every Azure Region. This value applies
    #   only if an `AzureScopeItem` collects `ResourceLogs`. If you omit it,
    #   the setup uses default settings.
    #   @return [Array<Types::AzureEventHubConfiguration>]
    #
    # @!attribute [rw] flow_logs
    #   The location of your Flow Logs. You must specify this value if an
    #   `AzureScopeItem` collects `FlowLogs`, and you can specify it only in
    #   that case.
    #   @return [Types::AzureFlowLogsInfrastructure]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureInfrastructure AWS API Documentation
    #
    class AzureInfrastructure < Struct.new(
      :subscription_id,
      :event_hubs,
      :flow_logs)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Azure management group.
    #
    # @!attribute [rw] id
    #   The ID of the management group.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the management group.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the management group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureManagementGroupSummary AWS API Documentation
    #
    class AzureManagementGroupSummary < Struct.new(
      :id,
      :name,
      :display_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists Azure management groups.
    #
    # @!attribute [rw] parent_management_group_id
    #   Lists the management groups under this management group. If you omit
    #   this value, the query starts at the tenant root group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureManagementGroupsQuery AWS API Documentation
    #
    class AzureManagementGroupsQuery < Struct.new(
      :parent_management_group_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Limits a query to a management group or to specific subscriptions.
    #
    # @!attribute [rw] management_group_id
    #   Limits the query to resources under this management group.
    #   @return [String]
    #
    # @!attribute [rw] subscription_ids
    #   Limits the query to these subscriptions. You can specify 1–1000
    #   subscriptions.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureQueryScope AWS API Documentation
    #
    class AzureQueryScope < Struct.new(
      :management_group_id,
      :subscription_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists the Azure Regions that have resources in scope.
    #
    # @!attribute [rw] scope
    #   Limits the query to a management group or to specific subscriptions.
    #   @return [Types::AzureQueryScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureRegionsQuery AWS API Documentation
    #
    class AzureRegionsQuery < Struct.new(
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Azure resources in one Azure Region.
    #
    # @!attribute [rw] region
    #   The Azure Region of the resources, for example `eastus`. Required
    #   because an Azure resource ID doesn't include the Region.
    #   @return [String]
    #
    # @!attribute [rw] resource_ids
    #   The Azure Resource Manager IDs of the resources.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureResourceIdScope AWS API Documentation
    #
    class AzureResourceIdScope < Struct.new(
      :region,
      :resource_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an Azure resource.
    #
    # @!attribute [rw] resource_id
    #   The Azure Resource Manager ID of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The Azure resource type, for example
    #   `Microsoft.Compute/virtualMachines`.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Azure Region of the resource, for example `eastus`.
    #   @return [String]
    #
    # @!attribute [rw] subscription_id
    #   The Azure subscription that contains the resource.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags on the resource. Absent if the resource has no tags.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureResourceIdentifierSummary AWS API Documentation
    #
    class AzureResourceIdentifierSummary < Struct.new(
      :resource_id,
      :resource_type,
      :region,
      :subscription_id,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists Azure resources.
    #
    # @!attribute [rw] scope
    #   Limits the query to a management group or to specific subscriptions.
    #   @return [Types::AzureQueryScope]
    #
    # @!attribute [rw] resource_type
    #   Limits the results to one Azure resource type, for example
    #   `Microsoft.Compute/virtualMachines`.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   Limits the results to one Azure Region, for example `eastus`.
    #   @return [String]
    #
    # @!attribute [rw] tag_filters
    #   Limits the results to resources that have these tags. A resource
    #   must match the filters for all tag keys, and any of the values for
    #   each key. The service matches tag keys and values
    #   case-insensitively, as Azure does.
    #   @return [Array<Types::TagFilter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureResourceIdsQuery AWS API Documentation
    #
    class AzureResourceIdsQuery < Struct.new(
      :scope,
      :resource_type,
      :region,
      :tag_filters)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists the Azure resource types that have resources in
    # scope.
    #
    # @!attribute [rw] scope
    #   Limits the query to a management group or to specific subscriptions.
    #   @return [Types::AzureQueryScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureResourceTypesQuery AWS API Documentation
    #
    class AzureResourceTypesQuery < Struct.new(
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Azure resources to collect telemetry from. These are the resources
    # found by `Subscriptions`, `Regions`, and `ResourceTypes`, optionally
    # narrowed by `TagFilters`, plus any resources listed in `Resources`.
    # You can specify:
    #
    # * `Subscriptions`, `Regions`, and `ResourceTypes` together
    #
    # * `Resources`
    #
    # * Both
    #
    # @!attribute [rw] subscriptions
    #   The subscriptions to find resources in: all subscriptions that the
    #   connector can read, or a list of subscriptions. Required when you
    #   use `Regions` and `ResourceTypes`.
    #   @return [Types::AzureSubscriptionScope]
    #
    # @!attribute [rw] regions
    #   The Azure Regions to find resources in. Required when you use
    #   `Subscriptions` and `ResourceTypes`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resource_types
    #   The Azure resource types to find. Required when you use
    #   `Subscriptions` and `Regions`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] tag_filters
    #   Limits the resources found by `Subscriptions`, `Regions`, and
    #   `ResourceTypes` to those that have these tags. You can specify up to
    #   50 filters.
    #   @return [Array<Types::TagFilter>]
    #
    # @!attribute [rw] resources
    #   Specific Azure resources, listed by Azure Region.
    #   @return [Array<Types::AzureResourceIdScope>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureScope AWS API Documentation
    #
    class AzureScope < Struct.new(
      :subscriptions,
      :regions,
      :resource_types,
      :tag_filters,
      :resources)
      SENSITIVE = []
      include Aws::Structure
    end

    # The telemetry types to collect from a set of Azure resources.
    #
    # @!attribute [rw] telemetry_types
    #   The telemetry types to collect.
    #   @return [Array<String>]
    #
    # @!attribute [rw] scope
    #   The Azure resources to collect telemetry from.
    #   @return [Types::AzureScope]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureScopeItem AWS API Documentation
    #
    class AzureScopeItem < Struct.new(
      :telemetry_types,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # The subscriptions to find resources in: all subscriptions that the
    # connector can read, or a list of subscriptions. Specify one.
    #
    # @note AzureSubscriptionScope is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AzureSubscriptionScope is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AzureSubscriptionScope corresponding to the set member.
    #
    # @!attribute [rw] all
    #   All subscriptions that Azure role-based access control (Azure RBAC)
    #   allows the connector to read. Subscriptions that the connector can
    #   read later are included automatically.
    #   @return [Types::AllSubscriptions]
    #
    # @!attribute [rw] ids
    #   A list of 1–1000 subscription IDs.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureSubscriptionScope AWS API Documentation
    #
    class AzureSubscriptionScope < Struct.new(
      :all,
      :ids,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class All < AzureSubscriptionScope; end
      class Ids < AzureSubscriptionScope; end
      class Unknown < AzureSubscriptionScope; end
    end

    # Information about an Azure subscription.
    #
    # @!attribute [rw] subscription_id
    #   The ID of the subscription.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The display name of the subscription.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state of the subscription in Azure, for example `Enabled`.
    #   @return [String]
    #
    # @!attribute [rw] management_group_id
    #   The ID of the management group that contains the subscription.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureSubscriptionSummary AWS API Documentation
    #
    class AzureSubscriptionSummary < Struct.new(
      :subscription_id,
      :display_name,
      :state,
      :management_group_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A query that lists Azure subscriptions.
    #
    # @!attribute [rw] management_group_id
    #   Limits the results to subscriptions under this management group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureSubscriptionsQuery AWS API Documentation
    #
    class AzureSubscriptionsQuery < Struct.new(
      :management_group_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Microsoft Azure source configuration for a third-party telemetry
    # enrichment.
    #
    # @!attribute [rw] aws_config_connector_arn
    #   The Amazon Resource Name (ARN) of the Amazon Web Services Config
    #   connector for the Microsoft Azure tenant to collect resource
    #   metadata from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureTelemetrySourceConfigurationInput AWS API Documentation
    #
    class AzureTelemetrySourceConfigurationInput < Struct.new(
      :aws_config_connector_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Microsoft Azure source configuration of a third-party telemetry
    # enrichment.
    #
    # @!attribute [rw] aws_config_connector_arn
    #   The Amazon Resource Name (ARN) of the Amazon Web Services Config
    #   connector that the enrichment uses.
    #   @return [String]
    #
    # @!attribute [rw] service_linked_recorder_arn
    #   The Amazon Resource Name (ARN) of the service-linked configuration
    #   recorder that CloudWatch created in your account for the enrichment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/AzureTelemetrySourceConfigurationOutput AWS API Documentation
    #
    class AzureTelemetrySourceConfigurationOutput < Struct.new(
      :aws_config_connector_arn,
      :service_linked_recorder_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines how telemetry data should be centralized across an Amazon Web
    # Services Organization, including source and destination
    # configurations.
    #
    # @!attribute [rw] source
    #   Configuration determining the source of the telemetry data to be
    #   centralized.
    #   @return [Types::CentralizationRuleSource]
    #
    # @!attribute [rw] destination
    #   Configuration determining where the telemetry data should be
    #   centralized, backed up, as well as encryption configuration for the
    #   primary and backup destinations.
    #   @return [Types::CentralizationRuleDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CentralizationRule AWS API Documentation
    #
    class CentralizationRule < Struct.new(
      :source,
      :destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration specifying the primary destination for centralized
    # telemetry data.
    #
    # @!attribute [rw] region
    #   The primary destination region to which telemetry data should be
    #   centralized.
    #   @return [String]
    #
    # @!attribute [rw] account
    #   The destination account (within the organization) to which the
    #   telemetry data should be centralized.
    #   @return [String]
    #
    # @!attribute [rw] destination_logs_configuration
    #   Log specific configuration for centralization destination log
    #   groups.
    #   @return [Types::DestinationLogsConfiguration]
    #
    # @!attribute [rw] destination_metrics_configuration
    #   Metric specific configuration for centralization destination
    #   metrics.
    #   @return [Types::DestinationMetricsConfiguration]
    #
    # @!attribute [rw] destination_profiles_configuration
    #   Profile-specific configuration for centralization destination
    #   profiles.
    #   @return [Types::DestinationProfilesConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CentralizationRuleDestination AWS API Documentation
    #
    class CentralizationRuleDestination < Struct.new(
      :region,
      :account,
      :destination_logs_configuration,
      :destination_metrics_configuration,
      :destination_profiles_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration specifying the source of telemetry data to be
    # centralized.
    #
    # @!attribute [rw] regions
    #   The list of source regions from which telemetry data should be
    #   centralized.
    #   @return [Array<String>]
    #
    # @!attribute [rw] scope
    #   The organizational scope from which telemetry data should be
    #   centralized, specified using organization id, accounts or
    #   organizational unit ids.
    #   @return [String]
    #
    # @!attribute [rw] source_logs_configuration
    #   Log specific configuration for centralization source log groups.
    #   @return [Types::SourceLogsConfiguration]
    #
    # @!attribute [rw] source_metrics_configuration
    #   Metric specific configuration for centralization source metrics.
    #   @return [Types::SourceMetricsConfiguration]
    #
    # @!attribute [rw] source_profiles_configuration
    #   Profile-specific configuration for centralization source profiles.
    #   @return [Types::SourceProfilesConfiguration]
    #
    # @!attribute [rw] source_context_graph_configuration
    #   Configuration that enables centralization of the context graph for
    #   the selected sources. Including this configuration in a rule's
    #   source opts the rule into centralizing the context graph for the
    #   selected sources.
    #   @return [Types::SourceContextGraphConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CentralizationRuleSource AWS API Documentation
    #
    class CentralizationRuleSource < Struct.new(
      :regions,
      :scope,
      :source_logs_configuration,
      :source_metrics_configuration,
      :source_profiles_configuration,
      :source_context_graph_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a centralization rule's key properties and status.
    #
    # @!attribute [rw] rule_name
    #   The name of the organization centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the organization centralization
    #   rule.
    #   @return [String]
    #
    # @!attribute [rw] creator_account_id
    #   The Amazon Web Services Account that created the organization
    #   centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the organization centralization rule was created.
    #   @return [Integer]
    #
    # @!attribute [rw] created_region
    #   The Amazon Web Services region where the organization centralization
    #   rule was created.
    #   @return [String]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the organization centralization rule was last
    #   updated.
    #   @return [Integer]
    #
    # @!attribute [rw] rule_health
    #   The health status of the organization centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason why an organization centralization rule is marked
    #   UNHEALTHY.
    #   @return [String]
    #
    # @!attribute [rw] tag_propagation_status
    #   The health status of tag propagation for this rule. This status is
    #   independent of the overall `RuleHealth` for log delivery. Returns
    #   `Healthy` when the most recent tag-propagation attempt succeeded, or
    #   `Unhealthy` when the most recent attempt failed.
    #   @return [String]
    #
    # @!attribute [rw] tag_propagation_failure_reason
    #   The reason tag propagation is unhealthy for this rule. Only present
    #   when `TagPropagationStatus` is `Unhealthy`.
    #   @return [String]
    #
    # @!attribute [rw] context_graph_status
    #   The status of context graph centralization for this rule. Returns
    #   `Provisioning` while the context graph is being set up, `Healthy`
    #   once it is active, or `Unhealthy` if provisioning failed. This
    #   status is independent of the overall `RuleHealth` for log delivery.
    #   @return [String]
    #
    # @!attribute [rw] destination_account_id
    #   The primary destination account of the organization centralization
    #   rule.
    #   @return [String]
    #
    # @!attribute [rw] destination_region
    #   The primary destination region of the organization centralization
    #   rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CentralizationRuleSummary AWS API Documentation
    #
    class CentralizationRuleSummary < Struct.new(
      :rule_name,
      :rule_arn,
      :creator_account_id,
      :created_time_stamp,
      :created_region,
      :last_update_time_stamp,
      :rule_health,
      :failure_reason,
      :tag_propagation_status,
      :tag_propagation_failure_reason,
      :context_graph_status,
      :destination_account_id,
      :destination_region)
      SENSITIVE = []
      include Aws::Structure
    end

    # Parameters specific to Amazon Web Services CloudTrail telemetry
    # configuration.
    #
    # @!attribute [rw] advanced_event_selectors
    #   The advanced event selectors to use for filtering Amazon Web
    #   Services CloudTrail events.
    #   @return [Array<Types::AdvancedEventSelector>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CloudtrailParameters AWS API Documentation
    #
    class CloudtrailParameters < Struct.new(
      :advanced_event_selectors)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single condition that can match based on WAF rule action or label
    # name.
    #
    # @!attribute [rw] action_condition
    #   Matches log records based on the WAF rule action taken (ALLOW,
    #   BLOCK, COUNT, etc.).
    #   @return [Types::ActionCondition]
    #
    # @!attribute [rw] label_name_condition
    #   Matches log records based on WAF rule labels applied to the request.
    #   @return [Types::LabelNameCondition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Condition AWS API Documentation
    #
    class Condition < Struct.new(
      :action_condition,
      :label_name_condition)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provides a summary of pipeline configuration components including
    # sources, processors, and destinations.
    #
    # @!attribute [rw] sources
    #   The list of data sources configured in the pipeline.
    #   @return [Array<Types::Source>]
    #
    # @!attribute [rw] data_sources
    #   The list of data sources that provide telemetry data to the
    #   pipeline.
    #   @return [Array<Types::DataSource>]
    #
    # @!attribute [rw] processors
    #   The list of processors configured in the pipeline for data
    #   transformation.
    #   @return [Array<String>]
    #
    # @!attribute [rw] processor_count
    #   The total number of processors configured in the pipeline.
    #   @return [Integer]
    #
    # @!attribute [rw] sinks
    #   The list of destinations where processed data is sent.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConfigurationSummary AWS API Documentation
    #
    class ConfigurationSummary < Struct.new(
      :sources,
      :data_sources,
      :processors,
      :processor_count,
      :sinks)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested operation conflicts with the current state of the
    # specified resource or with another request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource which is in conflict with the
    #   requested operation.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource which is in conflict with the requested
    #   operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A connector to a third-party cloud provider.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connector.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The cloud provider that the connector connects to.
    #   @return [String]
    #
    # @!attribute [rw] connector_configuration
    #   The configuration for connecting to the third-party cloud provider.
    #   @return [Types::ConnectorConfiguration]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the Amazon Web Services Identity
    #   and Access Management (IAM) role that CloudWatch assumes to obtain
    #   credentials for the third-party cloud provider.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connector.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The time when the connector was created, in milliseconds since the
    #   Unix epoch.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Connector AWS API Documentation
    #
    class Connector < Struct.new(
      :arn,
      :provider,
      :connector_configuration,
      :role_arn,
      :name,
      :created_time_stamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for connecting to a third-party cloud provider.
    # Specify one provider.
    #
    # @note ConnectorConfiguration is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ConnectorConfiguration is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ConnectorConfiguration corresponding to the set member.
    #
    # @!attribute [rw] azure
    #   The configuration of a connector to Microsoft Azure.
    #   @return [Types::AzureConnectorConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConnectorConfiguration AWS API Documentation
    #
    class ConnectorConfiguration < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < ConnectorConfiguration; end
      class Unknown < ConnectorConfiguration; end
    end

    # What to list in a cloud provider. Specify one provider.
    #
    # @note ConnectorQuery is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] azure
    #   The type of Azure resource to list.
    #   @return [Types::AzureConnectorQuery]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConnectorQuery AWS API Documentation
    #
    class ConnectorQuery < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < ConnectorQuery; end
      class Unknown < ConnectorQuery; end
    end

    # The results of a query. The populated member matches the member of the
    # query.
    #
    # @note ConnectorQueryResults is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ConnectorQueryResults corresponding to the set member.
    #
    # @!attribute [rw] azure
    #   The results of an Azure discovery query.
    #   @return [Types::AzureConnectorQueryResults]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConnectorQueryResults AWS API Documentation
    #
    class ConnectorQueryResults < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < ConnectorQueryResults; end
      class Unknown < ConnectorQueryResults; end
    end

    # Summary information about a connector.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the connector.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The cloud provider that the connector connects to.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connector.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The time when the connector was created, in milliseconds since the
    #   Unix epoch.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ConnectorSummary AWS API Documentation
    #
    class ConnectorSummary < Struct.new(
      :arn,
      :provider,
      :name,
      :created_time_stamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   A unique name for the organization-wide centralization rule being
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The configuration details for the organization-wide centralization
    #   rule, including the source configuration and the destination
    #   configuration to centralize telemetry data across the organization.
    #   @return [Types::CentralizationRule]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the organization telemetry
    #   rule resource for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateCentralizationRuleForOrganizationInput AWS API Documentation
    #
    class CreateCentralizationRuleForOrganizationInput < Struct.new(
      :rule_name,
      :rule,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the created organization
    #   centralization rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateCentralizationRuleForOrganizationOutput AWS API Documentation
    #
    class CreateCentralizationRuleForOrganizationOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_configuration
    #   The configuration for connecting to the third-party cloud provider.
    #   @return [Types::ConnectorConfiguration]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the Amazon Web Services Identity
    #   and Access Management (IAM) role that CloudWatch assumes to get
    #   credentials for the third-party cloud provider. The role must trust
    #   the Amazon CloudWatch Observability Admin service principal,
    #   `observabilityadmin.amazonaws.com`. The role must also allow
    #   `sts:GetWebIdentityToken` for the provider's token exchange
    #   audience.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the connector. The name must be unique in the account
    #   and Region (case-sensitive). If another connector already uses the
    #   name, the request fails with a `ConflictException`.
    #
    #   The name can contain letters, digits, hyphens (-), underscores (\_)
    #   and periods (.), and must start with a letter.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags that you want to apply to the connector.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   operation completes no more than one time. If you use an Amazon Web
    #   Services SDK, the SDK generates this value and reuses it on retries.
    #   If this token matches a previous request with the same parameters,
    #   the service returns the connector from the first request without an
    #   error. If you use the same token with different parameters,
    #   including different tags, the service returns a
    #   `ValidationException`. This operation is idempotent when you use the
    #   same token and parameters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateConnectorInput AWS API Documentation
    #
    class CreateConnectorInput < Struct.new(
      :connector_configuration,
      :role_arn,
      :name,
      :tags,
      :client_token)
      SENSITIVE = [:client_token]
      include Aws::Structure
    end

    # @!attribute [rw] connector
    #   The connector that this request created.
    #   @return [Types::Connector]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateConnectorOutput AWS API Documentation
    #
    class CreateConnectorOutput < Struct.new(
      :connector)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that grants Amazon
    #   CloudWatch permission to access the resources needed for the dataset
    #   integration.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the dataset integration
    #   resource for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateDatasetIntegrationInput AWS API Documentation
    #
    class CreateDatasetIntegrationInput < Struct.new(
      :role_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the created dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dataset integration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dataset integration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateDatasetIntegrationOutput AWS API Documentation
    #
    class CreateDatasetIntegrationOutput < Struct.new(
      :arn,
      :role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] encryption
    #   The encryption configuration for the S3 Table integration, including
    #   the encryption algorithm and KMS key settings.
    #   @return [Types::Encryption]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that grants
    #   permissions for the S3 Table integration to access necessary
    #   resources.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the S3 Table integration
    #   resource for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateS3TableIntegrationInput AWS API Documentation
    #
    class CreateS3TableIntegrationInput < Struct.new(
      :encryption,
      :role_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the created S3 Table integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateS3TableIntegrationOutput AWS API Documentation
    #
    class CreateS3TableIntegrationOutput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the telemetry pipeline to create. The name must be
    #   unique within your account.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The configuration that defines how the telemetry pipeline processes
    #   data, including sources, processors, and destinations. For more
    #   information about pipeline components, see the [Amazon CloudWatch
    #   User Guide][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/pipeline-components-reference.html
    #   @return [Types::TelemetryPipelineConfiguration]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the telemetry pipeline
    #   resource for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryPipelineInput AWS API Documentation
    #
    class CreateTelemetryPipelineInput < Struct.new(
      :name,
      :configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the created telemetry pipeline.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryPipelineOutput AWS API Documentation
    #
    class CreateTelemetryPipelineOutput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   A unique name for the organization-wide telemetry rule being
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The configuration details for the organization-wide telemetry rule,
    #   including the resource type, telemetry type, destination
    #   configuration, and selection criteria for which resources the rule
    #   applies to across the organization.
    #   @return [Types::TelemetryRule]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the organization telemetry
    #   rule resource for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRuleForOrganizationInput AWS API Documentation
    #
    class CreateTelemetryRuleForOrganizationInput < Struct.new(
      :rule_name,
      :rule,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the created organization telemetry
    #   rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRuleForOrganizationOutput AWS API Documentation
    #
    class CreateTelemetryRuleForOrganizationOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   A unique name for the telemetry rule being created.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The configuration details for the telemetry rule, including the
    #   resource type, telemetry type, destination configuration, and
    #   selection criteria for which resources the rule applies to.
    #   @return [Types::TelemetryRule]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to associate with the telemetry rule resource
    #   for categorization and management purposes.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRuleInput AWS API Documentation
    #
    class CreateTelemetryRuleInput < Struct.new(
      :rule_name,
      :rule,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the created telemetry rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/CreateTelemetryRuleOutput AWS API Documentation
    #
    class CreateTelemetryRuleOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a data source associated with the telemetry
    # pipeline. For CloudWatch Logs sources, this includes both a name and
    # type extracted from the log event metadata. For third-party sources
    # (such as S3), this includes only a name, with the type field left
    # empty.
    #
    # @!attribute [rw] name
    #   The name of the data source. For CloudWatch Logs sources, this
    #   corresponds to the `data_source_name` from the log event metadata.
    #   For third-party sources, this is either the configured
    #   `data_source_name` or defaults to the plugin name if not specified.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the data source. For CloudWatch Logs sources, this
    #   corresponds to the `data_source_type` from the log event metadata.
    #   For third-party sources, this field is empty.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DataSource AWS API Documentation
    #
    class DataSource < Struct.new(
      :name,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a dataset integration, including
    # its ARN, associated IAM role, and creation and update timestamps, as
    # returned by `ListDatasetIntegrations`.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dataset integration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dataset integration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DatasetIntegrationSummary AWS API Documentation
    #
    class DatasetIntegrationSummary < Struct.new(
      :arn,
      :role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteCentralizationRuleForOrganizationInput AWS API Documentation
    #
    class DeleteCentralizationRuleForOrganizationInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector to delete. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteConnectorInput AWS API Documentation
    #
    class DeleteConnectorInput < Struct.new(
      :connector_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteConnectorOutput AWS API Documentation
    #
    class DeleteConnectorOutput < Aws::EmptyStructure; end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dataset integration to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteDatasetIntegrationInput AWS API Documentation
    #
    class DeleteDatasetIntegrationInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteS3TableIntegrationInput AWS API Documentation
    #
    class DeleteS3TableIntegrationInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline_identifier
    #   The ARN of the telemetry pipeline to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryPipelineInput AWS API Documentation
    #
    class DeleteTelemetryPipelineInput < Struct.new(
      :pipeline_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryPipelineOutput AWS API Documentation
    #
    class DeleteTelemetryPipelineOutput < Aws::EmptyStructure; end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryRuleForOrganizationInput AWS API Documentation
    #
    class DeleteTelemetryRuleForOrganizationInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DeleteTelemetryRuleInput AWS API Documentation
    #
    class DeleteTelemetryRuleInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for centralization destination log groups, including
    # encryption and backup settings.
    #
    # @!attribute [rw] logs_encryption_configuration
    #   The encryption configuration for centralization destination log
    #   groups.
    #   @return [Types::LogsEncryptionConfiguration]
    #
    # @!attribute [rw] backup_configuration
    #   Configuration defining the backup region and an optional KMS key for
    #   the backup destination.
    #   @return [Types::LogsBackupConfiguration]
    #
    # @!attribute [rw] log_group_name_configuration
    #   Configuration that specifies a naming pattern for destination log
    #   groups created during centralization. The pattern supports static
    #   text and dynamic variables that are replaced with source attributes
    #   when log groups are created.
    #   @return [Types::LogGroupNameConfiguration]
    #
    # @!attribute [rw] tag_propagation_configuration
    #   Specifies the tag propagation configuration for this centralization
    #   rule. When present, `LogGroupNameConfiguration` must use a
    #   `LogGroupNamePattern` that contains `${source.logGroup}`,
    #   `${source.accountId}`, and `${source.region}`.
    #   @return [Types::TagPropagationConfiguration]
    #
    # @!attribute [rw] log_group_deletion_protection
    #   Specifies whether this centralization rule enables deletion
    #   protection on the destination log groups that it creates. If you
    #   don't specify this setting, the rule doesn't enable deletion
    #   protection on the log groups that it creates. If you specify a
    #   backup Region in `BackupConfiguration`, the setting also applies to
    #   the log groups that the rule creates in the backup Region.
    #
    #   When you set this to `ENABLED`, the rule enables deletion protection
    #   only on log groups that it creates after you enable the setting. It
    #   does not add deletion protection to log groups the rule created
    #   before you enabled the setting.
    #
    #   If you remove this setting from the rule or delete the rule,
    #   deletion protection stays enabled on log groups that already have
    #   it. To delete one of these log groups, first disable deletion
    #   protection on the log group in the destination account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DestinationLogsConfiguration AWS API Documentation
    #
    class DestinationLogsConfiguration < Struct.new(
      :logs_encryption_configuration,
      :backup_configuration,
      :log_group_name_configuration,
      :tag_propagation_configuration,
      :log_group_deletion_protection)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for centralization destination metrics, including backup
    # settings.
    #
    # @!attribute [rw] backup_configuration
    #   Configuration defining the backup region for the metrics backup
    #   destination.
    #   @return [Types::MetricsBackupConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DestinationMetricsConfiguration AWS API Documentation
    #
    class DestinationMetricsConfiguration < Struct.new(
      :backup_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for centralization destination profiles, including
    # backup settings.
    #
    # @!attribute [rw] backup_configuration
    #   Configuration that defines the backup Region for the profiles backup
    #   destination.
    #   @return [Types::ProfilesBackupConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/DestinationProfilesConfiguration AWS API Documentation
    #
    class DestinationProfilesConfiguration < Struct.new(
      :backup_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration parameters for ELB load balancer logging, including
    # output format and field delimiter settings.
    #
    # @!attribute [rw] output_format
    #   The format for ELB access log entries (plain text or JSON format).
    #   @return [String]
    #
    # @!attribute [rw] field_delimiter
    #   The delimiter character used to separate fields in ELB access log
    #   entries when using plain text format.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ELBLoadBalancerLoggingParameters AWS API Documentation
    #
    class ELBLoadBalancerLoggingParameters < Struct.new(
      :output_format,
      :field_delimiter)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the encryption configuration for S3 Table integrations,
    # including the encryption algorithm and KMS key settings.
    #
    # @!attribute [rw] sse_algorithm
    #   The server-side encryption algorithm used for encrypting data in the
    #   S3 Table integration.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the KMS key used for encryption
    #   when using customer-managed keys.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Encryption AWS API Documentation
    #
    class Encryption < Struct.new(
      :sse_algorithm,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies a field in the request to redact from WAF logs, such as
    # headers, query parameters, or body content.
    #
    # @!attribute [rw] single_header
    #   Redacts a specific header field by name from WAF logs.
    #   @return [Types::SingleHeader]
    #
    # @!attribute [rw] uri_path
    #   Redacts the URI path from WAF logs.
    #   @return [String]
    #
    # @!attribute [rw] query_string
    #   Redacts the entire query string from WAF logs.
    #   @return [String]
    #
    # @!attribute [rw] method
    #   Redacts the HTTP method from WAF logs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/FieldToMatch AWS API Documentation
    #
    class FieldToMatch < Struct.new(
      :single_header,
      :uri_path,
      :query_string,
      :method)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single filter condition that specifies behavior, requirement, and
    # matching conditions for WAF log records.
    #
    # @!attribute [rw] behavior
    #   The action to take for log records matching this filter (KEEP or
    #   DROP).
    #   @return [String]
    #
    # @!attribute [rw] requirement
    #   Whether the log record must meet all conditions (MEETS\_ALL) or any
    #   condition (MEETS\_ANY) to match this filter.
    #   @return [String]
    #
    # @!attribute [rw] conditions
    #   The list of conditions that determine if a log record matches this
    #   filter.
    #   @return [Array<Types::Condition>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Filter AWS API Documentation
    #
    class Filter < Struct.new(
      :behavior,
      :requirement,
      :conditions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetCentralizationRuleForOrganizationInput AWS API Documentation
    #
    class GetCentralizationRuleForOrganizationInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   The name of the organization centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the organization centralization
    #   rule.
    #   @return [String]
    #
    # @!attribute [rw] creator_account_id
    #   The Amazon Web Services Account that created the organization
    #   centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the organization centralization rule was created.
    #   @return [Integer]
    #
    # @!attribute [rw] created_region
    #   The Amazon Web Services region where the organization centralization
    #   rule was created.
    #   @return [String]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the organization centralization rule was last
    #   updated.
    #   @return [Integer]
    #
    # @!attribute [rw] rule_health
    #   The health status of the organization centralization rule.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason why an organization centralization rule is marked
    #   UNHEALTHY.
    #   @return [String]
    #
    # @!attribute [rw] tag_propagation_status
    #   The health status of tag propagation for this rule. This status is
    #   independent of the overall `RuleHealth` for log delivery. Returns
    #   `Healthy` when the most recent tag-propagation attempt succeeded, or
    #   `Unhealthy` when the most recent attempt failed.
    #   @return [String]
    #
    # @!attribute [rw] tag_propagation_failure_reason
    #   The reason tag propagation is unhealthy for this rule. Only present
    #   when `TagPropagationStatus` is `Unhealthy`.
    #   @return [String]
    #
    # @!attribute [rw] context_graph_status
    #   The status of context graph centralization for this rule. Returns
    #   `Provisioning` while the context graph is being set up, `Healthy`
    #   once it is active, or `Unhealthy` if provisioning failed. This
    #   status is independent of the overall `RuleHealth` for log delivery.
    #   @return [String]
    #
    # @!attribute [rw] centralization_rule
    #   The configuration details for the organization centralization rule.
    #   @return [Types::CentralizationRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetCentralizationRuleForOrganizationOutput AWS API Documentation
    #
    class GetCentralizationRuleForOrganizationOutput < Struct.new(
      :rule_name,
      :rule_arn,
      :creator_account_id,
      :created_time_stamp,
      :created_region,
      :last_update_time_stamp,
      :rule_health,
      :failure_reason,
      :tag_propagation_status,
      :tag_propagation_failure_reason,
      :context_graph_status,
      :centralization_rule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorInput AWS API Documentation
    #
    class GetConnectorInput < Struct.new(
      :connector_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector
    #   The connector.
    #   @return [Types::Connector]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorOutput AWS API Documentation
    #
    class GetConnectorOutput < Struct.new(
      :connector)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetryManifestInput AWS API Documentation
    #
    class GetConnectorTelemetryManifestInput < Struct.new(
      :connector_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] manifest
    #   The telemetry manifest.
    #   @return [Types::TelemetryManifest]
    #
    # @!attribute [rw] version
    #   The current version of the telemetry manifest. Pass this value as
    #   `ExpectedVersion` when you next call
    #   `PutConnectorTelemetryManifest`.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The time when the telemetry manifest was last updated, in
    #   milliseconds since the Unix epoch.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetryManifestOutput AWS API Documentation
    #
    class GetConnectorTelemetryManifestOutput < Struct.new(
      :manifest,
      :version,
      :last_update_time_stamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector whose telemetry manifest you want to generate the
    #   setup from. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the setup artifacts. If you omit this value, the
    #   service uses the default format for the connector's provider
    #   (`BICEP` for an Azure connector). If the provider doesn't support
    #   the format, the service returns a `ValidationException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetrySetupInput AWS API Documentation
    #
    class GetConnectorTelemetrySetupInput < Struct.new(
      :connector_identifier,
      :format)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] artifacts
    #   The setup artifacts to apply in your cloud provider.
    #   @return [Array<Types::SetupArtifact>]
    #
    # @!attribute [rw] required_permissions_to_apply
    #   The permissions or roles in your cloud provider that you need to
    #   apply the artifacts, for example Azure Contributor and User Access
    #   Administrator.
    #   @return [Array<String>]
    #
    # @!attribute [rw] format
    #   The format of the setup artifacts.
    #   @return [String]
    #
    # @!attribute [rw] provider
    #   The cloud provider that the setup artifacts are for.
    #   @return [String]
    #
    # @!attribute [rw] manifest_version
    #   The version of the telemetry manifest that the service generated the
    #   setup artifacts from.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetConnectorTelemetrySetupOutput AWS API Documentation
    #
    class GetConnectorTelemetrySetupOutput < Struct.new(
      :artifacts,
      :required_permissions_to_apply,
      :format,
      :provider,
      :manifest_version)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dataset integration to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetDatasetIntegrationInput AWS API Documentation
    #
    class GetDatasetIntegrationInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dataset integration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dataset integration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetDatasetIntegrationOutput AWS API Documentation
    #
    class GetDatasetIntegrationOutput < Struct.new(
      :arn,
      :role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetS3TableIntegrationInput AWS API Documentation
    #
    class GetS3TableIntegrationInput < Struct.new(
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role used by the S3 Table
    #   integration.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the S3 Table integration.
    #   @return [String]
    #
    # @!attribute [rw] encryption
    #   The encryption configuration for the S3 Table integration.
    #   @return [Types::Encryption]
    #
    # @!attribute [rw] destination_table_bucket_arn
    #   The Amazon Resource Name (ARN) of the S3 bucket used as the
    #   destination for the table data.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the S3 Table integration was created.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetS3TableIntegrationOutput AWS API Documentation
    #
    class GetS3TableIntegrationOutput < Struct.new(
      :arn,
      :role_arn,
      :status,
      :encryption,
      :destination_table_bucket_arn,
      :created_time_stamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The current status of the resource tags for telemetry feature
    #   (`Running`, `Stopped`, or `Impaired`).
    #   @return [String]
    #
    # @!attribute [rw] aws_resource_explorer_managed_view_arn
    #   The Amazon Resource Name (ARN) of the Resource Explorer managed view
    #   used for resource tags for telemetry, if the feature is enabled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEnrichmentStatusOutput AWS API Documentation
    #
    class GetTelemetryEnrichmentStatusOutput < Struct.new(
      :status,
      :aws_resource_explorer_managed_view_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The onboarding status of the telemetry config feature for the
    #   organization.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   This field describes the reason for the failure status. The field
    #   will only be populated if `Status` is `FAILED_START` or
    #   `FAILED_STOP`.
    #   @return [String]
    #
    # @!attribute [rw] home_region
    #   The Amazon Web Services Region that is designated as the home region
    #   for multi-region telemetry evaluation for the organization. The home
    #   region is the single management point for all multi-region
    #   operations on this organization. This field is only present when
    #   multi-region telemetry evaluation is active.
    #   @return [String]
    #
    # @!attribute [rw] region_statuses
    #   A list of per-region telemetry evaluation statuses for the
    #   organization. Each entry indicates the evaluation status for a
    #   specific spoke region included in the multi-region configuration.
    #   This field is only present when multi-region telemetry evaluation is
    #   active.
    #   @return [Array<Types::RegionStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEvaluationStatusForOrganizationOutput AWS API Documentation
    #
    class GetTelemetryEvaluationStatusForOrganizationOutput < Struct.new(
      :status,
      :failure_reason,
      :home_region,
      :region_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The onboarding status of the telemetry config feature.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   Describes the reason for the failure status. The field will only be
    #   populated if `Status` is `FAILED_START` or `FAILED_STOP`.
    #   @return [String]
    #
    # @!attribute [rw] home_region
    #   The Amazon Web Services Region that is designated as the home region
    #   for multi-region telemetry evaluation. The home region is the single
    #   management point for all multi-region operations on this account.
    #   This field is only present when multi-region telemetry evaluation is
    #   active.
    #   @return [String]
    #
    # @!attribute [rw] region_statuses
    #   A list of per-region telemetry evaluation statuses. Each entry
    #   indicates the evaluation status for a specific spoke region included
    #   in the multi-region configuration. This field is only present when
    #   multi-region telemetry evaluation is active.
    #   @return [Array<Types::RegionStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryEvaluationStatusOutput AWS API Documentation
    #
    class GetTelemetryEvaluationStatusOutput < Struct.new(
      :status,
      :failure_reason,
      :home_region,
      :region_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline_identifier
    #   The identifier (name or ARN) of the telemetry pipeline to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryPipelineInput AWS API Documentation
    #
    class GetTelemetryPipelineInput < Struct.new(
      :pipeline_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline
    #   The complete telemetry pipeline resource information, including
    #   configuration, status, and metadata.
    #   @return [Types::TelemetryPipeline]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryPipelineOutput AWS API Documentation
    #
    class GetTelemetryPipelineOutput < Struct.new(
      :pipeline)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRuleForOrganizationInput AWS API Documentation
    #
    class GetTelemetryRuleForOrganizationInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   The name of the organization telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the organization telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the organization telemetry rule was created.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the organization telemetry rule was last updated.
    #   @return [Integer]
    #
    # @!attribute [rw] telemetry_rule
    #   The configuration details of the organization telemetry rule.
    #   @return [Types::TelemetryRule]
    #
    # @!attribute [rw] home_region
    #   The Amazon Web Services Region where the organization telemetry rule
    #   was originally created. For replicated rules in spoke regions, this
    #   indicates the region that manages the rule. For rules created
    #   without multi-region scope, this field is not present.
    #   @return [String]
    #
    # @!attribute [rw] is_replicated
    #   Indicates whether this organization telemetry rule is a replica that
    #   was created in this region through multi-region fan-out from the
    #   home region. Replicated rules cannot be directly updated or deleted
    #   in the spoke region. To modify a replicated rule, make changes in
    #   the home region.
    #   @return [Boolean]
    #
    # @!attribute [rw] region_statuses
    #   A list of per-region replication statuses for the organization
    #   telemetry rule. Each entry indicates the replication status of the
    #   rule in a specific spoke region. This field is only present for
    #   rules created with multi-region scope.
    #   @return [Array<Types::RegionStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRuleForOrganizationOutput AWS API Documentation
    #
    class GetTelemetryRuleForOrganizationOutput < Struct.new(
      :rule_name,
      :rule_arn,
      :created_time_stamp,
      :last_update_time_stamp,
      :telemetry_rule,
      :home_region,
      :is_replicated,
      :region_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRuleInput AWS API Documentation
    #
    class GetTelemetryRuleInput < Struct.new(
      :rule_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name
    #   The name of the telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the telemetry rule was created.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the telemetry rule was last updated.
    #   @return [Integer]
    #
    # @!attribute [rw] telemetry_rule
    #   The configuration details of the telemetry rule.
    #   @return [Types::TelemetryRule]
    #
    # @!attribute [rw] home_region
    #   The Amazon Web Services Region where the telemetry rule was
    #   originally created. For replicated rules in spoke regions, this
    #   indicates the region that manages the rule. For rules created
    #   without multi-region scope, this field is not present.
    #   @return [String]
    #
    # @!attribute [rw] is_replicated
    #   Indicates whether this telemetry rule is a replica that was created
    #   in this region through multi-region fan-out from the home region.
    #   Replicated rules cannot be directly updated or deleted in the spoke
    #   region. To modify a replicated rule, make changes in the home
    #   region.
    #   @return [Boolean]
    #
    # @!attribute [rw] region_statuses
    #   A list of per-region replication statuses for the telemetry rule.
    #   Each entry indicates the replication status of the rule in a
    #   specific spoke region. This field is only present for rules created
    #   with multi-region scope.
    #   @return [Array<Types::RegionStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetTelemetryRuleOutput AWS API Documentation
    #
    class GetTelemetryRuleOutput < Struct.new(
      :rule_name,
      :rule_arn,
      :created_time_stamp,
      :last_update_time_stamp,
      :telemetry_rule,
      :home_region,
      :is_replicated,
      :region_statuses)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_enrichment_identifier
    #   The identifier of the enrichment to return. You can specify one of
    #   the following:
    #
    #   * The name of the enrichment.
    #
    #   * The Amazon Resource Name (ARN) of the enrichment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetThirdPartyTelemetryEnrichmentInput AWS API Documentation
    #
    class GetThirdPartyTelemetryEnrichmentInput < Struct.new(
      :telemetry_enrichment_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the enrichment. Valid values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason`
    #     describes the problem.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the current status. This field is present when the
    #   status is `Impaired`.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source_configuration
    #   The source configuration of the enrichment.
    #   @return [Types::TelemetrySourceConfigurationOutput]
    #
    # @!attribute [rw] tags
    #   The tags associated with the enrichment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/GetThirdPartyTelemetryEnrichmentOutput AWS API Documentation
    #
    class GetThirdPartyTelemetryEnrichmentOutput < Struct.new(
      :arn,
      :name,
      :status,
      :status_reason,
      :telemetry_source_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an S3 Table integration for listing
    # operations.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the S3 Table integration.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the S3 Table integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/IntegrationSummary AWS API Documentation
    #
    class IntegrationSummary < Struct.new(
      :arn,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Indicates the request has failed to process because of an unknown
    # server error, exception, or failure.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] amzn_error_type
    #   The name of the exception.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The number of seconds to wait before retrying the request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :amzn_error_type,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested operation cannot be completed on the specified resource
    # in the current state.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/InvalidStateException AWS API Documentation
    #
    class InvalidStateException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Condition that matches based on WAF rule labels, with label names
    # limited to 1024 characters.
    #
    # @!attribute [rw] label_name
    #   The label name to match, supporting alphanumeric characters,
    #   underscores, hyphens, colons, and periods.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LabelNameCondition AWS API Documentation
    #
    class LabelNameCondition < Struct.new(
      :label_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name_prefix
    #   A string to filter organization centralization rules whose names
    #   begin with the specified prefix.
    #   @return [String]
    #
    # @!attribute [rw] all_regions
    #   A flag determining whether to return organization centralization
    #   rules from all regions or only the current region.
    #   @return [Boolean]
    #
    # @!attribute [rw] max_results
    #   The maximum number of organization centralization rules to return in
    #   a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListCentralizationRulesForOrganizationInput AWS API Documentation
    #
    class ListCentralizationRulesForOrganizationInput < Struct.new(
      :rule_name_prefix,
      :all_regions,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] centralization_rule_summaries
    #   A list of centralization rule summaries.
    #   @return [Array<Types::CentralizationRuleSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListCentralizationRulesForOrganizationOutput AWS API Documentation
    #
    class ListCentralizationRulesForOrganizationOutput < Struct.new(
      :centralization_rule_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of connectors to return in one call. The default
    #   is 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, returned by a previous call.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListConnectorsInput AWS API Documentation
    #
    class ListConnectorsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = [:next_token]
      include Aws::Structure
    end

    # @!attribute [rw] connector_summaries
    #   The connectors in the account and Region.
    #   @return [Array<Types::ConnectorSummary>]
    #
    # @!attribute [rw] next_token
    #   The token to use in the next call to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListConnectorsOutput AWS API Documentation
    #
    class ListConnectorsOutput < Struct.new(
      :connector_summaries,
      :next_token)
      SENSITIVE = [:next_token]
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListDatasetIntegrationsInput AWS API Documentation
    #
    class ListDatasetIntegrationsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] dataset_integration_summaries
    #   The dataset integrations in your account.
    #   @return [Array<Types::DatasetIntegrationSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListDatasetIntegrationsOutput AWS API Documentation
    #
    class ListDatasetIntegrationsOutput < Struct.new(
      :dataset_integration_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_identifiers
    #   A list of Amazon Web Services accounts used to filter the resources
    #   to those associated with the specified accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] resource_identifier_prefix
    #   A string used to filter resources in the organization which have a
    #   `ResourceIdentifier` starting with the `ResourceIdentifierPrefix`.
    #   @return [String]
    #
    # @!attribute [rw] resource_types
    #   A list of resource types used to filter resources in the
    #   organization. If this parameter is provided, the service returns the
    #   resources in the same order as specified in the request. Currently
    #   supported resource types for discovery are:
    #
    #   * `AWS::EC2::Instance`
    #
    #   * `AWS::EC2::VPC`
    #
    #   * `AWS::Lambda::Function`
    #
    #   * `AWS::EKS::Cluster`
    #
    #   * `AWS::WAFv2::WebACL`
    #
    #   * `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load
    #     Balancers only)
    #   @return [Array<String>]
    #
    # @!attribute [rw] telemetry_configuration_state
    #   A key-value pair to filter resources in the organization based on
    #   the telemetry type and the state of the telemetry configuration. The
    #   key is the telemetry type and the value is the state.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] resource_tags
    #   A key-value pair to filter resources in the organization based on
    #   tags associated with the resource. Fore more information about tags,
    #   see [What are tags?][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] max_results
    #   A number field used to limit the number of results within the
    #   returned list.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of items to return. A previous call
    #   provides this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetryForOrganizationInput AWS API Documentation
    #
    class ListResourceTelemetryForOrganizationInput < Struct.new(
      :account_identifiers,
      :resource_identifier_prefix,
      :resource_types,
      :telemetry_configuration_state,
      :resource_tags,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_configurations
    #   A list of telemetry configurations for Amazon Web Services resources
    #   supported by telemetry config in the organization.
    #   @return [Array<Types::TelemetryConfiguration>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of items to return. A previous call
    #   provides this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetryForOrganizationOutput AWS API Documentation
    #
    class ListResourceTelemetryForOrganizationOutput < Struct.new(
      :telemetry_configurations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_identifier_prefix
    #   A string used to filter resources which have a `ResourceIdentifier`
    #   starting with the `ResourceIdentifierPrefix`.
    #   @return [String]
    #
    # @!attribute [rw] resource_types
    #   A list of resource types used to filter resources supported by
    #   telemetry config. If this parameter is provided, the service returns
    #   the resources in the same order as specified in the request.
    #   Currently supported resource types for discovery are:
    #
    #   * `AWS::EC2::Instance`
    #
    #   * `AWS::EC2::VPC`
    #
    #   * `AWS::Lambda::Function`
    #
    #   * `AWS::EKS::Cluster`
    #
    #   * `AWS::WAFv2::WebACL`
    #
    #   * `AWS::ElasticLoadBalancingV2::LoadBalancer` (Network Load
    #     Balancers only)
    #   @return [Array<String>]
    #
    # @!attribute [rw] telemetry_configuration_state
    #   A key-value pair to filter resources based on the telemetry type and
    #   the state of the telemetry configuration. The key is the telemetry
    #   type and the value is the state.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] resource_tags
    #   A key-value pair to filter resources based on tags associated with
    #   the resource. For more information about tags, see [What are
    #   tags?][1]
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/what-are-tags.html
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] max_results
    #   A number field used to limit the number of results within the
    #   returned list.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of items to return. A previous call
    #   generates this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetryInput AWS API Documentation
    #
    class ListResourceTelemetryInput < Struct.new(
      :resource_identifier_prefix,
      :resource_types,
      :telemetry_configuration_state,
      :resource_tags,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_configurations
    #   A list of telemetry configurations for Amazon Web Services resources
    #   supported by telemetry config in the caller's account.
    #   @return [Array<Types::TelemetryConfiguration>]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of items to return. A previous call
    #   generates this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourceTelemetryOutput AWS API Documentation
    #
    class ListResourceTelemetryOutput < Struct.new(
      :telemetry_configurations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector to use for the query. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @!attribute [rw] selector
    #   What to list: one cloud provider, and one type of resource in that
    #   provider.
    #   @return [Types::ConnectorQuery]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in one call. For an
    #   `EventHubs` query, a page can contain more results than this value.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next page of results, returned by a previous call.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourcesByConnectorInput AWS API Documentation
    #
    class ListResourcesByConnectorInput < Struct.new(
      :connector_identifier,
      :selector,
      :max_results,
      :next_token)
      SENSITIVE = [:next_token]
      include Aws::Structure
    end

    # @!attribute [rw] results
    #   The results, in the same shape as the `Selector` that you specified.
    #   @return [Types::ConnectorQueryResults]
    #
    # @!attribute [rw] next_token
    #   The token to use in the next call to get the next page of results.
    #   Absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListResourcesByConnectorOutput AWS API Documentation
    #
    class ListResourcesByConnectorOutput < Struct.new(
      :results,
      :next_token)
      SENSITIVE = [:next_token]
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of S3 Table integrations to return in a single
    #   call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListS3TableIntegrationsInput AWS API Documentation
    #
    class ListS3TableIntegrationsInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] integration_summaries
    #   A list of S3 Table integration summaries containing key information
    #   about each integration.
    #   @return [Array<Types::IntegrationSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListS3TableIntegrationsOutput AWS API Documentation
    #
    class ListS3TableIntegrationsOutput < Struct.new(
      :integration_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource whose
    #   tags you want to list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTagsForResourceInput AWS API Documentation
    #
    class ListTagsForResourceInput < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The list of tags associated with the telemetry rule resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTagsForResourceOutput AWS API Documentation
    #
    class ListTagsForResourceOutput < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] max_results
    #   The maximum number of telemetry pipelines to return in a single
    #   call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryPipelinesInput AWS API Documentation
    #
    class ListTelemetryPipelinesInput < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline_summaries
    #   A list of telemetry pipeline summaries containing key information
    #   about each pipeline.
    #   @return [Array<Types::TelemetryPipelineSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryPipelinesOutput AWS API Documentation
    #
    class ListTelemetryPipelinesOutput < Struct.new(
      :pipeline_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name_prefix
    #   A string to filter organization telemetry rules whose names begin
    #   with the specified prefix.
    #   @return [String]
    #
    # @!attribute [rw] source_account_ids
    #   The list of account IDs to filter organization telemetry rules by
    #   their source accounts.
    #   @return [Array<String>]
    #
    # @!attribute [rw] source_organization_unit_ids
    #   The list of organizational unit IDs to filter organization telemetry
    #   rules by their source organizational units.
    #   @return [Array<String>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of organization telemetry rules to return in a
    #   single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRulesForOrganizationInput AWS API Documentation
    #
    class ListTelemetryRulesForOrganizationInput < Struct.new(
      :rule_name_prefix,
      :source_account_ids,
      :source_organization_unit_ids,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_rule_summaries
    #   A list of organization telemetry rule summaries.
    #   @return [Array<Types::TelemetryRuleSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRulesForOrganizationOutput AWS API Documentation
    #
    class ListTelemetryRulesForOrganizationOutput < Struct.new(
      :telemetry_rule_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_name_prefix
    #   A string to filter telemetry rules whose names begin with the
    #   specified prefix.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of telemetry rules to return in a single call.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRulesInput AWS API Documentation
    #
    class ListTelemetryRulesInput < Struct.new(
      :rule_name_prefix,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_rule_summaries
    #   A list of telemetry rule summaries.
    #   @return [Array<Types::TelemetryRuleSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListTelemetryRulesOutput AWS API Documentation
    #
    class ListTelemetryRulesOutput < Struct.new(
      :telemetry_rule_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   Returns only the enrichments that have this status. Valid values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason`
    #     describes the problem.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source
    #   Returns only the enrichments for this third-party telemetry source.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in a single call. If you
    #   omit this parameter, the operation returns up to 100 results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The token for the next set of results. A previous call generates
    #   this token. If you omit this parameter, the operation returns the
    #   first page of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListThirdPartyTelemetryEnrichmentsInput AWS API Documentation
    #
    class ListThirdPartyTelemetryEnrichmentsInput < Struct.new(
      :status,
      :telemetry_source,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_enrichments
    #   The enrichments in your account and Region.
    #   @return [Array<Types::ThirdPartyTelemetryEnrichmentSummary>]
    #
    # @!attribute [rw] next_token
    #   A token to resume pagination of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ListThirdPartyTelemetryEnrichmentsOutput AWS API Documentation
    #
    class ListThirdPartyTelemetryEnrichmentsOutput < Struct.new(
      :telemetry_enrichments,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration parameters for log delivery, including `logType`
    # settings. Applies to resource types that support configurable log
    # delivery, such as Amazon Bedrock Knowledge Bases, Amazon Bedrock
    # AgentCore payment managers, Amazon Web Services Network Firewall
    # firewalls, Amazon Web Services Config configuration recorders, and
    # Elastic Load Balancing Application Load Balancers.
    #
    # @!attribute [rw] log_types
    #   The types of logs to collect from the resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LogDeliveryParameters AWS API Documentation
    #
    class LogDeliveryParameters < Struct.new(
      :log_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration that specifies a naming pattern for destination log
    # groups created during centralization. The pattern supports static text
    # and dynamic variables that are replaced with source attributes when
    # log groups are created.
    #
    # @!attribute [rw] log_group_name_pattern
    #   The pattern used to generate destination log group names during
    #   centralization. The pattern can contain static text and dynamic
    #   variables that are replaced with source attributes. If a variable
    #   cannot be resolved, it inherits the value from its parent variable
    #   in the hierarchy. The pattern must be between 1 and 512 characters.
    #
    #   Supported variables:
    #
    #   * **$\{source.logGroup}** — The original log group name from the
    #     source account.
    #
    #   * **$\{source.accountId}** — The Amazon Web Services account ID
    #     where the log originated.
    #
    #   * **$\{source.region}** — The Amazon Web Services Region where the
    #     log originated.
    #
    #   * **$\{source.org.id}** — The Amazon Web Services Organization ID of
    #     the source account.
    #
    #   * **$\{source.org.ouId}** — The organizational unit ID of the source
    #     account.
    #
    #   * **$\{source.org.rootId}** — The organization Root ID.
    #
    #   * **$\{source.org.path}** — The organizational path from account to
    #     root.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LogGroupNameConfiguration AWS API Documentation
    #
    class LogGroupNameConfiguration < Struct.new(
      :log_group_name_pattern)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration that determines which WAF log records to keep or drop
    # based on specified conditions.
    #
    # @!attribute [rw] filters
    #   A list of filter conditions that determine log record handling
    #   behavior.
    #   @return [Array<Types::Filter>]
    #
    # @!attribute [rw] default_behavior
    #   The default action (KEEP or DROP) for log records that don't match
    #   any filter conditions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LoggingFilter AWS API Documentation
    #
    class LoggingFilter < Struct.new(
      :filters,
      :default_behavior)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for backing up centralized log data to a secondary
    # region.
    #
    # @!attribute [rw] region
    #   Logs specific backup destination region within the primary
    #   destination account to which log data should be centralized.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   KMS Key ARN belonging to the primary destination account and backup
    #   region, to encrypt newly created central log groups in the backup
    #   destination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LogsBackupConfiguration AWS API Documentation
    #
    class LogsBackupConfiguration < Struct.new(
      :region,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for encrypting centralized destination log groups. By
    # default, this configuration applies only to destination log groups
    # whose corresponding source log groups are encrypted using customer
    # managed KMS keys. To encrypt all destination log groups created by the
    # rule, set `EncryptionScope` to `NEW_DESTINATION_LOG_GROUPS`.
    #
    # @!attribute [rw] encryption_strategy
    #   Configuration that determines the encryption strategy of the
    #   destination log groups. CUSTOMER\_MANAGED uses the configured
    #   KmsKeyArn to encrypt newly created destination log groups.
    #   @return [String]
    #
    # @!attribute [rw] kms_key_arn
    #   KMS Key ARN belonging to the primary destination account and region,
    #   to encrypt newly created central log groups in the primary
    #   destination.
    #   @return [String]
    #
    # @!attribute [rw] encryption_conflict_resolution_strategy
    #   Conflict resolution strategy for centralization if the encryption
    #   strategy is set to CUSTOMER\_MANAGED and the destination log group
    #   is encrypted with an AWS\_OWNED KMS Key. ALLOW lets centralization
    #   go through while SKIP prevents centralization into the destination
    #   log group.
    #   @return [String]
    #
    # @!attribute [rw] encryption_scope
    #   Determines which newly created destination log groups are encrypted
    #   with the configured `KmsKeyArn` when `EncryptionStrategy` is
    #   `CUSTOMER_MANAGED`.
    #
    #   If you set this to `ENCRYPTED_SOURCE_ONLY` (the default), only
    #   destination log groups whose source log group is encrypted with a
    #   customer managed KMS key use the configured `KmsKeyArn`. Destination
    #   log groups derived from Amazon Web Services owned encrypted source
    #   log groups remain Amazon Web Services owned encrypted.
    #
    #   If you set this to `NEW_DESTINATION_LOG_GROUPS`, every new
    #   destination log group created by this rule uses the configured
    #   `KmsKeyArn`, regardless of the source log group's encryption
    #   posture.
    #
    #   This field is not valid when `EncryptionStrategy` is `AWS_OWNED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/LogsEncryptionConfiguration AWS API Documentation
    #
    class LogsEncryptionConfiguration < Struct.new(
      :encryption_strategy,
      :kms_key_arn,
      :encryption_conflict_resolution_strategy,
      :encryption_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for backing up centralized metrics data to a secondary
    # region.
    #
    # @!attribute [rw] region
    #   Metrics specific backup destination region within the primary
    #   destination account to which metrics data should be centralized.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/MetricsBackupConfiguration AWS API Documentation
    #
    class MetricsBackupConfiguration < Struct.new(
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration parameters for Amazon MSK cluster monitoring, including
    # enhanced monitoring level settings.
    #
    # @!attribute [rw] enhanced_monitoring
    #   The level of enhanced monitoring for the MSK cluster.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/MskMonitoringParameters AWS API Documentation
    #
    class MskMonitoringParameters < Struct.new(
      :enhanced_monitoring)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the output from pipeline test operations, including processed
    # records and any errors encountered.
    #
    # @!attribute [rw] record
    #   The processed record output from the pipeline test operation.
    #   @return [Types::Record]
    #
    # @!attribute [rw] error
    #   Any error that occurred during the pipeline test operation for this
    #   record.
    #   @return [Types::PipelineOutputError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/PipelineOutput AWS API Documentation
    #
    class PipelineOutput < Struct.new(
      :record,
      :error)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains detailed error information from pipeline test operations,
    # providing structured error responses for better debugging and
    # troubleshooting capabilities.
    #
    # @!attribute [rw] message
    #   The detailed error message describing what went wrong during the
    #   pipeline test operation for this record.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/PipelineOutputError AWS API Documentation
    #
    class PipelineOutputError < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for backing up centralized profiles data to a secondary
    # Region.
    #
    # @!attribute [rw] region
    #   The backup Region for profiles, within the primary destination
    #   account, to which the service centralizes profiles data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ProfilesBackupConfiguration AWS API Documentation
    #
    class ProfilesBackupConfiguration < Struct.new(
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] connector_identifier
    #   The connector. Specify one of the following:
    #
    #   * The Amazon Resource Name (ARN) of the connector
    #
    #   * The ID of the connector
    #   @return [String]
    #
    # @!attribute [rw] manifest
    #   The telemetry manifest.
    #   @return [Types::TelemetryManifest]
    #
    # @!attribute [rw] expected_version
    #   The version of the telemetry manifest that you expect to replace, as
    #   returned by `GetConnectorTelemetryManifest`. Omit this value when
    #   you create the first telemetry manifest. If the value doesn't match
    #   the current version, the request fails with a `ConflictException`.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier that you provide to ensure the
    #   operation completes no more than one time. If you use an Amazon Web
    #   Services SDK, the SDK generates this value and reuses it on retries.
    #   If this token matches a previous request with the same telemetry
    #   manifest, the service returns the stored version without an error.
    #   If you use the same token with a different telemetry manifest, the
    #   service returns a `ValidationException`. This operation is
    #   idempotent when you use the same token and parameters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/PutConnectorTelemetryManifestInput AWS API Documentation
    #
    class PutConnectorTelemetryManifestInput < Struct.new(
      :connector_identifier,
      :manifest,
      :expected_version,
      :client_token)
      SENSITIVE = [:client_token]
      include Aws::Structure
    end

    # @!attribute [rw] version
    #   The version of the telemetry manifest after this update.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/PutConnectorTelemetryManifestOutput AWS API Documentation
    #
    class PutConnectorTelemetryManifestOutput < Struct.new(
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a test record structure used for pipeline testing
    # operations to validate data processing.
    #
    # @!attribute [rw] data
    #   The data content of the test record used for pipeline validation.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the test record, indicating the format or category of
    #   the data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Record AWS API Documentation
    #
    class Record < Struct.new(
      :data,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the status of a multi-region operation in a specific Amazon
    # Web Services Region. This structure is used to report per-region
    # progress for both telemetry evaluation and telemetry rule replication.
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region code (for example, `eu-west-1` or
    #   `us-west-2`) that this status applies to.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the operation in this region. For telemetry
    #   evaluation, valid values include `STARTING`, `RUNNING`, and
    #   `FAILED_START`. For telemetry rules, valid values include `PENDING`,
    #   `ACTIVE`, and `FAILED`.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason for a failure status in this region. This field is only
    #   populated when `Status` indicates a failure.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule in this spoke
    #   region. This field is only present for telemetry rule region
    #   statuses and is populated when the rule has been successfully
    #   created in the spoke region (status is `ACTIVE`).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/RegionStatus AWS API Documentation
    #
    class RegionStatus < Struct.new(
      :region,
      :status,
      :failure_reason,
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified resource (such as a telemetry rule) could not be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource which could not be found.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource which could not be found.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested operation would exceed the allowed quota for the
    # specified resource type.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   The identifier of the resource which exceeds the service quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   The type of the resource which exceeds the service quota.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   The code for the service of the exceeded quota.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   The code for the exceeded service quota.
    #   @return [String]
    #
    # @!attribute [rw] amzn_error_type
    #   The name of the exception.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :service_code,
      :quota_code,
      :amzn_error_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A setup artifact, which is one file in the requested format.
    #
    # @!attribute [rw] file_name
    #   The suggested file name, for example `main.bicep`.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The content of the artifact.
    #   @return [String]
    #
    # @!attribute [rw] format
    #   The format of the artifact.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The content type of the artifact, for example `text/plain`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SetupArtifact AWS API Documentation
    #
    class SetupArtifact < Struct.new(
      :file_name,
      :content,
      :format,
      :content_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Structure containing a name field limited to 64 characters for header
    # or query parameter identification.
    #
    # @!attribute [rw] name
    #   The name value, limited to 64 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SingleHeader AWS API Documentation
    #
    class SingleHeader < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of source plugin types used in the pipeline configuration (such
    # as `cloudwatch_logs` or `s3`). Currently supports a single source per
    # pipeline, but is structured as a list to accommodate multiple
    # pipelines in the configuration.
    #
    # @!attribute [rw] type
    #   The plugin name of the source, such as `cloudwatch_logs` or `s3`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/Source AWS API Documentation
    #
    class Source < Struct.new(
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration that enables centralization of the context graph for the
    # selected sources. Including this configuration in a rule's source
    # opts the rule into centralizing the context graph for the selected
    # sources.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SourceContextGraphConfiguration AWS API Documentation
    #
    class SourceContextGraphConfiguration < Aws::EmptyStructure; end

    # Configuration for selecting and handling source log groups for
    # centralization.
    #
    # @!attribute [rw] log_group_selection_criteria
    #   The selection criteria that specifies which source log groups to
    #   centralize. The selection criteria uses the same format as OAM link
    #   filters.
    #   @return [String]
    #
    # @!attribute [rw] data_source_selection_criteria
    #   The selection criteria that specifies which data sources to
    #   centralize. The selection criteria uses the same filter expression
    #   format as `LogGroupSelectionCriteria`, but operates on
    #   `DataSourceName` and `DataSourceType` operands. When both
    #   `LogGroupSelectionCriteria` and `DataSourceSelectionCriteria` are
    #   specified, a log event must match both criteria to be centralized.
    #   @return [String]
    #
    # @!attribute [rw] encrypted_log_group_strategy
    #   A strategy determining whether to centralize source log groups that
    #   are encrypted with customer managed KMS keys (CMK). ALLOW will
    #   consider CMK encrypted source log groups for centralization while
    #   SKIP will skip CMK encrypted source log groups from centralization.
    #   @return [String]
    #
    # @!attribute [rw] centralize_with_data_protection
    #   Specifies whether this centralization rule centralizes log events
    #   with data protection applied. If you don't specify this setting, or
    #   you set it to `DISABLED`, the rule centralizes the original log
    #   events, including any sensitive data that a data protection policy
    #   on the source log group masks.
    #
    #   When you set this to `ENABLED`, the rule centralizes the same masked
    #   data that anyone in the source account without the `logs:Unmask`
    #   permission sees. The rule doesn't copy the original values to the
    #   destination, so you can't unmask them in the destination account.
    #   The rule centralizes log events from source log groups that don't
    #   have a data protection policy without changes.
    #
    #   The setting applies only to log events that the rule centralizes
    #   after you enable it. It doesn't change log events that the rule
    #   already centralized.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SourceLogsConfiguration AWS API Documentation
    #
    class SourceLogsConfiguration < Struct.new(
      :log_group_selection_criteria,
      :data_source_selection_criteria,
      :encrypted_log_group_strategy,
      :centralize_with_data_protection)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for selecting source metrics for centralization.
    #
    # @!attribute [rw] metrics_selection_criteria
    #   The filter expression that selects which source metrics to
    #   centralize. Currently, only `*` (all metrics) is supported. Other
    #   values return a validation error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SourceMetricsConfiguration AWS API Documentation
    #
    class SourceMetricsConfiguration < Struct.new(
      :metrics_selection_criteria)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for selecting source profiles for centralization.
    #
    # @!attribute [rw] profiles_selection_criteria
    #   The filter expression that selects which source profiles to
    #   centralize.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SourceProfilesConfiguration AWS API Documentation
    #
    class SourceProfilesConfiguration < Struct.new(
      :profiles_selection_criteria)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of source activation for an external-cloud telemetry
    # pipeline, with the number of active sources and the total number of
    # discovered sources.
    #
    # @!attribute [rw] active
    #   The number of discovered sources that are active and sending
    #   telemetry to the pipeline.
    #   @return [Integer]
    #
    # @!attribute [rw] total
    #   The total number of sources discovered for the pipeline.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/SourceProgress AWS API Documentation
    #
    class SourceProgress < Struct.new(
      :active,
      :total)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the resource tags for telemetry feature after the
    #   start operation (`Running`, `Stopped`, or `Impaired`).
    #   @return [String]
    #
    # @!attribute [rw] aws_resource_explorer_managed_view_arn
    #   The Amazon Resource Name (ARN) of the Resource Explorer managed view
    #   created for resource tags for telemetry.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEnrichmentOutput AWS API Documentation
    #
    class StartTelemetryEnrichmentOutput < Struct.new(
      :status,
      :aws_resource_explorer_managed_view_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] regions
    #   An optional list of Amazon Web Services Regions to include in
    #   multi-region telemetry evaluation for the organization. The current
    #   region is always implicitly included and must not be specified in
    #   this list. When provided, telemetry evaluation starts in the current
    #   region and propagates to all specified regions for the organization.
    #   Mutually exclusive with `AllRegions`. If neither `Regions` nor
    #   `AllRegions` is provided, the operation applies only to the current
    #   region.
    #   @return [Array<String>]
    #
    # @!attribute [rw] all_regions
    #   If set to `true`, telemetry evaluation for the organization starts
    #   in all Amazon Web Services Regions where Amazon CloudWatch
    #   Observability Admin is available in the current partition. The
    #   current region becomes the home region for managing multi-region
    #   evaluation for the organization. When new regions become available,
    #   evaluation automatically expands to include them. Mutually exclusive
    #   with `Regions`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEvaluationForOrganizationInput AWS API Documentation
    #
    class StartTelemetryEvaluationForOrganizationInput < Struct.new(
      :regions,
      :all_regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] regions
    #   An optional list of Amazon Web Services Regions to include in
    #   multi-region telemetry evaluation. The current region is always
    #   implicitly included and must not be specified in this list. When
    #   provided, telemetry evaluation starts in the current region and
    #   propagates to all specified regions. Mutually exclusive with
    #   `AllRegions`. If neither `Regions` nor `AllRegions` is provided, the
    #   operation applies only to the current region.
    #   @return [Array<String>]
    #
    # @!attribute [rw] all_regions
    #   If set to `true`, telemetry evaluation starts in all Amazon Web
    #   Services Regions where Amazon CloudWatch Observability Admin is
    #   available in the current partition. The current region becomes the
    #   home region for managing multi-region evaluation. When new regions
    #   become available, evaluation automatically expands to include them.
    #   Mutually exclusive with `Regions`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryEvaluationInput AWS API Documentation
    #
    class StartTelemetryEvaluationInput < Struct.new(
      :regions,
      :all_regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline_identifier
    #   The Amazon Resource Name (ARN) of the telemetry pipeline to refresh.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryPipelineRefreshInput AWS API Documentation
    #
    class StartTelemetryPipelineRefreshInput < Struct.new(
      :pipeline_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartTelemetryPipelineRefreshOutput AWS API Documentation
    #
    class StartTelemetryPipelineRefreshOutput < Aws::EmptyStructure; end

    # @!attribute [rw] name
    #   A name for the enrichment. The name must be unique in your account
    #   and Region. You can use the name instead of the ARN to identify the
    #   enrichment in other operations.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source_configuration
    #   The third-party telemetry source to collect resource metadata from.
    #   Specify exactly one telemetry source.
    #   @return [Types::TelemetrySourceConfigurationInput]
    #
    # @!attribute [rw] tags
    #   The tags to associate with the enrichment resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartThirdPartyTelemetryEnrichmentInput AWS API Documentation
    #
    class StartThirdPartyTelemetryEnrichmentInput < Struct.new(
      :name,
      :telemetry_source_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the enrichment after the start operation. Valid
    #   values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason`
    #     describes the problem.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the current status. This field is present when the
    #   status is `Impaired`.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source_configuration
    #   The source configuration of the enrichment.
    #   @return [Types::TelemetrySourceConfigurationOutput]
    #
    # @!attribute [rw] tags
    #   The tags associated with the enrichment.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StartThirdPartyTelemetryEnrichmentOutput AWS API Documentation
    #
    class StartThirdPartyTelemetryEnrichmentOutput < Struct.new(
      :arn,
      :name,
      :status,
      :status_reason,
      :telemetry_source_configuration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of the resource tags for telemetry feature after the stop
    #   operation (`Running`, `Stopped`, or `Impaired`).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopTelemetryEnrichmentOutput AWS API Documentation
    #
    class StopTelemetryEnrichmentOutput < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] telemetry_enrichment_identifier
    #   The identifier of the enrichment to stop. You can specify one of the
    #   following:
    #
    #   * The name of the enrichment.
    #
    #   * The Amazon Resource Name (ARN) of the enrichment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopThirdPartyTelemetryEnrichmentInput AWS API Documentation
    #
    class StopThirdPartyTelemetryEnrichmentInput < Struct.new(
      :telemetry_enrichment_identifier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The name of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source
    #   The third-party telemetry source of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the enrichment after the stop operation. Valid values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason`
    #     describes the problem.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   The reason for the current status. This field is present when the
    #   status is `Impaired`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/StopThirdPartyTelemetryEnrichmentOutput AWS API Documentation
    #
    class StopThirdPartyTelemetryEnrichmentOutput < Struct.new(
      :name,
      :telemetry_source,
      :status,
      :status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # A tag filter. A resource matches only if it has the tag. Filters for
    # different tag keys must all match; for one tag key, any of the values
    # can match.
    #
    # @!attribute [rw] key
    #   The tag key. Up to 512 characters. The characters &lt; &gt; % &amp;
    #   \\ ? / $ \{ } ' " ` and control characters aren't allowed.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The tag values to match. A resource matches if it has any of these
    #   values for the tag key.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TagFilter AWS API Documentation
    #
    class TagFilter < Struct.new(
      :key,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies configuration for propagating resource tags from source log
    # groups to centralized destination log groups. The service uses a
    # customer-managed IAM role in the destination account to add, update,
    # and remove tags on destination log groups.
    #
    # @!attribute [rw] destination_role_arn
    #   The ARN of a customer-managed IAM role in the destination account.
    #   The service assumes this role to propagate tags to destination log
    #   groups. You must have `iam:PassRole` permission on this role.
    #   @return [String]
    #
    # @!attribute [rw] tag_conflict_resolution_strategy
    #   The strategy for resolving conflicts when a tag key exists on both
    #   the source and destination log groups. If not specified, defaults to
    #   `UPDATE_SYNC`.
    #
    #   * `ADD_ONLY` – Only adds new tags from the source without modifying
    #     existing destination tags.
    #
    #   * `UPDATE_SYNC` – Adds new tags and updates existing tags from the
    #     source. Does not remove destination tags that are absent from the
    #     source.
    #
    #   * `IN_SYNC` – Keeps destination tags fully synchronized with source
    #     tags, including removing destination tags that do not exist on the
    #     source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TagPropagationConfiguration AWS API Documentation
    #
    class TagPropagationConfiguration < Struct.new(
      :destination_role_arn,
      :tag_conflict_resolution_strategy)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource to
    #   tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pairs to add or update for the telemetry rule
    #   resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TagResourceInput AWS API Documentation
    #
    class TagResourceInput < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # A model representing the state of a resource within an account
    # according to telemetry config.
    #
    # @!attribute [rw] account_identifier
    #   The account ID which contains the resource managed in telemetry
    #   configuration. An example of a valid account ID is `012345678901`.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_configuration_state
    #   The configuration state for the resource, for example `{ Logs:
    #   NotApplicable; Metrics: Enabled; Traces: NotApplicable; Insights:
    #   NotApplicable; }`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] resource_type
    #   The type of resource, for example `Amazon Web
    #   Services::EC2::Instance`, or `Amazon Web Services::EKS::Cluster`,
    #   etc.
    #   @return [String]
    #
    # @!attribute [rw] resource_identifier
    #   The identifier of the resource, for example for Amazon VPC, it would
    #   be `vpc-1a2b3c4d5e6f1a2b3`.
    #   @return [String]
    #
    # @!attribute [rw] resource_tags
    #   Tags associated with the resource, for example `{ Name:
    #   "ExampleInstance", Environment: "Development" }`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp of the last change to the telemetry configuration for
    #   the resource. For example, `1728679196318`.
    #   @return [Integer]
    #
    # @!attribute [rw] telemetry_source_type
    #   Specifies the type of telemetry source for a resource, such as EKS
    #   cluster logs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryConfiguration AWS API Documentation
    #
    class TelemetryConfiguration < Struct.new(
      :account_identifier,
      :telemetry_configuration_state,
      :resource_type,
      :resource_identifier,
      :resource_tags,
      :last_update_time_stamp,
      :telemetry_source_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration specifying where and how telemetry data should be
    # delivered for Amazon Web Services resources.
    #
    # @!attribute [rw] destination_type
    #   The type of destination for the telemetry data (e.g., "Amazon
    #   CloudWatch Logs", "S3").
    #   @return [String]
    #
    # @!attribute [rw] destination_pattern
    #   The pattern used to generate the destination path or name,
    #   supporting macros like &lt;resourceId&gt; and &lt;accountId&gt;.
    #   @return [String]
    #
    # @!attribute [rw] retention_in_days
    #   The number of days to retain the telemetry data in the destination.
    #   @return [Integer]
    #
    # @!attribute [rw] vpc_flow_log_parameters
    #   Configuration parameters specific to VPC Flow Logs when VPC is the
    #   resource type.
    #   @return [Types::VPCFlowLogParameters]
    #
    # @!attribute [rw] cloudtrail_parameters
    #   Configuration parameters specific to Amazon Web Services CloudTrail
    #   when CloudTrail is the source type.
    #   @return [Types::CloudtrailParameters]
    #
    # @!attribute [rw] elb_load_balancer_logging_parameters
    #   Configuration parameters specific to ELB load balancer logging when
    #   ELB is the resource type.
    #   @return [Types::ELBLoadBalancerLoggingParameters]
    #
    # @!attribute [rw] waf_logging_parameters
    #   Configuration parameters specific to WAF logging when WAF is the
    #   resource type.
    #   @return [Types::WAFLoggingParameters]
    #
    # @!attribute [rw] log_delivery_parameters
    #   The configuration parameters for log delivery when the resource type
    #   supports configurable log types, such as Amazon Bedrock Knowledge
    #   Bases, Amazon Bedrock AgentCore payment managers, Amazon Web
    #   Services Network Firewall firewalls, Amazon Web Services Config
    #   configuration recorders, or Elastic Load Balancing Application Load
    #   Balancers.
    #   @return [Types::LogDeliveryParameters]
    #
    # @!attribute [rw] msk_monitoring_parameters
    #   Configuration parameters specific to MSK monitoring when MSK is the
    #   resource type.
    #   @return [Types::MskMonitoringParameters]
    #
    # @!attribute [rw] kms_key_arn
    #   The Amazon Resource Name (ARN) of the customer-managed Amazon Web
    #   Services KMS key used to encrypt the log groups created during
    #   telemetry rule remediation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryDestinationConfiguration AWS API Documentation
    #
    class TelemetryDestinationConfiguration < Struct.new(
      :destination_type,
      :destination_pattern,
      :retention_in_days,
      :vpc_flow_log_parameters,
      :cloudtrail_parameters,
      :elb_load_balancer_logging_parameters,
      :waf_logging_parameters,
      :log_delivery_parameters,
      :msk_monitoring_parameters,
      :kms_key_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Declares which resources in a cloud provider to collect telemetry from
    # and which telemetry types to collect.
    #
    # @!attribute [rw] source
    #   The resources to collect telemetry from and the telemetry types to
    #   collect.
    #   @return [Types::TelemetryManifestSource]
    #
    # @!attribute [rw] infrastructure
    #   The choices for the infrastructure that the setup creates in your
    #   cloud provider, such as the subscription that contains the Event
    #   Hubs and their size. If you omit this value, the setup uses default
    #   settings. If an `AzureScopeItem` collects `ResourceLogs`, you must
    #   specify at least the Azure `SubscriptionId`.
    #   @return [Types::TelemetryManifestInfrastructure]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryManifest AWS API Documentation
    #
    class TelemetryManifest < Struct.new(
      :source,
      :infrastructure)
      SENSITIVE = []
      include Aws::Structure
    end

    # The choices for the infrastructure that the setup creates. Specify one
    # provider, which must match the provider in `Source`.
    #
    # @note TelemetryManifestInfrastructure is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TelemetryManifestInfrastructure is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TelemetryManifestInfrastructure corresponding to the set member.
    #
    # @!attribute [rw] azure
    #   The choices for the Azure infrastructure that the setup creates.
    #   @return [Types::AzureInfrastructure]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryManifestInfrastructure AWS API Documentation
    #
    class TelemetryManifestInfrastructure < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < TelemetryManifestInfrastructure; end
      class Unknown < TelemetryManifestInfrastructure; end
    end

    # The resources to collect telemetry from, for one cloud provider.
    # Specify one provider.
    #
    # @note TelemetryManifestSource is a union - when making an API calls you must set exactly one of the members.
    #
    # @note TelemetryManifestSource is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TelemetryManifestSource corresponding to the set member.
    #
    # @!attribute [rw] azure
    #   The Azure scope items. Each `AzureScopeItem` specifies a set of
    #   Azure resources and the telemetry types to collect from them. You
    #   can specify up to 100 scope items.
    #   @return [Array<Types::AzureScopeItem>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryManifestSource AWS API Documentation
    #
    class TelemetryManifestSource < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < TelemetryManifestSource; end
      class Unknown < TelemetryManifestSource; end
    end

    # Represents a complete telemetry pipeline resource with configuration,
    # status, and metadata for data processing and transformation.
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the telemetry pipeline was created.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the telemetry pipeline was last updated.
    #   @return [Integer]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The configuration that defines how the telemetry pipeline processes
    #   data.
    #   @return [Types::TelemetryPipelineConfiguration]
    #
    # @!attribute [rw] status
    #   The current status of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] status_reason
    #   Additional information about the pipeline status, including reasons
    #   for failure states.
    #   @return [Types::TelemetryPipelineStatusReason]
    #
    # @!attribute [rw] tags
    #   The key-value pairs associated with the telemetry pipeline resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] last_refresh_time_stamp
    #   The timestamp when the most recent refresh of the telemetry pipeline
    #   started. This field is only present for external-cloud pipelines
    #   that you have refreshed.
    #   @return [Integer]
    #
    # @!attribute [rw] source_progress
    #   The progress of source activation for the telemetry pipeline. This
    #   field is only present for external-cloud pipelines.
    #   @return [Types::SourceProgress]
    #
    # @!attribute [rw] configuration_summary
    #   A summary of the pipeline configuration components.
    #   @return [Types::ConfigurationSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryPipeline AWS API Documentation
    #
    class TelemetryPipeline < Struct.new(
      :created_time_stamp,
      :last_update_time_stamp,
      :arn,
      :name,
      :configuration,
      :status,
      :status_reason,
      :tags,
      :last_refresh_time_stamp,
      :source_progress,
      :configuration_summary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the configuration for a pipeline, including how data flows
    # from sources through processors to destinations. The configuration is
    # specified in YAML format and must include a valid pipeline definition
    # with required source and sink components. This pipeline enables
    # end-to-end telemetry data collection, transformation, and delivery
    # while supporting optional processing steps and extensions for enhanced
    # functionality.
    #
    # The primary pipeline configuration section are:
    #
    # * **Source:** Defines where log data originates from (S3 buckets,
    #   CloudWatch Logs, third-party APIs). Each pipeline must have exactly
    #   one source.
    #
    # * **Processors (optional):** Transform, parse, and enrich log data as
    #   it flows through the pipeline. Processors are applied sequentially
    #   in the order they are defined.
    #
    # * **Sink:** Defines the destination where processed log data is sent.
    #   Each pipeline must have exactly one sink.
    #
    # * **Extensions (optional):** Provide additional functionality such as
    #   Amazon Web Services Secrets Manager integration for credential
    #   management.
    #
    # For more details on each configuration section see [CloudWatch
    # pipelines User Guide][1]. Additional comprehensive configuration
    # examples can be found in the [CreateTelemetryPipeline API docs][2].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/cloudwatch-pipelines.html
    # [2]: https://docs.aws.amazon.com/cloudwatch/latest/observabilityadmin/API_CreateTelemetryPipeline.html#API_CreateTelemetryPipeline_Examples
    #
    # @!attribute [rw] body
    #   The pipeline configuration body that defines the data processing
    #   rules and transformations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryPipelineConfiguration AWS API Documentation
    #
    class TelemetryPipelineConfiguration < Struct.new(
      :body)
      SENSITIVE = []
      include Aws::Structure
    end

    # Provides detailed information about the status of a telemetry
    # pipeline, including reasons for specific states.
    #
    # @!attribute [rw] description
    #   A description of the pipeline status reason, providing additional
    #   context about the current state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryPipelineStatusReason AWS API Documentation
    #
    class TelemetryPipelineStatusReason < Struct.new(
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about a telemetry pipeline for listing
    # operations.
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the telemetry pipeline was created.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the telemetry pipeline was last updated.
    #   @return [Integer]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The name of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the telemetry pipeline.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pairs associated with the telemetry pipeline resource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] configuration_summary
    #   A summary of the pipeline configuration components.
    #   @return [Types::ConfigurationSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryPipelineSummary AWS API Documentation
    #
    class TelemetryPipelineSummary < Struct.new(
      :created_time_stamp,
      :last_update_time_stamp,
      :arn,
      :name,
      :status,
      :tags,
      :configuration_summary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines how telemetry should be configured for specific Amazon Web
    # Services resources.
    #
    # @!attribute [rw] resource_type
    #   The type of Amazon Web Services resource to configure telemetry for
    #   (for example, `AWS::EC2::VPC`, `AWS::EKS::Cluster`,
    #   `AWS::ElasticLoadBalancingV2::LoadBalancer`,
    #   `AWS::Bedrock::KnowledgeBase`,
    #   `AWS::BedrockAgentCore::PaymentManager`,
    #   `AWS::XRay::TransactionSearchConfig`, `AWS::CloudWatchOmni`,
    #   `AWS::NetworkFirewall::Firewall`, or
    #   `AWS::Config::ConfigurationRecorder`).
    #   @return [String]
    #
    # @!attribute [rw] telemetry_type
    #   The type of telemetry to collect (Logs, Metrics, Traces, or
    #   Insights).
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source_types
    #   The specific telemetry source types to configure for the resource,
    #   such as VPC\_FLOW\_LOGS or EKS\_AUDIT\_LOGS. TelemetrySourceTypes
    #   must be correlated with the specific resource type.
    #   @return [Array<String>]
    #
    # @!attribute [rw] destination_configuration
    #   Configuration specifying where and how the telemetry data should be
    #   delivered.
    #   @return [Types::TelemetryDestinationConfiguration]
    #
    # @!attribute [rw] scope
    #   The organizational scope to which the rule applies, specified using
    #   accounts or organizational units.
    #   @return [String]
    #
    # @!attribute [rw] selection_criteria
    #   Criteria for selecting which resources the rule applies to, such as
    #   resource tags.
    #   @return [String]
    #
    # @!attribute [rw] allow_field_updates
    #   If set to `true`, Amazon CloudWatch Observability Admin detects and
    #   remediates configuration drift in telemetry resources that it
    #   manages. For example, if a VPC flow log's format, traffic type, or
    #   aggregation interval no longer matches the rule's destination
    #   configuration, the flow log is replaced with one that matches. Only
    #   Observability Admin-managed resources are updated; customer-created
    #   resources are never modified. Currently supported for
    #   `AWS::EC2::VPC` resources (VPC flow logs).
    #   @return [Boolean]
    #
    # @!attribute [rw] regions
    #   An optional list of Amazon Web Services Regions where this telemetry
    #   rule should be replicated. When specified, the rule is created in
    #   the home region and automatically replicated to all listed regions.
    #   Mutually exclusive with `AllRegions`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] all_regions
    #   If set to `true`, the telemetry rule is replicated to all Amazon Web
    #   Services Regions where Amazon CloudWatch Observability Admin is
    #   available in the current partition. When new regions become
    #   available, the rule automatically replicates to them. Mutually
    #   exclusive with `Regions`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryRule AWS API Documentation
    #
    class TelemetryRule < Struct.new(
      :resource_type,
      :telemetry_type,
      :telemetry_source_types,
      :destination_configuration,
      :scope,
      :selection_criteria,
      :allow_field_updates,
      :regions,
      :all_regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a telemetry rule's key properties.
    #
    # @!attribute [rw] rule_name
    #   The name of the telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule.
    #   @return [String]
    #
    # @!attribute [rw] created_time_stamp
    #   The timestamp when the telemetry rule was created.
    #   @return [Integer]
    #
    # @!attribute [rw] last_update_time_stamp
    #   The timestamp when the telemetry rule was last modified.
    #   @return [Integer]
    #
    # @!attribute [rw] resource_type
    #   The type of Amazon Web Services resource the rule applies to.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_type
    #   The type of telemetry (Logs, Metrics, Traces, or Insights) the rule
    #   configures.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source_types
    #   The types of telemetry sources configured for this rule, such as VPC
    #   Flow Logs or EKS audit logs. TelemetrySourceTypes must be correlated
    #   with the specific resource type.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetryRuleSummary AWS API Documentation
    #
    class TelemetryRuleSummary < Struct.new(
      :rule_name,
      :rule_arn,
      :created_time_stamp,
      :last_update_time_stamp,
      :resource_type,
      :telemetry_type,
      :telemetry_source_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration of the third-party telemetry source that a new
    # enrichment collects resource metadata from. Specify exactly one
    # member.
    #
    # @note TelemetrySourceConfigurationInput is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] azure
    #   The configuration for a Microsoft Azure source.
    #   @return [Types::AzureTelemetrySourceConfigurationInput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetrySourceConfigurationInput AWS API Documentation
    #
    class TelemetrySourceConfigurationInput < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < TelemetrySourceConfigurationInput; end
      class Unknown < TelemetrySourceConfigurationInput; end
    end

    # The third-party source configuration of an enrichment.
    #
    # @note TelemetrySourceConfigurationOutput is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of TelemetrySourceConfigurationOutput corresponding to the set member.
    #
    # @!attribute [rw] azure
    #   The configuration of the Microsoft Azure source.
    #   @return [Types::AzureTelemetrySourceConfigurationOutput]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TelemetrySourceConfigurationOutput AWS API Documentation
    #
    class TelemetrySourceConfigurationOutput < Struct.new(
      :azure,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Azure < TelemetrySourceConfigurationOutput; end
      class Unknown < TelemetrySourceConfigurationOutput; end
    end

    # @!attribute [rw] records
    #   The sample records to process through the pipeline configuration for
    #   testing purposes.
    #   @return [Array<Types::Record>]
    #
    # @!attribute [rw] configuration
    #   The pipeline configuration to test with the provided sample records.
    #   @return [Types::TelemetryPipelineConfiguration]
    #
    # @!attribute [rw] signal_type
    #   The type of telemetry signal to test. If not specified, defaults to
    #   log processing.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TestTelemetryPipelineInput AWS API Documentation
    #
    class TestTelemetryPipelineInput < Struct.new(
      :records,
      :configuration,
      :signal_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] results
    #   The results of processing the test records through the pipeline
    #   configuration, including any outputs or errors.
    #   @return [Array<Types::PipelineOutput>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TestTelemetryPipelineOutput AWS API Documentation
    #
    class TestTelemetryPipelineOutput < Struct.new(
      :results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary information about a third-party telemetry enrichment, as
    # returned by `ListThirdPartyTelemetryEnrichments`.
    #
    # @!attribute [rw] name
    #   The name of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] telemetry_source
    #   The third-party telemetry source of the enrichment.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The current status of the enrichment. Valid values:
    #
    #   * `Initializing` - CloudWatch is setting up the enrichment. Some
    #     telemetry can be enriched before setup completes.
    #
    #   * `Running` - The enrichment is active.
    #
    #   * `Stopped` - The enrichment is stopped.
    #
    #   * `Impaired` - The enrichment has a problem. `StatusReason`
    #     describes the problem.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ThirdPartyTelemetryEnrichmentSummary AWS API Documentation
    #
    class ThirdPartyTelemetryEnrichmentSummary < Struct.new(
      :name,
      :telemetry_source,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request throughput limit was exceeded.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/TooManyRequestsException AWS API Documentation
    #
    class TooManyRequestsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the telemetry rule resource to
    #   remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The list of tag keys to remove from the telemetry rule resource.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UntagResourceInput AWS API Documentation
    #
    class UntagResourceInput < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization centralization rule
    #   to update.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The configuration details for the organization-wide centralization
    #   rule, including the source configuration and the destination
    #   configuration to centralize telemetry data across the organization.
    #   @return [Types::CentralizationRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateCentralizationRuleForOrganizationInput AWS API Documentation
    #
    class UpdateCentralizationRuleForOrganizationInput < Struct.new(
      :rule_identifier,
      :rule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the updated organization
    #   centralization rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateCentralizationRuleForOrganizationOutput AWS API Documentation
    #
    class UpdateCentralizationRuleForOrganizationOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the dataset integration to update.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to associate with the
    #   dataset integration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateDatasetIntegrationInput AWS API Documentation
    #
    class UpdateDatasetIntegrationInput < Struct.new(
      :arn,
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the updated dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   updated dataset integration.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The timestamp when the dataset integration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The timestamp when the dataset integration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateDatasetIntegrationOutput AWS API Documentation
    #
    class UpdateDatasetIntegrationOutput < Struct.new(
      :arn,
      :role_arn,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] pipeline_identifier
    #   The ARN of the telemetry pipeline to update.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The new configuration for the telemetry pipeline, including updated
    #   sources, processors, and destinations.
    #   @return [Types::TelemetryPipelineConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryPipelineInput AWS API Documentation
    #
    class UpdateTelemetryPipelineInput < Struct.new(
      :pipeline_identifier,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryPipelineOutput AWS API Documentation
    #
    class UpdateTelemetryPipelineOutput < Aws::EmptyStructure; end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the organization telemetry rule to
    #   update.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The new configuration details for the organization telemetry rule,
    #   including resource type, telemetry type, and destination
    #   configuration.
    #   @return [Types::TelemetryRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRuleForOrganizationInput AWS API Documentation
    #
    class UpdateTelemetryRuleForOrganizationInput < Struct.new(
      :rule_identifier,
      :rule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the updated organization telemetry
    #   rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRuleForOrganizationOutput AWS API Documentation
    #
    class UpdateTelemetryRuleForOrganizationOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_identifier
    #   The identifier (name or ARN) of the telemetry rule to update.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   The new configuration details for the telemetry rule.
    #   @return [Types::TelemetryRule]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRuleInput AWS API Documentation
    #
    class UpdateTelemetryRuleInput < Struct.new(
      :rule_identifier,
      :rule)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] rule_arn
    #   The Amazon Resource Name (ARN) of the updated telemetry rule.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/UpdateTelemetryRuleOutput AWS API Documentation
    #
    class UpdateTelemetryRuleOutput < Struct.new(
      :rule_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration parameters specific to VPC Flow Logs.
    #
    # @!attribute [rw] log_format
    #   The format in which VPC Flow Log entries should be logged.
    #   @return [String]
    #
    # @!attribute [rw] traffic_type
    #   The type of traffic to log (ACCEPT, REJECT, or ALL).
    #   @return [String]
    #
    # @!attribute [rw] max_aggregation_interval
    #   The maximum interval in seconds between the capture of flow log
    #   records.
    #   @return [Integer]
    #
    # @!attribute [rw] tag_field_specifications
    #   The tag keys whose values are used to populate the Amazon EC2 tag
    #   fields in the flow log records. This parameter is required when
    #   `LogFormat` includes any of the following fields:
    #   `${interface-tag}`, `${interface-tag-2}`, `${instance-tag}`,
    #   `${instance-tag-2}`, `${asg-tag}`, or `${asg-tag-2}`.
    #
    #   Specify one entry for each resource type whose tag fields are used
    #   in `LogFormat`. Don't specify entries for resource types whose tag
    #   fields aren't used.
    #   @return [Array<Types::VPCFlowLogTagFieldSpecification>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/VPCFlowLogParameters AWS API Documentation
    #
    class VPCFlowLogParameters < Struct.new(
      :log_format,
      :traffic_type,
      :max_aggregation_interval,
      :tag_field_specifications)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the tag keys to include in the flow log records for one
    # resource type. The `ResourceType` field identifies the resource type,
    # and the `TagKeys` field lists the tag keys whose values are included.
    #
    # @!attribute [rw] resource_type
    #   Specify the resource type whose tags are included in the flow log
    #   records. Each resource type can appear only once. Valid values are
    #   the following:
    #
    #   * `network-interface` - Used for `${interface-tag}` and
    #     `${interface-tag-2}`.
    #
    #   * `instance` - Used for `${instance-tag}` and `${instance-tag-2}`.
    #
    #   * `auto-scaling-group` - Used for `${asg-tag}` and `${asg-tag-2}`.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   Specify one or two tag keys whose values are included in the flow
    #   log records. The first key populates the first tag field of the
    #   resource type, for example `${instance-tag}`. The second key
    #   populates the second tag field, for example `${instance-tag-2}`.
    #
    #   The number of keys must equal the number of tag fields for the
    #   resource type in `LogFormat`. You can use the second tag field only
    #   together with the first. Each key must be unique within the entry.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/VPCFlowLogTagFieldSpecification AWS API Documentation
    #
    class VPCFlowLogTagFieldSpecification < Struct.new(
      :resource_type,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] configuration
    #   The pipeline configuration to validate for syntax and compatibility.
    #   @return [Types::TelemetryPipelineConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ValidateTelemetryPipelineConfigurationInput AWS API Documentation
    #
    class ValidateTelemetryPipelineConfigurationInput < Struct.new(
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] errors
    #   A list of validation errors found in the pipeline configuration, if
    #   any.
    #   @return [Array<Types::ValidationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ValidateTelemetryPipelineConfigurationOutput AWS API Documentation
    #
    class ValidateTelemetryPipelineConfigurationOutput < Struct.new(
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a detailed validation error with message, reason, and field
    # mapping for comprehensive error reporting.
    #
    # @!attribute [rw] message
    #   The error message describing the validation issue.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason code or category for the validation error.
    #   @return [String]
    #
    # @!attribute [rw] field_map
    #   A mapping of field names to specific validation issues within the
    #   configuration.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ValidationError AWS API Documentation
    #
    class ValidationError < Struct.new(
      :message,
      :reason,
      :field_map)
      SENSITIVE = []
      include Aws::Structure
    end

    # Indicates input validation failed. Check your request parameters and
    # retry the request.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] errors
    #   The errors in the input which caused the exception.
    #   @return [Array<Types::ValidationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration parameters for WAF logging, including redacted fields
    # and logging filters.
    #
    # @!attribute [rw] redacted_fields
    #   The fields to redact from WAF logs to protect sensitive information.
    #   @return [Array<Types::FieldToMatch>]
    #
    # @!attribute [rw] logging_filter
    #   A filter configuration that determines which WAF log records to
    #   include or exclude.
    #   @return [Types::LoggingFilter]
    #
    # @!attribute [rw] log_type
    #   The type of WAF logs to collect (currently supports WAF\_LOGS).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/observabilityadmin-2018-05-10/WAFLoggingParameters AWS API Documentation
    #
    class WAFLoggingParameters < Struct.new(
      :redacted_fields,
      :logging_filter,
      :log_type)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

