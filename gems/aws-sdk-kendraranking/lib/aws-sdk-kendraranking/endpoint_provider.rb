# frozen_string_literal: true

# This is generated code!

module Aws::KendraRanking
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 5,
      4, 5, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 4, 5, 7, 100_000_005,
      8, 100_000_003, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_008, 100_000_008, 6, 100_000_007,
      100_000_004, 100_000_006, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 9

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
               when 5 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://kendra-ranking-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 4 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://kendra-ranking.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://kendra-ranking-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://kendra-ranking.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 8 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
