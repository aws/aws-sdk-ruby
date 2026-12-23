# frozen_string_literal: true

# This is generated code!

module Aws::Savingsplans
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 1, 3, 5, 2, 3, 4, 5, 7, 5, 5, 6, 6,
      7, 3, 5,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 16, 6, 100_000_013, 100_000_001, 7, 12, 11, 10, 100_000_002, 100_000_001, 14, 100_000_010, 15,
      100_000_008, 100_000_004, 100_000_005,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 3, 4, 5, 100_000_013, 100_000_013, 8, 9, 100_000_012, 100_000_003, 100_000_007, 13, 100_000_011, 100_000_009,
      100_000_009, 17, 100_000_006,
    ].freeze

    ROOT_REF = 2
    OFFSET = 17

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "savingsplans", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze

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
               when 4 then (partition_result["name"] == "aws")
               when 5 then (parameters.use_dual_stack == true)
               when 6 then (partition_result["supportsFIPS"] == true)
               when 7 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans.global.api.aws", STATIC_0)
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 3 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 4 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 5 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans.amazonaws.com", STATIC_0)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 9 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 11 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://savingsplans.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 13 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
