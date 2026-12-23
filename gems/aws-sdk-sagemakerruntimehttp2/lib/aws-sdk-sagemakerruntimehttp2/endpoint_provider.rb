# frozen_string_literal: true

# This is generated code!

module Aws::SageMakerRuntimeHTTP2
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6,
      7, 8, 9, 10, 12, 13, 11, 12, 12, 13, 10, 12, 12, 10, 12,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 4, 5, 19, 19, 19, 19,
      19, 19, 19, 15, 14, 100_000_012, 17, 100_000_009, 18, 100_000_008, 21, 100_000_005, 100_000_007, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 100_000_015, 100_000_015, 6, 7, 8, 9,
      10, 11, 12, 13, 100_000_014, 100_000_013, 16, 100_000_011, 100_000_010, 100_000_009, 20, 100_000_004, 100_000_006, 23, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 23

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
               when 7 then (partition_result["name"] == "aws-iso-b")
               when 8 then (partition_result["name"] == "aws-eusc")
               when 9 then (partition_result["name"] == "aws-iso-f")
               when 10 then (parameters.use_fips == true)
               when 11 then (partition_result["supportsFIPS"] == true)
               when 12 then (parameters.use_dual_stack == true)
               when 13 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker.#{parameters.region}.#{partition_result['dnsSuffix']}:8443")
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}:8443")
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime-fips.sagemaker.#{parameters.region}.#{partition_result['dnsSuffix']}:8443")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime-fips.sagemaker.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}:8443")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 9 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 11 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 13 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://runtime.sagemaker.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
