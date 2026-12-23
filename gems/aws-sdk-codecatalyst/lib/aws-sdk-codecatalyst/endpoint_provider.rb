# frozen_string_literal: true

# This is generated code!

module Aws::CodeCatalyst
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 5,
      2, 4, 6,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100_000_001, 7, 5, 6, 100_000_003,
      8, 9, 100_000_005,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 100_000_000, 100_000_004, 100_000_002,
      100_000_000, 100_000_006, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 9

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result_ssa_2 = nil
      partition_result_ssa_1 = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.endpoint.nil?
               when 1 then !parameters.region.nil?
               when 2 then !!(partition_result_ssa_2 = Aws::Core::EndpointRules.partition(parameters.region))
               when 3 then !!(partition_result_ssa_1 = Aws::Core::EndpointRules.partition("us-west-2"))
               when 4 then (parameters.use_fips == true)
               when 5 then (partition_result_ssa_1["supportsFIPS"] == true)
               when 6 then (partition_result_ssa_2["supportsFIPS"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 2 then raise ArgumentError, "Partition does not support FIPS."
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://codecatalyst-fips.global.#{partition_result_ssa_1['dualStackDnsSuffix']}")
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://codecatalyst.global.#{partition_result_ssa_1['dualStackDnsSuffix']}")
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://codecatalyst-fips.global.#{partition_result_ssa_2['dualStackDnsSuffix']}")
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://codecatalyst.global.#{partition_result_ssa_2['dualStackDnsSuffix']}")
      end
    end
  end
end
