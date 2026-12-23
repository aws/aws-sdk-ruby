# frozen_string_literal: true

# This is generated code!

module Aws::GreengrassV2
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 1, 2, 3, 4, 9, 10, 5, 4, 6, 7, 8, 5,
      6, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 16, 4, 5, 10, 9, 100_000_012, 100_000_013, 100_000_010, 14, 12, 100_000_006, 100_000_007, 15,
      100_000_004, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 3, 100_000_015, 100_000_015, 6, 7, 8, 100_000_014, 100_000_011, 11, 100_000_009, 13, 100_000_008, 100_000_005,
      100_000_005, 17, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 17

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "greengrass", "signingRegion" => "us-gov-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "greengrass", "signingRegion" => "us-gov-west-1"}.freeze].freeze}.freeze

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
               when 5 then (partition_result["supportsDualStack"] == true)
               when 6 then (partition_result["supportsFIPS"] == true)
               when 7 then (parameters.region == "us-gov-east-1")
               when 8 then (parameters.region == "us-gov-west-1")
               when 9 then (parameters.region == "dataplane-us-gov-east-1")
               when 10 then (parameters.region == "dataplane-us-gov-west-1")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 5 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass.us-gov-east-1.amazonaws.com")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass.us-gov-west-1.amazonaws.com")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 9 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 11 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass-ats.iot.us-gov-east-1.amazonaws.com", STATIC_0)
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass-ats.iot.us-gov-west-1.amazonaws.com", STATIC_1)
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://greengrass.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
