# frozen_string_literal: true

# This is generated code!

module Aws::KendraRanking
  # Endpoint parameters used to resolve endpoints per request.
  # @!attribute region
  #   The AWS region used to dispatch the request.
  #   @return [String]
  # @!attribute use_fips
  #   When true, send this request to the FIPS-compliant regional endpoint. If the configured endpoint does not have a FIPS compliant endpoint, dispatching the request will return an error.
  #   @return [Boolean]
  # @!attribute endpoint
  #   Override the endpoint used to send this request
  #   @return [String]
  EndpointParameters = Struct.new(
    nil,
    :region,
    :use_fips,
    :endpoint,
    keyword_init: true
  ) do
    def initialize(options = {})
      self.region = options.fetch(:region, nil)
      self.use_fips = options.fetch(:use_fips, false)
      self.endpoint = options.fetch(:endpoint, nil)
    end

    # @api private
    def self.create(context)
      config = context.config

      instance = allocate
      instance.region = config.region
      value = config.use_fips_endpoint
      instance.use_fips = value.nil? ? false : value
      instance.endpoint = config.endpoint
      instance
    end
  end
end
