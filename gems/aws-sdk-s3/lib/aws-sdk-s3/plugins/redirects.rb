# frozen_string_literal: true

module Aws
  module S3
    module Plugins
      class Redirects < Seahorse::Client::Plugin

        option(:follow_redirects,
          default: true,
          doc_type: 'Boolean',
          docstring: <<-DOCS)
When `true`, this client will follow 307 redirects returned
by Amazon S3. Redirects to the same scheme, host and port are
always followed. Redirects elsewhere are only followed to an
Amazon S3 host in the same partition, never from HTTPS to HTTP, and
only when the client uses an SDK-resolved endpoint or a configured
`:endpoint` that is itself an Amazon S3 host.
          DOCS

        # @api private
        class Handler < Seahorse::Client::Handler

          # The part of an S3 host before the partition DNS suffix, such as
          # "bucket.s3.us-west-2" or "ap-123.s3-accesspoint.us-east-1". Other
          # AWS hosts (API Gateway, ELB, EC2) and S3 website endpoints serve
          # customer-controlled responses.
          S3_HOST_PREFIX = /
            (?:\A|\.)
            (?<service>s3|s3-(?!website)[a-z0-9-]+|s3express-[a-z0-9-]+)
            (?:\.dualstack)?
            (?:\.(?<region>[a-z0-9-]+))?
            \z
          /x.freeze

          def call(context)
            response = @handler.call(context)
            return response unless context.http_response.status_code == 307

            target = redirect_target(context)
            return response unless target

            follow(context, target)
          end

          private

          def follow(context, target)
            request = context.http_request
            # The signer reuses an existing Host header, so drop it to sign
            # and send for the new host.
            request.headers.delete('host') unless same_origin?(request.endpoint, target)
            request.endpoint = target
            context.http_response.body.truncate(0)
            @handler.call(context)
          end

          def redirect_target(context)
            current = context.http_request.endpoint
            # FIPS requests are re-sent to their own endpoint, never moved.
            return current if current.host.include?('fips')

            target = parse_location(current, context.http_response.headers['location'])
            target if target && allowed?(context.config, current, target)
          end

          def parse_location(current, location)
            location = location&.strip
            return if location.nil? || location.empty?

            target = current.merge(location)
            target if target.is_a?(URI::HTTP) && !target.host.to_s.empty?
          rescue URI::Error
            nil
          end

          # Only a 307 from Amazon S3 may move the request to another origin:
          # the endpoint is SDK-resolved, or it is itself an S3 host.
          # Any other endpoint could name any host it likes.
          def allowed?(config, current, target)
            return true if same_origin?(current, target)
            return false if current.scheme == 'https' && target.scheme != 'https'
            return false unless config.regional_endpoint || s3_host?(config.region, current)

            s3_host?(config.region, target)
          end

          def s3_host?(region, uri)
            uri.port == uri.default_port && s3_hostname?(region, uri.host)
          end

          def same_origin?(uri, other)
            uri.scheme == other.scheme &&
              uri.host.casecmp?(other.host) &&
              uri.port == other.port
          end

          def s3_hostname?(region, host)
            partition = Aws::Endpoints::Matchers.aws_partition(region)
            return false unless partition

            host = host.downcase
            [partition['dnsSuffix'], partition['dualStackDnsSuffix']].compact.any? do |suffix|
              suffix = ".#{suffix}"
              next false unless host.end_with?(suffix)

              match = S3_HOST_PREFIX.match(host.delete_suffix(suffix))
              # Partitions can share a DNS suffix (aws and aws-us-gov both use
              # amazonaws.com), so also compare the partition of the host's region.
              match && host_partition_name(match) == partition['name']
            end
          end

          # Hosts without a region, such as s3.amazonaws.com or s3-accelerate,
          # are global endpoints of the aws partition.
          def host_partition_name(match)
            labels = [match[:region], match[:service].delete_prefix('s3-')]
            labels.each do |label|
              name = region_partition_name(label)
              return name if name
            end
            'aws'
          end

          def region_partition_name(label)
            return unless label

            partitions = Aws::Partitions::Metadata.partitions
            partition = partitions.find { |p| p['regions']&.key?(label) } ||
                        partitions.find { |p| label.match?(p['regionRegex']) }
            partition&.dig('outputs', 'name')
          end

        end

        def add_handlers(handlers, config)
          if config.follow_redirects
            # we want to re-trigger request signing
            handlers.add(Handler, step: :sign, priority: 90)
          end
        end

      end
    end
  end
end
