# frozen_string_literal: true

require_relative '../../spec_helper'

module Aws
  module Core
    module Plugins
      # End-to-end coverage of endpoint-selected SigV4a signing through a generated client.
      describe SigV4 do
        def endpoint_rule_set(auth_schemes)
          {
            'version' => '1.0',
            'parameters' => {
              'Region' => {
                'builtIn' => 'AWS::Region', 'required' => false, 'type' => 'string',
                'documentation' => 'The region.'
              }
            },
            'rules' => [
              {
                'type' => 'endpoint',
                'conditions' => [],
                'endpoint' => {
                  'url' => 'https://sample.example.com',
                  'properties' => { 'authSchemes' => auth_schemes },
                  'headers' => {}
                }
              }
            ]
          }
        end

        let(:auth_schemes) do
          [
            { 'name' => 'sigv4a', 'signingName' => 'sample-a', 'signingRegionSet' => ['*'] },
            { 'name' => 'sigv4', 'signingName' => 'sample', 'signingRegion' => 'us-west-2' }
          ]
        end

        let(:service_traits) do
          {
            'aws.protocols#awsJson1_0' => {},
            'aws.api#service' => { 'sdkId' => 'Sample' },
            'aws.auth#sigv4' => { 'name' => 'sample' },
            'aws.auth#sigv4a' => { 'name' => 'sample' },
            'smithy.rules#endpointRuleSet' => endpoint_rule_set(auth_schemes)
          }
        end

        let(:sample_client) do
          shapes = ClientHelper.sample_shapes
          shapes['smithy.ruby.tests#SampleClient']['traits'] = service_traits
          ClientHelper.sample_client(shapes: shapes)
        end

        let(:client_options) do
          { region: 'us-west-2', access_key_id: 'akid', secret_access_key: 'secret' }
        end

        let(:client) { sample_client.const_get(:Client).new(**client_options) }

        let(:requests) { [] }
        let(:responses) { [{ status: 200, body: '{}' }] }

        before do
          allow(Kernel).to receive(:sleep)
          remaining = responses.dup
          stub_request(:post, 'https://sample.example.com/').to_return do |request|
            requests << request
            response = remaining.size > 1 ? remaining.shift : remaining.first
            response.merge(headers: { 'Content-Type' => 'application/x-amz-json-1.0' })
          end
        end

        def verify_ecdsa(request)
          key = Aws::SigV4::AsymmetricCredentials.derive_asymmetric_key('akid', 'secret')
          authorization = request.headers['Authorization']
          signed_headers = authorization[/SignedHeaders=([^,]+)/, 1].split(';')
          signature = authorization[/Signature=(\h+)/, 1]
          uri = URI(request.uri.to_s)
          canonical_headers = signed_headers.map { |h| "#{h}:#{request.headers.find { |k, _| k.downcase == h }.last}" }
          canonical_request = [
            request.method.to_s.upcase,
            uri.path.empty? ? '/' : uri.path,
            uri.query.to_s,
            "#{canonical_headers.join("\n")}\n",
            signed_headers.join(';'),
            request.headers['X-Amz-Content-Sha256']
          ].join("\n")
          credential_scope = authorization[%r{Credential=akid/([^,]+)}, 1]
          string_to_sign = [
            'AWS4-ECDSA-P256-SHA256',
            request.headers['X-Amz-Date'],
            credential_scope,
            OpenSSL::Digest::SHA256.hexdigest(canonical_request)
          ].join("\n")
          key[:ec].dsa_verify_asn1(OpenSSL::Digest::SHA256.digest(string_to_sign), [signature].pack('H*'))
        end

        it 'registers the SigV4a auth scheme with a SigV4a signer' do
          scheme = client.config.auth_schemes['aws.auth#sigv4a']
          expect(scheme.scheme_id).to eq('aws.auth#sigv4a')
          expect(scheme.signer.signing_algorithm).to eq('sigv4a')
          expect(scheme.identity_provider).to be(client.config.credentials_provider)
          expect(client.config.auth_schemes['aws.auth#sigv4'].signer.signing_algorithm).to eq('sigv4')
        end

        it 'signs endpoint-selected SigV4a requests with ECDSA and the region set' do
          resp = client.operation

          expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4a')
          request = requests.first
          expect(request.headers['Authorization']).to start_with('AWS4-ECDSA-P256-SHA256 ')
          expect(request.headers['Authorization']).to match(%r{Credential=akid/\d{8}/sample-a/aws4_request,})
          expect(request.headers['Authorization']).to include('x-amz-region-set')
          expect(request.headers['X-Amz-Region-Set']).to eq('*')
          expect(verify_ecdsa(request)).to be(true)
        end

        it 'tracks the SIGV4A_SIGNING user agent metric' do
          resp = client.operation
          expect_metrics_from_user_agent_header(resp, ['S'])
        end

        context 'with a regional region set' do
          let(:auth_schemes) do
            [{ 'name' => 'sigv4a', 'signingName' => 'sample', 'signingRegionSet' => %w[us-east-1 us-west-2] }]
          end

          it 'sends the comma separated region set' do
            client.operation
            expect(requests.first.headers['X-Amz-Region-Set']).to eq('us-east-1,us-west-2')
            expect(verify_ecdsa(requests.first)).to be(true)
          end
        end

        context 'when the client prefers SigV4' do
          let(:client_options) { super().merge(auth_scheme_preference: ['aws.auth#sigv4']) }

          it 'signs with SigV4 using the endpoint signing region' do
            resp = client.operation
            expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4')
            request = requests.first
            expect(request.headers['Authorization']).to include('AWS4-HMAC-SHA256 ')
            expect(request.headers['Authorization']).to include('/us-west-2/sample/aws4_request')
            expect(request.headers['X-Amz-Region-Set']).to be_nil
          end
        end

        context 'when the endpoint selects SigV4 only' do
          let(:auth_schemes) { [{ 'name' => 'sigv4', 'signingName' => 'sample', 'signingRegion' => 'eu-west-1' }] }

          it 'does not track the SIGV4A_SIGNING metric' do
            resp = client.operation
            expect(resp.context.auth.scheme_id).to eq('aws.auth#sigv4')
            expect(resp.context.http_request.headers['User-Agent']).not_to match(%r{ m/[^ ]*\bS\b})
          end
        end

        context 'when a request is retried' do
          let(:responses) { [{ status: 500, body: '{}' }, { status: 200, body: '{}' }] }

          it 're-signs each attempt with SigV4a' do
            client.operation

            expect(requests.size).to eq(2)
            requests.each do |request|
              expect(request.headers['Authorization']).to start_with('AWS4-ECDSA-P256-SHA256 ')
              expect(request.headers['X-Amz-Region-Set']).to eq('*')
              expect(verify_ecdsa(request)).to be(true)
            end
            expect(requests.last.headers['Authorization']).not_to eq(requests.first.headers['Authorization'])
          end
        end

        context 'with a custom credentials provider' do
          let(:provider) { Aws::StaticCredentialsProvider.new(access_key_id: 'akid', secret_access_key: 'secret') }
          let(:client_options) { { region: 'us-west-2', credentials_provider: provider } }

          it 'signs SigV4a requests with the configured provider' do
            client.operation
            expect(requests.first.headers['Authorization']).to include('Credential=akid/')
            expect(verify_ecdsa(requests.first)).to be(true)
          end
        end
      end
    end
  end
end
