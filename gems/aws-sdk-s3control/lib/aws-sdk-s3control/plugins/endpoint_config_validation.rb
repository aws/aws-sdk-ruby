# frozen_string_literal: true

module Aws
  module S3Control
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

        # runs before Aws::S3Control::Plugins::Endpoints::Handler (build, 75)
        handler(Handler, step: :build, priority: 76)

        def self.validate!(config)
          region = config.region.to_s
          # CR/LF is never valid in a region and could only cause harm downstream.
          raise Aws::Errors::InvalidRegionError if region.match?(/[\r\n]/)

          # No custom endpoint: the region is placed in the host.
          if config.regional_endpoint
            unless Aws::Endpoints::Matchers.valid_host_label?(region)
              raise Aws::Errors::InvalidRegionError
            end
            return
          end

          # A parseable custom endpoint keeps the region out of the host.
          return unless Aws::Endpoints::Matchers.parse_url(config.endpoint.to_s).nil?

          if config.endpoint_provider.is_a?(Aws::S3Control::EndpointProvider)
            raise ArgumentError,
                  "Custom endpoint `#{config.endpoint}` was not a valid URI"
          end

          # A custom provider may accept an endpoint the rules can't parse, but if
          # it delegates to the default rules, the region can end up in the host.
          return if Aws::Endpoints::Matchers.valid_host_label?(region)

          raise Aws::Errors::InvalidRegionError
        end
      end
    end
  end
end
