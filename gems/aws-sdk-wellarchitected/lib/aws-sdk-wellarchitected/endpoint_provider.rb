# frozen_string_literal: true

# This is generated code!

module Aws::WellArchitected
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 5, 6, 7, 8, 7,
      8, 4, 7, 5, 6, 7, 8, 7, 8, 3, 7,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 20, 4, 5, 12, 7, 10, 9, 100_000_013, 11,
      100_000_008, 14, 100_000_005, 15, 18, 17, 100_000_011, 19, 100_000_004, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 3, 100_000_015, 100_000_015, 6, 8, 8, 100_000_014, 100_000_009, 100_000_010,
      100_000_009, 13, 100_000_007, 16, 16, 100_000_012, 100_000_005, 100_000_006, 100_000_005, 21, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 21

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
               when 4 then (partition_result["supportsFIPS"] == true)
               when 5 then !parameters.sub_service_type.nil?
               when 6 then (parameters.sub_service_type == "AGENT")
               when 7 then (parameters.use_dual_stack == true)
               when 8 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-agent-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "wellarchitected", "signingRegion" => "#{parameters.region}"}]})
      when 5 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-agent-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "wellarchitected", "signingRegion" => "#{parameters.region}"}]})
      when 7 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-agent.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "wellarchitected", "signingRegion" => "#{parameters.region}"}]})
      when 9 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-agent.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "wellarchitected", "signingRegion" => "#{parameters.region}"}]})
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://wellarchitected.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
