# frozen_string_literal: true

# This is generated code!

module Aws::ARCRegionswitch
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3,
      4, 5, 4, 5, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 4, 5, 8,
      7, 100_000_001, 9, 100_000_002, 100_000_005,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_009, 100_000_009, 6,
      100_000_008, 100_000_004, 100_000_007, 100_000_003, 100_000_006,
    ].freeze

    ROOT_REF = 2
    OFFSET = 10

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "arc-region-switch", "signingRegion" => "cn-north-1"}.freeze].freeze}.freeze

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
               when 4 then ((parameters.use_control_plane_endpoint.nil? ? false : parameters.use_control_plane_endpoint) == true)
               when 5 then (partition_result["name"] == "aws-cn")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-region-switch-control-plane.cn-north-1.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 2 then raise ArgumentError, "Invalid Configuration: FIPS is not supported in this partition"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-region-switch-control-plane-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "arc-region-switch", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-region-switch-control-plane.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "arc-region-switch", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 5 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-region-switch-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-region-switch.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 9 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
