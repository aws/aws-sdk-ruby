# frozen_string_literal: true

# This is generated code!

module Aws::NetworkManager
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 7, 5, 4, 5, 6,
      8, 6, 7, 8, 5, 3, 5,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 18, 4, 5, 10, 9, 8, 100_000_014, 100_000_005, 17, 14, 100_000_008,
      100_000_012, 100_000_009, 16, 100_000_010, 100_000_007, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 3, 100_000_017, 100_000_017, 6, 7, 100_000_016, 100_000_015, 100_000_004, 11, 12, 13,
      100_000_013, 15, 100_000_011, 100_000_011, 100_000_006, 19, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 19

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-west-2"}.freeze].freeze}.freeze
    STATIC_1 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-gov-west-1"}.freeze].freeze}.freeze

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
               when 5 then (parameters.use_dual_stack == true)
               when 6 then (partition_result["name"] == "aws-us-gov")
               when 7 then (partition_result["supportsDualStack"] == true)
               when 8 then (partition_result["supportsFIPS"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.us-west-2.amazonaws.com", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.us-west-2.api.aws", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager-fips.us-west-2.amazonaws.com", STATIC_0)
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager-fips.us-west-2.api.aws", STATIC_0)
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.us-gov-west-1.amazonaws.com", STATIC_1)
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.us-gov-west-1.api.aws", STATIC_1)
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 11 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 13 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 15 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://networkmanager.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 17 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
