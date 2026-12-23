# frozen_string_literal: true

# This is generated code!

module Aws::IoTSecureTunneling
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 7, 8, 9, 4, 6,
      5, 6, 7, 8, 9, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 18, 4, 5, 11, 7, 8, 100_000_010, 100_000_011, 100_000_010, 13, 100_000_008,
      14, 15, 100_000_004, 100_000_005, 100_000_004, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 3, 100_000_015, 100_000_015, 6, 100_000_014, 100_000_013, 9, 10, 100_000_012, 12, 100_000_009,
      100_000_007, 100_000_007, 16, 17, 100_000_006, 19, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 19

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
               when 7 then (partition_result["name"] == "aws")
               when 8 then (partition_result["name"] == "aws-cn")
               when 9 then (partition_result["name"] == "aws-us-gov")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://api.iot-tunneling-fips.#{parameters.region}.api.aws")
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://api.iot-tunneling-fips.#{parameters.region}.api.amazonwebservices.com.cn")
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://api.tunneling.iot-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 7 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://api.tunneling.iot-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 9 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://api.iot-tunneling.#{parameters.region}.api.aws")
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://api.iot-tunneling.#{parameters.region}.api.amazonwebservices.com.cn")
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://api.tunneling.iot.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 13 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://api.tunneling.iot.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
