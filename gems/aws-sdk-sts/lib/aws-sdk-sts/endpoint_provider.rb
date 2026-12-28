# frozen_string_literal: true

# This is generated code!

module Aws::STS
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 1, 2, 3, 4, 5, 6, 7, 10, 11, 12, 13, 14, 15, 16,
      17, 18, 19, 20, 21, 22, 23, 8, 4, 9, 24, 8, 9, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 30, 4, 5, 25, 24, 100_000_001, 9, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001,
      100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_001, 100_000_011, 28, 27, 100_000_008, 29, 100_000_006, 100_000_003, 100_000_004,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 3, 100_000_014, 100_000_014, 6, 7, 8, 100_000_013, 10, 11, 12, 13, 14, 15, 16, 17,
      18, 19, 20, 21, 22, 23, 100_000_002, 100_000_012, 26, 100_000_010, 100_000_009, 100_000_007, 100_000_007, 31, 100_000_005,
    ].freeze

    ROOT_REF = 2
    OFFSET = 31

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "sts", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze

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
               when 5 then (parameters.region == "aws-global")
               when 6 then (parameters.use_global_endpoint == true)
               when 7 then (parameters.region == "eu-central-1")
               when 8 then (partition_result["supportsDualStack"] == true)
               when 9 then (partition_result["supportsFIPS"] == true)
               when 10 then (parameters.region == "ap-south-1")
               when 11 then (parameters.region == "eu-north-1")
               when 12 then (parameters.region == "eu-west-1")
               when 13 then (parameters.region == "eu-west-2")
               when 14 then (parameters.region == "eu-west-3")
               when 15 then (parameters.region == "sa-east-1")
               when 16 then (parameters.region == "us-east-1")
               when 17 then (parameters.region == "us-east-2")
               when 18 then (parameters.region == "us-west-2")
               when 19 then (parameters.region == "us-west-1")
               when 20 then (parameters.region == "ca-central-1")
               when 21 then (parameters.region == "ap-southeast-1")
               when 22 then (parameters.region == "ap-northeast-1")
               when 23 then (parameters.region == "ap-southeast-2")
               when 24 then (partition_result["name"] == "aws-us-gov")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://sts.amazonaws.com", STATIC_0)
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://sts.#{parameters.region}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "sts", "signingRegion" => "#{parameters.region}"}]})
      when 3 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 4 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://sts-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 7 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://sts.#{parameters.region}.amazonaws.com")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://sts-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 10 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://sts.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 12 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://sts.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 14 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
