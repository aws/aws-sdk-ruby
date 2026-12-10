# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module EventBridge
    describe Client do
      describe 'SigV4a signing' do
        let(:client) do
          Client.new(
            region: 'us-east-1',
            access_key_id: 'akid',
            secret_access_key: 'secret',
            stub_responses: true
          )
        end

        let(:entries) { [{ source: 'source', detail_type: 'type', detail: '{}' }] }

        let(:signatures) { [] }

        before do
          stub_const('ENV', {})
          inner = client.config.sigv4a_signer.instance_variable_get(:@signer)
          allow(inner).to receive(:sign_request).and_wrap_original do |method, **options|
            method.call(**options).tap { |signature| signatures << signature }
          end
        end

        def verify_ecdsa(signature)
          key = Aws::SigV4::AsymmetricCredentials.derive_asymmetric_key('akid', 'secret')
          digest = OpenSSL::Digest::SHA256.digest(signature.string_to_sign)
          key[:ec].dsa_verify_asn1(digest, [signature.signature].pack('H*'))
        end

        it 'signs global endpoint requests with SigV4a' do
          resp = client.put_events(entries: entries, endpoint_id: 'abc123.456def')

          expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4a')
          expect(resp.context.http_request.endpoint.host).to eq('abc123.456def.endpoint.events.amazonaws.com')
          headers = resp.context.http_request.headers
          expect(headers['Authorization']).to start_with('AWS4-ECDSA-P256-SHA256 ')
          expect(headers['Authorization']).to match(%r{Credential=akid/\d{8}/events/aws4_request,})
          expect(headers['Authorization']).to include('x-amz-region-set')
          expect(headers['X-Amz-Region-Set']).to eq('*')
          expect(signatures.size).to eq(1)
          expect(verify_ecdsa(signatures.first)).to be(true)
        end

        it 'signs regional requests with SigV4' do
          resp = client.put_events(entries: entries)

          expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4')
          headers = resp.context.http_request.headers
          expect(headers['Authorization']).to start_with('AWS4-HMAC-SHA256 ')
          expect(headers['Authorization']).to include('/us-east-1/events/aws4_request')
          expect(headers['X-Amz-Region-Set']).to be_nil
          expect(signatures).to be_empty
        end
      end
    end
  end
end
