# frozen_string_literal: true

# This is generated code!

module Aws::Support
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 7, 8, 10, 11, 6,
      4, 8, 9, 6, 9, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 18, 4, 5, 13, 12, 100_000_004, 100_000_005, 100_000_006, 100_000_007, 100_000_008, 100_000_013,
      16, 100_000_006, 100_000_011, 17, 100_000_009, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 3, 100_000_016, 100_000_016, 6, 7, 8, 9, 10, 11, 100_000_015, 100_000_014,
      14, 15, 100_000_012, 100_000_010, 100_000_010, 19, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 19

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "support", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "support", "signingRegion" => "cn-north-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "support", "signingRegion" => "us-gov-west-1"}.freeze].freeze}.freeze
    STATIC_3 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "support", "signingRegion" => "us-iso-east-1"}.freeze].freeze}.freeze
    STATIC_4 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "support", "signingRegion" => "us-isob-east-1"}.freeze].freeze}.freeze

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
               when 4 then (parameters.use_dual_stack == true)
               when 5 then (partition_result["name"] == "aws")
               when 6 then (partition_result["supportsDualStack"] == true)
               when 7 then (partition_result["name"] == "aws-cn")
               when 8 then (partition_result["name"] == "aws-us-gov")
               when 9 then (partition_result["supportsFIPS"] == true)
               when 10 then (partition_result["name"] == "aws-iso")
               when 11 then (partition_result["name"] == "aws-iso-b")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://support.us-east-1.amazonaws.com", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://support.cn-north-1.amazonaws.com.cn", STATIC_1)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://support.us-gov-west-1.amazonaws.com", STATIC_2)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://support.us-iso-east-1.c2s.ic.gov", STATIC_3)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://support.us-isob-east-1.sc2s.sgov.gov", STATIC_4)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://support-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 10 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://support-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 12 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://support.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 14 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://support.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 16 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
