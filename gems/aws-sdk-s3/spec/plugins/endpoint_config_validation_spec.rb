# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    module Plugins
      describe 'EndpointConfigValidation' do
        let(:credentials) { Aws::Credentials.new('akid', 'secret') }
        let(:express_bucket) { 'mybkt--usw2-az1--x-s3' }
        let(:bad_region) { 'attacker.example#' }
        let(:query_endpoint) { 'https://minio.local/?a=1' }
        let(:newline_regions) do
          ["us-west-2\nevil.example#", "evil.example#\nus-west-2"]
        end

        def client(options = {})
          Aws::S3::Client.new(
            {
              stub_responses: true,
              credentials: credentials,
              region: 'us-west-2'
            }.merge(options)
          )
        end

        def capture_endpoint(client, operation)
          captured = {}
          client.stub_responses(operation, lambda { |ctx|
            captured[:endpoint] = ctx.http_request.endpoint
            {}
          })
          captured
        end

        def refuse_requests(client, *operations)
          operations.each do |operation|
            client.stub_responses(operation, lambda { |_ctx|
              raise 'request was sent'
            })
          end
        end

        context 'with an invalid region and an unparseable custom endpoint' do
          it 'raises before resolving an S3 Express endpoint' do
            c = client(
              region: bad_region,
              endpoint: query_endpoint,
              disable_s3_express_session_auth: true
            )
            refuse_requests(c, :put_object)
            expect do
              c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            end.to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises before creating an S3 Express session' do
            c = client(region: bad_region, endpoint: query_endpoint)
            refuse_requests(c, :create_session, :put_object)
            expect do
              c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            end.to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises for #list_directory_buckets' do
            c = client(region: bad_region, endpoint: query_endpoint)
            refuse_requests(c, :list_directory_buckets)
            expect { c.list_directory_buckets }
              .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises from the presigner' do
            c = client(
              region: bad_region,
              endpoint: query_endpoint,
              disable_s3_express_session_auth: true
            )
            presigner = Aws::S3::Presigner.new(client: c)
            expect do
              presigner.presigned_url(
                :get_object, bucket: express_bucket, key: 'k'
              )
            end.to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises from Bucket#url' do
            c = client(region: bad_region, endpoint: query_endpoint)
            bucket = Aws::S3::Bucket.new(express_bucket, client: c)
            expect { bucket.url }
              .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises with a custom endpoint provider' do
            provider = double('provider')
            expect(provider).not_to receive(:resolve_endpoint)
            c = client(
              region: bad_region,
              endpoint: query_endpoint,
              endpoint_provider: provider
            )
            expect { c.list_buckets }
              .to raise_error(Aws::Errors::InvalidRegionError)
          end

          it 'raises with a custom provider that delegates to the default rules' do
            inner = Aws::S3::EndpointProvider.new
            provider = double('provider')
            allow(provider).to receive(:resolve_endpoint) { |params| inner.resolve_endpoint(params) }
            c = client(
              region: bad_region,
              endpoint: query_endpoint,
              endpoint_provider: provider,
              disable_s3_express_session_auth: true
            )
            refuse_requests(c, :put_object)
            expect do
              c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            end.to raise_error(Aws::Errors::InvalidRegionError)
          end
        end

        context 'with a custom endpoint provider and a parseable custom endpoint' do
          # The provider decides where requests go; a region that is not a host
          # label must keep working, as it does without this plugin.
          it 'accepts a region that is not a host label' do
            endpoint = Aws::Endpoints::Endpoint.new(url: 'https://minio.local:9000')
            provider = double('provider', resolve_endpoint: endpoint)
            c = client(
              region: 'us_east_1',
              endpoint: 'https://minio.local:9000',
              endpoint_provider: provider
            )
            captured = capture_endpoint(c, :list_buckets)
            c.list_buckets
            expect(captured[:endpoint].host).to eq('minio.local')
          end
        end

        context 'with a region that contains a newline' do
          ['https://minio.local/?a=1', 'https://minio.local'].each do |endpoint|
            it "raises from #put_object with endpoint #{endpoint}" do
              newline_regions.each do |region|
                c = client(
                  region: region,
                  endpoint: endpoint,
                  disable_s3_express_session_auth: true
                )
                refuse_requests(c, :put_object)
                expect do
                  c.put_object(bucket: express_bucket, key: 'k', body: 'x')
                end.to raise_error(Aws::Errors::InvalidRegionError)
              end
            end
          end

          it 'raises from Bucket#url' do
            newline_regions.each do |region|
              c = client(region: region, endpoint: 'https://minio.local')
              bucket = Aws::S3::Bucket.new(express_bucket, client: c)
              expect { bucket.url }
                .to raise_error(Aws::Errors::InvalidRegionError)
            end
          end

          it 'raises from PresignedPost.new' do
            newline_regions.each do |region|
              expect do
                Aws::S3::PresignedPost.new(credentials, region, express_bucket)
              end.to raise_error(Aws::Errors::InvalidRegionError)
            end
          end
        end

        context 'with a valid region and an unparseable custom endpoint' do
          let(:c) do
            client(
              endpoint: query_endpoint,
              disable_s3_express_session_auth: true
            )
          end

          it 'raises for an S3 Express #put_object' do
            refuse_requests(c, :put_object)
            expect do
              c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            end.to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises for #list_directory_buckets' do
            refuse_requests(c, :list_directory_buckets)
            expect { c.list_directory_buckets }
              .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'raises for a general purpose #put_object' do
            refuse_requests(c, :put_object)
            expect do
              c.put_object(bucket: 'bucket', key: 'k', body: 'x')
            end.to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end

          it 'is not checked with a custom endpoint provider' do
            endpoint = Aws::Endpoints::Endpoint.new(url: 'https://minio.local/')
            provider = double('provider', resolve_endpoint: endpoint)
            c = client(endpoint: query_endpoint, endpoint_provider: provider)
            captured = capture_endpoint(c, :list_buckets)
            c.list_buckets
            expect(captured[:endpoint].host).to eq('minio.local')
          end

          it 'raises from Bucket#url with a custom endpoint provider' do
            provider = double('provider')
            c = client(endpoint: query_endpoint, endpoint_provider: provider)
            bucket = Aws::S3::Bucket.new(express_bucket, client: c)
            expect { bucket.url }
              .to raise_error(ArgumentError, /Custom endpoint .* was not a valid URI/)
          end
        end

        context 'with a valid configuration' do
          it 'uses a valid custom endpoint for S3 Express' do
            c = client(
              endpoint: 'https://minio.local',
              disable_s3_express_session_auth: true
            )
            captured = capture_endpoint(c, :put_object)
            c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            expect(captured[:endpoint].host)
              .to eq('mybkt--usw2-az1--x-s3.minio.local')
          end

          it 'uses the AWS endpoint for S3 Express without a custom endpoint' do
            c = client(disable_s3_express_session_auth: true)
            captured = capture_endpoint(c, :put_object)
            c.put_object(bucket: express_bucket, key: 'k', body: 'x')
            expect(captured[:endpoint].host).to eq(
              'mybkt--usw2-az1--x-s3.s3express-usw2-az1.us-west-2.amazonaws.com'
            )
          end

          # A parseable custom endpoint keeps the region out of the host, so
          # S3-compatible stores may use region names that are not host labels.
          ['us_east_1', 'eu-central-1.custom'].each do |region|
            it "accepts region #{region.inspect} with a valid custom endpoint" do
              # S3-compatible stores normally use path-style addressing; the
              # endpoint rules already reject such regions for virtual hosting.
              c = client(
                region: region,
                endpoint: 'https://minio.local:9000',
                force_path_style: true
              )
              captured = capture_endpoint(c, :put_object)
              c.put_object(bucket: 'bucket', key: 'k', body: 'x')
              expect(captured[:endpoint].host).to eq('minio.local')

              c = client(
                region: region,
                endpoint: 'https://minio.local:9000',
                disable_s3_express_session_auth: true
              )
              captured = capture_endpoint(c, :put_object)
              c.put_object(bucket: express_bucket, key: 'k', body: 'x')
              expect(captured[:endpoint].host)
                .to eq('mybkt--usw2-az1--x-s3.minio.local')
            end
          end

          ['http://127.0.0.1:9000', 'http://[::1]:9000'].each do |endpoint|
            it "sends requests to #{endpoint}" do
              c = client(endpoint: endpoint)
              captured = capture_endpoint(c, :put_object)
              c.put_object(bucket: 'bucket', key: 'k', body: 'x')
              expect(captured[:endpoint].port).to eq(9000)
              expect(captured[:endpoint].to_s).to start_with(endpoint)
            end
          end
        end

        describe 'PresignedPost' do
          it 'raises for an invalid bucket region' do
            expect do
              Aws::S3::PresignedPost.new(credentials, bad_region, express_bucket)
            end.to raise_error(Aws::Errors::InvalidRegionError)
          end
        end
      end
    end
  end
end
