# frozen_string_literal: true

require "cgi/escape"
require "cgi/util" if RUBY_VERSION < "3.5"

module Aws
  # @api private
  module Util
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
            uri && uri.scheme
          else
            configured_proxy && configured_proxy.scheme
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

      def deep_merge(left, right)
        case left
        when Hash then left.merge(right) { |key, v1, v2| deep_merge(v1, v2) }
        when Array then right + left
        else right
        end
      end

      def copy_hash(hash)
        if Hash === hash
          deep_copy(hash)
        else
          raise ArgumentError, "expected hash, got `#{hash.class}`"
        end
      end

      def deep_copy(obj)
        case obj
        when nil then nil
        when true then true
        when false then false
        when Hash
          obj.inject({}) do |h, (k,v)|
            h[k] = deep_copy(v)
            h
          end
        when Array
          obj.map { |v| deep_copy(v) }
        else
          if obj.respond_to?(:dup)
            obj.dup
          elsif obj.respond_to?(:clone)
            obj.clone
          else
            obj
          end
        end
      end

      def monotonic_milliseconds
        if defined?(Process::CLOCK_MONOTONIC)
          Process.clock_gettime(Process::CLOCK_MONOTONIC, :millisecond)
        else
          DateTime.now.strftime('%Q').to_i
        end
      end

      def monotonic_seconds
        monotonic_milliseconds / 1000.0
      end

      def str_2_bool(str)
        case str.to_s
        when "true" then true
        when "false" then false
        else
          nil
        end
      end

      # @param [Number] input
      # @return [Number, String] The serialized number
      def serialize_number(input)
        if input == ::Float::INFINITY then 'Infinity'
        elsif input == -::Float::INFINITY then '-Infinity'
        elsif input&.nan? then 'NaN'
        else
          input
        end
      end

      # @param [String] str
      # @return [Number] The input as a number
      def deserialize_number(str)
        case str
        when 'Infinity' then ::Float::INFINITY
        when '-Infinity' then -::Float::INFINITY
        when 'NaN' then ::Float::NAN
        when nil then nil
        else str.to_f
        end
      end

      # Serializes a {Time} to the Smithy `epoch-seconds` format: seconds
      # since the Unix epoch with optional millisecond precision. Whole-second
      # values are returned as an Integer so the wire format is unchanged for
      # the common case; sub-millisecond precision is truncated to milliseconds.
      # @see https://smithy.io/2.0/spec/protocol-traits.html#timestamp-formats
      # @param [Time] value
      # @return [Integer, Float]
      def serialize_epoch_seconds(value)
        return value.to_i if value.nsec.zero?

        value.to_i + value.nsec / 1_000_000 / 1000.0
      end

      # Serializes a {Time} to the Smithy `date-time` format: an RFC 3339
      # (ISO 8601) string with optional millisecond precision and no UTC
      # offset. Fractional seconds are included only when present, and
      # sub-millisecond precision is truncated to milliseconds.
      # @see https://smithy.io/2.0/spec/protocol-traits.html#timestamp-formats
      # @param [Time] value
      # @return [String]
      def serialize_date_time(value)
        value.nsec.zero? ? value.utc.iso8601 : value.utc.iso8601(3)
      end

      # @param [String] value
      # @return [Time]
      def deserialize_time(value)
        case value
        when nil then nil
        when /^[\d.]+$/ then Time.at(value.to_f).utc
        else
          begin
            fractional_time = Time.parse(value).to_f
            Time.at(fractional_time).utc
          rescue ArgumentError
            raise "unhandled timestamp format `#{value}'"
          end
        end
      end

    end
  end
end
