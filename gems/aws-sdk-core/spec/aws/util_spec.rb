# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe Util do
    describe '.serialize_epoch_seconds' do
      it 'returns an Integer for whole-second values' do
        result = Util.serialize_epoch_seconds(Time.at(123_456_789))
        expect(result).to eql(123_456_789)
      end

      it 'preserves millisecond precision for sub-second values' do
        result = Util.serialize_epoch_seconds(Time.at(1_700_000_000, 123_000))
        expect(result).to eq(1_700_000_000.123)
      end

      it 'truncates precision finer than milliseconds' do
        result = Util.serialize_epoch_seconds(Time.at(1_700_000_000, 123_456))
        expect(result).to eq(1_700_000_000.123)
      end
    end

    describe '.serialize_date_time' do
      it 'omits fractional seconds for whole-second values' do
        result = Util.serialize_date_time(Time.at(1_700_000_000))
        expect(result).to eq('2023-11-14T22:13:20Z')
      end

      it 'includes millisecond precision for sub-second values' do
        result = Util.serialize_date_time(Time.at(1_700_000_000, 123_000))
        expect(result).to eq('2023-11-14T22:13:20.123Z')
      end

      it 'truncates precision finer than milliseconds' do
        result = Util.serialize_date_time(Time.at(1_700_000_000, 123_456))
        expect(result).to eq('2023-11-14T22:13:20.123Z')
      end
    end

    describe '.deserialize_time' do
      let(:time) { Time.at(946_845_296.123) }

      it 'correctly parses when given value is nil' do
        expect(Util.deserialize_time(nil)).to be_nil
      end

      it 'correctly parses when given value is a numeric string' do
        value = time.to_f.to_s
        expect(Util.deserialize_time(value)).to eq(time.utc)
      end

      it 'correctly parses when given value is a string' do
        value = time.strftime '%Y-%m-%d %H:%M:%S.%N %z' # preserves frac secs
        expect(Util.deserialize_time(value)).to eq(time.utc)
      end
    end

    describe '.validate_proxy_scheme!' do
      def net_http(*proxy_args)
        Net::HTTP.new('example.test', 80, *proxy_args)
      end

      it 'raises for an explicit https proxy' do
        proxy = URI.parse('https://user:secret@proxy.test:8443')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { Util.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError, /proxy\.test:8443/)
      end

      it 'raises for an explicit https proxy with an uppercase scheme' do
        proxy = URI.parse('HTTPS://proxy.test:8443')
        http = net_http(proxy.host, proxy.port)
        expect { Util.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError)
      end

      it 'does not include proxy credentials in the error message' do
        proxy = URI.parse('https://user:secret@proxy.test:8443')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { Util.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError) { |e|
            expect(e.message).not_to include('user')
            expect(e.message).not_to include('secret')
          }
      end

      it 'allows an explicit http proxy' do
        proxy = URI.parse('http://user:secret@proxy.test:8080')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { Util.validate_proxy_scheme!(http, proxy) }.not_to raise_error
      end

      it 'allows no proxy' do
        expect { Util.validate_proxy_scheme!(net_http) }.not_to raise_error
      end

      it 'raises for an https proxy from the environment' do
        ENV['http_proxy'] = 'https://user:secret@proxy.test:8443'
        expect { Util.validate_proxy_scheme!(net_http) }
          .to raise_error(ArgumentError) { |e|
            expect(e.message).to include('proxy.test:8443')
            expect(e.message).not_to include('secret')
          }
      end

      it 'allows an http proxy from the environment' do
        ENV['http_proxy'] = 'http://proxy.test:8080'
        expect { Util.validate_proxy_scheme!(net_http) }.not_to raise_error
      end

      it 'allows an https proxy from the environment excluded by no_proxy' do
        ENV['http_proxy'] = 'https://proxy.test:8443'
        ENV['no_proxy'] = 'example.test'
        expect { Util.validate_proxy_scheme!(net_http) }.not_to raise_error
      end
    end
  end
end
