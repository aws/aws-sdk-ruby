# frozen_string_literal: true

# This is generated code!

module Aws::EventBridge
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 1, 1, 2, 3, 4, 5, 9, 5, 8, 10, 11, 6, 8, 9,
      3, 4, 5, 7, 7, 9, 5, 6, 2, 3, 4, 5, 4, 7, 7,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 4, 27, 25, 17, 7, 10, 9, 100_000_001, 14, 12, 100_000_013, 100_000_014, 100_000_001, 16, 100_000_011,
      18, 23, 21, 100_000_005, 22, 100_000_003, 24, 100_000_001, 26, 29, 100_000_008, 100_000_009, 31, 100_000_002, 100_000_006,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 3, 100_000_018, 5, 6, 100_000_018, 8, 100_000_017, 100_000_004, 11, 100_000_016, 13, 100_000_015, 15, 100_000_012, 100_000_012,
      100_000_018, 19, 20, 100_000_007, 100_000_007, 100_000_004, 31, 31, 27, 27, 28, 100_000_010, 30, 100_000_007, 100_000_007,
    ].freeze

    ROOT_REF = 2
    OFFSET = 31

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4a", "signingName" => "events", "signingRegionSet" => ["*"].freeze}.freeze].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.region.nil?
               when 1 then !parameters.endpoint.nil?
               when 2 then !parameters.endpoint_id.nil?
               when 3 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 4 then (parameters.use_fips == true)
               when 5 then (parameters.use_dual_stack == true)
               when 6 then (partition_result["name"] == "aws-us-gov")
               when 7 then Smithy::Client::EndpointRules.valid_host_label?(parameters.endpoint_id, true)
               when 8 then (partition_result["supportsFIPS"] == true)
               when 9 then (partition_result["supportsDualStack"] == true)
               when 10 then (parameters.region == "us-gov-east-1")
               when 11 then (parameters.region == "us-gov-west-1")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://events.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 2 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint, STATIC_0)
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoint.events.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 4 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoint.events.#{partition_result['dnsSuffix']}", STATIC_0)
      when 6 then raise ArgumentError, "Invalid Configuration: FIPS is not supported with EventBridge multi-region endpoints."
      when 7 then raise ArgumentError, "EndpointId must be a valid host label."
      when 8 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 9 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://events-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 12 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://events.us-gov-east-1.amazonaws.com")
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://events.us-gov-west-1.amazonaws.com")
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://events-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 16 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://events.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 18 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
