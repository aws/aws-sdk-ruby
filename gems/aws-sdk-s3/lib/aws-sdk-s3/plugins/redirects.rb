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
always followed. Redirects elsewhere are only followed when the
client uses an SDK-resolved endpoint and the target is an HTTPS
Amazon S3 host in the same partition; with a custom `:endpoint`
they are not followed.
          DOCS

        # @api private
        class Handler < Seahorse::Client::Handler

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

          # Only a 307 from an SDK-resolved endpoint comes from Amazon S3, so
          # only that may move the request to another origin. A custom
          # endpoint could name any host it likes.
          def allowed?(config, current, target)
            return true if same_origin?(current, target)
            return false unless config.regional_endpoint

            target.scheme == 'https' &&
              target.port == target.default_port &&
              partition_host?(config.region, target.host)
          end

          def same_origin?(uri, other)
            uri.scheme == other.scheme &&
              uri.host.casecmp?(other.host) &&
              uri.port == other.port
          end

          def partition_host?(region, host)
            partition = Aws::Endpoints::Matchers.aws_partition(region)
            return false unless partition

            host = host.downcase
            suffixes = partition.values_at('dnsSuffix', 'dualStackDnsSuffix').compact
            suffixes.any? { |suffix| host == suffix || host.end_with?(".#{suffix}") }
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
