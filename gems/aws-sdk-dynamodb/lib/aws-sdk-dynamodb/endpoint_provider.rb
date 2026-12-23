# frozen_string_literal: true

# This is generated code!

module Aws::DynamoDB
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 1, 2, 3, 1, 2, 3, 4, 5, 11, 12, 28,
      13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 29,
      31, 31, 31, 28, 4, 5, 9, 11, 12, 28, 13, 14, 15, 16, 17, 18,
      19, 20, 21, 22, 23, 24, 25, 26, 27, 29, 31, 31, 31, 28, 31, 3,
      4, 5, 6, 11, 28, 30, 31, 31, 4, 5, 6, 9, 11, 28, 31, 2,
      3, 4, 7, 8, 10,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 6, 4, 100_000_001, 100_000_002, 77, 61, 34, 10, 100_000_007, 12, 14, 100_000_025,
      33, 16, 17, 18, 19, 20, 32, 22, 23, 24, 25, 26, 27, 31, 29, 30,
      100_000_033, 100_000_031, 100_000_029, 100_000_024, 35, 100_000_006, 37, 38, 40, 100_000_025, 59, 42, 43, 44, 45, 46,
      58, 48, 49, 50, 51, 52, 53, 57, 55, 56, 100_000_021, 100_000_019, 100_000_017, 100_000_024, 100_000_026, 70,
      63, 100_000_005, 65, 66, 100_000_008, 69, 100_000_014, 100_000_012, 71, 100_000_005, 73, 74, 75, 100_000_008, 100_000_009, 100_000_001,
      100_000_002, 80, 81, 100_000_003, 100_000_003,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 3, 100_000_035, 5, 100_000_004, 7, 8, 9, 100_000_035, 11, 69, 13, 69,
      15, 21, 21, 21, 21, 21, 21, 28, 28, 28, 28, 28, 28, 28, 33, 100_000_023,
      100_000_034, 100_000_032, 100_000_030, 69, 100_000_035, 36, 100_000_028, 60, 39, 60, 41, 47, 47, 47, 47, 47,
      47, 54, 54, 54, 54, 54, 54, 54, 59, 100_000_023, 100_000_022, 100_000_020, 100_000_018, 60, 100_000_027, 62,
      100_000_035, 64, 100_000_016, 67, 67, 68, 100_000_015, 100_000_013, 100_000_035, 72, 100_000_011, 100_000_011, 76, 76, 100_000_010, 78,
      79, 100_000_004, 100_000_004, 82, 100_000_004,
    ].freeze

    ROOT_REF = 2
    OFFSET = 82

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"signingRegion" => "us-east-1", "signingName" => "dynamodb", "name" => "sigv4"}.freeze].freeze}.freeze
    STATIC_1 = {"metricValues" => ["O"].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil
      parsed_endpoint = nil
      parsed_arn_ssa_2 = nil
      first_arn = nil
      parsed_arn_ssa_1 = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.region.nil?
               when 1 then !parameters.endpoint.nil?
               when 2 then (parameters.use_fips == true)
               when 3 then (parameters.use_dual_stack == true)
               when 4 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 5 then (parameters.region == "local")
               when 6 then (partition_result["supportsFIPS"] == true)
               when 7 then !!(parsed_endpoint = Smithy::Client::EndpointRules.parse_url(parameters.endpoint))
               when 8 then ("dynamodb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}" == parsed_endpoint["authority"])
               when 9 then (partition_result["supportsDualStack"] == true)
               when 10 then ("search-dynamodb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}" == parsed_endpoint["authority"])
               when 11 then !parameters.account_id_endpoint_mode.nil?
               when 12 then (partition_result["name"] == "aws")
               when 13 then (parameters.account_id_endpoint_mode == "disabled")
               when 14 then !parameters.resource_arn.nil?
               when 15 then !!(parsed_arn_ssa_2 = Aws::Core::EndpointRules.parse_arn(parameters.resource_arn))
               when 16 then (parsed_arn_ssa_2["region"] == parameters.region)
               when 17 then (parsed_arn_ssa_2["service"] == "dynamodb")
               when 18 then Smithy::Client::EndpointRules.valid_host_label?(parsed_arn_ssa_2["region"], false)
               when 19 then Smithy::Client::EndpointRules.valid_host_label?(parsed_arn_ssa_2["accountId"], false)
               when 20 then !parameters.resource_arn_list.nil?
               when 21 then !!(first_arn = parameters.resource_arn_list[0])
               when 22 then !!(parsed_arn_ssa_1 = Aws::Core::EndpointRules.parse_arn(first_arn))
               when 23 then (parsed_arn_ssa_1["region"] == parameters.region)
               when 24 then (parsed_arn_ssa_1["service"] == "dynamodb")
               when 25 then Smithy::Client::EndpointRules.valid_host_label?(parsed_arn_ssa_1["accountId"], false)
               when 26 then Smithy::Client::EndpointRules.valid_host_label?(parsed_arn_ssa_1["region"], false)
               when 27 then !parameters.account_id.nil?
               when 28 then (parameters.account_id_endpoint_mode == "required")
               when 29 then Smithy::Client::EndpointRules.valid_host_label?(parameters.account_id, false)
               when 30 then (partition_result["name"] == "aws-us-gov")
               when 31 then ((parameters.is_search_operation.nil? ? false : parameters.is_search_operation) == true)
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 2 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 3 then raise ArgumentError, "Endpoint override is not supported for dual-stack endpoints. Please enable dual-stack functionality by enabling the configuration. For more details, see: https://docs.aws.amazon.com/sdkref/latest/guide/feature-endpoints.html"
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("#{parameters.endpoint}")
      when 5 then raise ArgumentError, "Invalid Configuration: FIPS and local endpoint are not supported"
      when 6 then raise ArgumentError, "Invalid Configuration: Dualstack and local endpoint are not supported"
      when 7 then Smithy::Client::EndpointRules::Endpoint.new("http://localhost:8000", STATIC_0)
      when 8 then raise ArgumentError, "Invalid Configuration: AccountIdEndpointMode is required and FIPS is enabled, but FIPS account endpoints are not supported"
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://search-dynamodb-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://dynamodb-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 11 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://search-dynamodb.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://dynamodb.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://search-dynamodb-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://dynamodb-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 16 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 17 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_2['accountId']}.search-ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_2['accountId']}.ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_1['accountId']}.search-ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_1['accountId']}.ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 21 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.search-ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 22 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.ddb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_1)
      when 23 then raise ArgumentError, "Credentials-sourced account ID parameter is invalid"
      when 24 then raise ArgumentError, "AccountIdEndpointMode is required but no AccountID was provided or able to be loaded"
      when 25 then raise ArgumentError, "Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this partition"
      when 26 then Smithy::Client::EndpointRules::Endpoint.new("https://search-dynamodb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 27 then Smithy::Client::EndpointRules::Endpoint.new("https://dynamodb.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 28 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 29 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_2['accountId']}.search-ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 30 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_2['accountId']}.ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 31 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_1['accountId']}.search-ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 32 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn_ssa_1['accountId']}.ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 33 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.search-ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 34 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.ddb.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_1)
      when 35 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
