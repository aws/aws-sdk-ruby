# frozen_string_literal: true

# This is generated code!

module Aws::PricingPlanManager
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 100_000_001,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 100_000_002,
    ].freeze

    ROOT_REF = 2
    OFFSET = 2

    # Properties and headers that never change. Every endpoint that uses one shares it.
    STATIC_0 = {"authSchemes" => [{"name" => "sigv4", "signingName" => "pricingplanmanager", "signingRegion" => "us-east-1"}.freeze].freeze}.freeze

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.endpoint.nil?
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new("#{parameters.endpoint}", STATIC_0)
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://pricingplanmanager.us-east-1.api.aws", STATIC_0)
      end
    end
  end
end
