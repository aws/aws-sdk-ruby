# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    describe Client do
      describe 'SigV4a signing' do
        let(:client) do
          Client.new(
            region: 'us-west-2',
            access_key_id: 'akid',
            secret_access_key: 'secret',
            stub_responses: true
          )
        end

        let(:mrap_arn) { 'arn:aws:s3::123456789012:accesspoint/mfzwi23gnjvgw.mrap' }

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

        it 'signs Multi-Region Access Point requests with SigV4a' do
          resp = client.get_object(bucket: mrap_arn, key: 'key')

          expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4a')
          headers = resp.context.http_request.headers
          expect(resp.context.http_request.endpoint.host)
            .to eq('mfzwi23gnjvgw.mrap.accesspoint.s3-global.amazonaws.com')
          expect(headers['Authorization']).to start_with('AWS4-ECDSA-P256-SHA256 ')
          expect(headers['Authorization']).to match(%r{Credential=akid/\d{8}/s3/aws4_request,})
          expect(headers['X-Amz-Region-Set']).to eq('*')
          expect(signatures.size).to eq(1)
          expect(verify_ecdsa(signatures.first)).to be(true)
        end

        it 'does not double-encode the request path' do
          resp = client.get_object(bucket: mrap_arn, key: 'a b/c%d')

          canonical_path = signatures.first.canonical_request.lines[1].chomp
          expect(canonical_path).to eq(resp.context.http_request.endpoint.path)
          expect(canonical_path).to end_with('/a%20b/c%25d')
        end

        it 'signs regular bucket requests with SigV4' do
          resp = client.get_object(bucket: 'bucket', key: 'key')

          expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4')
          headers = resp.context.http_request.headers
          expect(headers['Authorization']).to start_with('AWS4-HMAC-SHA256 ')
          expect(headers['Authorization']).to include('/us-west-2/s3/aws4_request')
          expect(headers['X-Amz-Region-Set']).to be_nil
          expect(signatures).to be_empty
        end

        it 'rejects Multi-Region Access Points when disabled' do
          client = Client.new(
            region: 'us-west-2',
            access_key_id: 'akid',
            secret_access_key: 'secret',
            stub_responses: true,
            s3_disable_multiregion_access_points: true
          )
          expect { client.get_object(bucket: mrap_arn, key: 'key') }
            .to raise_error(ArgumentError, /Multi-Region Access Point ARNs are disabled/)
        end
      end
    end
  end
end
