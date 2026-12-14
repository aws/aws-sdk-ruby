# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe AssumeRoleWebIdentityCredentials do

    let(:client) do
      STS::Client.new(
        region: 'us-west-2',
        credentials: credentials,
        stub_responses: true
      )
    end

    let(:in_one_hour) { Time.now + 60 * 60 }

    let(:expiration) { in_one_hour }

    let(:credentials) do
      double(
        'credentials',
        access_key_id: 'akid',
        secret_access_key: 'secret',
        session_token: 'session',
        expiration: expiration
      )
    end

    let(:assumed_role_user) do
      double(
        'assumed_role_user',
        arn: 'arn:aws:sts::123456789001:assumed-role/assume-role-test/Name',
        assumed_role_id: 'role id'
      )
    end

    let(:token_file) { Tempfile.new('token.jwt') }
    let(:token_file_path) { token_file.path }
    let(:uuid) { '2d931510-d99f-494a-8c67-87feb05e1594' }

    let(:generate_name) { Base64.strict_encode64(uuid) }

    let(:resp) do
      double(
        'client-resp',
        credentials: credentials,
        assumed_role_user: assumed_role_user
      )
    end

    before(:each) do
      allow(STS::Client).to receive(:new).and_return(client)
      allow(SecureRandom).to receive(:uuid).and_return(uuid)
      allow(client).to receive(:assume_role_with_web_identity).and_return(resp)
      allow_any_instance_of(AssumeRoleWebIdentityCredentials).to receive(:sleep)
    end

    it 'constructs a default client when not given' do
      creds = AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: "session-name"
      )
      expect(creds.client).to be(client)
    end

    it 'excludes before_refresh from client construction' do
      expect(STS::Client).to receive(:new).and_return(client)

      creds = AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: "session-name",
        before_refresh: proc { }
      )
      expect(creds.client).to be(client)
    end

    it 'auto populates :session_name when not provided' do
      expect(client).to receive(:assume_role_with_web_identity).with({
        role_arn: 'arn',
        web_identity_token: '',
        role_session_name: generate_name
      })
      AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
      )
    end

    it 'populates :web_identity_token from file when valid' do
      # A missing token file is not considered a non-recoverable error,
      # so on the initial fetch it surfaces as MissingCredentialsError.
      expect {
        AssumeRoleWebIdentityCredentials.new(
          role_arn: 'arn')
      }.to raise_error(Aws::Errors::MissingCredentialsError)
      expect {
        AssumeRoleWebIdentityCredentials.new(
          role_arn: 'arn',
          web_identity_token_file: '/not/exist/file/foo',
        )
      }.to raise_error(Aws::Errors::MissingCredentialsError)

      token_file.write('token')
      token_file.flush
      token_file.close

      expect(client).to receive(:assume_role_with_web_identity).with({
        role_arn: 'arn',
        web_identity_token: 'token',
        role_session_name: "session-name"
      })
      AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: "session-name"
      )
    end

    it 'accepts a client' do
      creds = AssumeRoleWebIdentityCredentials.new(
        client: client,
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
      )
      expect(creds.client).to be(client)
    end

    it 'accepts client options' do
      expected_client = STS::Client.new(credentials: nil, stub_responses: true)
      expect(STS::Client).to receive(:new).
        with({region: 'region-name', credentials: nil}).
        and_return(expected_client)
      creds = AssumeRoleWebIdentityCredentials.new(
        region: 'region-name',
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
      )
      expect(creds.client).to be(expected_client)
    end

    it 'assumes role with web identity using the client' do
      expect(client).to receive(:assume_role_with_web_identity).with({
        role_arn: 'arn',
        web_identity_token: '',
        role_session_name: "session-name",
        provider_id: "urlType",
        policy: "sessionPolicyDocumentType"
      })
      AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: "session-name",
        provider_id: "urlType",
        policy: "sessionPolicyDocumentType"
      )
    end

    it 'extracts credentials from response' do
      c = AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
      )
      expect(c).to be_set
      expect(c.credentials.access_key_id).to eq('akid')
      expect(c.credentials.secret_access_key).to eq('secret')
      expect(c.credentials.session_token).to eq('session')
      expect(c.credentials.account_id).to eq('123456789001')
      expect(c.expiration).to eq(in_one_hour)
    end

    context 'invalid assumed role arn' do
      let(:assumed_role_user) do
        double(
          'assumed_role_user',
          arn: 'invalid_arn',
          assumed_role_id: 'role id'
        )
      end

      it 'does not set accountId' do
        c = AssumeRoleWebIdentityCredentials.new(
          role_arn: 'arn',
          web_identity_token_file: token_file_path,
          )
        expect(c.credentials.account_id).to be_nil
      end
    end

    AssumeRoleWebIdentityCredentials::NON_RECOVERABLE_ERROR_CODES.each do |code|
      it "raises non-recoverable STS error #{code} immediately instead of backing off" do
        token_file.write('token')
        token_file.flush
        error = STS::Errors.error_class(code).new(nil, 'nope')
        allow(client).to receive(:assume_role_with_web_identity).and_raise(error)
        expect do
          AssumeRoleWebIdentityCredentials.new(
            role_arn: 'arn',
            web_identity_token_file: token_file_path
          )
        end.to raise_error(error.class)
      end
    end

    describe 'retries within a refresh attempt' do
      let(:expired_token_error) { STS::Errors::ExpiredTokenException.new(nil, 'token expired') }

      before do
        token_file.write('token-1')
        token_file.flush
      end

      def build
        AssumeRoleWebIdentityCredentials.new(role_arn: 'arn', web_identity_token_file: token_file_path)
      end

      %w[ExpiredToken ExpiredTokenException].each do |code|
        it "reloads the token and calls STS again after #{code}" do
          error = STS::Errors.error_class(code).new(nil, 'token expired')
          tokens = []
          calls = 0
          allow(client).to receive(:assume_role_with_web_identity) do |params|
            tokens << params[:web_identity_token]
            calls += 1
            if calls == 1
              File.write(token_file_path, 'token-2')
              raise error
            end
            resp
          end

          expect(build.credentials.access_key_id).to eq('akid')
          expect(tokens).to eq(%w[token-1 token-2])
        end
      end

      it 'makes at most 4 attempts, then fails the refresh' do
        allow(client).to receive(:assume_role_with_web_identity).and_raise(expired_token_error)

        expect { build }.to raise_error(Aws::Errors::MissingCredentialsError)
        expect(client).to have_received(:assume_role_with_web_identity).exactly(4).times
      end

      it 'applies the refresh backoff only after the retries are spent' do
        allow(credentials).to receive(:expiration).and_return(Time.now + 30) # mandatory window
        creds = build
        attempts = 0
        allow(client).to receive(:assume_role_with_web_identity) do
          attempts += 1
          raise expired_token_error
        end
        allow(creds).to receive(:warn)

        expect(creds.credentials.access_key_id).to eq('akid')
        expect(attempts).to eq(4)
        expect(creds.rate_limited?).to be(true)
      end

      it 'retries a token that cannot be loaded until it appears' do
        File.delete(token_file_path)
        loads = 0
        allow(File).to receive(:exist?).and_call_original
        allow(File).to receive(:exist?).with(token_file_path) { (loads += 1) > 2 }
        allow(File).to receive(:read).and_call_original
        allow(File).to receive(:read).with(token_file_path).and_return('token-late')
        expect(client).to receive(:assume_role_with_web_identity)
          .with(hash_including(web_identity_token: 'token-late')).once.and_return(resp)

        expect(build.credentials.access_key_id).to eq('akid')
        expect(loads).to eq(3)
      end

      it 'does not retry other service errors' do
        error = STS::Errors::IDPCommunicationError.new(nil, 'idp down')
        allow(client).to receive(:assume_role_with_web_identity).and_raise(error)

        expect { build }.to raise_error(Aws::Errors::MissingCredentialsError)
        expect(client).to have_received(:assume_role_with_web_identity).once
      end

      it 'does not retry non-recoverable errors' do
        error = STS::Errors::AccessDenied.new(nil, 'nope')
        allow(client).to receive(:assume_role_with_web_identity).and_raise(error)

        expect { build }.to raise_error(STS::Errors::AccessDenied)
        expect(client).to have_received(:assume_role_with_web_identity).once
      end
    end

    it 'refreshes inline in the advisory window' do
      allow(credentials).to receive(:expiration).and_return(Time.now + (2*60))
      expect(client).to receive(:assume_role_with_web_identity).exactly(2).times
      expect(File).to receive(:read).with(token_file_path).exactly(2).times

      c = AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: 'session')
      c.credentials
    end

    it 'auto refreshes credentials when near expiration' do
      allow(credentials).to receive(:expiration).and_return(Time.now + 30)
      expect(client).to receive(:assume_role_with_web_identity).exactly(4).times
      expect(File).to receive(:read).with(token_file_path).exactly(4).times

      c = AssumeRoleWebIdentityCredentials.new(
        role_arn: 'arn',
        web_identity_token_file: token_file_path,
        role_session_name: 'session')
      c.credentials
      c.credentials
      c.credentials
    end
  end
end
