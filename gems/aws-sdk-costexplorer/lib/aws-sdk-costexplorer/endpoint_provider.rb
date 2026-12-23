# frozen_string_literal: true

# This is generated code!

module Aws::CostExplorer
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 5, 6, 7, 8, 11,
      12, 9, 10, 12, 13, 4, 5, 5, 13, 3, 5,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 20, 4, 5, 16, 12, 100_000_006, 100_000_007, 100_000_008, 100_000_009,
      100_000_010, 100_000_004, 100_000_005, 100_000_010, 100_000_015, 18, 100_000_012, 19, 100_000_011, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 3, 100_000_018, 100_000_018, 6, 7, 8, 9, 10, 11,
      100_000_017, 13, 14, 15, 100_000_016, 17, 100_000_014, 100_000_013, 100_000_012, 21, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 21

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "cn-northwest-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-iso-east-1"}.freeze].freeze}.freeze
    STATIC_3 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isob-east-1"}.freeze].freeze}.freeze
    STATIC_4 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eu-isoe-west-1"}.freeze].freeze}.freeze
    STATIC_5 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isof-south-1"}.freeze].freeze}.freeze
    STATIC_6 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eusc-de-east-1"}.freeze].freeze}.freeze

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
               when 5 then (parameters.use_dual_stack == true)
               when 6 then (partition_result["name"] == "aws-iso")
               when 7 then (partition_result["name"] == "aws-iso-b")
               when 8 then (partition_result["name"] == "aws-iso-e")
               when 9 then (partition_result["name"] == "aws")
               when 10 then (partition_result["name"] == "aws-cn")
               when 11 then (partition_result["name"] == "aws-iso-f")
               when 12 then (partition_result["name"] == "aws-eusc")
               when 13 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.us-east-1.api.aws", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.cn-northwest-1.api.amazonwebservices.com.cn", STATIC_1)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.us-iso-east-1.c2s.ic.gov", STATIC_2)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.us-isob-east-1.sc2s.sgov.gov", STATIC_3)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.eu-isoe-west-1.cloud.adc-e.uk", STATIC_4)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.us-isof-south-1.csp.hci.ic.gov", STATIC_5)
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.eusc-de-east-1.api.amazonwebservices.eu", STATIC_6)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://ce-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 12 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://ce-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 14 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 16 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://ce.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 18 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
