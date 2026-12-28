# frozen_string_literal: true

# This is generated code!

module Aws::CloudFrontKeyValueStore
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 100_000_012, 4, 5, 6, 7, 8, 100_000_007, 10, 11, 12, 13, 14, 15, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 3, 100_000_011, 100_000_010, 100_000_009, 100_000_008, 100_000_007, 9, 100_000_006, 100_000_005, 14, 14, 100_000_004, 100_000_003, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 15

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4a", "signingName" => "cloudfront-keyvaluestore", "signingRegionSet" => ["*"].freeze}.freeze].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      parsed_arn = nil
      arn_type = nil
      partition_result = nil
      url = nil

      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then (parameters.use_fips == true)
               when 1 then !parameters.kvs_arn.nil?
               when 2 then !!(parsed_arn = Aws::Core::EndpointRules.parse_arn(parameters.kvs_arn))
               when 3 then (parsed_arn["service"] == "cloudfront")
               when 4 then (parsed_arn["region"] == "")
               when 5 then !!(arn_type = parsed_arn["resourceId"][0])
               when 6 then (arn_type == "")
               when 7 then (arn_type == "key-value-store")
               when 8 then (parsed_arn["partition"] == "aws")
               when 9 then !parameters.region.nil?
               when 10 then !!(partition_result = Aws::Core::EndpointRules.partition(parameters.region))
               when 11 then (parsed_arn["partition"] == partition_result["name"])
               when 12 then !parameters.endpoint.nil?
               when 13 then !!(url = Smithy::Client::EndpointRules.parse_url(parameters.endpoint))
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("#{url['scheme']}://#{parsed_arn['accountId']}.#{url['authority']}#{url['path']}", STATIC_0)
      when 2 then raise ArgumentError, "Provided endpoint is not a valid URL"
      when 3 then Smithy::Client::EndpointRules::Endpoint.new("https://#{parsed_arn['accountId']}.cloudfront-kvs.global.api.aws", STATIC_0)
      when 4 then raise ArgumentError, "Client was configured for partition `#{partition_result['name']}` but Kvs ARN has `#{parsed_arn['partition']}`"
      when 5 then raise ArgumentError, "CloudFront-KeyValueStore is not supported in partition `#{parsed_arn['partition']}`"
      when 6 then raise ArgumentError, "ARN resource type is invalid. Expected `key-value-store`, found: `#{arn_type}`"
      when 7 then raise ArgumentError, "No resource type found in the KVS ARN. Resource type must be `key-value-store`."
      when 8 then raise ArgumentError, "Provided ARN must be a global resource ARN. Found: `#{parsed_arn['region']}`"
      when 9 then raise ArgumentError, "Provided ARN is not a valid CloudFront Service ARN. Found: `#{parsed_arn['service']}`"
      when 10 then raise ArgumentError, "KVS ARN must be a valid ARN"
      when 11 then raise ArgumentError, "KVS ARN must be provided to use this service"
      when 12 then raise ArgumentError, "Invalid Configuration: FIPS is not supported with CloudFront-KeyValueStore."
      end
    end
  end
end
