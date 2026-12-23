# frozen_string_literal: true

# This is generated code!

module Aws::EventBridgeV2
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 11,
      12, 13, 12, 14, 13, 14, 11, 12, 13, 12, 14, 13, 14, 9, 11, 12,
      13, 12, 14, 13, 14, 11, 12,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 34, 4, 5, 26, 7, 8, 9, 19, 11, 12, 15,
      14, 100_000_013, 17, 100_000_012, 18, 100_000_011, 22, 21, 100_000_008, 24, 100_000_006, 25, 100_000_004, 100_000_016, 30, 29,
      100_000_019, 32, 100_000_018, 33, 100_000_017, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 3, 100_000_000, 27, 6, 10, 10, 10, 10, 26, 100_000_015, 13,
      100_000_014, 100_000_009, 16, 100_000_007, 100_000_005, 100_000_005, 20, 100_000_010, 100_000_009, 23, 100_000_007, 100_000_005, 100_000_005, 27, 28, 100_000_020,
      100_000_009, 31, 100_000_007, 100_000_005, 100_000_005, 35, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 35

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"metricValues" => ["O"].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil
      parsed_bus_arn = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.endpoint.nil?
               when 1 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 2 then !parameters.account_id_endpoint_mode.nil?
               when 3 then (parameters.account_id_endpoint_mode == "disabled")
               when 4 then !parameters.event_bus_arn.nil?
               when 5 then !!(parsed_bus_arn = Aws::Core::EndpointRules.parse_arn(parameters.event_bus_arn))
               when 6 then (parsed_bus_arn["service"] == "events")
               when 7 then Smithy::Client::EndpointRules.valid_host_label?(parsed_bus_arn["accountId"], false)
               when 8 then !parameters.account_id.nil?
               when 9 then (parameters.account_id_endpoint_mode == "required")
               when 10 then Smithy::Client::EndpointRules.valid_host_label?(parameters.account_id, false)
               when 11 then (parameters.use_fips == true)
               when 12 then (parameters.use_dual_stack == true)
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
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_bus_arn['accountId']}.eventsv2-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 5 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_bus_arn['accountId']}.eventsv2-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 7 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_bus_arn['accountId']}.eventsv2.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 9 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_bus_arn['accountId']}.eventsv2.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.eventsv2-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.eventsv2-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.eventsv2.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.eventsv2.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 15 then raise ArgumentError, "Credentials-sourced account ID parameter is invalid"
      when 16 then raise ArgumentError, "AccountIdEndpointMode is required but no AccountID was provided or able to be loaded"
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://eventsv2-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://eventsv2-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://eventsv2.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://eventsv2.#{parameters.region}.#{partition_result['dnsSuffix']}")
      end
    end
  end
end
