# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AppConfigCloudExtension
  class EndpointProvider
    def resolve_endpoint(parameters)
      if Aws::Endpoints::Matchers.set?(parameters.endpoint)
        return Aws::Endpoints::Endpoint.new(url: parameters.endpoint)
      end
      return Aws::Endpoints::Endpoint.new(url: "http://localhost:5333/appconfig")
      raise ArgumentError, 'No endpoint could be resolved'

    end
  end
end
