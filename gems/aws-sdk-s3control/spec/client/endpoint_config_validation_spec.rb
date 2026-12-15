# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3Control
    describe Client do
      describe 'endpoint config validation' do
        let(:credentials) { Aws::Credentials.new('akid', 'secret') }
        let(:query_endpoint) { 'https://minio.local/?a=1' }

        def client(options = {})
          c = Client.new(
            {
              stub_responses: true,
              credentials: credentials,
              region: 'us-west-2'
            }.merge(options)
          )
          @captured = {}
          c.stub_responses(:list_access_points_for_directory_buckets, lambda { |ctx|
            @captured[:endpoint] = ctx.http_request.endpoint
            {}
          })
          c
        end

        def list(c)
          c.list_access_points_for_directory_buckets(account_id: '123456789012')
        end

        it 'raises for an invalid region with a custom endpoint' do
          c = client(region: 'attacker.example#', endpoint: query_endpoint)
          expect { list(c) }
            .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          expect(@captured).to be_empty
        end

        it 'raises for a region that contains a newline' do
          ["us-west-2\nevil.example#", "evil.example#\nus-west-2"].each do |region|
            [query_endpoint, 'https://minio.local'].each do |endpoint|
              c = client(region: region, endpoint: endpoint)
              expect { list(c) }.to raise_error(Aws::Errors::InvalidRegionError)
              expect(@captured).to be_empty
            end
          end
        end

        it 'raises for an unparseable custom endpoint' do
          c = client(endpoint: query_endpoint)
          expect { list(c) }
            .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          expect(@captured).to be_empty
        end

        it 'uses a valid custom endpoint' do
          c = client(endpoint: 'https://minio.local')
          list(c)
          expect(@captured[:endpoint].host).to end_with('minio.local')
        end

        it 'accepts a region that is not a host label with a valid custom endpoint' do
          c = client(region: 'eu-central-1.custom', endpoint: 'https://minio.local')
          list(c)
          expect(@captured[:endpoint].host).to end_with('minio.local')
        end

        it 'accepts a region that is not a host label with a custom provider and a valid custom endpoint' do
          endpoint = Aws::Endpoints::Endpoint.new(url: 'https://minio.local')
          provider = double('provider', resolve_endpoint: endpoint)
          c = client(region: 'us_east_1', endpoint: 'https://minio.local', endpoint_provider: provider)
          list(c)
          expect(@captured[:endpoint].host).to eq('minio.local')
        end

        it 'raises for an invalid region with a custom provider and an unparseable custom endpoint' do
          provider = double('provider')
          expect(provider).not_to receive(:resolve_endpoint)
          c = client(region: 'attacker.example#', endpoint: query_endpoint, endpoint_provider: provider)
          expect { list(c) }.to raise_error(Aws::Errors::InvalidRegionError)
          expect(@captured).to be_empty
        end

        it 'uses the AWS endpoint without a custom endpoint' do
          c = client
          list(c)
          expect(@captured[:endpoint].host).to end_with('us-west-2.amazonaws.com')
        end
      end
    end
  end
end
