# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::KiroAdmin
  # Endpoint parameters used to influence endpoints per request.
  #
  # @!attribute region
  #   The AWS Region used to dispatch the request.
  #
  #   @return [String]
  #
  # @!attribute endpoint
  #   Override the endpoint used to send this request.
  #
  #   @return [String]
  #
  # @!attribute use_dual_stack
  #   When true, send this request to the dual-stack (IPv4 and IPv6) endpoint.
  #
  #   @return [Boolean]
  #
  EndpointParameters = Struct.new(
    :region,
    :endpoint,
    :use_dual_stack,
  ) do
    include Aws::Structure

    # @api private
    class << self
      PARAM_MAP = {
        'Region' => :region,
        'Endpoint' => :endpoint,
        'UseDualStack' => :use_dual_stack,
      }.freeze
    end

    def initialize(options = {})
      self[:region] = options[:region]
      self[:endpoint] = options[:endpoint]
      self[:use_dual_stack] = options[:use_dual_stack]
      self[:use_dual_stack] = false if self[:use_dual_stack].nil?
    end

    def self.create(config, options={})
      new({
        region: config.region,
        endpoint: (config.endpoint.to_s unless config.regional_endpoint),
        use_dual_stack: config.use_dualstack_endpoint,
      }.merge(options))
    end
  end
end
