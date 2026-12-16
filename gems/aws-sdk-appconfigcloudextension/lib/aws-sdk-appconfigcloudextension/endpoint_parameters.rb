# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AppConfigCloudExtension
  # Endpoint parameters used to influence endpoints per request.
  #
  # @!attribute endpoint
  #   The extension&#39;s endpoint on the Cloud Extensions runtime, including its path, such as http://localhost:5333/appconfig.
  #
  #   @return [String]
  #
  EndpointParameters = Struct.new(
    :endpoint,
  ) do
    include Aws::Structure

    # @api private
    class << self
      PARAM_MAP = {
        'Endpoint' => :endpoint,
      }.freeze
    end

    def initialize(options = {})
      self[:endpoint] = options[:endpoint]
    end

    def self.create(config, options={})
      new({
        endpoint: (config.endpoint.to_s unless config.regional_endpoint),
      }.merge(options))
    end
  end
end
