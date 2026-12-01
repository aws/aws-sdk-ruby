# frozen_string_literal: true

require_relative 'spec_helper'

module Aws
  module CognitoIdentity
    describe CognitoIdentityCredentials do

      let(:client) do
        CognitoIdentity::Client.new(
          region: 'us-west-2',
          stub_responses: true
        )
      end

      let(:in_one_hour) { Time.now + 60 * 60 }

      let(:expiration) { in_one_hour }

      let(:cognito_creds) do
        double(
          'credentials',
          access_key_id: 'akid',
          secret_key: 'secret',
          session_token: 'session',
          expiration: expiration
         )
      end

      let(:identity_id) { 'identity_id' }
      let(:identity_pool_id) { 'pool_id' }
      let(:logins) do
        { 'login_provider' => 'login_token' }
      end
      let(:resp) { double('client-resp', credentials: cognito_creds) }

      before do
        allow(client).to receive(:get_credentials_for_identity).and_return(resp)
      end

      describe '#initialize' do

        it 'constructs a client with passed arguments when not given' do
          expect(CognitoIdentity::Client).to receive(:new)
            .with({region: 'us-east-1', credentials: nil})
            .and_return(client)

          creds = CognitoIdentityCredentials.new(
            identity_id: identity_id,
            region: 'us-east-1'
          )
          expect(creds.client).to be(client)
        end

        it 'excludes before_refresh from client construction' do
          expect(CognitoIdentity::Client).to receive(:new)
                                               .with({region: 'us-east-1', credentials: nil})
                                               .and_return(client)

          creds = CognitoIdentityCredentials.new(
            identity_id: identity_id,
            region: 'us-east-1',
            before_refresh: proc { }
          )
          expect(creds.client).to be(client)
        end

        it 'raises an argument error when identity_pool_id and identity_id are missing' do
          expect { CognitoIdentityCredentials.new }.to raise_error(ArgumentError)
        end

        it 'sets the client when passed in and does not create a new one' do
          test_client = client # force construction
          expect(CognitoIdentity::Client).not_to receive(:new)

          creds = CognitoIdentityCredentials.new(
            identity_id: identity_id,
            client: test_client
          )
          expect(creds.client).to be(client)
        end
      end

      describe '#identity_id' do

        it 'uses the identity_id when passed' do
          expect(client).not_to receive(:get_id)

          creds = CognitoIdentityCredentials.new(
            client: client, identity_id: identity_id
          )
          expect(creds.identity_id).to eq(identity_id)
        end

        it 'gets identity_id from the identity_pool_id' do
          expect(client).to receive(:get_id)
            .with(identity_pool_id: identity_pool_id, logins: logins)
            .and_return(double("getid", identity_id: identity_id))

          creds = CognitoIdentityCredentials.new(
            client: client,
            identity_pool_id: identity_pool_id,
            logins: logins
          )

          expect(creds.identity_id).to eq(identity_id)
        end
      end

      describe '#refresh' do
        it 'extracts credentials and expiration from the response' do
          expect(client).to receive(:get_credentials_for_identity)
            .with(identity_id: identity_id, custom_role_arn: nil, logins: {})
            .and_return(resp)

          creds = CognitoIdentityCredentials.new(
            client: client, identity_id: identity_id
          )

          expect(creds.credentials.access_key_id)
            .to eq(cognito_creds.access_key_id)

          expect(creds.credentials.secret_access_key)
            .to eq(cognito_creds.secret_key)

          expect(creds.expiration)
            .to eq(cognito_creds.expiration)
        end

        it 'raises a failed refresh of credentials without an expiration to the caller' do
          no_expiration = double('credentials', access_key_id: 'akid', secret_key: 'secret',
                                                session_token: 'session', expiration: nil)
          allow(client).to receive(:get_credentials_for_identity)
            .and_return(double('client-resp', credentials: no_expiration))
          creds = CognitoIdentityCredentials.new(client: client, identity_id: identity_id)
          allow(client).to receive(:get_credentials_for_identity).and_raise(RuntimeError, 'unreachable')

          expect { creds.credentials }.to raise_error(RuntimeError, 'unreachable')
          expect(creds.rate_limited?).to be(false)
        end

        it 'calls before_refresh with self' do
          before_refresh_called = false
          before_refresh = proc do |cred_provider|
            before_refresh_called = true
            expect(cred_provider).to be_instance_of(CognitoIdentityCredentials)
          end

          CognitoIdentityCredentials.new(
            client: client,
            identity_id: identity_id,
            before_refresh: before_refresh
          )

          expect(before_refresh_called).to be(true)
        end

        it 'passes logins to the credentials' do
          expect(client).to receive(:get_credentials_for_identity)
            .with(identity_id: identity_id, logins: logins, custom_role_arn: nil)
            .and_return(resp)

          creds = CognitoIdentityCredentials.new(
            client: client,
            identity_id: identity_id,
            logins: logins
          )

          expect(creds.logins).to eq(logins)
        end
      end
    end
  end
end
