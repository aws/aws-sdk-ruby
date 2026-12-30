# frozen_string_literal: true

require_relative '../../spec_helper'

module Aws
  module Plugins
    describe UserAgent do
      let(:client_class) { ApiHelper.sample_client }
      let(:client) { client_class.new(stub_responses: true) }

      def setup(given)
        metric_callable = nil
        caller = []
        config_frameworks = []

        given.keys.each do |key|
          case key
          when 'internal-traffic' then nil
          when 'os' then
            os_family = given['os']['family'].downcase
            version = given['os']['version']
            allow(RbConfig::CONFIG).to receive(:[])
              .with('host_os').and_return(os_family)
            allow(RbConfig::CONFIG).to receive(:[])
              .with('host_cpu').and_return('x86_64')
            allow(Gem::Platform).to receive(:local)
              .and_return(double(version: version))
          when 'language'
            name = given['language']['name']
            version = given['language']['version']
            stub_const('RUBY_ENGINE', name)
            stub_const('RUBY_ENGINE_VERSION', version)
          when 'environmentVariables'
            given['environmentVariables'].each { |k, v| ENV[k] = v }
          when 'sharedConfigFile'
            given['sharedConfigFile'].each do |k, v|
              allow_any_instance_of(Aws::SharedConfig)
                .to receive(k.to_sym).and_return(v)
            end
          when 'metric'
            stub_const(
              'Aws::Plugins::UserAgent::METRICS',
              { 'metric' => given['metric'] }
            )
            metric_callable = proc do |callable|
              Aws::Plugins::UserAgent.metric('metric') do
                callable.call
              end
            end
          when 'framework'
            version = given['framework']['version']
            version = '1.2.3' if version.empty?
            framework = given['framework']['name']
            config_frameworks << framework
            framework += "-#{version}" unless version.empty?
            caller << "gems/#{framework}/some_file.rb"
          end
        end

        [metric_callable, caller, config_frameworks]
      end

      def assert_header(expected, actual)
        if (exact_order = expected['containsInExactOrder'])
          begin
            actual_order = actual.split(' ')
            exact_order = exact_order.each
            actual_order.each do |a|
              # special case
              a = 'aws-sdk-{language}/{version}' if a.include?('aws-sdk-ruby3')
              a == exact_order.peek ? exact_order.next : next
            end
            raise 'Exhausted user agent metadata before expected order was met'
          rescue StopIteration
            # exact order has been met
          end
        end

        if (any_order = expected['containsInAnyOrder'])
          any_order.each do |e|
            expect(actual).to include(e)
          end
        end

        if (contains = expected['contains'])
          contains.each do |contain|
            expect(actual).to include(contain)
          end
        end
      end

      def stub_jit(name, enabled:)
        if enabled
          jit_module = double(enabled?: true)
          stub_const("RubyVM::#{name}", jit_module)
        else
          hide_const("RubyVM::#{name}")
        end
      end

      # Added tests manually instead of modifying cross-SDK test JSON since JIT info is specific to Ruby.
      context 'JIT metadata' do
        before do
          allow(RbConfig::CONFIG).to receive(:[]).with('host_os').and_return('linux')
          allow(RbConfig::CONFIG).to receive(:[]).with('host_cpu').and_return('x86_64')
          allow(Gem::Platform).to receive(:local).and_return(double(version: '1.0'))
        end

        def user_agent_for(client)
          resp = client.example_operation
          resp.context.http_request.headers['User-Agent']
        end

        it 'includes md/yjit when YJIT is enabled', skip: (RUBY_ENGINE != 'ruby') do
          stub_jit(:YJIT, enabled: true)
          stub_jit(:ZJIT, enabled: false)

          expect(user_agent_for(client)).to include('md/yjit')
          expect(user_agent_for(client)).not_to include('md/zjit')
        end

        it 'includes md/zjit when ZJIT is enabled', skip: (RUBY_ENGINE != 'ruby') do
          stub_jit(:YJIT, enabled: false)
          stub_jit(:ZJIT, enabled: true)

          expect(user_agent_for(client)).to include('md/zjit')
          expect(user_agent_for(client)).not_to include('md/yjit')
        end

        it 'includes neither when both are disabled' do
          stub_jit(:YJIT, enabled: false)
          stub_jit(:ZJIT, enabled: false)

          ua = user_agent_for(client)
          expect(ua).not_to include('md/yjit')
          expect(ua).not_to include('md/zjit')
        end

        it 'includes neither on non-CRuby engines' do
          stub_const('RUBY_ENGINE', 'jruby')
          stub_const('RUBY_ENGINE_VERSION', '9.4.0.0')
          stub_jit(:YJIT, enabled: false)
          stub_jit(:ZJIT, enabled: false)

          ua = user_agent_for(client)
          expect(ua).to include('lang/jruby#9.4.0.0')
          expect(ua).not_to include('md/yjit')
          expect(ua).not_to include('md/zjit')
        end
      end

      context 'framework metadata' do
        def user_agent_for(frameworks, caller_line)
          allow(Kernel).to receive(:caller).and_return([caller_line])
          client = client_class.new(
            stub_responses: true, user_agent_frameworks: frameworks
          )
          resp = client.example_operation
          resp.context.http_request.headers['User-Agent']
        end

        it 'adds a configured framework that is loaded' do
          ua = user_agent_for(
            ['aws-record'], '/x/gems/aws-record-2.0.0/lib/aws-record.rb:1'
          )
          expect(ua).to include('lib/aws-record#2.0.0')
        end

        it 'adds a framework whose name has a dot' do
          ua = user_agent_for(['a.c'], '/x/gems/a.c-1.2.3/lib/a.rb:1')
          expect(ua).to include('lib/a.c#1.2.3')
        end

        it 'does not add a different gem for a framework name with a dot' do
          ua = user_agent_for(['a.c'], '/x/gems/abc-1.2.3/lib/abc.rb:1')
          expect(ua).not_to include('lib/abc#1.2.3')
        end

        it 'sends the request when a framework name has a parenthesis' do
          ua = user_agent_for(['('], '/x/gems/abc-1.2.3/lib/abc.rb:1')
          expect(ua).not_to include('lib/')
        end

        it 'keeps a framework appended to the default for later requests' do
          allow(Kernel).to receive(:caller)
            .and_return(['/x/gems/aws-record-2.0.0/lib/aws-record.rb:1'])
          client.config.user_agent_frameworks << 'aws-record'
          resp = client.example_operation
          ua = resp.context.http_request.headers['User-Agent']
          expect(ua).to include('lib/aws-record#2.0.0')
        end

        it 'does not share the default between clients' do
          other = client_class.new(stub_responses: true)
          client.config.user_agent_frameworks << 'aws-record'
          expect(client.config.user_agent_frameworks).to eq(['aws-record'])
          expect(other.config.user_agent_frameworks).to eq([])
        end
      end

      context 'test runner' do
        tests = JSON.load_file(
          File.join(File.dirname(__FILE__), 'user_agent_tests.json')
        )

        tests.each_with_index do |test, index|
          it "passes test #{index + 1}: #{test['description']}" do
            given = test['given']
            expected_header = test['expectedRequestHeaders']['user-agent']
            metric_callable, caller, config_frameworks = setup(given)
            allow(Kernel).to receive(:caller).and_return(caller)
            client.config.user_agent_frameworks = config_frameworks

            callable1 = proc { client.example_operation }
            callable2 = callable1
            callable2 = proc { metric_callable.call(callable1) } if metric_callable
            resp = callable2.call

            actual_header = resp.context.http_request.headers['User-Agent']
            assert_header(expected_header, actual_header)
          end
        end
      end
    end
  end
end
