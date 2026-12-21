# frozen_string_literal: true

require 'json'

module Aws
  module Core
    # @api private
    module EndpointRules
      VALID_S3_BUCKET = /\A(?!-)[a-z0-9-]{3,63}(?<!-)\z/

      # The value `aws.parseArn` returns. Read by string key but
      # `resourceId` is only split when it is read.
      class ParsedARN
        RESOURCE_SPLIT = %r{[:/]}

        # @param [Aws::ARN] arn
        def initialize(arn)
          @arn = arn
        end

        # @param [String] key
        def [](key)
          case key
          when 'partition' then @arn.partition
          when 'service' then @arn.service
          when 'region' then @arn.region
          when 'accountId' then @arn.account_id
          when 'resourceId' then @resource_id ||= @arn.resource.split(RESOURCE_SPLIT, -1)
          end
        end
      end

      class << self
        # aws.partition(region: string) Option<Partition>
        def partition(region)
          partitions = Aws::Partitions.partitions
          partition =
            partitions.find { |p| p.region?(region) } ||
            partitions.find { |p| region =~ p.region_regex } ||
            partitions.find { |p| p.id == 'aws' }

          partition&.endpoint_rules_metadata
        end

        # aws.parseArn(value: string) Option<ARN>
        def parse_arn(value)
          ParsedARN.new(ARNParser.parse(value))
        rescue ARNParser::InvalidARNError
          nil
        end

        # aws.isVirtualHostableS3Bucket(value: string, allowSubDomains: bool) bool
        # rubocop:disable Naming/PredicatePrefix, Style/OptionalBooleanParameter
        def is_virtual_hostable_s3_bucket?(value, allow_sub_domains = false)
          return false if value.empty?

          if allow_sub_domains
            labels = value.split('.', -1)
            return labels.all? { |l| is_virtual_hostable_s3_bucket?(l) }
          end

          # Must be between 3 and 63 characters long and have no uppercase.
          # A single label has no dots, so it can never be an IP address.
          value.match?(VALID_S3_BUCKET)
        end
        # rubocop:enable Naming/PredicatePrefix, Style/OptionalBooleanParameter
      end
    end
  end
end
