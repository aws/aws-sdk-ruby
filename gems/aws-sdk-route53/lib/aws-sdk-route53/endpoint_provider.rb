# frozen_string_literal: true

# This is generated code!

module Aws::Route53
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
      2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 13, 14, 7, 7, 4,
      6, 7, 8, 8, 14, 7, 7, 3, 7,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 27, 4,
      5, 19, 18, 17, 25, 15, 100_000_012, 100_000_013, 100_000_014, 100_000_015, 100_000_016, 100_000_017, 100_000_022, 100_000_009, 100_000_006, 26,
      25, 23, 100_000_020, 24, 100_000_018, 100_000_011, 100_000_007, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_025,
      100_000_025, 6, 7, 8, 9, 10, 11, 12, 13, 14, 100_000_024, 16, 100_000_023, 100_000_008, 100_000_004, 20,
      21, 22, 100_000_021, 100_000_019, 100_000_019, 100_000_010, 100_000_005, 28, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 28

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "cn-northwest-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-gov-west-1"}.freeze].freeze}.freeze
    STATIC_3 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-iso-east-1"}.freeze].freeze}.freeze
    STATIC_4 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isob-east-1"}.freeze].freeze}.freeze
    STATIC_5 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eu-isoe-west-1"}.freeze].freeze}.freeze
    STATIC_6 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isof-south-1"}.freeze].freeze}.freeze
    STATIC_7 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eusc-de-east-1"}.freeze].freeze}.freeze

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
               when 4 then (partition_result["name"] == "aws")
               when 5 then (partition_result["name"] == "aws-cn")
               when 6 then (partition_result["name"] == "aws-us-gov")
               when 7 then (parameters.use_dual_stack == true)
               when 8 then (partition_result["supportsFIPS"] == true)
               when 9 then (partition_result["name"] == "aws-iso")
               when 10 then (partition_result["name"] == "aws-iso-b")
               when 11 then (partition_result["name"] == "aws-iso-e")
               when 12 then (partition_result["name"] == "aws-iso-f")
               when 13 then (partition_result["name"] == "aws-eusc")
               when 14 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.amazonaws.com", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-fips.amazonaws.com", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.global.api.aws", STATIC_0)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-fips.global.api.aws", STATIC_0)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.amazonaws.com.cn", STATIC_1)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.global.api.amazonwebservices.com.cn", STATIC_1)
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.us-gov.amazonaws.com", STATIC_2)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.us-gov.api.aws", STATIC_2)
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.c2s.ic.gov", STATIC_3)
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.sc2s.sgov.gov", STATIC_4)
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.cloud.adc-e.uk", STATIC_5)
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.csp.hci.ic.gov", STATIC_6)
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.amazonaws.eu", STATIC_7)
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.global.api.amazonwebservices.eu", STATIC_7)
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-fips.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 19 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-fips.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 21 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 22 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 23 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 24 then Smithy::Client::EndpointRules::Endpoint.new("https://route53.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 25 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
