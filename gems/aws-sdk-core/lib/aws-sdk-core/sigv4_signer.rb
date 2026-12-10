# frozen_string_literal: true

require 'aws-sigv4'

module Aws
  module Core
    # Signs requests using AWS Signature Version 4 or 4a.
    #
    # Endpoint rules may supply per-request signer properties, such as
    # `signingName`, `signingRegion`, `signingRegionSet`,
    # `disableDoubleEncoding`, and `disableNormalizePath`. These override
    # the defaults this signer was constructed with.
    class SigV4Signer
      # @option options [String] :signing_algorithm ('sigv4') Either
      #   `'sigv4'` or `'sigv4a'`.
      # @see Aws::SigV4::Signer#initialize
      def initialize(options = {})
        @signer = Aws::SigV4::Signer.new(options)
      end

      # @return [String]
      def signing_algorithm
        @signer.signing_algorithm
      end

      def sign_request(context)
        http_request = context.http_request
        reset(http_request.headers)

        signature = @signer.sign_request(
          http_method: http_request.http_method,
          url: http_request.endpoint,
          headers: http_request.headers,
          body: http_request.body,
          **signing_options(context.auth.signer_properties)
        )
        http_request.headers.update(signature.headers)
      end

      # Accepts the same options as {Aws::SigV4::Signer#presign_url}, plus an
      # optional `:signer_properties` hash of endpoint signer properties.
      # Explicit options take precedence over signer properties.
      def presign_url(options = {}, **kwargs)
        options = options.merge(kwargs)
        signer_properties = options.delete(:signer_properties)
        @signer.presign_url(signing_options(signer_properties).merge(options))
      end

      private

      def signing_options(signer_properties)
        properties = signer_properties || {}
        options = {
          service: properties['signingName'] || @signer.service,
          region: signing_region(properties)
        }
        # Omitted unless set, so the wrapped signer can honor explicit
        # `:credentials` or `:access_key_id` options or fall back to its own provider.
        options[:credentials_provider] = properties['credentialsProvider'] if properties['credentialsProvider']
        options[:uri_escape_path] = !properties['disableDoubleEncoding'] if properties.key?('disableDoubleEncoding')
        options[:normalize_path] = !properties['disableNormalizePath'] if properties.key?('disableNormalizePath')
        options
      end

      def signing_region(properties)
        if signing_algorithm == 'sigv4a'
          region_set = properties['signingRegionSet']
          region_set = region_set.join(',') if region_set.is_a?(Array)
          return region_set unless region_set.nil? || region_set.empty?
        end
        properties['signingRegion'] || @signer.region
      end

      def reset(headers)
        headers.delete('Authorization')
        headers.delete('X-Amz-Security-Token')
        headers.delete('X-Amz-Date')
        headers.delete('X-Amz-Region-Set')
      end
    end
  end
end
