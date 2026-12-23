# frozen_string_literal: true

# This is generated code!

module Aws::Route53RecoveryControlConfig
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 1, 2, 3, 4, 5, 5, 6, 4, 7, 6, 7, 3, 4,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 14, 4, 5, 10, 8, 100_000_004, 100_000_005, 100_000_010, 12, 100_000_008, 13, 100_000_006, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 3, 100_000_013, 100_000_013, 6, 7, 100_000_012, 9, 100_000_011, 11, 100_000_009, 100_000_007, 100_000_007, 15, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 15

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "us-west-2"}.freeze].freeze}.freeze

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
               when 5 then (partition_result["name"] == "aws")
               when 6 then (partition_result["supportsDualStack"] == true)
               when 7 then (partition_result["supportsFIPS"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-recovery-control-config.us-west-2.amazonaws.com", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://arc-recovery-control-config.us-west-2.api.aws", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-recovery-control-config-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 7 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-recovery-control-config-fips.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 9 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-recovery-control-config.#{partition_result['implicitGlobalRegion']}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 11 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://route53-recovery-control-config.#{partition_result['implicitGlobalRegion']}.#{partition_result['dnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingRegion" => "#{partition_result['implicitGlobalRegion']}"}]})
      when 13 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
