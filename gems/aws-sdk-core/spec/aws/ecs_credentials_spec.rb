# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe ECSCredentials do
    before do
      allow_any_instance_of(ECSCredentials).to receive(:warn)
    end

    let(:path) { '/latest/credentials?id=foobarbaz' }

    context 'without ECS credential service present' do
      [
        Errno::EHOSTUNREACH,
        Errno::ECONNREFUSED,
        SocketError,
        Timeout::Error
      ].each do |error_class|
        it "raises MissingCredentialsError for #{error_class}" do
          stub_request(:get, "http://169.254.170.2#{path}").to_raise(error_class)
          expect { ECSCredentials.new(credential_path: path, backoff: 0, retries: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end
    end

    context 'with ECS credential service present' do
      before do
        ENV['AWS_CONTAINER_CREDENTIALS_RELATIVE_URI'] = path
      end

      let(:expiration) { Time.now.utc + 3600 }
      let(:expiration2) { expiration + 3600 }

      let(:resp) { <<~JSON.strip }
        {
          "RoleArn" : "arn:aws:iam::123456789012:role/BarFooRole",
          "AccessKeyId" : "akid",
          "SecretAccessKey" : "secret",
          "Token" : "session-token",
          "Expiration" : "#{expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      let(:resp2) { <<~JSON.strip }
        {
          "RoleArn" : "arn:aws:iam::123456789012:role/BarFooRole",
          "AccessKeyId" : "akid-2",
          "SecretAccessKey" : "secret-2",
          "Token" : "session-token-2",
          "Expiration" : "#{expiration2.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      before(:each) do
        stub_request(:get, "http://169.254.170.2#{path}")
          .to_return(status: 200, body: resp)
          .to_return(status: 200, body: resp2)
      end

      it 'populates credentials from the instance profile' do
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid')
        expect(c.credentials.secret_access_key).to eq('secret')
        expect(c.credentials.session_token).to eq('session-token')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      it 're-queries the metadata service when #refresh! is called' do
        c = ECSCredentials.new
        c.refresh!
        expect(c.credentials.access_key_id).to eq('akid-2')
        expect(c.credentials.secret_access_key).to eq('secret-2')
        expect(c.credentials.session_token).to eq('session-token-2')
        expect(c.expiration.to_s).to eq(expiration2.to_s)
      end

      it "ignores ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] if also set" do
        # is not stubbed and should not be used
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = 'https://amazon.com:1234/path'
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid')
        expect(c.credentials.secret_access_key).to eq('secret')
        expect(c.credentials.session_token).to eq('session-token')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      context 'auto refreshing' do
        # expire in 4 minutes
        let(:expiration) { Time.now.utc + 299 }

        it 'auto-refreshes within 5 minutes from expiration' do
          c = ECSCredentials.new
          expect(c.credentials.access_key_id).to eq('akid-2')
          expect(c.credentials.secret_access_key).to eq('secret-2')
          expect(c.credentials.session_token).to eq('session-token-2')
          expect(c.expiration.to_s).to eq(expiration2.to_s)
        end
      end

      context 'failure cases' do
        let(:resp) { '{}' }

        it 'given a response without credentials on the first fetch, raises MissingCredentialsError' do
          # The service responded but returned a JSON document without
          # credentials (error cases), so there is nothing to fall back on
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: resp)
          allow_any_instance_of(ECSCredentials).to receive(:warn)
          expect { ECSCredentials.new }
            .to raise_error(Errors::MissingCredentialsError, /returned no credentials/)
        end

        it 'given a response without credentials on refresh, keeps the cached credentials and backs off' do
          expiration = (Time.now.utc + 3600).strftime('%Y-%m-%dT%H:%M:%SZ')
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(
              { status: 200, body: %({"AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token",) +
                                   %("Expiration":"#{expiration}"}) },
              { status: 200, body: resp }
            )
          c = ECSCredentials.new
          expect(c.credentials.access_key_id).to eq('akid')

          allow(Time).to receive(:now).and_return(Time.now + 3570) # inside the mandatory window
          expect(c).to receive(:warn).with(/Credential refresh failed: .*returned no credentials/)
          expect(c.credentials.access_key_id).to eq('akid')
          expect(c.send(:rate_limited?)).to be(true)
        end

        it 'given a token file that cannot be read on refresh, keeps the cached credentials and backs off' do
          ENV['AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE'] = '/some/path/to/file'
          expiration = (Time.now.utc + 3600).strftime('%Y-%m-%dT%H:%M:%SZ')
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: %({"AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token",) +
                                          %("Expiration":"#{expiration}"}))
          allow(File).to receive(:read).with('/some/path/to/file')
                                       .and_invoke(->(*) { 'token' }, ->(*) { raise Errno::ENOENT })
          c = ECSCredentials.new
          expect(c.credentials.access_key_id).to eq('akid')

          allow(Time).to receive(:now).and_return(Time.now + 3570) # inside the mandatory window
          expect(c).to receive(:warn).with(/Credential refresh failed: .*the file doesn.t exist/)
          expect(c.credentials.access_key_id).to eq('akid')
        end

        it 'raises if credential path or endpoint is not set' do
          ENV['AWS_CONTAINER_CREDENTIALS_RELATIVE_URI'] = nil
          expect do
            ECSCredentials.new
          end.to raise_error(ArgumentError, /without a credential path/)
        end

        it 'raises MissingCredentialsError on non-200 response with error details' do
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 429, body: 'Rate limit exceeded')
          expect { ECSCredentials.new(backoff: 0, retries: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end

        it 'raises MissingCredentialsError on non-200 response without body' do
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 500, body: '')
          expect { ECSCredentials.new(backoff: 0, retries: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end

      context 'retries' do
        it 'defaults to 5' do
          allow_any_instance_of(ECSCredentials).to receive(:refresh)
          expect(ECSCredentials.new(backoff: 0).retries).to be(5)
        end

        it 'retries with exponential backoff' do
          expected_request =
            stub_request(:get, "http://169.254.170.2#{path}")
              .to_raise(Errno::ECONNREFUSED)
          expect(Kernel).to receive(:sleep).with(1)
          expect(Kernel).to receive(:sleep).with(2)
          expect(Kernel).to receive(:sleep).with(4)
          expect do
            ECSCredentials.new(
              backoff: ->(n) { Kernel.sleep(2**n) },
              retries: 3
            )
          end.to raise_error(Aws::Errors::MissingCredentialsError)
          assert_requested(expected_request, times: 4)
        end

        it 'retries if the first load fails' do
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: resp2)
          c = ECSCredentials.new(backoff: 0, retries: 0)
          expect(c.credentials.access_key_id).to eq('akid-2')
          expect(c.credentials.secret_access_key).to eq('secret-2')
          expect(c.credentials.session_token).to eq('session-token-2')
          expect(c.expiration.to_s).to eq(expiration2.to_s)
        end

        it 'retries if get profile response is invalid JSON' do
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: ' ')
            .to_return(status: 200, body: '')
            .to_return(status: 200, body: '{')
            .to_return(status: 200, body: resp2)
          c = ECSCredentials.new(backoff: 0, retries: 0)
          expect(c.credentials.access_key_id).to eq('akid-2')
          expect(c.credentials.secret_access_key).to eq('secret-2')
          expect(c.credentials.session_token).to eq('session-token-2')
          expect(c.expiration.to_s).to eq(expiration2.to_s)
        end

        it 'retries invalid JSON exactly 3 times, then raises MissingCredentialsError' do
          creds_request =
            stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: '')
            .to_return(status: 200, body: ' ')
            .to_return(status: 200, body: '{')
            .to_return(status: 200, body: ' ')
          expect do
            ECSCredentials.new(backoff: 0, retries: 0)
          end.to raise_error(Aws::Errors::MissingCredentialsError)
          assert_requested(creds_request, times: 4)
        end

        it 'raises MissingCredentialsError when the expiration time cannot be parsed' do
          stub_request(:get, "http://169.254.170.2#{path}")
            .to_return(status: 200, body: '{ "Expiration": "Expiration" }')
          expect do
            ECSCredentials.new(backoff: 0, retries: 0)
          end.to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end

      context 'validating token' do
        context 'AWS_CONTAINER_AUTHORIZATION_TOKEN' do
          before do
            ENV['AWS_CONTAINER_AUTHORIZATION_TOKEN'] = "bad\r\ntoken"
          end

          it 'validates the token for carriage return and newline' do
            expect do
              ECSCredentials.new(backoff: 0, retries: 0)
            end.to raise_error(ECSCredentials::InvalidTokenError)
          end
        end

        context 'AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE' do
          before do
            expect(File).to receive(:read).and_return("bad\r\ntoken")
            ENV['AWS_CONTAINER_AUTHORIZATION_TOKEN_FILE'] = '/some/path/to/file'
          end

          it 'validates the token for carriage return and newline' do
            expect do
              ECSCredentials.new(backoff: 0, retries: 0)
            end.to raise_error(ECSCredentials::InvalidTokenError)
          end
        end
      end
    end

    # This section is redundant with json runner tests, but keeping anyway
    context 'AWS_CONTAINER_CREDENTIALS_FULL_URI is set' do
      let(:full_uri) { 'https://amazon.com:1234/path' }
      let(:loopback_uri) { URI('http://localhost/path') }
      let(:loopback_ip) { URI('http://127.0.0.1/path') }
      let(:loopback_ipv6) { URI('http://[::1]/path') }
      let(:expiration) { Time.now.utc + 3600 }

      let(:resp) { <<~JSON.strip }
        {
          "RoleArn" : "arn:aws:iam::123456789012:role/BarFooRole",
          "AccessKeyId" : "akid-full",
          "SecretAccessKey" : "secret-full",
          "Token" : "session-token-full",
          "Expiration" : "#{expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      before(:each) do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = full_uri
        stub_request(:get, full_uri).to_return(status: 200, body: resp)
      end

      it 'raises for an http URI that is not a loopback' do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = 'http://amazon.com/path'
        expect(Resolv).to receive(:getaddresses).and_return(
          %w[205.251.242.103 52.94.236.248 54.239.28.85]
        )
        expect do
          ECSCredentials.new(backoff: 0, retries: 0)
        end.to raise_error(ArgumentError, /loopback/)
      end

      it 'raises for an http IP that is not a loopback' do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = 'http://205.251.242.103/path'
        expect do
          ECSCredentials.new(backoff: 0, retries: 0)
        end.to raise_error(ArgumentError, /loopback/)
      end

      it 'uses the full uri if https' do
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid-full')
        expect(c.credentials.secret_access_key).to eq('secret-full')
        expect(c.credentials.session_token).to eq('session-token-full')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      it 'uses an http URI if it is a loopback' do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = loopback_uri.to_s
        stub_request(:get, loopback_uri).to_return(status: 200, body: resp)
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid-full')
        expect(c.credentials.secret_access_key).to eq('secret-full')
        expect(c.credentials.session_token).to eq('session-token-full')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      it 'uses an http IP if it is a loopback' do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = loopback_ip.to_s
        stub_request(:get, loopback_ip).to_return(status: 200, body: resp)
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid-full')
        expect(c.credentials.secret_access_key).to eq('secret-full')
        expect(c.credentials.session_token).to eq('session-token-full')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      it 'uses an http IPv6 if it is a loopback' do
        ENV['AWS_CONTAINER_CREDENTIALS_FULL_URI'] = loopback_ipv6.to_s
        stub_request(:get, loopback_ipv6).to_return(status: 200, body: resp)
        c = ECSCredentials.new(backoff: 0, retries: 0)
        expect(c.credentials.access_key_id).to eq('akid-full')
        expect(c.credentials.secret_access_key).to eq('secret-full')
        expect(c.credentials.session_token).to eq('session-token-full')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end
    end

    context 'generalized HTTP endpoint: request' do
      file = File.expand_path('ecs_credentials_request.json', __dir__)
      test_cases = JSON.load_file(file)

      def setup_env(env)
        return unless env

        env.each do |k, v|
          ENV[k] = v
        end
      end

      def setup_token_file(token_file)
        return unless token_file

        if token_file['type'] == 'error'
          if token_file['errno'] == 'ENOENT'
            expect(File).to receive(:read).and_raise(Errno::ENOENT)
          end
        elsif token_file['type'] == 'success'
          expect(File).to receive(:read).and_return(token_file['content'])
        end
      end

      def setup_request(request)
        method = request['method'].downcase.to_sym
        uri = URI(request['uri'])
        headers = request['headers']

        resp = {
          body: '{"AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token",' \
                "\"Expiration\":\"#{(Time.now.utc + 3600).strftime('%Y-%m-%dT%H:%M:%SZ')}\"}",
          status: 200
        }
        if headers.empty?
          stub_request(method, uri).and_return(**resp)
        else
          stub_request(method, uri).with(headers: headers).and_return(**resp)
        end
      end

      test_cases.each do |test_case|
        it "test_case: #{test_case['description']}" do
          setup_env(test_case['env'])
          setup_token_file(test_case['token_file'])
          expect = test_case['expect']

          if expect['type'] == 'error'
            error = ArgumentError
            if expect['reason'].include?('failed to read authorization token')
              error = ECSCredentials::TokenFileReadError
            end
            expect { ECSCredentials.new }.to raise_error(error)
          elsif expect['type'] == 'success'
            setup_request(expect['request'])
            ECSCredentials.new
          end
        end
      end
    end

    context 'generalized HTTP endpoint: response' do
      before do
        ENV['AWS_CONTAINER_CREDENTIALS_RELATIVE_URI'] = path
      end

      file = File.expand_path('ecs_credentials_response.json', __dir__)
      test_cases = JSON.load_file(file)

      def setup_response(response)
        stub_request(:get, "http://169.254.170.2#{path}").to_return(
          status: response['status'],
          headers: response['headers'],
          body: response['body']
        )
      end

      def handle_expectation(_expect)
        # A refresh that fails on the initial fetch (no cached credentials to
        # fall back on) raises MissingCredentialsError.
        expect { ECSCredentials.new(backoff: 0, retries: 0) }
          .to raise_error(Aws::Errors::MissingCredentialsError)
      end

      test_cases.each do |test_case|
        it "test_case: #{test_case['description']}" do
          setup_response(test_case['response'])
          expect = test_case['expect']

          if expect['type'] == 'error'
            handle_expectation(expect)
          elsif expect['type'] == 'success'
            credentials = expect['credentials']
            # The fixture's expiration is a fixed timestamp, freeze the clock
            # before it so the response is not treated as stale.
            allow(Time).to receive(:now).and_return(Time.parse(credentials['expiration']) - 3600)
            c = ECSCredentials.new(backoff: 0, retries: 0)
            expect(c.credentials.access_key_id).to eq(credentials['access_key_id'])
            expect(c.credentials.secret_access_key).to eq(credentials['secret_access_key'])
            expect(c.credentials.session_token).to eq(credentials['session_token'])
            expect(c.expiration).to eq(Time.parse(credentials['expiration']))
          end
        end
      end
    end
  end
end
