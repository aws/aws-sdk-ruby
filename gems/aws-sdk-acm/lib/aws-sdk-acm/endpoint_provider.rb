# frozen_string_literal: true

# This is generated code!

module Aws::ACM
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 4,
      5, 5, 6, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 100_000_001, 4, 9, 7,
      100_000_008, 100_000_005, 100_000_006, 10, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_010, 5, 6,
      100_000_009, 8, 100_000_007, 100_000_004, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 10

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
               when 1 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 2 then (parameters.service_type == "ACM-ACME")
               when 3 then (partition_result["name"] == "aws")
               when 4 then (parameters.use_fips == true)
               when 5 then (parameters.use_dual_stack == true)
               when 6 then (partition_result["name"] == "aws-us-gov")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("#{parameters.endpoint}")
      when 2 then raise ArgumentError, "FIPS endpoints are not available for ACME operations"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://acm-acme.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 4 then raise ArgumentError, "ACME operations are only available in commercial AWS partitions"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://acm-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://acm.#{parameters.region}.amazonaws.com")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://acm-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://acm.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://acm.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 10 then raise ArgumentError, "Region must be set to resolve an endpoint."
      end
    end
  end
end
