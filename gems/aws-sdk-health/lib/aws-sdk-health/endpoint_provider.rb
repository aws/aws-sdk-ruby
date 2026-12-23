# frozen_string_literal: true

# This is generated code!

module Aws::Health
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5,
      6, 7, 8, 10, 11, 12, 12, 14, 15, 13, 9, 12, 12, 13, 3, 12,
      12,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 4, 5, 18, 14, 14,
      14, 14, 14, 14, 14, 100_000_001, 17, 100_000_010, 100_000_011, 100_000_007, 20, 100_000_006, 21, 100_000_001, 24, 100_000_003,
      100_000_003,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_013, 100_000_013, 6, 7, 8,
      9, 10, 11, 12, 13, 100_000_002, 15, 16, 100_000_012, 100_000_008, 19, 100_000_009, 100_000_002, 100_000_006, 23, 100_000_005,
      100_000_004,
    ].freeze

    ROOT_REF = 2
    OFFSET = 24

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "health", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "health", "signingRegion" => "cn-northwest-1"}.freeze].freeze}.freeze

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
               when 3 then (parameters.use_dual_stack == true)
               when 4 then (partition_result["name"] == "aws")
               when 5 then (partition_result["name"] == "aws-us-gov")
               when 6 then (partition_result["name"] == "aws-iso")
               when 7 then (partition_result["name"] == "aws-iso-b")
               when 8 then (partition_result["name"] == "aws-iso-e")
               when 9 then (partition_result["supportsDualStack"] == true)
               when 10 then (partition_result["name"] == "aws-iso-f")
               when 11 then (partition_result["name"] == "aws-cn")
               when 12 then (parameters.use_fips == true)
               when 13 then (partition_result["supportsFIPS"] == true)
               when 14 then (parameters.region == "aws-global")
               when 15 then (parameters.region == "aws-cn-global")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://health-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://health.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 3 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 4 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 6 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://health-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 8 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 9 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://global.health.amazonaws.com", STATIC_0)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://global.health.amazonaws.com.cn", STATIC_1)
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://health.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 13 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
