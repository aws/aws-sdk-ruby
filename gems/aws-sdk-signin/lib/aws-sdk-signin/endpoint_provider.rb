# frozen_string_literal: true

# This is generated code!

module Aws::Signin
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 6, 1, 2,
      3, 4, 5, 7, 8, 10, 12, 13, 14, 15, 16, 6, 7, 17, 6, 7,
      9, 10, 11, 11, 17, 2, 3, 4, 6, 7, 9, 3, 4, 7, 6, 5,
      8,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 36, 5, 100_000_004, 29, 36,
      9, 22, 19, 21, 100_000_007, 100_000_008, 100_000_009, 100_000_010, 100_000_011, 100_000_012, 100_000_013, 100_000_005, 21, 100_000_024, 100_000_004, 27,
      100_000_014, 100_000_015, 100_000_022, 28, 100_000_020, 35, 39, 32, 100_000_004, 100_000_027, 100_000_014, 39, 38, 100_000_018, 100_000_004, 100_000_001,
      100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 4, 100_000_027, 100_000_027, 7, 8,
      31, 10, 11, 12, 13, 14, 15, 16, 17, 18, 100_000_016, 20, 100_000_006, 100_000_025, 23, 24,
      25, 26, 100_000_023, 100_000_021, 100_000_021, 30, 31, 100_000_027, 33, 34, 100_000_027, 36, 37, 100_000_019, 100_000_017, 40,
      100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 40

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
               when 1 then ((parameters.is_control_plane.nil? ? false : parameters.is_control_plane) == true)
               when 2 then !parameters.endpoint.nil?
               when 3 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 4 then (parameters.use_fips == true)
               when 5 then (partition_result["name"] == "aws")
               when 6 then ((parameters.is_o_auth_endpoint.nil? ? false : parameters.is_o_auth_endpoint) == true)
               when 7 then (parameters.use_dual_stack == true)
               when 8 then (partition_result["name"] == "aws-cn")
               when 9 then (parameters.region == "us-gov-west-1")
               when 10 then (partition_result["name"] == "aws-us-gov")
               when 11 then (partition_result["supportsFIPS"] == true)
               when 12 then (partition_result["name"] == "aws-iso")
               when 13 then (partition_result["name"] == "aws-iso-b")
               when 14 then (partition_result["name"] == "aws-iso-f")
               when 15 then (partition_result["name"] == "aws-iso-e")
               when 16 then (partition_result["name"] == "aws-eusc")
               when 17 then (partition_result["supportsDualStack"] == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://signin.#{parameters.region}.api.aws", {"authSchemes" => [{"name" => "sigv4", "signingName" => "signin", "signingRegion" => "#{parameters.region}"}]})
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://signin.#{parameters.region}.api.amazonwebservices.com.cn", {"authSchemes" => [{"name" => "sigv4", "signingName" => "signin", "signingRegion" => "#{parameters.region}"}]})
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://signin.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", {"authSchemes" => [{"name" => "sigv4", "signingName" => "signin", "signingRegion" => "#{parameters.region}"}]})
      when 4 then raise ArgumentError, "FIPS endpoints are not supported for OAuth operations. Disable FIPS or use a non-OAuth operation."
      when 5 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.oauth.signin.aws", {"authSchemes" => [{"name" => "sigv4", "signingName" => "signin", "signingRegion" => "#{parameters.region}"}]})
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.aws.amazon.com")
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.amazonaws.cn")
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.amazonaws-us-gov.com")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.c2shome.ic.gov")
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.sc2shome.sgov.gov")
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.csphome.hci.ic.gov")
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.csphome.adc-e.uk")
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.amazonaws-eusc.eu")
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://signin-fips.amazonaws-us-gov.com")
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin-fips.amazonaws-us-gov.com")
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.region}.signin.#{partition_result['dnsSuffix']}")
      when 17 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 18 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 19 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://signin-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 21 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 22 then Smithy::Client::EndpointRules::Endpoint.new("https://signin-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 23 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 24 then Smithy::Client::EndpointRules::Endpoint.new("https://signin.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 25 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 26 then Smithy::Client::EndpointRules::Endpoint.new("https://signin.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 27 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
