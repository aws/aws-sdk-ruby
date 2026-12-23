# frozen_string_literal: true

# This is generated code!

module Aws::Budgets
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 2, 3, 5, 6, 7, 9, 10, 8, 10,
      11, 4, 5, 5, 11, 3, 5,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 18, 4, 5, 14, 11, 100_000_005, 100_000_006, 100_000_007, 100_000_008, 100_000_004, 100_000_008,
      100_000_013, 16, 100_000_010, 17, 100_000_009, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 3, 100_000_016, 100_000_016, 6, 7, 8, 9, 10, 100_000_015, 12, 13,
      100_000_014, 15, 100_000_012, 100_000_011, 100_000_010, 19, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 19

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isob-east-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eu-isoe-west-1"}.freeze].freeze}.freeze
    STATIC_3 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isof-south-1"}.freeze].freeze}.freeze
    STATIC_4 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eusc-de-east-1"}.freeze].freeze}.freeze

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
               when 6 then (partition_result["name"] == "aws-iso-b")
               when 7 then (partition_result["name"] == "aws-iso-e")
               when 8 then (partition_result["name"] == "aws")
               when 9 then (partition_result["name"] == "aws-iso-f")
               when 10 then (partition_result["name"] == "aws-eusc")
               when 11 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.us-east-1.api.aws", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.global.sc2s.sgov.gov", STATIC_1)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.global.cloud.adc-e.uk", STATIC_2)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.global.csp.hci.ic.gov", STATIC_3)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.eusc-de-east-1.api.amazonwebservices.eu", STATIC_4)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets-fips.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 10 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets-fips.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 12 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 14 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://budgets.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 16 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
