# frozen_string_literal: true

require_relative '../spec_helper'

module Seahorse
  describe Util do
    describe '.host_label?' do
      it 'accepts a valid host label' do
        expect(Util.host_label?('us-east-1')).to be_truthy
      end

      it 'accepts a 63 character label' do
        expect(Util.host_label?('a' * 63)).to be_truthy
      end

      [
        "a\nus-east-1",
        "us-east-1\nb",
        "us-east-1\n",
        '-a',
        'a-',
        '',
        'a' * 64,
        'a.b'
      ].each do |label|
        it "rejects #{label.inspect}" do
          expect(Util.host_label?(label)).to be_falsy
        end
      end
    end
  end
end
