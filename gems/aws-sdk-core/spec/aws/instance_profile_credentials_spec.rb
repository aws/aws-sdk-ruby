# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe InstanceProfileCredentials do
    let(:path) { '/latest/meta-data/iam/security-credentials/' }
    let(:token_path) { '/latest/api/token' }
    let(:ipv4_endpoint) { 'http://169.254.169.254' }
    let(:ipv6_endpoint) { 'http://[fd00:ec2::254]' }
    let(:ipv4_endpoint_token_path) { ipv4_endpoint + token_path }
    let(:ipv4_endpoint_creds_path) { ipv4_endpoint + path }

    before do
      allow_any_instance_of(InstanceProfileCredentials).to receive(:warn)
    end

    describe 'endpoint mode resolution' do
      before do
        allow_any_instance_of(InstanceProfileCredentials).to receive(:refresh)
      end

      it 'mode is ipv4 by default' do
        subject = InstanceProfileCredentials.new
        expect(subject.endpoint).to eq ipv4_endpoint
      end

      it 'can be configured with shared config' do
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv6')
        subject = InstanceProfileCredentials.new
        expect(subject.endpoint).to eq ipv6_endpoint
      end

      it 'can be configured using env variable with precedence' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE'] = 'IPv4'
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv6')
        subject = InstanceProfileCredentials.new
        expect(subject.endpoint).to eq ipv4_endpoint
      end

      it 'can be configure through code with precedence' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE'] = 'IPv4'
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv4')
        subject = InstanceProfileCredentials.new(endpoint_mode: 'IPv6')
        expect(subject.endpoint).to eq ipv6_endpoint
      end

      it 'raises ArgumentError when endpoint mode is unexpected' do
        expect { InstanceProfileCredentials.new(endpoint_mode: 'IPv69') }.to raise_error(ArgumentError)
      end
    end

    describe 'endpoint resolution' do
      let(:endpoint) { 'http://123.123.123.123' }

      before do
        allow_any_instance_of(InstanceProfileCredentials).to receive(:refresh)
      end

      it 'can be configured with shared config' do
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint).and_return(endpoint)
        expect(subject.endpoint).to eq endpoint
      end

      it 'can be configured using env variable with precedence' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT'] = endpoint
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return(endpoint)
        expect(subject.endpoint).to eq endpoint
      end

      it 'can be configured through code with precedence' do
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint).and_return('bar-example.com')
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT'] = 'foo-example.com'
        subject = InstanceProfileCredentials.new(ip_address: endpoint)
        expect(subject.endpoint).to eq endpoint
      end

      it 'overrides endpoint mode configuration with ENV' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE'] = 'IPv4'
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv4')
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT'] = endpoint
        subject = InstanceProfileCredentials.new(endpoint_mode: 'IPv4')
        expect(subject.endpoint).to eq endpoint
      end

      it 'overrides endpoint mode configuration with shared config' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE'] = 'IPv4'
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv4')
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint).and_return(endpoint)
        subject = InstanceProfileCredentials.new(endpoint_mode: 'IPv4')
        expect(subject.endpoint).to eq endpoint
      end

      it 'overrides endpoint mode configuration with code' do
        ENV['AWS_EC2_METADATA_SERVICE_ENDPOINT_MODE'] = 'IPv4'
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_service_endpoint_mode).and_return('IPv4')
        subject = InstanceProfileCredentials.new(endpoint_mode: 'IPv4', endpoint: endpoint)
        expect(subject.endpoint).to eq endpoint
      end
    end

    describe 'endpoint configuration' do
      let(:ipv4_endpoint) { 'http://123.123.123.123:9001' }

      before do
        stub_request(:put, ipv4_endpoint_token_path)
          .to_return(status: 200, body: "my-token\n", headers: { 'x-aws-ec2-metadata-token-ttl-seconds' => '21600' })
        stub_request(:get, ipv4_endpoint_creds_path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(
            status: 200,
            body: %({"Code":"Success","AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token",) +
                  %("Expiration":"#{(Time.now.utc + 3600).strftime('%Y-%m-%dT%H:%M:%SZ')}"})
          )
      end

      it 'uses endpoint with a scheme and custom port' do
        InstanceProfileCredentials.new(endpoint: ipv4_endpoint, backoff: 0)
      end

      it 'uses endpoint without a scheme and a configured port' do
        uri = URI(ipv4_endpoint)
        InstanceProfileCredentials.new(endpoint: uri.hostname, port: uri.port, backoff: 0)
      end

      it 'still supports ip_address' do
        uri = URI(ipv4_endpoint)
        InstanceProfileCredentials.new(ip_address: uri.hostname, port: uri.port, backoff: 0)
      end

      it 'endpoint takes precedence over endpoint mode' do
        InstanceProfileCredentials.new(endpoint: ipv4_endpoint, endpoint_mode: 'IPv6', backoff: 0)
      end
    end

    describe 'disable imds v1 resolution' do
      let(:disable_imds_v1) { true }

      before do
        allow_any_instance_of(InstanceProfileCredentials).to receive(:refresh)
      end

      it 'can be configured with shared config' do
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_v1_disabled).and_return(disable_imds_v1.to_s)
        expect(subject.disable_imds_v1).to eq disable_imds_v1
      end

      it 'can be configured using env variable with precedence' do
        ENV['AWS_EC2_METADATA_V1_DISABLED'] = disable_imds_v1.to_s
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_v1_disabled).and_return('false')
        expect(subject.disable_imds_v1).to eq disable_imds_v1
      end

      it 'can be configured through code with precedence' do
        allow_any_instance_of(Aws::SharedConfig).to receive(:ec2_metadata_v1_disabled).and_return('false')
        ENV['AWS_EC2_METADATA_V1_DISABLED'] = 'false'
        subject = InstanceProfileCredentials.new(disable_imds_v1: disable_imds_v1)
        expect(subject.disable_imds_v1).to eq disable_imds_v1
      end
    end

    describe 'without instance metadata service present' do
      [
        Errno::EHOSTUNREACH,
        Errno::ECONNREFUSED,
        SocketError,
        Timeout::Error
      ].each do |error_class|
        it "raises MissingCredentialsError for #{error_class}" do
          stub_request(:put, ipv4_endpoint_token_path).to_return(status: 200, body: 'mytoken')
          stub_request(:get, ipv4_endpoint + path).to_raise(error_class)
          expect { InstanceProfileCredentials.new(backoff: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end

      [
        400,
        401
      ].each do |error_code|
        it "raises MissingCredentialsError for #{error_code} when fetching token" do
          stub_request(:put, ipv4_endpoint_token_path).to_return(status: error_code)
          stub_request(:get, ipv4_endpoint + path).to_return(status: 200)
          expect { InstanceProfileCredentials.new(backoff: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end
    end

    describe 'with an https proxy in the environment' do
      it 'raises MissingCredentialsError without making a request' do
        ENV['http_proxy'] = 'https://u:p@127.0.0.1:9'
        token_stub = stub_request(:put, ipv4_endpoint_token_path)
          .to_return(status: 200, body: 'mytoken')
        path_stub = stub_request(:get, ipv4_endpoint + path)
          .to_return(status: 200, body: "profile-name\n")
        expect { InstanceProfileCredentials.new(backoff: 0) }
          .to raise_error(Aws::Errors::MissingCredentialsError)
        expect(token_stub).not_to have_been_requested
        expect(path_stub).not_to have_been_requested
      end
    end

    describe 'can fail over to insecure flow' do
      let(:expiration) { Time.now.utc + 3600 }

      let(:resp) { <<-JSON.strip }
        {
          "Code" : "Success",
          "LastUpdated" : "2013-11-22T20:03:48Z",
          "Type" : "AWS-HMAC",
          "AccessKeyId" : "akid",
          "SecretAccessKey" : "secret",
          "Token" : "session-token",
          "Expiration" : "#{expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      [
        403,
        404
      ].each do |error_code|
        it "fails over to insecure flow for error code #{error_code}" do
          stub_request(:put, ipv4_endpoint_token_path).to_return(status: error_code)
          stub_request(:get, ipv4_endpoint + path).to_return(status: 200, body: "profile-name\n")
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name").to_return(status: 200, body: resp)
          c = InstanceProfileCredentials.new(backoff: 0)
          expect(c.credentials.access_key_id).to eq('akid')
          expect(c.credentials.secret_access_key).to eq('secret')
          expect(c.credentials.session_token).to eq('session-token')
        end
      end

      [
        Errno::EHOSTUNREACH,
        Errno::ECONNREFUSED,
        SocketError,
        Timeout::Error
      ].each do |error_class|
        it "fails over to insecure flow for #{error_class}" do
          stub_request(:put, ipv4_endpoint_token_path).to_raise(error_class)
          stub_request(:get, ipv4_endpoint + path).to_return(status: 200, body: "profile-name\n")
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name").to_return(status: 200, body: resp)
          c = InstanceProfileCredentials.new(backoff: 0)
          expect(c.credentials.access_key_id).to eq('akid')
          expect(c.credentials.secret_access_key).to eq('secret')
          expect(c.credentials.session_token).to eq('session-token')
        end
      end

      it 'memoizes v1 fallback' do
        token_stub = stub_request(:put, ipv4_endpoint_token_path).to_return(status: 403)
        profile_name_stub = stub_request(:get, ipv4_endpoint + path).to_return(status: 200, body: "profile-name\n")
        credentials_stub = stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name").to_return(status: 200, body: resp)

        c = InstanceProfileCredentials.new(backoff: 0, retries: 0)
        c.refresh!

        expect(token_stub).to have_been_requested.once
        expect(profile_name_stub).to have_been_requested.twice
        expect(credentials_stub).to have_been_requested.twice
      end
    end

    describe 'disable IMDS v1 flag' do
      before do
        ENV['AWS_EC2_METADATA_V1_DISABLED'] = 'true'
      end

      it 'has a disable flag which is not case sensitive' do
        allow_any_instance_of(InstanceProfileCredentials).to receive(:refresh)
        ENV['AWS_EC2_METADATA_V1_DISABLED'] = 'TrUe'
        c = InstanceProfileCredentials.new(backoff: 0)
        expect(c.disable_imds_v1).to be(true)
      end

      it 'does not attempt to get credentials (insecure)' do
        stub_request(:put, ipv4_endpoint_token_path).to_return(status: 404)
        expect { InstanceProfileCredentials.new(backoff: 0) }
          .to raise_error(Aws::Errors::MissingCredentialsError)
      end

      it 'gets credentials (secure)' do
        expiration = Time.now.utc + 3600
        resp = <<-JSON.strip
          {
            "Code" : "Success",
            "LastUpdated" : "2013-11-22T20:03:48Z",
            "Type" : "AWS-HMAC",
            "AccessKeyId" : "akid",
            "SecretAccessKey" : "secret",
            "Token" : "session-token",
            "Expiration" : "#{expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
          }
        JSON
        stub_request(:put, ipv4_endpoint_token_path)
          .to_return(
            status: 200,
            body: "my-token\n",
            headers: { 'x-aws-ec2-metadata-token-ttl-seconds' => '21600' }
          )
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: resp)
        c = InstanceProfileCredentials.new(backoff: 0)
        expect(c.credentials.access_key_id).to eq('akid')
        expect(c.credentials.secret_access_key).to eq('secret')
        expect(c.credentials.session_token).to eq('session-token')
      end
    end

    describe 'with instance metadata service present' do
      let(:expiration) { Time.now.utc + 3600 }
      let(:expiration2) { expiration + 3600 }

      let(:resp) { <<-JSON.strip }
        {
          "Code" : "Success",
          "LastUpdated" : "2013-11-22T20:03:48Z",
          "Type" : "AWS-HMAC",
          "AccessKeyId" : "akid",
          "SecretAccessKey" : "secret",
          "Token" : "session-token",
          "Expiration" : "#{expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      let(:resp2) { <<-JSON.strip }
        {
          "Code" : "Success",
          "LastUpdated" : "2013-11-22T20:03:48Z",
          "Type" : "AWS-HMAC",
          "AccessKeyId" : "akid-2",
          "SecretAccessKey" : "secret-2",
          "Token" : "session-token-2",
          "Expiration" : "#{expiration2.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      before(:each) do
        stub_request(:put, ipv4_endpoint_token_path)
          .to_return(
            status: 200,
            body: "my-token\n",
            headers: { 'x-aws-ec2-metadata-token-ttl-seconds' => '21600' }
          )
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: resp)
          .to_return(status: 200, body: resp2)
      end

      it 'populates credentials from the instance profile' do
        c = InstanceProfileCredentials.new(backoff: 0)
        expect(c.credentials.access_key_id).to eq('akid')
        expect(c.credentials.secret_access_key).to eq('secret')
        expect(c.credentials.session_token).to eq('session-token')
        expect(c.expiration.to_s).to eq(expiration.to_s)
      end

      it 're-queries the metadata service when #refresh! is called' do
        c = InstanceProfileCredentials.new
        c.refresh!
        expect(c.credentials.access_key_id).to eq('akid-2')
        expect(c.credentials.secret_access_key).to eq('secret-2')
        expect(c.credentials.session_token).to eq('session-token-2')
        expect(c.expiration.to_s).to eq(expiration2.to_s)
      end

      it 'retries if the first load fails' do
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 500)
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: resp2)
        c = InstanceProfileCredentials.new(backoff: 0)
        expect(c.credentials.access_key_id).to eq('akid-2')
        expect(c.credentials.secret_access_key).to eq('secret-2')
        expect(c.credentials.session_token).to eq('session-token-2')
        expect(c.expiration.to_s).to eq(expiration2.to_s)
      end

      it 'retries if get profile response is invalid JSON' do
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 500)
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: ' ')
          .to_return(status: 200, body: '')
          .to_return(status: 200, body: '{')
          .to_return(status: 200, body: resp2)
        c = InstanceProfileCredentials.new(backoff: 0)
        expect(c.credentials.access_key_id).to eq('akid-2')
        expect(c.credentials.secret_access_key).to eq('secret-2')
        expect(c.credentials.session_token).to eq('session-token-2')
        expect(c.expiration.to_s).to eq(expiration2.to_s)
      end

      it 'retries invalid JSON exactly 3 times, then raises MissingCredentialsError' do
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 500)
          .to_return(status: 200, body: "profile-name\n")
        creds_request =
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: '')
          .to_return(status: 200, body: ' ')
          .to_return(status: 200, body: '{')
          .to_return(status: 200, body: ' ')
        expect do
          InstanceProfileCredentials.new(backoff: 0)
        end.to raise_error(Aws::Errors::MissingCredentialsError)
        assert_requested(creds_request, times: 4)
      end

      it 'raises MissingCredentialsError when the expiration time cannot be parsed' do
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 500)
          .to_return(status: 200, body: "profile-name\n")
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: '{ "Expiration": "Expiration" }')
        expect do
          InstanceProfileCredentials.new(backoff: 0)
        end.to raise_error(Aws::Errors::MissingCredentialsError)
      end

      describe 'auto refreshing' do
        # expire in 4 minutes
        let(:expiration) { Time.now.utc + 299 }

        it 'auto-refreshes within 5 minutes from expiration' do
          c = InstanceProfileCredentials.new
          expect(c.credentials.access_key_id).to eq('akid-2')
          expect(c.credentials.secret_access_key).to eq('secret-2')
          expect(c.credentials.session_token).to eq('session-token-2')
          expect(c.expiration.to_s).to eq(expiration2.to_s)
        end
      end

      describe 'failure cases' do
        let(:resp) { '{}' }
        let(:resp_with_creds) do
          %({"Code":"Success","AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token",) +
            %("Expiration":"#{(Time.now.utc + 3600).strftime('%Y-%m-%dT%H:%M:%SZ')}"})
        end

        it 'given a response without credentials on the first fetch, raises MissingCredentialsError' do
          # The service responded but returned a JSON document without
          # credentials (error cases), so there is nothing to fall back on
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
            .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
            .to_return(status: 200, body: resp)
          allow_any_instance_of(InstanceProfileCredentials).to receive(:warn)
          expect { InstanceProfileCredentials.new }
            .to raise_error(Errors::MissingCredentialsError, /returned no credentials/)
        end

        it 'given a response without credentials on refresh, keeps the cached credentials and backs off' do
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
            .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
            .to_return(
              { status: 200, body: resp_with_creds },
              { status: 200, body: '{"Code":"AssumeRoleUnauthorizedAccess","Message":"denied"}' }
            )
          c = InstanceProfileCredentials.new
          expect(c.credentials.access_key_id).to eq('akid')

          allow(Time).to receive(:now).and_return(Time.now + 3570) # inside the mandatory window
          expect(c).to receive(:warn).with(/Credential refresh failed: .*AssumeRoleUnauthorizedAccess/)
          expect(c.credentials.access_key_id).to eq('akid')
          expect(c.send(:rate_limited?)).to be(true)
        end

        it 'given credentials without an expiration, a failed refresh keeps them and waits 5 to 6 minutes' do
          no_expiration = %({"Code":"Success","AccessKeyId":"akid","SecretAccessKey":"secret","Token":"token"})
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
            .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
            .to_return(
              { status: 200, body: no_expiration },
              { status: 200, body: '{"Code":"AssumeRoleUnauthorizedAccess","Message":"denied"}' },
              { status: 200, body: no_expiration }
            )
          c = InstanceProfileCredentials.new
          expect(c.credentials.access_key_id).to eq('akid')
          expect(c.expiration).to be_nil

          expect(c.credentials.access_key_id).to eq('akid') # the refresh fails, the credentials stay
          expect(c.send(:rate_limited?)).to be(true)

          now = Time.now
          allow(Time).to receive(:now).and_return(now + 200)
          c.credentials
          expect(a_request(:get, "#{ipv4_endpoint_creds_path}profile-name")).to have_been_made.times(2)
          allow(Time).to receive(:now).and_return(now + 370)
          c.credentials
          expect(a_request(:get, "#{ipv4_endpoint_creds_path}profile-name")).to have_been_made.times(3)
        end

        it 'raises MissingCredentialsError on non-200 response from profile endpoint' do
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
            .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
            .to_return(status: 404, body: 'Not Found')
          expect { InstanceProfileCredentials.new(backoff: 0, retries: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end

        it 'raises MissingCredentialsError on non-200 response from metadata service' do
          stub_request(:get, ipv4_endpoint + path)
            .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
            .to_return(status: 503, body: 'Service Unavailable')
          expect { InstanceProfileCredentials.new(backoff: 0, retries: 0) }
            .to raise_error(Aws::Errors::MissingCredentialsError)
        end
      end
    end

    describe '#retries' do
      before(:each) do
        stub_request(:put, ipv4_endpoint_token_path)
          .to_return(
            status: 200,
            body: "my-token\n",
            headers: { 'x-aws-ec2-metadata-token-ttl-seconds' => '21600' }
          )
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_raise(Errno::ECONNREFUSED)
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_raise(Errno::ECONNREFUSED)
      end

      it 'defaults to 1' do
        allow_any_instance_of(InstanceProfileCredentials).to receive(:refresh)
        expect(InstanceProfileCredentials.new(backoff: 0).retries).to be(1)
      end

      it 'keeps trying "retries" times, with exponential backoff' do
        expected_request = stub_request(:get, ipv4_endpoint + path).to_raise(Errno::ECONNREFUSED)
        expect(Kernel).to receive(:sleep).with(1)
        expect(Kernel).to receive(:sleep).with(2)
        expect(Kernel).to receive(:sleep).with(4)
        expect do
          InstanceProfileCredentials.new(backoff: ->(n) { Kernel.sleep(2**n) }, retries: 3)
        end.to raise_error(Aws::Errors::MissingCredentialsError)
        assert_requested(expected_request, times: 4)
      end
    end

    describe 'static stability' do
      let(:expired) { Time.now.utc - 3600 }
      let(:near_expiration) { Time.now.utc + 10 }

      let(:expired_resp) { <<-JSON.strip }
        {
          "Code" : "Success",
          "LastUpdated" : "2013-11-22T20:03:48Z",
          "Type" : "AWS-HMAC",
          "AccessKeyId" : "akid",
          "SecretAccessKey" : "secret",
          "Token" : "session-token",
          "Expiration" : "#{expired.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      let(:near_expiration_resp) { <<-JSON.strip }
        {
          "Code" : "Success",
          "LastUpdated" : "2013-11-22T20:03:48Z",
          "Type" : "AWS-HMAC",
          "AccessKeyId" : "akid-2",
          "SecretAccessKey" : "secret-2",
          "Token" : "session-token-2",
          "Expiration" : "#{near_expiration.strftime('%Y-%m-%dT%H:%M:%SZ')}"
        }
      JSON

      before(:each) do
        stub_request(:put, ipv4_endpoint_token_path)
          .to_return(
            status: 200,
            body: "my-token\n",
            headers: { 'x-aws-ec2-metadata-token-ttl-seconds' => '21600' }
          )
        stub_request(:get, ipv4_endpoint + path)
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: "profile-name\n")
      end

      it 'accepts an already-expired response on the first call rather than raising' do
        # A cold start that finds IMDS serving an already-expired response
        # (for example during a HOSM outage) uses it rather than failing,
        # since ARS validates expired IMDS credentials service-side.
        stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: expired_resp)

        creds = InstanceProfileCredentials.new(backoff: 0)
        expect(creds.credentials.set?).to be(true)
        expect(creds.rate_limited?).to be(true)
      end

      it 'provides cached credentials after a read timeout during a refresh' do
        expected_request =
          stub_request(:get, "#{ipv4_endpoint_creds_path}profile-name")
          .with(headers: { 'x-aws-ec2-metadata-token' => 'my-token' })
          .to_return(status: 200, body: near_expiration_resp)
          .to_raise(Timeout::Error)

        provider = InstanceProfileCredentials.new(backoff: 0, retries: 0)

        # static stability keeps the cached credentials rather than raising,
        # and the failed refresh is logged with the next-attempt delay
        expect(provider).to receive(:warn)
          .with(/Credential refresh failed:.*continue using cached credentials/)
        creds = provider.credentials

        expect(creds.access_key_id).to eq('akid-2')
        assert_requested(expected_request, times: 2)
      end
    end
  end
end
