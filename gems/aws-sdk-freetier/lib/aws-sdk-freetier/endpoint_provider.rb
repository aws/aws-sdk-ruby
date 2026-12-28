# frozen_string_literal: true

# This is generated code!

module Aws::FreeTier
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
      2, 3, 5, 6, 7, 4, 5, 7, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 4,
      5, 9, 100_000_005, 100_000_007, 100_000_008, 10, 100_000_003, 100_000_006, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_011,
      100_000_011, 6, 7, 8, 100_000_010, 100_000_004, 11, 100_000_009, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 12

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "freetier", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "freetier", "signingRegion" => "cn-northwest-1"}.freeze].freeze}.freeze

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
               when 5 then (partition_result["name"] == "aws")
               when 6 then (parameters.region == "aws-cn-global")
               when 7 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier-fips.#{parameters.region}.api.aws")
      when 4 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier.us-east-1.api.aws", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier.cn-northwest-1.api.amazonwebservices.com.cn", STATIC_1)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://freetier.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 11 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
