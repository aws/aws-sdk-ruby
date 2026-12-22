# frozen_string_literal: true

require_relative '../../spec_helper'
require 'pathname'

module Aws
  module Log
    describe Formatter do
      # Instead of using Response.new, create an example client and set the
      # response to be a real one (with types) for sensitive param filtering
      let(:client) do
        ApiHelper.sample_client.new(stub_responses: true)
      end
      let(:response) { client.example_operation }

      def format(pattern, options = {})
        Formatter.new(pattern, options).format(response)
      end

      describe '#format' do
        it 'provides a :region replacement' do
          response.context.config.region = 'us-peccy-1'
          expect(format(':region')).to eq('us-peccy-1')
        end

        it 'provides a :client_class replacement' do
          response.context.client = String.new
          expect(format(':client_class')).to eq('String')
        end

        it 'provides a :operation replacement' do
          response.context.operation_name = 'operation-name'
          expect(format(':operation')).to eq('operation-name')
        end

        it 'provides a :request_params replacement' do
          file = Tempfile.create
          # This is not available on windows, see:
          # - https://docs.ruby-lang.org/en/3.4/Tempfile.html#class-Tempfile-label-Unlink+after+creation
          # - https://github.com/aws/aws-sdk-ruby/issues/3163
          File.unlink(file.path) unless RUBY_DESCRIPTION.match?(/mswin|ming|cygwin/)
          file.write('foo=bar')

          response.context.params = {
            foo: 'bar',
            attributes: {
              'color' => 'red',
              'size' => 'large'
            },
            config: {
              nested: true,
              path: Pathname.new(__FILE__),
              tmpfile: file,
              complex: double('obj', inspect: '"inspected"')
            },
            huge: '-' * 1000,
            list: ['one', 'two']
          }
          formatted = format('{:request_params}', max_string_size: 20)
          size = File.size(__FILE__)
          expect(formatted).to eq(<<-FORMATTED.strip)
{foo:"bar",attributes:{"color"=>"red","size"=>"large"},config:{nested:true,path:#<File:#{__FILE__.inspect} (#{size} bytes)>,tmpfile:#<File:#{file.path.inspect} (#{file.size} bytes)>,complex:"inspected"},huge:#<String "--------------------" ... (1000 bytes)>,list:["one","two"]}
          FORMATTED
        ensure
          file.close
        end

        it 'filters nested sensitive request parameters' do
          response.context.params = {
            nested: { sensitive_string: 'secret', string: 'visible' }
          }
          expect(format(':request_params')).to eq(
            'nested:{sensitive_string:"[FILTERED]",string:"visible"}'
          )
        end

        it 'filters String-keyed sensitive request parameters' do
          response.context.params = {
            'sensitive_string' => 'secret',
            nested: { 'sensitive_string' => 'secret', 'string' => 'visible' }
          }
          expect(format(':request_params')).to eq(
            '"sensitive_string"=>"[FILTERED]",' \
            ':nested=>{"sensitive_string"=>"[FILTERED]","string"=>"visible"}'
          )
        end

        it 'escapes a String key that follows a Symbol key' do
          response.context.params = {
            temperature: 1,
            "x\nFORGED\e[31m" => 'v'
          }
          formatted = format(':request_params')
          expect(formatted).to eq(
            'temperature:1,"x\\nFORGED\\e[31m"=>"v"'
          )
          expect(formatted).not_to include("\n")
          expect(formatted).not_to include("\e")
        end

        it 'escapes Symbol keys that are not plain identifiers' do
          response.context.params = { :"a\r\nb" => 1 }
          formatted = format(':request_params')
          expect(formatted).to eq('"a\\r\\nb":1')
          expect(formatted).not_to include("\n")
          expect(formatted).not_to include("\r")
        end

        it 'escapes unsafe keys in nested hashes and arrays' do
          response.context.params = {
            doc: { list: [{ ok: 1, :"a\nb" => 2, "c\e" => 3 }] }
          }
          formatted = format(':request_params')
          expect(formatted).to eq(
            'doc:{list:[{ok:1,"a\\nb":2,"c\\e"=>3}]}'
          )
          expect(formatted).not_to include("\n")
          expect(formatted).not_to include("\e")
        end

        it 'quotes and escapes File body paths' do
          path = "up/x\n[FORGED] delete_bucket\e[2K\" (0 bytes)>,acl:\"public-read"
          file = File.open(__FILE__)
          file.define_singleton_method(:path) { path }
          file.define_singleton_method(:size) { 2 }
          allow(File).to receive(:size).and_call_original
          allow(File).to receive(:size).with(path).and_return(2)
          response.context.params = { body: file }
          formatted = format(':request_params')
          expect(formatted).to eq(
            'body:#<File:"up/x\\n[FORGED] delete_bucket\\e[2K\\" (0 bytes)>,acl:\\"public-read" (2 bytes)>'
          )
          expect(formatted).not_to include("\n")
          expect(formatted).not_to include("\e")
        ensure
          file&.close
        end

        it 'quotes and escapes Pathname body paths' do
          path = Pathname.new("up/x\r\ny")
          allow(File).to receive(:size).with(path).and_return(2)
          response.context.params = { body: path }
          formatted = format(':request_params')
          expect(formatted).to eq('body:#<File:"up/x\\r\\ny" (2 bytes)>')
          expect(formatted).not_to include("\n")
        end

        it 'provides a :time replacement' do
          now = Time.now
          response.context[:logging_started_at] = now - 1.54321
          response.context[:logging_completed_at] = now
          expect(format(':time')).to eq('1.54321')
        end

        it 'provides a :retries replacement' do
          response.context.retries = 3
          expect(format(':retries')).to eq('3')
        end

        it 'provides a :http_request_endpoint replacement' do
          response.context.http_request.endpoint = 'http://foo.com:123/'
          expect(format(':http_request_endpoint')).to eq('http://foo.com:123/')
        end

        it 'provides a :http_request_scheme replacement' do
          response.context.http_request.endpoint = 'http://foo.com'
          expect(format(':http_request_scheme')).to eq('http')
          response.context.http_request.endpoint = 'https://foo.com'
          expect(format(':http_request_scheme')).to eq('https')
        end

        it 'provides a :http_request_host replacement' do
          response.context.http_request.endpoint = 'http://foo.com'
          expect(format(':http_request_host')).to eq('foo.com')
        end

        it 'provides a :http_request_port replacement' do
          response.context.http_request.endpoint = 'http://foo.com'
          expect(format(':http_request_port')).to eq('80')
          response.context.http_request.endpoint = 'https://foo.com'
          expect(format(':http_request_port')).to eq('443')
          response.context.http_request.endpoint = 'http://foo.com:123'
          expect(format(':http_request_port')).to eq('123')
        end

        it 'provides a :http_request_headers replacement' do
          req = response.context.http_request
          req.headers = { 'foo' => 'bar' }
          expect(format(':http_request_headers')).to eq(req.headers.inspect)
        end

        it 'provides a :http_request_body replacement' do
          response.context.http_request.body = StringIO.new('abc')
          expect(format(':http_request_body')).to eq('"abc"')
          response.context.http_request.body = '-' * 1024 * 1024
          formatted = format(':http_request_body', max_string_size: 5)
          expect(formatted).to eq("#<String \"-----\" ... (1048576 bytes)>")
        end

        it 'provides a :http_response_status_code replacement' do
          response.context.http_response.status_code = 200
          expect(format(':http_response_status_code')).to eq('200')
        end

        it 'provides a :http_response_headers replacement' do
          resp = response.context.http_response
          resp.headers['foo'] = 'bar'
          expect(format(':http_response_headers')).to include(resp.headers.inspect)
        end

        it 'provides a :http_response_body replacement' do
          response.context.http_response.body = StringIO.new('abc')
          expect(format(':http_response_body')).to eq('"abc"')
          response.context.http_response.body = '-' * 1024 * 1024
          formatted = format(':http_response_body', max_string_size: 5)
          expect(formatted).to eq("#<String \"-----\" ... (1048576 bytes)>")
          response.context.http_response.body = Seahorse::Client::BlockIO.new
          expect(format(':http_response_body')).to eq('')
        end

        it 'provides a :error_class replacement' do
          response.error = String.new
          expect(format(':error_class')).to eq('String')
        end

        it 'provides a :error_message replacement' do
          response.error = RuntimeError.new('foo')
          expect(format(':error_message')).to eq('foo')
        end

        it 'leaves placeholders intact that are not defined' do
          expect(format('abc :mno xyz')).to eq('abc :mno xyz')
        end

      end

      describe 'canned loggers' do

        before(:each) do
          now = Time.now
          response.context.client = String
          response.context.operation_name = 'operation_name'
          response.context.retries = 3
          response.context.params = { limit: 1 }
          response.error = RuntimeError.new('error-message')
          response.context.http_response.status_code = 200
          response.context[:logging_started_at] = now - 1.12345
          response.context[:logging_completed_at] = now
        end

        describe '.default' do

          it 'provides a basic logging format' do
            formatted = format(Formatter.default.pattern)
            expect(formatted).to eq(<<-EXAMPLE)
[Class 200 1.12345 3 retries] operation_name(limit:1) RuntimeError error-message
            EXAMPLE
          end

        end

        describe '.short' do

          it 'provides a basic logging format' do
            formatted = format(Formatter.short.pattern)
            expect(formatted).to eq(<<-EXAMPLE)
[Class 200 1.12345] operation_name RuntimeError
            EXAMPLE
          end

        end

        describe '.colored' do

          it 'provides a basic logging format' do
            formatted = format(Formatter.colored.pattern)
            expect(formatted).to eq(<<-EXAMPLE)
\e[1m\e[34m[Class 200 1.12345 3 retries]\e[0m\e[1m operation_name(limit:1) RuntimeError error-message\e[0m
            EXAMPLE
          end

        end
      end
    end
  end
end
