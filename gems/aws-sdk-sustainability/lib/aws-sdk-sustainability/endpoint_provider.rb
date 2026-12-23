# frozen_string_literal: true

# This is generated code!

module Aws::Sustainability
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4,
      5, 5, 3,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 4, 5, 8, 100_000_003,
      100_000_004, 100_000_005, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_008, 100_000_008, 6, 7,
      100_000_007, 100_000_006, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 9

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4a", "signingRegionSet" => ["*"].freeze}.freeze, {"name" => "sigv4"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4a", "signingRegionSet" => ["*"].freeze}.freeze, {"name" => "sigv4", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze
    STATIC_2 = {"authSchemes" => [{"name" => "sigv4a", "signingRegionSet" => ["*"].freeze}.freeze, {"name" => "sigv4", "signingRegion" => "us-gov-west-1"}.freeze].freeze}.freeze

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
               when 5 then (partition_result["name"] == "aws-us-gov")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint, STATIC_0)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://api.sustainability.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://sustainability.us-gov.#{partition_result['dualStackDnsSuffix']}", STATIC_2)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://sustainability-fips.us-gov.#{partition_result['dualStackDnsSuffix']}", STATIC_2)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://sustainability-fips.global.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4a", "signingRegionSet" => ["*"]}, {"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://sustainability.global.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4a", "signingRegionSet" => ["*"]}, {"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 8 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
