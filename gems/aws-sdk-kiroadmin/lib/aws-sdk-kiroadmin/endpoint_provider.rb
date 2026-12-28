# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::KiroAdmin
  class EndpointProvider
    def resolve_endpoint(parameters)
      if Aws::Endpoints::Matchers.set?(parameters.endpoint) && Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, true)
        raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      end
      if Aws::Endpoints::Matchers.set?(parameters.endpoint)
        return Aws::Endpoints::Endpoint.new(url: parameters.endpoint)
      end
      if Aws::Endpoints::Matchers.set?(parameters.region) && (partition_result = Aws::Endpoints::Matchers.aws_partition(parameters.region)) && Aws::Endpoints::Matchers.string_equals?(Aws::Endpoints::Matchers.attr(partition_result, "name"), "aws-eusc")
        raise ArgumentError, "Kiro Admin is not available in the aws-eusc partition"
      end
      if Aws::Endpoints::Matchers.set?(parameters.region) && Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, true)
        if Aws::Endpoints::Matchers.string_equals?(parameters.region, "us-east-1")
          return Aws::Endpoints::Endpoint.new(url: "https://dualstack.management.#{parameters.region}.kiro.dev")
        end
        if Aws::Endpoints::Matchers.string_equals?(parameters.region, "eu-central-1")
          return Aws::Endpoints::Endpoint.new(url: "https://dualstack.management.#{parameters.region}.kiro.dev")
        end
        raise ArgumentError, "DualStack is enabled but is not supported in this Region"
      end
      if Aws::Endpoints::Matchers.set?(parameters.region)
        return Aws::Endpoints::Endpoint.new(url: "https://management.#{parameters.region}.kiro.dev")
      end
      raise ArgumentError, "Invalid Configuration: Missing Region"
      raise ArgumentError, 'No endpoint could be resolved'

    end
  end
end
