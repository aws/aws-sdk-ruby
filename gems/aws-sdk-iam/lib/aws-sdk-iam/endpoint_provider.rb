# frozen_string_literal: true

# This is generated code!

module Aws::IAM
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2,
      3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 9, 10, 11, 12, 13, 8,
      9, 10, 11, 12, 14, 9, 10, 11, 12, 13, 14, 7, 8, 8, 8, 7,
      8, 8, 7, 8, 8, 7, 8,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 4, 5,
      39, 36, 35, 32, 20, 15, 100_000_018, 100_000_022, 100_000_026, 100_000_030, 100_000_020, 100_000_024, 100_000_028, 100_000_032, 100_000_038, 26,
      100_000_019, 100_000_023, 100_000_027, 100_000_031, 100_000_036, 100_000_021, 100_000_025, 100_000_029, 100_000_033, 31, 100_000_034, 34, 100_000_016, 100_000_017, 100_000_012, 38,
      100_000_008, 100_000_009, 41, 100_000_006, 100_000_007, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_041, 100_000_041,
      6, 7, 8, 9, 10, 11, 12, 13, 14, 100_000_040, 16, 17, 18, 19, 100_000_039, 21,
      22, 23, 24, 25, 100_000_037, 27, 28, 29, 30, 100_000_035, 100_000_035, 33, 100_000_014, 100_000_015, 100_000_013, 37,
      100_000_010, 100_000_011, 40, 100_000_004, 100_000_005, 43, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 43

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "cn-north-1"}.freeze].freeze}.freeze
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
               when 3 then (partition_result["name"] == "aws")
               when 4 then (partition_result["name"] == "aws-cn")
               when 5 then (partition_result["name"] == "aws-us-gov")
               when 6 then (partition_result["name"] == "aws-iso")
               when 7 then (parameters.use_fips == true)
               when 8 then (parameters.use_dual_stack == true)
               when 9 then (partition_result["name"] == "aws-iso-b")
               when 10 then (partition_result["name"] == "aws-iso-e")
               when 11 then (partition_result["name"] == "aws-iso-f")
               when 12 then (partition_result["name"] == "aws-eusc")
               when 13 then (partition_result["supportsDualStack"] == true)
               when 14 then (partition_result["supportsFIPS"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.amazonaws.com", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.amazonaws.com", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.global.api.aws", STATIC_0)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.global.api.aws", STATIC_0)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.global.api.amazonwebservices.com.cn", STATIC_1)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.amazonwebservices.com.cn", STATIC_1)
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.cn-north-1.amazonaws.com.cn", STATIC_1)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.amazonaws.com.cn", STATIC_1)
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.us-gov.api.aws", STATIC_2)
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.us-gov.amazonaws.com", STATIC_2)
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.us-iso-east-1.c2s.ic.gov", STATIC_3)
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.us-iso-east-1.c2s.ic.gov", STATIC_3)
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.api.aws.ic.gov", STATIC_3)
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.aws.ic.gov", STATIC_3)
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.us-isob-east-1.sc2s.sgov.gov", STATIC_4)
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.us-isob-east-1.sc2s.sgov.gov", STATIC_4)
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.api.aws.scloud", STATIC_4)
      when 21 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.aws.scloud", STATIC_4)
      when 22 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.eu-isoe-west-1.cloud.adc-e.uk", STATIC_5)
      when 23 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.cloud.adc-e.uk", STATIC_5)
      when 24 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.api.cloud-aws.adc-e.uk", STATIC_5)
      when 25 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.cloud-aws.adc-e.uk", STATIC_5)
      when 26 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.us-isof-south-1.csp.hci.ic.gov", STATIC_6)
      when 27 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.csp.hci.ic.gov", STATIC_6)
      when 28 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.api.aws.hci.ic.gov", STATIC_6)
      when 29 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.aws.hci.ic.gov", STATIC_6)
      when 30 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.eusc-de-east-1.amazonaws.eu", STATIC_7)
      when 31 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.amazonaws.eu", STATIC_7)
      when 32 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.global.api.amazonwebservices.eu", STATIC_7)
      when 33 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.api.amazonwebservices.eu", STATIC_7)
      when 34 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 35 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 36 then Smithy::Client::EndpointRules::Endpoint.new("https://iam-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 37 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 38 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 39 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 40 then Smithy::Client::EndpointRules::Endpoint.new("https://iam.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 41 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
