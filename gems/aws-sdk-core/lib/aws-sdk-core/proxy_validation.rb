# frozen_string_literal: true

module Aws
  # @api private
  module ProxyValidation
    class << self
      # Raises before any connection is opened when the proxy that
      # +net_http+ would use has the https scheme. Net::HTTP can not
      # establish an authenticated TLS connection to a proxy, so the
      # request and any proxy credentials would be sent in plaintext.
      #
      # @param [Net::HTTP] net_http
      # @param [URI, nil] configured_proxy The explicit proxy URI given
      #   to Net::HTTP.new, if any.
      # @raise [ArgumentError]
      def validate_proxy_scheme!(net_http, configured_proxy = nil)
        return unless net_http.proxy?

        scheme =
          if net_http.proxy_from_env?
            uri =
              if net_http.respond_to?(:proxy_uri)
                net_http.proxy_uri
              else
                # same lookup Net::HTTP#connect performs
                URI::HTTP.new(
                  'http', nil, net_http.address, net_http.port,
                  nil, nil, nil, nil, nil
                ).find_proxy
              end
            uri&.scheme
          else
            configured_proxy&.scheme
          end
        return unless scheme.to_s.downcase == 'https'

        raise ArgumentError,
              'HTTPS proxies are not supported by the Net::HTTP handler: ' \
              'the SDK cannot establish an authenticated TLS connection to ' \
              "proxy #{net_http.proxy_address}:#{net_http.proxy_port}. " \
              'Refusing to send requests or proxy credentials over ' \
              'plaintext. Use an http:// proxy URI only if the proxy is ' \
              'meant to be reached without TLS.'
      end
    end
  end
end
