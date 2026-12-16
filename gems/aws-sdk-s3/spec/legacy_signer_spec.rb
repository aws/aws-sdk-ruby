# frozen_string_literal: true

require_relative 'spec_helper'

module Aws
  module S3
    describe LegacySigner do
      describe '.sign' do
        it 'records the signing credentials so the retry layer can invalidate them' do
          context = Seahorse::Client::RequestContext.new(
            config: double('config', credentials: Aws::Credentials.new('akid', 'secret'), force_path_style: false),
            params: { bucket: 'bucket-name', key: 'key' }
          )
          context.http_request.endpoint = URI('https://bucket-name.s3.amazonaws.com/key')
          LegacySigner.sign(context)
          expect(context[:signing_credentials].access_key_id).to eq('akid')
        end
      end

      describe '#canonicalized_resource' do
        it 'does not truncate the key when prefixed with the bucket name' do
          creds = Aws::Credentials.new('akid', 'secret')
          params = { bucket: 'bucket-name', key: 'bucket-name/key' }
          force_path_style = false
          signer = LegacySigner.new(creds, params, force_path_style)
          resource = signer.canonicalized_resource(
            URI.parse('http://bucket-name.s3.amazonaws.com/bucket-name/key')
          )
          expect(resource).to eq('/bucket-name/bucket-name/key')
        end

        it 'does not stutter the bucket name when using path style' do
          creds = Aws::Credentials.new('akid', 'secret')
          params = { bucket: 'bucket-name', key: 'bucket-name/key' }
          force_path_style = true
          signer = LegacySigner.new(creds, params, force_path_style)
          resource = signer.canonicalized_resource(
            URI.parse('http://s3.amazonaws.com/bucket-name/bucket-name/key')
          )
          expect(resource).to eq('/bucket-name/bucket-name/key')
        end
      end
    end
  end
end
