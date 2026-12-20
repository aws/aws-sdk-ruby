# frozen_string_literal: true

module Aws
  module S3
    module Plugins

      # When making calls to {S3::Client#create_bucket} outside the
      # "classic" region, the bucket location constraint must be specified.
      # This plugin auto populates the constraint to the configured region.
      class LocationConstraint < Seahorse::Client::Plugin

        class Handler < Seahorse::Client::Handler

          def call(context)
            unless context.config.region == 'us-east-1'
              context.params = populate_location_constraint(context.params, context.config.region)
            end
            @handler.call(context)
          end

          private

          # Returns params with the location constraint populated. The params
          # given by the caller are never modified in place, so that they can
          # be reused for other operations. This matters when the params are
          # not copied before they reach this handler, i.e. when the client is
          # configured with `convert_params: false` or when a struct is given.
          def populate_location_constraint(params, region)
            configuration = params[:create_bucket_configuration]
            return params if configuration && configuration[:location]

            configuration = configuration ? configuration.dup : {}
            configuration[:location_constraint] ||= region
            params = params.dup
            params[:create_bucket_configuration] = configuration
            params
          end

        end

        handler(Handler, step: :initialize, operations: [:create_bucket])

      end
    end
  end
end
