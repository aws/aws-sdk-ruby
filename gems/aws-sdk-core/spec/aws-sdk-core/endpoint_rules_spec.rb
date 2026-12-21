# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module Core
    describe EndpointRules do
      describe '.is_virtual_hostable_s3_bucket?' do
        it 'accepts lowercase bucket names of 3 to 63 characters' do
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('abc')).to be(true)
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('my-bucket-1')).to be(true)
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('a' * 63)).to be(true)
        end

        it 'rejects empty, too short, too long, uppercase and underscore names' do
          ['', 'ab', 'a' * 64, 'MyBucket', 'my_bucket', 'my bucket'].each do |name|
            expect(EndpointRules.is_virtual_hostable_s3_bucket?(name)).to be(false)
          end
        end

        it 'rejects names that start or end with a hyphen' do
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('-bucket')).to be(false)
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('bucket-')).to be(false)
        end

        it 'rejects names with dots unless sub domains are allowed' do
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('abc.def')).to be(false)
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('abc.def', true)).to be(true)
        end

        it 'rejects IP addresses' do
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('192.168.5.4')).to be(false)
          expect(EndpointRules.is_virtual_hostable_s3_bucket?('192.168.5.4', true)).to be(false)
        end
      end

      describe '.parse_arn' do
        let(:arn_str) { 'arn:aws:s3:us-west-2:12345678910:accesspoint:foo/bar' }

        it 'reads the ARN fields by string key' do
          arn = EndpointRules.parse_arn(arn_str)

          expect(arn['partition']).to eq('aws')
          expect(arn['service']).to eq('s3')
          expect(arn['region']).to eq('us-west-2')
          expect(arn['accountId']).to eq('12345678910')
        end

        it 'splits the resource on colons and slashes' do
          arn = EndpointRules.parse_arn(arn_str)

          expect(arn['resourceId']).to eq(%w[accesspoint foo bar])
        end

        it 'keeps empty segments of the resource' do
          arn = EndpointRules.parse_arn('arn:aws:s3:::bucket//key')

          expect(arn['region']).to eq('')
          expect(arn['resourceId']).to eq(['bucket', '', 'key'])
        end

        it 'returns nil for unknown keys' do
          expect(EndpointRules.parse_arn(arn_str)['unknown']).to be_nil
        end

        it 'returns nil when the string is not a valid ARN' do
          expect(EndpointRules.parse_arn('not-an-arn')).to be_nil
          expect(EndpointRules.parse_arn(nil)).to be_nil
        end
      end
    end
  end
end
