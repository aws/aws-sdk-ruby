# frozen_string_literal: true

# This is generated code!

module Aws::SESv2
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 4, 2, 4, 5, 6,
      7, 6, 9, 7, 9, 5, 6, 3, 4, 5, 6, 8, 7, 8, 5,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 5, 14, 16, 14, 10, 9,
      100_000_016, 12, 100_000_014, 13, 100_000_012, 100_000_009, 100_000_010, 17, 23, 100_000_007, 21, 100_000_004, 22, 100_000_002, 100_000_007,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 100_000_018, 6, 7, 8, 100_000_017,
      100_000_003, 11, 100_000_015, 100_000_013, 100_000_013, 15, 100_000_011, 100_000_008, 18, 19, 20, 100_000_006, 100_000_003, 100_000_005, 100_000_001,
    ].freeze

    ROOT_REF = 2
    OFFSET = 23

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4a", "signingName" => "ses", "signingRegionSet" => ["*"].freeze}.freeze].freeze}.freeze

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
               when 1 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 2 then !parameters.endpoint_id.nil?
               when 3 then Smithy::Client::EndpointRules.valid_host_label?(parameters.endpoint_id, true)
               when 4 then !parameters.endpoint.nil?
               when 5 then (parameters.use_fips == true)
               when 6 then (parameters.use_dual_stack == true)
               when 7 then (partition_result["supportsDualStack"] == true)
               when 8 then (partition_result["name"] == "aws-us-gov")
               when 9 then (partition_result["supportsFIPS"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint, STATIC_0)
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoints.email.us-gov.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 3 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoints.email.us-gov.#{partition_result['dnsSuffix']}", STATIC_0)
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoints.email.global.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.endpoint_id}.endpoints.email.#{partition_result['dnsSuffix']}", STATIC_0)
      when 7 then raise ArgumentError, "Invalid Configuration: FIPS is not supported with multi-region endpoints"
      when 8 then raise ArgumentError, "EndpointId must be a valid host label"
      when 9 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 10 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 11 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://email-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 13 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://email-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://email.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://email.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 18 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
