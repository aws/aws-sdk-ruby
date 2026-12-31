# frozen_string_literal: true

require 'net/http'
require 'openssl'
require 'base64'
require 'json'

module Aws
  module SNS
    # A utility class that can be used to verify the authenticity of messages
    # sent by Amazon SNS.
    #
    #     verifier = Aws::SNS::MessageVerifier.new
    #
    #     # returns true/false
    #     verifier.authentic?(message_body)
    #
    #     # raises a Aws::SNS::MessageVerifier::VerificationError on failure
    #     verifier.authenticate!(message_body)
    #
    # You can re-use a single {MessageVerifier} instance to authenticate
    # multiple SNS messages.
    class MessageVerifier

      class VerificationError < StandardError; end

      # Signable fields per message type.
      # @api private
      SIGNABLE_KEYS_BY_TYPE = {
        'Notification' => %w[Message MessageId Subject Timestamp TopicArn Type].freeze,
        'SubscriptionConfirmation' =>
          %w[Message MessageId SubscribeURL Timestamp Token TopicArn Type].freeze,
        'UnsubscribeConfirmation' =>
          %w[Message MessageId SubscribeURL Timestamp Token TopicArn Type].freeze
      }.freeze

      # Metadata fields that must be present as non-empty strings.
      # @api private
      REQUIRED_KEYS = %w[MessageId Timestamp TopicArn].freeze

      # Only Message may contain the newline used as the field delimiter.
      # @api private
      NEWLINE_SAFE_KEY = 'Message'

      # @api private
      AWS_HOSTNAMES = [
        /^sns\.[a-zA-Z0-9\-]{3,}\.amazonaws\.com(\.cn)?$/
      ].freeze

      # @param [Hash] http_options Supported options to be passed to Net::HTTP.
      # @option http_options [String] :http_proxy A proxy to send
      #   requests through.  Formatted like 'http://proxy.com:123'.
      def initialize(http_options = {})
        @cached_pems = {}
        @http_proxy = http_options[:http_proxy]
      end

      # @param [String<JSON>] message_body
      # @return [Boolean] Returns `true` if the given message has been
      #   successfully verified. Returns `false` otherwise.
      def authentic?(message_body)
        authenticate!(message_body)
      rescue VerificationError
        false
      end

      # @param [String<JSON>] message_body
      # @return [Boolean] Returns `true` when the given message has been
      #   successfully verified.
      # @raise [VerificationError] Raised when the given message has failed
      #   verification.
      def authenticate!(message_body)
        msg = parse(message_body)
        msg = convert_lambda_msg(msg) if is_from_lambda(msg)
        verify_signing_fields!(msg)

        case msg['SignatureVersion']
        when '1'
          verify!(msg, sha1)
        when '2'
          verify!(msg, sha256)
        else
          error_msg = 'Invalid SignatureVersion'
          raise VerificationError, error_msg
        end
      end

      private

      # Uses the json gem rather than Aws::Json, which may pick Oj, and rejects
      # comments and duplicate keys, which JSON parsers handle differently.
      # A caller that parses the same body reads the fields verified here.
      def parse(message_body)
        msg = message_body.is_a?(String) && JSON.parse(message_body)
        raise VerificationError, 'the message must be a JSON object' unless msg.is_a?(Hash)

        reject_ambiguous_json!(message_body)
        msg
      rescue JSON::ParserError
        raise VerificationError, 'the message is not valid JSON'
      end

      # Walks the body outside of strings. Raises on any `/`, which valid
      # JSON only allows inside strings, and on a key repeated within the
      # same object, compared after unescaping. The body must be valid JSON.
      def reject_ambiguous_json!(message_body)
        objects = [] # one entry per open container: seen keys, or nil for arrays
        expect_key = false
        i = 0
        while i < message_body.bytesize
          case message_body.getbyte(i)
          when 0x22 # "
            finish = string_end(message_body, i)
            if expect_key
              key = JSON.parse(message_body.byteslice(i..finish))
              if objects.last.key?(key)
                raise VerificationError, 'the message must not contain duplicate keys'
              end

              objects.last[key] = true
              expect_key = false
            end
            i = finish
          when 0x2F # /
            raise VerificationError, 'the message must not contain comments'
          when 0x7B # {
            objects << {}
            expect_key = true
          when 0x5B # [
            objects << nil
          when 0x7D, 0x5D # } ]
            objects.pop
            expect_key = false
          when 0x2C # ,
            expect_key = !objects.last.nil?
          end
          i += 1
        end
      end

      # Byte index of the closing quote of the string that opens at `start`.
      def string_end(body, start)
        i = start + 1
        i += (body.getbyte(i) == 0x5C ? 2 : 1) while body.getbyte(i) != 0x22
        i
      end

      def verify_signing_fields!(msg)
        unless msg['Signature'].is_a?(String) && msg['SigningCertURL'].is_a?(String)
          raise VerificationError, 'the Signature and SigningCertURL must be strings'
        end

        verify_signable_fields!(msg)
      end

      def verify_signable_fields!(msg)
        keys = SIGNABLE_KEYS_BY_TYPE[msg['Type']]
        unless keys
          raise VerificationError, 'the message Type is not supported'
        end

        verify_required_keys!(msg)
        verify_field_values!(msg, keys)
      end

      def verify_required_keys!(msg)
        REQUIRED_KEYS.each do |key|
          value = msg[key]
          next if value.is_a?(String) && !value.empty?

          raise VerificationError, "the #{key} must be a non-empty string"
        end
      end

      def verify_field_values!(msg, keys)
        keys.each do |key|
          value = msg[key]
          next if value.nil?

          unless value.is_a?(String)
            raise VerificationError, "the #{key} must be a string"
          end
          if key != NEWLINE_SAFE_KEY && value.match?(/[\r\n]/)
            raise VerificationError, "the #{key} must not contain newlines"
          end
        end
      end

      def is_from_lambda(message)
        message.key? 'SigningCertUrl'
      end

      def convert_lambda_msg(message)
        cert_url = message.delete('SigningCertUrl')
        unsubscribe_url = message.delete('UnsubscribeUrl')

        message['SigningCertURL'] = cert_url
        message['UnsubscribeURL'] = unsubscribe_url
        message
      end

      def verify!(msg, hash_alg)
        if public_key(msg).verify(hash_alg, signature(msg), canonical_string(msg))
          true
        else
          msg = 'the authenticity of the message cannot be verified'
          raise VerificationError, msg
        end
      end

      def sha1
        OpenSSL::Digest::SHA1.new
      end

      def sha256
        OpenSSL::Digest::SHA256.new
      end

      def signature(message)
        Base64.decode64(message['Signature'])
      end

      def canonical_string(message)
        SIGNABLE_KEYS_BY_TYPE.fetch(message['Type']).filter_map do |key|
          value = message[key]
          "#{key}\n#{value}\n" unless value.nil? || value.empty?
        end.join
      end

      def public_key(message)
        x509_url = begin
          URI.parse(message['SigningCertURL'])
        rescue URI::InvalidURIError
          raise VerificationError, 'the SigningCertURL is not a valid URI'
        end
        x509 = OpenSSL::X509::Certificate.new(pem(x509_url))
        OpenSSL::PKey::RSA.new(x509.public_key)
      end

      def pem(uri)
        if @cached_pems[uri.to_s]
          @cached_pems[uri.to_s]
        else
          @cached_pems[uri.to_s] = download_pem(uri)
        end
      end

      def download_pem(uri)
        verify_uri!(uri)
        # Checked before #https_get, whose retry would turn the error into a
        # VerificationError.
        Aws::ProxyValidation.validate_proxy_scheme!(new_http(uri), configured_proxy)
        pem = https_get(uri)
        verify_pem_format!(pem)
        pem
      end

      def verify_uri!(uri)
        verify_https!(uri)
        verify_hosted_by_aws!(uri)
        verify_pem!(uri)
      end

      def verify_https!(uri)
        unless uri.scheme == 'https'
          msg = "the SigningCertURL must be https, got: #{uri}"
          raise VerificationError, msg
        end
      end

      def verify_hosted_by_aws!(uri)
        unless AWS_HOSTNAMES.any? { |pattern| pattern.match(uri.host) }
          msg = "signing cert is not hosted by AWS: #{uri}"
          raise VerificationError, msg
        end
      end

      def verify_pem!(uri)
        unless File.extname(uri.path) == '.pem'
          msg = "the SigningCertURL must link to a .pem file"
          raise VerificationError, msg
        end
      end

      def verify_pem_format!(pem)
        cert_regex = /\A[\s]*-----BEGIN [A-Z]+-----\n[A-Za-z\d+\/\n]+[=]{0,2}\n-----END [A-Z]+-----[\s]*\Z/
        unless pem&.match?(cert_regex)
          msg = 'The certificate does not match expected X509 PEM format.'
          raise VerificationError, msg
        end
      end

      def https_get(uri, failed_attempts = 0)
        http = new_http(uri)
        http.use_ssl = true
        http.verify_mode = OpenSSL::SSL::VERIFY_PEER
        http.start
        resp = http.request(Net::HTTP::Get.new(uri.request_uri))
        http.finish
        if resp.code == '200'
          resp.body
        else
          raise VerificationError, resp.body
        end
      rescue => error
        failed_attempts += 1
        retry if failed_attempts < 3
        raise VerificationError, error.message
      end

      def new_http(uri)
        args = []
        args << uri.host
        args << uri.port
        args += http_proxy_parts
        Net::HTTP.new(*args.compact)
      end

      def configured_proxy
        URI.parse(@http_proxy.to_s) if @http_proxy
      end

      def http_proxy_parts
        # empty string if not configured, URI parts return nil
        http_proxy = URI.parse(@http_proxy.to_s)
        [
          http_proxy.host,
          http_proxy.port,
          (http_proxy.user && CGI.unescape(http_proxy.user)),
          (http_proxy.password && CGI.unescape(http_proxy.password))
        ]
      end
    end
  end
end
