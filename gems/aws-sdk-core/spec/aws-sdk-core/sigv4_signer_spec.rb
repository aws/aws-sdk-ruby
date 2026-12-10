# frozen_string_literal: true

require_relative '../spec_helper'
require 'aws-sdk-core/sigv4_signer'

module Aws
  module Core
    describe SigV4Signer do
      subject { described_class.new(signer_options) }

      let(:signer_options) do
        {
          service: 's3',
          region: 'us-west-2',
          access_key_id: 'akid',
          secret_access_key: 'secret'
        }
      end

      let(:signer) { Aws::SigV4::Signer.new(signer_options) }

      let(:request_options) do
        {
          http_method: 'GET',
          url: 'https://example.com/resource',
          headers: { 'X-Amz-Date' => '20200101T000000Z' },
          expires_in: 60
        }
      end

      let(:signer_properties) { {} }
      let(:scheme_id) { 'aws.auth#sigv4' }
      let(:endpoint) { 'https://example.com/resource' }

      let(:context) do
        Smithy::Client::HandlerContext.new(
          http_request: Smithy::Client::Http::Request.new(
            http_method: 'PUT',
            endpoint: URI(endpoint),
            body: StringIO.new('data')
          )
        ).tap do |context|
          context.auth = Smithy::Client::ResolvedAuth.new(
            scheme_id: scheme_id,
            signer: subject,
            signer_properties: signer_properties
          )
        end
      end

      # Captures the Aws::SigV4::Signature produced by the wrapped signer.
      def sign_and_capture
        signature = nil
        inner = subject.instance_variable_get(:@signer)
        allow(inner).to receive(:sign_request).and_wrap_original do |method, **options|
          signature = method.call(**options)
        end
        subject.sign_request(context)
        signature
      end

      def headers
        context.http_request.headers
      end

      def verify_ecdsa(signature, access_key_id: 'akid', secret_access_key: 'secret')
        key = Aws::SigV4::AsymmetricCredentials.derive_asymmetric_key(access_key_id, secret_access_key)
        digest = OpenSSL::Digest::SHA256.digest(signature.string_to_sign)
        key[:ec].dsa_verify_asn1(digest, [signature.signature].pack('H*'))
      end

      describe '#sign_request with SigV4' do
        it 'signs with the configured service and region by default' do
          sign_and_capture
          expect(headers['Authorization']).to start_with('AWS4-HMAC-SHA256 ')
          expect(headers['Authorization']).to include('/us-west-2/s3/aws4_request')
          expect(headers['X-Amz-Region-Set']).to be_nil
        end

        context 'with endpoint signer properties' do
          let(:signer_properties) do
            { 'signingName' => 's3-outposts', 'signingRegion' => 'eu-west-1' }
          end

          it 'applies signingName and signingRegion' do
            sign_and_capture
            expect(headers['Authorization']).to include('/eu-west-1/s3-outposts/aws4_request')
          end
        end

        context 'with a signingRegionSet' do
          let(:signer_properties) { { 'signingRegionSet' => ['*'] } }

          it 'ignores the region set' do
            sign_and_capture
            expect(headers['Authorization']).to include('/us-west-2/s3/aws4_request')
            expect(headers['X-Amz-Region-Set']).to be_nil
          end
        end

        context 'with a credentialsProvider property' do
          let(:override) { Aws::StaticCredentialsProvider.new(access_key_id: 'other', secret_access_key: 's') }
          let(:signer_properties) { { 'credentialsProvider' => override } }

          it 'signs with the overriding provider' do
            sign_and_capture
            expect(headers['Authorization']).to include('Credential=other/')
          end
        end
      end

      describe '#sign_request with SigV4a' do
        let(:signer_options) { super().merge(signing_algorithm: 'sigv4a') }
        let(:scheme_id) { 'aws.auth#sigv4a' }
        let(:signer_properties) do
          { 'signingName' => 'events', 'signingRegionSet' => %w[us-east-1 us-west-2] }
        end

        it 'reports the sigv4a signing algorithm' do
          expect(subject.signing_algorithm).to eq('sigv4a')
        end

        it 'produces an ECDSA authorization header for the region set' do
          signature = sign_and_capture

          expect(headers['Authorization']).to start_with('AWS4-ECDSA-P256-SHA256 ')
          expect(headers['Authorization']).to match(%r{Credential=akid/\d{8}/events/aws4_request,})
          expect(headers['Authorization']).to include('x-amz-region-set')
          expect(headers['X-Amz-Region-Set']).to eq('us-east-1,us-west-2')
          expect(signature.string_to_sign).to start_with("AWS4-ECDSA-P256-SHA256\n")
          expect(verify_ecdsa(signature)).to be(true)
        end

        it 'does not verify with different credentials' do
          signature = sign_and_capture
          expect(verify_ecdsa(signature, secret_access_key: 'wrong')).to be(false)
        end

        context 'with a wildcard region set' do
          let(:signer_properties) { { 'signingRegionSet' => ['*'] } }

          it 'signs for every region' do
            sign_and_capture
            expect(headers['X-Amz-Region-Set']).to eq('*')
            expect(headers['Authorization']).to match(%r{Credential=akid/\d{8}/s3/aws4_request,})
          end
        end

        context 'without a region set' do
          let(:signer_properties) { {} }

          it 'falls back to the configured region' do
            sign_and_capture
            expect(headers['X-Amz-Region-Set']).to eq('us-west-2')
          end
        end

        context 'with an empty region set' do
          let(:signer_properties) { { 'signingRegionSet' => [], 'signingRegion' => 'eu-west-1' } }

          it 'falls back to the signing region' do
            sign_and_capture
            expect(headers['X-Amz-Region-Set']).to eq('eu-west-1')
          end
        end

        context 'with a credentialsProvider property' do
          let(:override) { Aws::StaticCredentialsProvider.new(access_key_id: 'other', secret_access_key: 's') }
          let(:signer_properties) { { 'signingRegionSet' => ['*'], 'credentialsProvider' => override } }

          it 'derives the ECDSA key from the overriding credentials' do
            signature = sign_and_capture
            expect(headers['Authorization']).to include('Credential=other/')
            expect(verify_ecdsa(signature, access_key_id: 'other', secret_access_key: 's')).to be(true)
          end
        end

        it 'replaces previous signing headers when signing a retry' do
          sign_and_capture
          first_authorization = headers['Authorization']
          headers['X-Amz-Region-Set'] = 'stale'

          allow(Time).to receive(:now).and_return(Time.now + 60)
          signature = sign_and_capture

          expect(headers['Authorization']).not_to eq(first_authorization)
          expect(headers['X-Amz-Region-Set']).to eq('us-east-1,us-west-2')
          expect(signature.canonical_request).not_to include('stale')
          expect(verify_ecdsa(signature)).to be(true)
        end
      end

      it 'removes a stale x-amz-region-set header when re-signing with SigV4' do
        headers['x-amz-region-set'] = '*'
        sign_and_capture
        expect(headers['X-Amz-Region-Set']).to be_nil
        expect(headers['Authorization']).not_to include('x-amz-region-set')
      end

      describe 'path encoding properties' do
        let(:endpoint) { 'https://example.com/a%20b/../c' }

        it 'double-encodes and normalizes the path by default' do
          signature = sign_and_capture
          expect(signature.canonical_request.lines[1]).to eq("/c\n")
        end

        context 'when disableDoubleEncoding is true' do
          let(:endpoint) { 'https://example.com/a%20b' }
          let(:signer_properties) { { 'disableDoubleEncoding' => true } }

          it 'does not escape the path again' do
            signature = sign_and_capture
            expect(signature.canonical_request.lines[1]).to eq("/a%20b\n")
          end
        end

        context 'when disableDoubleEncoding is false' do
          let(:endpoint) { 'https://example.com/a%20b' }
          let(:signer_properties) { { 'disableDoubleEncoding' => false } }

          it 'escapes the path' do
            signature = sign_and_capture
            expect(signature.canonical_request.lines[1]).to eq("/a%2520b\n")
          end
        end

        context 'when disableNormalizePath is true' do
          let(:signer_properties) { { 'disableNormalizePath' => true, 'disableDoubleEncoding' => true } }

          it 'signs the path as given' do
            signature = sign_and_capture
            expect(signature.canonical_request.lines[1]).to eq("/a%20b/../c\n")
          end
        end

        context 'with SigV4a' do
          let(:signer_options) { super().merge(signing_algorithm: 'sigv4a') }
          let(:scheme_id) { 'aws.auth#sigv4a' }
          let(:endpoint) { 'https://example.com/a%20b' }
          let(:signer_properties) { { 'signingRegionSet' => ['*'], 'disableDoubleEncoding' => true } }

          it 'applies disableDoubleEncoding' do
            signature = sign_and_capture
            expect(signature.canonical_request.lines[1]).to eq("/a%20b\n")
            expect(verify_ecdsa(signature)).to be(true)
          end
        end
      end

      describe '#presign_url' do
        it 'forwards a positional options hash' do
          expected = signer.presign_url(request_options)
          expect(subject.presign_url(request_options).url).to eq(expected.url)
        end

        it 'forwards keyword options' do
          expected = signer.presign_url(**request_options)
          expect(subject.presign_url(**request_options).url).to eq(expected.url)
        end

        it 'forwards signing region and service overrides' do
          options = request_options.merge(service: 'sts', region: 'us-east-1')
          expected = signer.presign_url(**options)
          expect(subject.presign_url(**options).url).to eq(expected.url)
        end

        it 'applies signer properties' do
          options = request_options.merge(signer_properties: { 'signingName' => 'sts', 'signingRegion' => 'eu-west-1' })
          url = subject.presign_url(**options).url
          expect(CGI.unescape(URI(url).query)).to include('/eu-west-1/sts/aws4_request')
        end

        it 'prefers explicit options over signer properties' do
          options = request_options.merge(
            region: 'us-east-1',
            signer_properties: { 'signingRegion' => 'eu-west-1' }
          )
          expect(CGI.unescape(URI(subject.presign_url(**options).url).query)).to include('/us-east-1/s3/aws4_request')
        end

        context 'with explicit credentials' do
          def credential_param(options)
            CGI.parse(URI(subject.presign_url(**options).url).query)['X-Amz-Credential'].first
          end

          let(:provider_credentials) do
            Aws::SigV4::StaticCredentialsProvider.new(access_key_id: 'provider-akid', secret_access_key: 'secret')
          end

          it 'uses :credentials over the default credentials provider' do
            credentials = Aws::SigV4::Credentials.new(access_key_id: 'explicit-akid', secret_access_key: 'secret')
            expect(credential_param(request_options.merge(credentials: credentials))).to start_with('explicit-akid/')
          end

          it 'uses :access_key_id over the default credentials provider' do
            options = request_options.merge(access_key_id: 'explicit-akid', secret_access_key: 'secret')
            expect(credential_param(options)).to start_with('explicit-akid/')
          end

          it 'uses a credentialsProvider signer property without explicit credentials' do
            options = request_options.merge(signer_properties: { 'credentialsProvider' => provider_credentials })
            expect(credential_param(options)).to start_with('provider-akid/')
          end
        end

        context 'with SigV4a' do
          let(:signer_options) { super().merge(signing_algorithm: 'sigv4a') }

          it 'presigns with ECDSA and the region set' do
            options = request_options.merge(signer_properties: { 'signingRegionSet' => %w[us-east-1 us-west-2] })
            params = CGI.parse(URI(subject.presign_url(**options).url).query)

            expect(params['X-Amz-Algorithm']).to eq(['AWS4-ECDSA-P256-SHA256'])
            expect(params['X-Amz-Region-Set']).to eq(['us-east-1,us-west-2'])
            expect(params['X-Amz-Credential'].first).to match(%r{\Aakid/\d{8}/s3/aws4_request\z})
            expect(params['X-Amz-Signature'].first).to match(/\A\h+\z/)
          end
        end
      end
    end
  end
end
