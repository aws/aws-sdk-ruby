# frozen_string_literal: true

# This is generated code!

module Aws::Kinesis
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
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 9,
      2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 30, 31, 32, 33, 35, 36,
      56, 63, 64, 66, 64, 65, 65, 66, 55, 34, 37, 38, 39, 40, 41, 42,
      43, 56, 59, 60, 61, 63, 64, 66, 64, 65, 65, 66, 44, 45, 46, 47,
      48, 49, 50, 51, 52, 56, 57, 58, 63, 64, 66, 64, 65, 65, 66, 52,
      56, 63, 64, 66, 64, 65, 65, 66, 12, 17, 18, 19, 20, 21, 24, 26,
      56, 63, 64, 66, 64, 65, 65, 66, 22, 23, 25, 27, 28, 29, 53, 54,
      56, 63, 64, 66, 64, 65, 65, 66, 9, 13, 14, 15, 16, 56, 56, 62,
      63, 64, 66, 64, 65, 65, 66, 63, 64, 68, 66, 68, 64, 65, 68, 65,
      66, 68, 56, 63, 64, 66, 64, 65, 65, 66, 9, 32, 55, 63, 64, 66,
      64, 65, 67, 65, 66, 63, 64,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 5, 154,
      143, 143, 8, 9, 10, 11, 109, 154, 93, 77, 49, 30, 18, 19, 29, 21,
      22, 25, 24, 100_000_059, 27, 100_000_058, 28, 100_000_057, 100_000_062, 31, 32, 33, 34, 35, 100_000_024, 37,
      38, 39, 40, 41, 100_000_053, 45, 44, 100_000_051, 47, 100_000_050, 48, 100_000_049, 50, 51, 52, 53,
      54, 100_000_024, 68, 57, 58, 59, 60, 61, 64, 63, 100_000_043, 66, 100_000_042, 67, 100_000_041, 69,
      70, 73, 72, 100_000_039, 75, 100_000_038, 76, 100_000_037, 78, 79, 80, 81, 82, 100_000_024, 84, 85,
      86, 89, 88, 100_000_031, 91, 100_000_030, 92, 100_000_029, 94, 95, 96, 97, 98, 100_000_024, 100, 101,
      102, 105, 104, 100_000_020, 107, 100_000_019, 108, 100_000_018, 110, 111, 112, 135, 115, 117, 116, 124,
      120, 119, 100_000_015, 122, 100_000_014, 123, 100_000_013, 129, 127, 100_000_012, 128, 100_000_011, 132, 131, 100_000_010, 133,
      134, 100_000_009, 136, 139, 138, 100_000_006, 141, 100_000_004, 142, 100_000_001, 154, 145, 100_000_063, 149, 148, 100_000_071,
      152, 151, 100_000_069, 153, 100_000_067, 100_000_064, 100_000_065,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 4, 100_000_073,
      6, 7, 12, 12, 12, 12, 12, 13, 14, 15, 16, 17, 146, 29, 20, 100_000_061,
      100_000_017, 23, 100_000_060, 100_000_007, 26, 100_000_005, 100_000_003, 100_000_002, 146, 100_000_028, 100_000_027, 100_000_026, 100_000_056, 100_000_024, 36, 100_000_055,
      100_000_054, 100_000_017, 100_000_046, 100_000_045, 42, 43, 100_000_052, 100_000_007, 46, 100_000_005, 100_000_003, 100_000_002, 100_000_028, 100_000_027, 100_000_026, 100_000_048,
      100_000_024, 55, 56, 100_000_036, 100_000_047, 100_000_017, 100_000_046, 100_000_045, 62, 100_000_044, 100_000_007, 65, 100_000_005, 100_000_003, 100_000_002, 100_000_047,
      100_000_017, 71, 100_000_040, 100_000_007, 74, 100_000_005, 100_000_003, 100_000_002, 100_000_028, 100_000_027, 100_000_026, 100_000_035, 100_000_024, 83, 100_000_034, 100_000_033,
      100_000_017, 87, 100_000_032, 100_000_007, 90, 100_000_005, 100_000_003, 100_000_002, 100_000_028, 100_000_027, 100_000_026, 100_000_025, 100_000_024, 99, 100_000_023, 100_000_022,
      100_000_017, 103, 100_000_021, 100_000_007, 106, 100_000_005, 100_000_003, 100_000_002, 114, 113, 113, 113, 114, 100_000_017, 100_000_017, 117,
      118, 100_000_016, 100_000_007, 121, 100_000_005, 100_000_003, 100_000_002, 125, 126, 100_000_016, 100_000_007, 100_000_015, 130, 100_000_005, 100_000_014, 100_000_003,
      100_000_002, 100_000_013, 100_000_017, 137, 100_000_008, 100_000_007, 140, 100_000_005, 100_000_003, 100_000_002, 144, 146, 146, 147, 100_000_072, 100_000_007,
      150, 100_000_005, 100_000_070, 100_000_068, 100_000_068, 155, 100_000_066,
    ].freeze

    ROOT_REF = 2
    OFFSET = 155

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"metricValues" => ["O"].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      partition_result = nil
      stream_id_suffix_value = nil
      stream_id_prefix_value = nil
      arn_ssa_2 = nil
      https_custom_endpoint_suffix_value = nil
      plain_custom_endpoint_suffix_value = nil
      arn_type_ssa_2 = nil
      arn_ssa_4 = nil
      arn_type_ssa_1 = nil
      arn_ssa_1 = nil
      arn_type_ssa_4 = nil
      arn_ssa_3 = nil
      arn_type_ssa_3 = nil
      resource_id_ssa_1 = nil
      resource_id_ssa_2 = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.region.nil?
               when 1 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 2 then (partition_result["name"] == "aws-iso-b")
               when 3 then (partition_result["name"] == "aws-iso")
               when 4 then !parameters.stream_id.nil?
               when 5 then !!(stream_id_suffix_value = Smithy::Client::EndpointRules.substring(parameters.stream_id, 21, 24, false))
               when 6 then !!(stream_id_prefix_value = Smithy::Client::EndpointRules.substring(parameters.stream_id, 0, 20, false))
               when 7 then (parameters.stream_id.ascii_only? && parameters.stream_id[20, 1] == "-")
               when 8 then (parameters.stream_id.ascii_only? && parameters.stream_id[-4, 1] == "-")
               when 9 then !parameters.endpoint.nil?
               when 10 then !parameters.stream_arn.nil?
               when 11 then !parameters.consumer_arn.nil?
               when 12 then !!(arn_ssa_2 = Aws::Core::EndpointRules.parse_arn(parameters.consumer_arn))
               when 13 then !!(https_custom_endpoint_suffix_value = Smithy::Client::EndpointRules.substring(parameters.endpoint, 15, 20, false))
               when 14 then (parameters.endpoint.ascii_only? && parameters.endpoint[15, 1] == "-")
               when 15 then (parameters.endpoint.ascii_only? && parameters.endpoint[20, 1] == ".")
               when 16 then !!(plain_custom_endpoint_suffix_value = Smithy::Client::EndpointRules.substring(parameters.endpoint, 7, 12, false))
               when 17 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_2["accountId"], false)
               when 18 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_2["region"], false)
               when 19 then (arn_ssa_2["service"] == "kinesis")
               when 20 then !!(arn_type_ssa_2 = arn_ssa_2["resourceId"][0])
               when 21 then (arn_type_ssa_2 == "")
               when 22 then !!(arn_ssa_4 = Aws::Core::EndpointRules.parse_arn(parameters.stream_arn))
               when 23 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_4["accountId"], false)
               when 24 then (arn_type_ssa_2 == "stream")
               when 25 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_4["region"], false)
               when 26 then (partition_result["name"] == arn_ssa_2["partition"])
               when 27 then (arn_ssa_4["service"] == "kinesis")
               when 28 then !!(arn_type_ssa_1 = arn_ssa_4["resourceId"][0])
               when 29 then (arn_type_ssa_1 == "")
               when 30 then !parameters.resource_arn.nil?
               when 31 then !parameters.channel_arn.nil?
               when 32 then !parameters.account_id_endpoint_mode.nil?
               when 33 then !parameters.account_id.nil?
               when 34 then !!(arn_ssa_1 = Aws::Core::EndpointRules.parse_arn(parameters.channel_arn))
               when 35 then (parameters.account_id_endpoint_mode == "disabled")
               when 36 then Smithy::Client::EndpointRules.valid_host_label?(parameters.account_id, false)
               when 37 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_1["accountId"], false)
               when 38 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_1["region"], false)
               when 39 then (arn_ssa_1["service"] == "kinesis")
               when 40 then !!(arn_type_ssa_4 = arn_ssa_1["resourceId"][0])
               when 41 then (arn_type_ssa_4 == "")
               when 42 then (arn_type_ssa_4 == "channel")
               when 43 then (partition_result["name"] == arn_ssa_1["partition"])
               when 44 then !!(arn_ssa_3 = Aws::Core::EndpointRules.parse_arn(parameters.resource_arn))
               when 45 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_3["accountId"], false)
               when 46 then Smithy::Client::EndpointRules.valid_host_label?(arn_ssa_3["region"], false)
               when 47 then (arn_ssa_3["service"] == "kinesis")
               when 48 then !!(arn_type_ssa_3 = arn_ssa_3["resourceId"][0])
               when 49 then (arn_type_ssa_3 == "")
               when 50 then (arn_type_ssa_3 == "stream")
               when 51 then (arn_type_ssa_3 == "channel")
               when 52 then (partition_result["name"] == arn_ssa_3["partition"])
               when 53 then (arn_type_ssa_1 == "stream")
               when 54 then (partition_result["name"] == arn_ssa_4["partition"])
               when 55 then (parameters.account_id_endpoint_mode == "required")
               when 56 then !parameters.operation_type.nil?
               when 57 then !!(resource_id_ssa_1 = arn_ssa_3["resourceId"][1])
               when 58 then Smithy::Client::EndpointRules.valid_host_label?(resource_id_ssa_1, false)
               when 59 then !!(resource_id_ssa_2 = arn_ssa_1["resourceId"][1])
               when 60 then Smithy::Client::EndpointRules.valid_host_label?(resource_id_ssa_2, false)
               when 61 then (parameters.operation_type == "data")
               when 62 then (parameters.endpoint.ascii_only? && parameters.endpoint[7, 1] == "-")
               when 63 then (parameters.use_fips == true)
               when 64 then (parameters.use_dual_stack == true)
               when 65 then (partition_result["supportsFIPS"] == true)
               when 66 then (partition_result["supportsDualStack"] == true)
               when 67 then (partition_result["name"] == "aws-us-gov")
               when 68 then (parameters.endpoint.ascii_only? && parameters.endpoint[12, 1] == ".")
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{https_custom_endpoint_suffix_value}-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 2 then raise ArgumentError, "DualStack is enabled, but this partition does not support DualStack."
      when 3 then raise ArgumentError, "FIPS is enabled, but this partition does not support FIPS."
      when 4 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{https_custom_endpoint_suffix_value}-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 5 then raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
      when 6 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{https_custom_endpoint_suffix_value}.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 7 then raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
      when 8 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{https_custom_endpoint_suffix_value}.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 9 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{plain_custom_endpoint_suffix_value}-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 10 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{plain_custom_endpoint_suffix_value}-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 11 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{plain_custom_endpoint_suffix_value}.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 12 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis#{plain_custom_endpoint_suffix_value}.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 13 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 14 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 15 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 16 then Smithy::Client::EndpointRules::Endpoint.new("https://#{stream_id_prefix_value}.#{stream_id_suffix_value}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 17 then raise ArgumentError, "Operation Type is not set. Please contact service team for resolution."
      when 18 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_4['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 19 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_4['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 20 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_4['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 21 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_4['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 22 then raise ArgumentError, "Partition: #{arn_ssa_4['partition']} from ARN doesn't match with partition name: #{partition_result['name']}."
      when 23 then raise ArgumentError, "Invalid ARN: Kinesis ARNs don't support `#{arn_type_ssa_1}` arn types."
      when 24 then raise ArgumentError, "Invalid ARN: No ARN type specified"
      when 25 then raise ArgumentError, "Invalid ARN: The ARN was not for the Kinesis service, found: #{arn_ssa_4['service']}."
      when 26 then raise ArgumentError, "Invalid ARN: Invalid region."
      when 27 then raise ArgumentError, "Invalid ARN: Invalid account id."
      when 28 then raise ArgumentError, "Invalid ARN: Failed to parse ARN."
      when 29 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_2['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 30 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_2['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 31 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_2['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 32 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_2['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 33 then raise ArgumentError, "Partition: #{arn_ssa_2['partition']} from ARN doesn't match with partition name: #{partition_result['name']}."
      when 34 then raise ArgumentError, "Invalid ARN: Kinesis ARNs don't support `#{arn_type_ssa_2}` arn types."
      when 35 then raise ArgumentError, "Invalid ARN: The ARN was not for the Kinesis service, found: #{arn_ssa_2['service']}."
      when 36 then raise ArgumentError, "Invalid ARN: Unsupported resource type `#{arn_type_ssa_3}`. Expected: stream or channel"
      when 37 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_3['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 38 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_3['accountId']}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 39 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_3['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 40 then Smithy::Client::EndpointRules::Endpoint.new("https://#{arn_ssa_3['accountId']}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 41 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_1}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 42 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_1}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 43 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_1}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 44 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_1}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 45 then raise ArgumentError, "Invalid ARN: Invalid channel id."
      when 46 then raise ArgumentError, "Invalid ARN: Missing channel id."
      when 47 then raise ArgumentError, "Partition: #{arn_ssa_3['partition']} from ARN doesn't match with partition name: #{partition_result['name']}."
      when 48 then raise ArgumentError, "Invalid ARN: The ARN was not for the Kinesis service, found: #{arn_ssa_3['service']}."
      when 49 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_2}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 50 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_2}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 51 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_2}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 52 then Smithy::Client::EndpointRules::Endpoint.new("https://#{resource_id_ssa_2}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 53 then raise ArgumentError, "ChannelARN does not support the `data` operation type."
      when 54 then raise ArgumentError, "Partition: #{arn_ssa_1['partition']} from ARN doesn't match with partition name: #{partition_result['name']}."
      when 55 then raise ArgumentError, "Invalid ARN: ChannelARN only supports `channel` arn types, found: `#{arn_type_ssa_4}`."
      when 56 then raise ArgumentError, "Invalid ARN: The ARN was not for the Kinesis service, found: #{arn_ssa_1['service']}."
      when 57 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 58 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.#{parameters.operation_type}-kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 59 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", STATIC_0)
      when 60 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parameters.account_id}.#{parameters.operation_type}-kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}", STATIC_0)
      when 61 then raise ArgumentError, "Invalid account id."
      when 62 then raise ArgumentError, "AccountIdEndpointMode is required but no AccountID was provided or able to be loaded"
      when 63 then raise ArgumentError, "Invalid Configuration: AccountIdEndpointMode is required but account endpoints are not supported in this partition"
      when 64 then raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
      when 65 then raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
      when 66 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 67 then Smithy::Client::EndpointRules::Endpoint.new("https://kinesis-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 68 then raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
      when 69 then Smithy::Client::EndpointRules::Endpoint.new("https://kinesis.#{parameters.region}.amazonaws.com")
      when 70 then Smithy::Client::EndpointRules::Endpoint.new("https://kinesis-fips.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 71 then Smithy::Client::EndpointRules::Endpoint.new("https://kinesis.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}")
      when 72 then Smithy::Client::EndpointRules::Endpoint.new("https://kinesis.#{parameters.region}.#{partition_result['dnsSuffix']}")
      when 73 then raise ArgumentError, "Invalid Configuration: Missing Region"
      end
    end
  end
end
