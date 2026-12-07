# frozen_string_literal: true

require_relative 'spec_helper'
require 'aws-sdk-glacier/tree_hash'
require 'stringio'
require 'timeout'

module Aws
  module Glacier
    describe TreeHash do
      let(:empty_sha256) do
        'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
      end

      def sha256(data)
        OpenSSL::Digest.new('sha256').digest(data)
      end

      def digest_within_timeout(tree_hash)
        Timeout.timeout(5) { tree_hash.digest }
      end

      describe '#digest' do
        context 'with no hashes' do
          it 'returns the SHA-256 of empty data for a new tree hash' do
            expect(digest_within_timeout(TreeHash.new)).to eq(empty_sha256)
          end

          it 'returns the SHA-256 of empty data for an empty input' do
            file = StringIO.new('')
            tree_hash = TreeHash.new
            tree_hash.update(file.read(1024 * 1024)) until file.eof?
            expect(digest_within_timeout(tree_hash)).to eq(empty_sha256)
          end

          it 'returns the SHA-256 of empty data for an empty hash list' do
            expect(digest_within_timeout(TreeHash.new([]))).to eq(empty_sha256)
          end

          it 'returns the SHA-256 of empty data when hashes is set to []' do
            tree_hash = TreeHash.new
            tree_hash.update('abc')
            tree_hash.hashes = []
            expect(digest_within_timeout(tree_hash)).to eq(empty_sha256)
          end

          it 'matches the digest of a single empty chunk' do
            tree_hash = TreeHash.new
            tree_hash.update('')
            expect(digest_within_timeout(TreeHash.new)).to eq(tree_hash.digest)
          end
        end

        context 'with hashes' do
          it 'returns the SHA-256 of a single chunk' do
            tree_hash = TreeHash.new
            tree_hash.update('abc')
            expect(tree_hash.digest).to eq(sha256('abc').unpack1('H*'))
          end

          it 'combines chunk hashes as a tree' do
            chunks = %w[a b c].map { |c| c * 1024 * 1024 }
            tree_hash = TreeHash.new
            chunks.each { |c| tree_hash.update(c) }
            h1, h2, h3 = chunks.map { |c| sha256(c) }
            expected = sha256(sha256(h1 + h2) + h3).unpack1('H*')
            expect(tree_hash.digest).to eq(expected)
          end

          it 'gives the same digest when hashes are rejoined' do
            chunks = %w[a b c d].map { |c| c * 1024 * 1024 }
            whole = TreeHash.new
            chunks.each { |c| whole.update(c) }
            first = TreeHash.new
            chunks[0, 2].each { |c| first.update(c) }
            second = TreeHash.new
            chunks[2, 2].each { |c| second.update(c) }
            joined = TreeHash.new([first, second].map(&:hashes).flatten)
            expect(joined.digest).to eq(whole.digest)
          end
        end
      end
    end
  end
end
