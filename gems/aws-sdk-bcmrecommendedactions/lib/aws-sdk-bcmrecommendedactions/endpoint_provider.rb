# frozen_string_literal: true

# This is generated code!

module Aws::BCMRecommendedActions
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 6, 4, 5, 100_000_003, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_005, 100_000_005, 100_000_004, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 6

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.endpoint.nil?
               when 1 then !parameters.region.nil?
               when 2 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 3 then (parameters.use_fips == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-recommended-actions-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-recommended-actions.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 5 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
