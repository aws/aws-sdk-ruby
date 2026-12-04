# frozen_string_literal: true

module Aws
  module S3
    module Plugins
      # @api private
      # Validates the configured region and custom endpoint before endpoint
      # resolution so raw config values are never placed in a request host.
      class EndpointConfigValidation < Seahorse::Client::Plugin
        # @api private
        class Handler < Seahorse::Client::Handler
          def call(context)
            EndpointConfigValidation.validate!(context.config)
            @handler.call(context)
          end
        end

        # runs before Aws::S3::Plugins::Endpoints::Handler (build, 75)
        handler(Handler, step: :build, priority: 76)

        # Pass `force_shape_check: true` from callers (such as Bucket#url)
        # that always resolve with the default provider, whatever
        # `config.endpoint_provider` is.
        def self.validate!(config, force_shape_check: false)
          region = config.region.to_s
          # CR/LF is never valid in a region and could only cause harm downstream.
          raise Aws::Errors::InvalidRegionError if region.match?(/[\r\n]/)

          default_provider = force_shape_check ||
                             config.endpoint_provider.is_a?(Aws::S3::EndpointProvider)

          if config.regional_endpoint || !default_provider
            # The region is placed in the host: no custom endpoint, or a custom
            # provider whose use of the region we can't see.
            unless Aws::Endpoints::Matchers.valid_host_label?(region)
              raise Aws::Errors::InvalidRegionError
            end
            return
          end

          # Custom endpoint with the default provider: a parseable endpoint keeps
          # the region out of the host, so only the endpoint needs checking.
          return unless Aws::Endpoints::Matchers.parse_url(config.endpoint.to_s).nil?

          raise ArgumentError,
                "Custom endpoint `#{config.endpoint}` was not a valid URI"
        end
      end
    end
  end
end
