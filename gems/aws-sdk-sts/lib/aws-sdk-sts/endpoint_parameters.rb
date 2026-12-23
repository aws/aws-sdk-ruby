# frozen_string_literal: true

# This is generated code!

module Aws::STS
  # Endpoint parameters used to resolve endpoints per request.
  # @!attribute region
  #   The AWS region used to dispatch the request.
  #   @return [String]
  # @!attribute use_dual_stack
  #   When true, use the dual-stack endpoint. If the configured endpoint does not support dual-stack, dispatching the request MAY return an error.
  #   @return [Boolean]
  # @!attribute use_fips
  #   When true, send this request to the FIPS-compliant regional endpoint. If the configured endpoint does not have a FIPS compliant endpoint, dispatching the request will return an error.
  #   @return [Boolean]
  # @!attribute endpoint
  #   Override the endpoint used to send this request
  #   @return [String]
  # @!attribute use_global_endpoint
  #   Whether the global endpoint should be used, rather then the regional endpoint for us-east-1.
  #   @return [Boolean]
  EndpointParameters = Struct.new(
    nil,
    :region,
    :use_dual_stack,
    :use_fips,
    :endpoint,
    :use_global_endpoint,
    keyword_init: true
  ) do
    def initialize(options = {})
      self.region = options.fetch(:region, nil)
      self.use_dual_stack = options.fetch(:use_dual_stack, false)
      self.use_fips = options.fetch(:use_fips, false)
      self.endpoint = options.fetch(:endpoint, nil)
      self.use_global_endpoint = options.fetch(:use_global_endpoint, false)
    end

    # @api private
    def self.create(context)
      config = context.config

      instance = allocate
      instance.region = config.region
      value = config.use_dualstack_endpoint
      instance.use_dual_stack = value.nil? ? false : value
      value = config.use_fips_endpoint
      instance.use_fips = value.nil? ? false : value
      instance.endpoint = config.endpoint
      value = config.sts_regional_endpoints == "legacy"
      instance.use_global_endpoint = value.nil? ? false : value
      instance
    end
  end
end
