# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    describe Object do
      describe '#move_to' do
        let(:client) { Client.new(stub_responses: true) }
        let(:obj) { S3::Object.new('source-bucket', 'source-key', client: client) }

        it 'copies and then deletes the object' do
          expect(client).to receive(:copy_object).with({
            bucket: 'target-bucket',
            key: 'target-key',
            copy_source: 'source-bucket/source-key'
          }).and_call_original

          expect(client).to receive(:delete_object).with({
            bucket: 'source-bucket',
            key: 'source-key'
          }).and_call_original

          obj.move_to('target-bucket/target-key')
        end

        context 'when the target is the source object' do
          [
            ['a String', 'source-bucket/source-key'],
            ['a Hash', { bucket: 'source-bucket', key: 'source-key' }],
            ['a Hash with a version_id', { bucket: 'source-bucket', key: 'source-key', version_id: 'v1' }],
            ['an Object', S3::Object.new('source-bucket', 'source-key', stub_responses: true)]
          ].each do |description, target|
            it "raises ArgumentError for #{description} without calling S3" do
              expect(client).not_to receive(:copy_object)
              expect(client).not_to receive(:delete_object)

              expect { obj.move_to(target) }.to raise_error(ArgumentError, /onto itself/)
              expect(client.api_requests).to be_empty
            end
          end

          [
            { storage_class: 'STANDARD_IA' },
            { metadata_directive: 'REPLACE', metadata: { 'a' => 'b' } },
            { multipart_copy: true }
          ].each do |options|
            it "raises ArgumentError with #{options.keys.join(', ')}" do
              expect(client).not_to receive(:head_object)
              expect(client).not_to receive(:create_multipart_upload)
              expect(client).not_to receive(:copy_object)
              expect(client).not_to receive(:delete_object)

              expect { obj.move_to('source-bucket/source-key', options) }.to raise_error(ArgumentError, /onto itself/)
              expect(client.api_requests).to be_empty
            end
          end
        end

        context 'when the target differs only by key case or a trailing slash' do
          %w[source-bucket/Source-Key source-bucket/source-key/].each do |target|
            it "moves to #{target}" do
              expect(client).to receive(:copy_object).and_call_original
              expect(client).to receive(:delete_object).and_call_original

              obj.move_to(target)
            end
          end
        end

        it 'moves to the same key in another bucket' do
          expect(client).to receive(:copy_object).with(hash_including(bucket: 'other-bucket', key: 'source-key'))
                                                 .and_call_original
          expect(client).to receive(:delete_object).and_call_original

          obj.move_to(bucket: 'other-bucket', key: 'source-key')
        end

        it 'still raises the usual error for an unsupported target' do
          expect(client).not_to receive(:delete_object)

          expect { obj.move_to(123) }.to raise_error(ArgumentError, /expected target/)
        end
      end
    end

    describe ObjectSummary do
      describe '#move_to' do
        it 'raises ArgumentError when the target is the source object' do
          client = Client.new(stub_responses: true)
          expect(client).not_to receive(:copy_object)
          expect(client).not_to receive(:delete_object)

          summary = ObjectSummary.new('source-bucket', 'source-key', client: client)
          expect { summary.move_to('source-bucket/source-key') }.to raise_error(ArgumentError, /onto itself/)
          expect(client.api_requests).to be_empty
        end
      end
    end
  end
end
