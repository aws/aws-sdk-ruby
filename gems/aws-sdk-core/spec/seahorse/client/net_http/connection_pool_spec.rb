# frozen_string_literal: true

require_relative '../../../spec_helper'

module Seahorse
  module Client
    module NetHttp
      describe ConnectionPool do
        describe "#http_proxy_parts (private)" do
          it "with a regular URI" do
            http_proxy = URI.parse('http://proxy.com:8080')
            pool = described_class.new(:http_proxy => http_proxy)
            expect(pool.send(:http_proxy_parts)).to eq ["proxy.com", 8080, nil, nil]
          end

          it "with a URI with username and password" do
            http_proxy = URI.parse('http://username:password@proxy.com:8080')
            pool = described_class.new(:http_proxy => http_proxy)
            expect(pool.send(:http_proxy_parts)).to eq ["proxy.com", 8080, "username", "password"]
          end

          it "with a URI with username and password with special characters" do
            http_proxy = URI.parse('http://%3A%40%2Fusername:password%3A%40%2F@proxy.com:8080')
            pool = described_class.new(:http_proxy => http_proxy)
            expect(pool.send(:http_proxy_parts)).to eq ["proxy.com", 8080, ":@/username", "password:@/"]
          end
        end

        describe "#session_for with an https proxy" do
          let(:server) { TCPServer.new('127.0.0.1', 0) }
          let(:port) { server.addr[1] }

          after { server.close }

          ['http://example.test', 'https://example.test'].each do |endpoint|
            it "raises without connecting to the proxy for #{endpoint}" do
              pool = described_class.for(
                http_proxy: "https://user:secret@127.0.0.1:#{port}"
              )
              expect { pool.session_for(URI.parse(endpoint)) { |_session| } }
                .to raise_error(ArgumentError) { |e|
                  expect(e.message).not_to include('user')
                  expect(e.message).not_to include('secret')
                }
              expect(IO.select([server], nil, nil, 0.2)).to be_nil
            end
          end

          it "raises for an https proxy from the environment" do
            ENV['http_proxy'] = "https://user:secret@127.0.0.1:#{port}"
            pool = described_class.for({})
            expect { pool.session_for(URI.parse('http://example.test')) { |_session| } }
              .to raise_error(ArgumentError)
            expect(IO.select([server], nil, nil, 0.2)).to be_nil
          end

          it "still starts a session through an http proxy" do
            expect_any_instance_of(Net::HTTP).to receive(:start)
            pool = described_class.for(
              http_proxy: "http://user:secret@127.0.0.1:#{port}"
            )
            yielded = nil
            pool.session_for(URI.parse('http://example.test')) { |session| yielded = session }
            expect(yielded.proxy_address).to eq('127.0.0.1')
            expect(yielded.proxy_port).to eq(port)
          end
        end

        describe ".for" do
          it "returns the same connection pool" do
            first_pool = described_class.for(:http_wire_trace => true)
            second_pool = described_class.for(:http_wire_trace => true)
            expect(first_pool).to eq second_pool
          end
        end
      end
    end
  end
end
