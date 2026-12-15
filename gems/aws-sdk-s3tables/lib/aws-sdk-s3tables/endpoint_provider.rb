# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::S3Tables
  class EndpointProvider
    def resolve_endpoint(parameters)
      if Aws::Endpoints::Matchers.set?(parameters.endpoint) && Aws::Endpoints::Matchers.set?(parameters.is_put_rows_endpoint) && Aws::Endpoints::Matchers.boolean_equals?(parameters.is_put_rows_endpoint, true) && (parsed_endpoint = Aws::Endpoints::Matchers.parse_url(parameters.endpoint)) && (override_authority_prefix = Aws::Endpoints::Matchers.substring(Aws::Endpoints::Matchers.attr(parsed_endpoint, "authority"), 0, 8, false)) && Aws::Endpoints::Matchers.string_equals?(override_authority_prefix, "putrows.")
        if Aws::Endpoints::Matchers.set?(parameters.table_resource_arn) && (parsed_table_resource_arn = Aws::Endpoints::Matchers.aws_parse_arn(parameters.table_resource_arn)) && Aws::Endpoints::Matchers.string_equals?(Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "service"), "s3tables") && (table_resource_account_id = Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "accountId")) && Aws::Endpoints::Matchers.valid_host_label?(table_resource_account_id, false)
          return Aws::Endpoints::Endpoint.new(url: "#{parsed_endpoint['scheme']}://#{table_resource_account_id}.#{parsed_endpoint['authority']}#{parsed_endpoint['path']}", headers: {}, properties: {})
        end
        raise ArgumentError, "The S3 Tables PutRows data-plane endpoint requires an s3tables ARN with a valid account ID"
      end
      if Aws::Endpoints::Matchers.not(Aws::Endpoints::Matchers.set?(parameters.endpoint)) && Aws::Endpoints::Matchers.set?(parameters.is_put_rows_endpoint) && Aws::Endpoints::Matchers.boolean_equals?(parameters.is_put_rows_endpoint, true) && Aws::Endpoints::Matchers.set?(parameters.region) && (partition_result = Aws::Endpoints::Matchers.aws_partition(parameters.region))
        if Aws::Endpoints::Matchers.set?(parameters.table_resource_arn) && (parsed_table_resource_arn = Aws::Endpoints::Matchers.aws_parse_arn(parameters.table_resource_arn)) && Aws::Endpoints::Matchers.string_equals?(Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "service"), "s3tables") && (table_resource_account_id = Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "accountId")) && Aws::Endpoints::Matchers.valid_host_label?(table_resource_account_id, false)
          if Aws::Endpoints::Matchers.not(Aws::Endpoints::Matchers.string_equals?(Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "partition"), Aws::Endpoints::Matchers.attr(partition_result, "name")))
            raise ArgumentError, "The addressed ARN is in partition #{parsed_table_resource_arn['partition']} but the client resolves to #{partition_result['name']}"
          end
          if Aws::Endpoints::Matchers.not(Aws::Endpoints::Matchers.string_equals?(Aws::Endpoints::Matchers.attr(parsed_table_resource_arn, "region"), "#{parameters.region}"))
            raise ArgumentError, "The addressed ARN is in region #{parsed_table_resource_arn['region']} but the client is configured for #{parameters.region}"
          end
          if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_fips, true)
            return Aws::Endpoints::Endpoint.new(url: "https://#{table_resource_account_id}.putrows.s3tables-data-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", headers: {}, properties: {"authSchemes" => [{"name" => "sigv4", "signingName" => "s3tables", "signingRegion" => "#{parameters.region}"}]})
          end
          return Aws::Endpoints::Endpoint.new(url: "https://#{table_resource_account_id}.putrows.s3tables-data.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", headers: {}, properties: {"authSchemes" => [{"name" => "sigv4", "signingName" => "s3tables", "signingRegion" => "#{parameters.region}"}]})
        end
        raise ArgumentError, "The S3 Tables PutRows data-plane endpoint requires an s3tables ARN with a valid account ID"
      end
      if Aws::Endpoints::Matchers.set?(parameters.endpoint)
        if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_fips, true)
          raise ArgumentError, "Invalid Configuration: FIPS and custom endpoint are not supported"
        end
        if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, true)
          raise ArgumentError, "Invalid Configuration: Dualstack and custom endpoint are not supported"
        end
        return Aws::Endpoints::Endpoint.new(url: parameters.endpoint, headers: {}, properties: {})
      end
      if Aws::Endpoints::Matchers.set?(parameters.region)
        if (partition_result = Aws::Endpoints::Matchers.aws_partition(parameters.region))
          if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_fips, true) && Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, true)
            if Aws::Endpoints::Matchers.boolean_equals?(true, Aws::Endpoints::Matchers.attr(partition_result, "supportsFIPS")) && Aws::Endpoints::Matchers.boolean_equals?(true, Aws::Endpoints::Matchers.attr(partition_result, "supportsDualStack"))
              return Aws::Endpoints::Endpoint.new(url: "https://s3tables-fips.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", headers: {}, properties: {})
            end
            raise ArgumentError, "FIPS and DualStack are enabled, but this partition does not support one or both"
          end
          if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_fips, true) && Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, false)
            if Aws::Endpoints::Matchers.boolean_equals?(Aws::Endpoints::Matchers.attr(partition_result, "supportsFIPS"), true)
              return Aws::Endpoints::Endpoint.new(url: "https://s3tables-fips.#{parameters.region}.#{partition_result['dnsSuffix']}", headers: {}, properties: {})
            end
            raise ArgumentError, "FIPS is enabled but this partition does not support FIPS"
          end
          if Aws::Endpoints::Matchers.boolean_equals?(parameters.use_fips, false) && Aws::Endpoints::Matchers.boolean_equals?(parameters.use_dual_stack, true)
            if Aws::Endpoints::Matchers.boolean_equals?(true, Aws::Endpoints::Matchers.attr(partition_result, "supportsDualStack"))
              return Aws::Endpoints::Endpoint.new(url: "https://s3tables.#{parameters.region}.#{partition_result['dualStackDnsSuffix']}", headers: {}, properties: {})
            end
            raise ArgumentError, "DualStack is enabled but this partition does not support DualStack"
          end
          return Aws::Endpoints::Endpoint.new(url: "https://s3tables.#{parameters.region}.#{partition_result['dnsSuffix']}", headers: {}, properties: {})
        end
      end
      raise ArgumentError, "Invalid Configuration: Missing Region"
      raise ArgumentError, 'No endpoint could be resolved'

    end
  end
end
