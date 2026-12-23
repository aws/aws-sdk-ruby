# frozen_string_literal: true

# This is generated code!

module Aws::IoTDataPlane
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 8,
      10, 11, 12, 5, 4, 6, 7, 9, 13, 14, 15, 16, 17, 5, 6, 3,
      4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 23, 4, 5, 12, 11, 100_000_017,
      100_000_018, 100_000_019, 100_000_018, 100_000_015, 21, 14, 100_000_006, 100_000_007, 100_000_008, 100_000_009, 100_000_010, 100_000_011, 100_000_012, 22, 100_000_004, 100_000_001,
      100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_021, 100_000_021, 6, 7, 8,
      9, 10, 100_000_020, 100_000_016, 13, 100_000_014, 15, 16, 17, 18, 19, 20, 100_000_013, 100_000_005, 100_000_005, 24,
      100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 24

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
               when 7 then (parameters.region == "ca-central-1")
               when 8 then (parameters.region == "cn-north-1")
               when 9 then (parameters.region == "us-east-1")
               when 10 then (partition_result["name"] == "aws")
               when 11 then (partition_result["name"] == "aws-cn")
               when 12 then (partition_result["name"] == "aws-us-gov")
               when 13 then (parameters.region == "us-east-2")
               when 14 then (parameters.region == "us-west-1")
               when 15 then (parameters.region == "us-west-2")
               when 16 then (parameters.region == "us-gov-east-1")
               when 17 then (parameters.region == "us-gov-west-1")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 5 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.ca-central-1.amazonaws.com")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-east-1.amazonaws.com")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-east-2.amazonaws.com")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-west-1.amazonaws.com")
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-west-2.amazonaws.com")
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-gov-east-1.amazonaws.com")
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://data.iot-fips.us-gov-west-1.amazonaws.com")
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 14 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 16 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://data.ats.iot.cn-north-1.amazonaws.com.cn")
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot.#{parameters.region}.amazonaws.com")
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot.#{parameters.region}.amazonaws.com.cn")
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://data-ats.iot.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 21 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
