# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::NetworkManager
  # Endpoint parameters used to influence endpoints per request.
  #
  # @!attribute region
  #   The AWS region used to dispatch the request.
  #
  #   @return [string]
  #
  # @!attribute use_dual_stack
  #   When true, use the dual-stack endpoint. If the configured endpoint does not support dual-stack, dispatching the request MAY return an error.
  #
  #   @return [boolean]
  #
  # @!attribute use_fips
  #   When true, send this request to the FIPS-compliant regional endpoint. If the configured endpoint does not have a FIPS compliant endpoint, dispatching the request will return an error.
  #
  #   @return [boolean]
  #
  # @!attribute endpoint
  #   Override the endpoint used to send this request
  #
  #   @return [string]
  #
  # @!attribute network_agent_regional
  #   Internal parameter marking an operation that a regional Network Agent (NetworkScope) front end serves. Unset for every other NetworkManager operation, which remains served from the partition endpoint.
  #
  #   @return [boolean]
  #
  # @!attribute operation_type
  #   Internal parameter to distinguish Tagging APIs. For non tagging APIs, this is unset. For tagging API&#39;s, this value is TAGGING
  #
  #   @return [string]
  #
  # @!attribute resource_arn
  #   The ARN of the resource a tag operation addresses. Bound from the request member; unset on every other operation.
  #
  #   @return [string]
  #
  EndpointParameters = Struct.new(
    :region,
    :use_dual_stack,
    :use_fips,
    :endpoint,
    :network_agent_regional,
    :operation_type,
    :resource_arn,
  ) do
    include Aws::Structure

    # @api private
    class << self
      PARAM_MAP = {
        'Region' => :region,
        'UseDualStack' => :use_dual_stack,
        'UseFIPS' => :use_fips,
        'Endpoint' => :endpoint,
        'NetworkAgentRegional' => :network_agent_regional,
        'OperationType' => :operation_type,
        'ResourceARN' => :resource_arn,
      }.freeze
    end

    def initialize(options = {})
      self[:region] = options[:region]
      self[:use_dual_stack] = options[:use_dual_stack]
      self[:use_dual_stack] = false if self[:use_dual_stack].nil?
      self[:use_fips] = options[:use_fips]
      self[:use_fips] = false if self[:use_fips].nil?
      self[:endpoint] = options[:endpoint]
      self[:network_agent_regional] = options[:network_agent_regional]
      self[:operation_type] = options[:operation_type]
      self[:resource_arn] = options[:resource_arn]
    end

    def self.create(config, options={})
      new({
        region: config.region,
        use_dual_stack: config.use_dualstack_endpoint,
        use_fips: config.use_fips_endpoint,
        endpoint: (config.endpoint.to_s unless config.regional_endpoint),
      }.merge(options))
    end
  end
end
