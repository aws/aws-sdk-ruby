# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::S3Tables
  # @api private
  module Endpoints

    class GetChannel
      def self.build(context)
        Aws::S3Tables::EndpointParameters.create(
          context.config,
          is_put_rows_endpoint: true,
          table_resource_arn: context.params[:table_arn],
        )
      end
    end

    class PutRows
      def self.build(context)
        Aws::S3Tables::EndpointParameters.create(
          context.config,
          is_put_rows_endpoint: true,
          table_resource_arn: context.params[:table_arn],
        )
      end
    end


    def self.parameters_for_operation(context)
      case context.operation_name
      when :get_channel
        GetChannel.build(context)
      when :put_rows
        PutRows.build(context)
      else
        Aws::S3Tables::EndpointParameters.create(context.config)
      end
    end
  end
end
