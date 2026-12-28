# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe ProxyValidation do
    describe '.validate_proxy_scheme!' do
      def net_http(*proxy_args)
        Net::HTTP.new('example.test', 80, *proxy_args)
      end

      it 'raises for an explicit https proxy' do
        proxy = URI.parse('https://user:secret@proxy.test:8443')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { ProxyValidation.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError, /proxy\.test:8443/)
      end

      it 'raises for an explicit https proxy with an uppercase scheme' do
        proxy = URI.parse('HTTPS://proxy.test:8443')
        http = net_http(proxy.host, proxy.port)
        expect { ProxyValidation.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError)
      end

      it 'does not include proxy credentials in the error message' do
        proxy = URI.parse('https://user:secret@proxy.test:8443')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { ProxyValidation.validate_proxy_scheme!(http, proxy) }
          .to raise_error(ArgumentError) { |e|
            expect(e.message).not_to include('user')
            expect(e.message).not_to include('secret')
          }
      end

      it 'allows an explicit http proxy' do
        proxy = URI.parse('http://user:secret@proxy.test:8080')
        http = net_http(proxy.host, proxy.port, proxy.user, proxy.password)
        expect { ProxyValidation.validate_proxy_scheme!(http, proxy) }.not_to raise_error
      end

      it 'allows no proxy' do
        expect { ProxyValidation.validate_proxy_scheme!(net_http) }.not_to raise_error
      end

      it 'raises for an https proxy from the environment' do
        ENV['http_proxy'] = 'https://user:secret@proxy.test:8443'
        expect { ProxyValidation.validate_proxy_scheme!(net_http) }
          .to raise_error(ArgumentError) { |e|
            expect(e.message).to include('proxy.test:8443')
            expect(e.message).not_to include('secret')
          }
      end

      it 'allows an http proxy from the environment' do
        ENV['http_proxy'] = 'http://proxy.test:8080'
        expect { ProxyValidation.validate_proxy_scheme!(net_http) }.not_to raise_error
      end

      it 'allows an https proxy from the environment excluded by no_proxy' do
        ENV['http_proxy'] = 'https://proxy.test:8443'
        ENV['no_proxy'] = 'example.test'
        expect { ProxyValidation.validate_proxy_scheme!(net_http) }.not_to raise_error
      end
    end
  end
end
