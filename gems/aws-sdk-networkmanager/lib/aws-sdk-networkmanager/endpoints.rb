# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::NetworkManager
  # @api private
  module Endpoints

    class AssociateNetworkScopePrincipal
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class CreateNetworkScope
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class DeleteNetworkScope
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class DisassociateNetworkScopePrincipal
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class GetNetworkScope
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class ListNetworkScopePrincipals
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class ListNetworkScopes
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end

    class ListTagsForResource
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          operation_type: "TAGGING",
          resource_arn: context.params[:resource_arn],
        )
      end
    end

    class TagResource
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          operation_type: "TAGGING",
          resource_arn: context.params[:resource_arn],
        )
      end
    end

    class UntagResource
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          operation_type: "TAGGING",
          resource_arn: context.params[:resource_arn],
        )
      end
    end

    class UpdateNetworkScope
      def self.build(context)
        Aws::NetworkManager::EndpointParameters.create(
          context.config,
          network_agent_regional: true,
        )
      end
    end


    def self.parameters_for_operation(context)
      case context.operation_name
      when :associate_network_scope_principal
        AssociateNetworkScopePrincipal.build(context)
      when :create_network_scope
        CreateNetworkScope.build(context)
      when :delete_network_scope
        DeleteNetworkScope.build(context)
      when :disassociate_network_scope_principal
        DisassociateNetworkScopePrincipal.build(context)
      when :get_network_scope
        GetNetworkScope.build(context)
      when :list_network_scope_principals
        ListNetworkScopePrincipals.build(context)
      when :list_network_scopes
        ListNetworkScopes.build(context)
      when :list_tags_for_resource
        ListTagsForResource.build(context)
      when :tag_resource
        TagResource.build(context)
      when :untag_resource
        UntagResource.build(context)
      when :update_network_scope
        UpdateNetworkScope.build(context)
      else
        Aws::NetworkManager::EndpointParameters.create(context.config)
      end
    end
  end
end
