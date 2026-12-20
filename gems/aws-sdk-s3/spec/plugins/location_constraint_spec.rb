# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    module Plugins
      describe 'LocationConstraint' do
        let(:region) { 'us-west-2' }
        let(:convert_params) { true }

        let(:client) do
          Client.new(
            region: region,
            credentials: Credentials.new('akid', 'secret'),
            stub_responses: true,
            convert_params: convert_params
          )
        end

        def body_contents(response)
          response.context.http_request.body_contents.strip
        end

        def configuration_xml(location_constraint)
          <<~XML.gsub(/(^\s+|\n)/, '')
            <CreateBucketConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
              <LocationConstraint>#{location_constraint}</LocationConstraint>
            </CreateBucketConfiguration>
          XML
        end

        [true, false].each do |convert|
          context "with convert_params: #{convert}" do
            let(:convert_params) { convert }

            describe 'populating the location constraint' do
              it 'populates the location constraint for non-classic regions' do
                resp = client.create_bucket(bucket: 'aws-sdk')
                expect(body_contents(resp))
                  .to eq(configuration_xml('us-west-2'))
              end

              context 'in the classic region' do
                let(:region) { 'us-east-1' }

                it 'omits the location constraint' do
                  resp = client.create_bucket(bucket: 'aws-sdk')
                  expect(body_contents(resp)).to eq('')
                end
              end

              it 'does not override a location constraint given by the caller' do
                resp = client.create_bucket(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: { location_constraint: 'EU' }
                )
                expect(body_contents(resp)).to eq(configuration_xml('EU'))
              end

              it 'does not apply the location constraint when location is set' do
                resp = client.create_bucket(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: {
                    location: { type: 'AvailabilityZone', name: 'us-west-1a' }
                  }
                )
                expect(body_contents(resp))
                  .to eq(<<~XML.gsub(/(^\s+|\n)/, ''))
                    <CreateBucketConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
                      <Location><Type>AvailabilityZone</Type><Name>us-west-1a</Name></Location>
                    </CreateBucketConfiguration>
                  XML
              end
            end

            describe 'not modifying the params given by the caller' do
              it 'does not modify a params hash without a configuration' do
                params = { bucket: 'aws-sdk' }
                resp = client.create_bucket(params)
                expect(params).to eq(bucket: 'aws-sdk')
                expect(body_contents(resp))
                  .to eq(configuration_xml('us-west-2'))
              end

              it 'does not modify a nested configuration hash' do
                configuration = { tags: [{ key: 'k', value: 'v' }] }
                params = {
                  bucket: 'aws-sdk',
                  create_bucket_configuration: configuration
                }
                resp = client.create_bucket(params)
                expect(configuration).to eq(tags: [{ key: 'k', value: 'v' }])
                expect(params).to eq(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: { tags: [{ key: 'k', value: 'v' }] }
                )
                expect(body_contents(resp)).to include(
                  '<LocationConstraint>us-west-2</LocationConstraint>'
                )
              end

              it 'does not modify a configuration hash that already has a constraint' do
                configuration = { location_constraint: 'EU' }
                params = {
                  bucket: 'aws-sdk',
                  create_bucket_configuration: configuration
                }
                client.create_bucket(params)
                expect(configuration).to eq(location_constraint: 'EU')
                expect(params).to eq(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: { location_constraint: 'EU' }
                )
              end

              it 'does not modify params given to a built request' do
                params = { bucket: 'aws-sdk' }
                resp = client.build_request(:create_bucket, params).send_request
                expect(params).to eq(bucket: 'aws-sdk')
                expect(body_contents(resp))
                  .to eq(configuration_xml('us-west-2'))
              end

              it 'supports a frozen configuration hash' do
                resp = client.create_bucket(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: { tags: [] }.freeze
                )
                expect(body_contents(resp)).to include(
                  '<LocationConstraint>us-west-2</LocationConstraint>'
                )
              end

              it 'leaves params reusable for a follow-up operation' do
                params = { bucket: 'aws-sdk' }
                client.create_bucket(params)
                expect { client.head_bucket(params) }.not_to raise_error
                expect { client.wait_until(:bucket_exists, params) }
                  .not_to raise_error
              end

              # Struct params are not part of the RBS signature for
              # `#create_bucket`, so they are skipped by `rake rbs:test`.
              it 'does not modify a params struct', rbs_test: :skip do
                request = Types::CreateBucketRequest.new(bucket: 'aws-sdk')
                resp = client.create_bucket(request)
                expect(request.create_bucket_configuration).to be_nil
                expect(request.to_h).to eq(bucket: 'aws-sdk')
                expect(body_contents(resp))
                  .to eq(configuration_xml('us-west-2'))
              end

              it 'does not modify a nested configuration struct', rbs_test: :skip do
                configuration = Types::CreateBucketConfiguration.new(
                  tags: [{ key: 'k', value: 'v' }]
                )
                request = Types::CreateBucketRequest.new(
                  bucket: 'aws-sdk',
                  create_bucket_configuration: configuration
                )
                resp = client.create_bucket(request)
                expect(configuration.location_constraint).to be_nil
                expect(configuration.to_h).to eq(tags: [{ key: 'k', value: 'v' }])
                expect(request.create_bucket_configuration).to be(configuration)
                expect(body_contents(resp)).to include(
                  '<LocationConstraint>us-west-2</LocationConstraint>'
                )
              end
            end
          end
        end
      end
    end
  end
end
