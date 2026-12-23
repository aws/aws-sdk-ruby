# frozen_string_literal: true

# This is generated code!

module Aws::BCMDataExports
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3,
      4, 5, 6, 7, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 10, 4, 5, 100_000_007,
      100_000_003, 100_000_004, 100_000_005, 100_000_006, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_009, 100_000_009, 6,
      7, 8, 9, 100_000_008, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 10

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-iso-east-1"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isob-east-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "eu-isoe-west-1"}.freeze].freeze}.freeze
    STATIC_3 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-isof-south-1"}.freeze].freeze}.freeze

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
               when 4 then (partition_result["name"] == "aws-iso")
               when 5 then (partition_result["name"] == "aws-iso-b")
               when 6 then (partition_result["name"] == "aws-iso-e")
               when 7 then (partition_result["name"] == "aws-iso-f")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports.us-iso-east-1.c2s.ic.gov", STATIC_0)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports.us-isob-east-1.sc2s.sgov.gov", STATIC_1)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports.eu-isoe-west-1.cloud.adc-e.uk", STATIC_2)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports.us-isof-south-1.csp.hci.ic.gov", STATIC_3)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://bcm-data-exports.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 9 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
