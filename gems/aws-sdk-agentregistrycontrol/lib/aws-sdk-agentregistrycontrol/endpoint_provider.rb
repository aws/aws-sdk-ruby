# frozen_string_literal: true

# This is generated code!

module Aws::AgentRegistryControl
  # Resolve an endpoint from {EndpointParameters}.
  class EndpointProvider
    # The BDD nodes as three parallel arrays, indexed by a reference plus OFFSET. A complement edge, a negative
    # reference, has its own entry with the high and low references swapped.
    CONDS = [
      0, 0, 0, 0, 0, 0, 1,
    ].freeze

    HIGHS = [
      0, 0, 0, 0, 0, 100_000_001, 100_000_002,
    ].freeze

    LOWS = [
      0, 0, 0, 0, 0, 3, 100_000_003,
    ].freeze

    ROOT_REF = 2
    OFFSET = 3

    # @param [EndpointParameters] parameters
    # @return [Smithy::Client::EndpointRules::Endpoint]
    # @raise [ArgumentError]
    def resolve(parameters)
      ref = ROOT_REF
      while ref < 100_000_000
        idx = ref + OFFSET
        cond = case CONDS[idx]
               when 0 then !parameters.endpoint.nil?
               when 1 then !parameters.region.nil?
               end
        ref = cond ? HIGHS[idx] : LOWS[idx]
      end

      case ref - 100_000_000
      when 0 then raise ArgumentError, "No endpoint rule matched"
      when 1 then Smithy::Client::EndpointRules::Endpoint.new(parameters.endpoint)
      when 2 then Smithy::Client::EndpointRules::Endpoint.new("https://agent-registry-control.#{parameters.region}.api.aws")
      when 3 then raise ArgumentError, "Unable to resolve an Agent Registry Control endpoint: Region was not set and no explicit Endpoint override was provided."
      end
    end
  end
end
