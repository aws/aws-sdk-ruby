# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    describe Client do
      describe 'request URIs' do
        let(:options) do
          {
            region: 'us-west-2',
            access_key_id: 'akid',
            secret_access_key: 'secret',
            stub_responses: true
          }
        end

        let(:client) { Client.new(**options) }

        def url_for(client, operation, params)
          client.send(operation, params).context.http_request.endpoint.to_s
        end

        it 'does not repeat the bucket in the path for virtual-hosted buckets' do
          expect(url_for(client, :get_object, bucket: 'bucket', key: 'key'))
            .to eq('https://bucket.s3.us-west-2.amazonaws.com/key?x-id=GetObject')
        end

        it 'preserves greedy key labels' do
          expect(url_for(client, :get_object, bucket: 'bucket', key: 'a/b c'))
            .to eq('https://bucket.s3.us-west-2.amazonaws.com/a/b%20c?x-id=GetObject')
        end

        it 'uses the root path for bucket operations' do
          expect(url_for(client, :list_objects_v2, bucket: 'bucket'))
            .to eq('https://bucket.s3.us-west-2.amazonaws.com/?list-type=2')
          expect(url_for(client, :get_bucket_acl, bucket: 'bucket'))
            .to eq('https://bucket.s3.us-west-2.amazonaws.com/?acl')
        end

        it 'keeps the bucket in the path once when path style is forced' do
          client = Client.new(**options, s3_force_path_style: true)
          expect(url_for(client, :get_object, bucket: 'bucket', key: 'key'))
            .to eq('https://s3.us-west-2.amazonaws.com/bucket/key?x-id=GetObject')
        end

        it 'keeps the bucket in the path once for buckets that are not virtual hostable' do
          expect(url_for(client, :get_object, bucket: 'my.bucket', key: 'key'))
            .to eq('https://s3.us-west-2.amazonaws.com/my.bucket/key?x-id=GetObject')
        end

        it 'does not put access point ARNs in the path' do
          arn = 'arn:aws:s3:us-west-2:123456789012:accesspoint/myendpoint'
          expect(url_for(client, :get_object, bucket: arn, key: 'key'))
            .to eq('https://myendpoint-123456789012.s3-accesspoint.us-west-2.amazonaws.com/key?x-id=GetObject')
        end

        it 'does not put Multi-Region Access Point ARNs in the path' do
          arn = 'arn:aws:s3::123456789012:accesspoint/mfzwi23gnjvgw.mrap'
          expect(url_for(client, :get_object, bucket: arn, key: 'key'))
            .to eq('https://mfzwi23gnjvgw.mrap.accesspoint.s3-global.amazonaws.com/key?x-id=GetObject')
        end

        it 'uses the root path for operations without a bucket' do
          expect(url_for(client, :list_buckets, {}))
            .to eq('https://s3.us-west-2.amazonaws.com/?x-id=ListBuckets')
        end
      end
    end
  end
end
