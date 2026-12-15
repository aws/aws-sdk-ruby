# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  describe SSOCredentials do

    before do
      allow_any_instance_of(SSOCredentials).to receive(:warn)
    end

    let(:client) do
      SSO::Client.new(
        region: 'us-west-2',
        stub_responses: true
      )
    end

    let(:time) { Time.now.round }
    let(:in_one_hour) { time + 60 * 60 }
    let(:one_hour_ago) { time - 60 * 60 }
    let(:expiration) { in_one_hour }

    let(:sso_resp) do
      {
        role_credentials: {
          access_key_id: 'akid',
          secret_access_key: 'secret',
          session_token: 'session',
          expiration: expiration.to_i * 1000
        }
      }
    end

    let(:token_provider_token) { 'token_provider_token' }
    let(:legacy_token) { 'legacy_token' }
    let(:sso_role_name) { 'role' }
    let(:sso_region) { 'us-west-2' }
    let(:sso_account_id) { '12345' }

    def mock_token_file(start_url, cached_token)
      start_url_sha1 = OpenSSL::Digest::SHA1.hexdigest(start_url.encode('utf-8'))
      allow(Dir).to receive(:home).and_return('HOME')
      path = File.join(Dir.home, '.aws', 'sso', 'cache', "#{start_url_sha1}.json")

      allow(File).to receive(:read).with(path).and_return(
        JSON.dump(cached_token)
      )
    end

    context 'profile with sso_session' do
      let(:sso_session) { 'sso-session' }
      let(:sso_opts) do
        {
          sso_session: sso_session,
          sso_region: sso_region,
          sso_role_name: sso_role_name,
          sso_account_id: sso_account_id
        }
      end
      let(:token) { Token.new(token_provider_token, expiration) }
      let(:token_provider) { double('token_provider', token: token) }

      before do
        allow(Aws::SSOTokenProvider).to receive(:new).and_return(token_provider)
        allow(SSO::Client).to receive(:new).and_return(client)
        client.stub_responses(:get_role_credentials, sso_resp)
      end

      describe '#initialize' do
        it 'constructs an client with passed arguments when not given' do
          expect(SSO::Client).to receive(:new)
                                   .with({region: sso_region, credentials: nil})
                                   .and_return(client)

          creds = SSOCredentials.new(sso_opts)
          expect(creds.client).to be(client)
        end

        it 'excludes before_refresh from client construction' do
          expect(SSO::Client).to receive(:new)
                                   .with({region: sso_region, credentials: nil})
                                   .and_return(client)

          creds = SSOCredentials.new(sso_opts.merge(before_refresh: proc {}))
          expect(creds.client).to be(client)
        end

        it 'raises an argument error when arguments are unset' do
          expect do
            SSOCredentials.new(sso_opts.merge(sso_region: nil))
          end.to raise_error(ArgumentError, /Missing required keys/)
        end

        it 'sets the client when passed in and does not create a new one' do
          test_client = client # force construction
          expect(SSO::Client).not_to receive(:new)

          creds = SSOCredentials.new(sso_opts.merge(client: test_client))
          expect(creds.client).to be(test_client)
        end

        it 'does not set client on the SSOTokenProvider' do
          test_client = client # force construction
          expect(Aws::SSOTokenProvider)
            .to receive(:new)
            .with(hash_not_including(:client))
            .and_return(token_provider)
          creds = SSOCredentials.new(sso_opts.merge(client: test_client))
          expect(creds.client).to be(test_client)
        end
      end

      describe '#credentials' do
        it 'uses the token from TokenProvider when calling SSO' do
          expect(token_provider).to receive(:token).and_return(token)
          expect(client).to receive(:get_role_credentials).with(
              account_id: sso_account_id,
              role_name: sso_role_name,
              access_token: token_provider_token
          ).and_call_original
          sso_creds = SSOCredentials.new(sso_opts)
          expect(sso_creds.credentials.access_key_id).to eq('akid')
          expect(sso_creds.credentials.secret_access_key).to eq('secret')
          expect(sso_creds.credentials.session_token).to eq('session')
          expect(sso_creds.credentials.account_id).to eq(sso_account_id)
          expect(sso_creds.expiration).to eq(expiration)
        end

        it 'calls the TokenProvider to get a new token for each refresh' do
          sso_creds = SSOCredentials.new(sso_opts)

          allow(Time).to receive(:now).and_return(expiration + 60)

          new_token = Token.new('new_token')

          expect(token_provider).to receive(:token).and_return(new_token)
          expect(client).to receive(:get_role_credentials).with(
            account_id: sso_account_id,
            role_name: sso_role_name,
            access_token: 'new_token'
          ).and_call_original

          sso_creds.credentials
        end

        it 'raises InvalidSSOToken immediately when the token expires on a later refresh' do
          sso_creds = SSOCredentials.new(sso_opts)
          allow(Time).to receive(:now).and_return(expiration + 60)
          allow(token_provider).to receive(:token)
            .and_raise(Errors::InvalidSSOToken.new(SSOCredentials::SSO_LOGIN_GUIDANCE))

          expect { sso_creds.credentials }.to raise_error(Errors::InvalidSSOToken)
          expect(sso_creds.rate_limited?).to be(false)
        end

        context 'an expired token that cannot be refreshed' do
          let(:expired_token_error) { SSOTokenProvider::ExpiredTokenError.new('Token is invalid and failed to refresh.') }

          it 'keeps using valid cached role credentials and backs off' do
            sso_creds = SSOCredentials.new(sso_opts)
            allow(Time).to receive(:now).and_return(expiration - 10 * 60) # advisory window, credentials still valid
            allow(token_provider).to receive(:token).and_raise(expired_token_error)

            expect(sso_creds.credentials.access_key_id).to eq('akid')
            expect(sso_creds.rate_limited?).to be(true)
          end

          it 'is non-recoverable once the cached role credentials have expired' do
            sso_creds = SSOCredentials.new(sso_opts)
            allow(Time).to receive(:now).and_return(expiration + 60)
            allow(token_provider).to receive(:token).and_raise(expired_token_error)

            expect { sso_creds.credentials }.to raise_error(SSOTokenProvider::ExpiredTokenError)
            expect(sso_creds.rate_limited?).to be(false)
          end

          it 'is non-recoverable on the initial fetch' do
            allow(token_provider).to receive(:token).and_raise(expired_token_error)

            expect { SSOCredentials.new(sso_opts) }.to raise_error(SSOTokenProvider::ExpiredTokenError)
          end

          it 'still raises a missing or malformed token immediately while role credentials are valid' do
            sso_creds = SSOCredentials.new(sso_opts)
            allow(Time).to receive(:now).and_return(expiration - 10 * 60)
            allow(token_provider).to receive(:token)
              .and_raise(Errors::InvalidSSOToken.new(SSOCredentials::SSO_LOGIN_GUIDANCE))

            expect { sso_creds.credentials }.to raise_error(Errors::InvalidSSOToken)
          end
        end

        context 'GetRoleCredentials without an expiration' do
          [nil, 0].each do |missing|
            it "raises an error that names the expiration on the initial fetch (#{missing.inspect})" do
              client.stub_responses(:get_role_credentials,
                                    role_credentials: sso_resp[:role_credentials].merge(expiration: missing))

              expect { SSOCredentials.new(sso_opts) }
                .to raise_error(Errors::MissingCredentialsError, /without an expiration/)
            end

            it "keeps the cached credentials and backs off when a refresh returns it (#{missing.inspect})" do
              sso_creds = SSOCredentials.new(sso_opts)
              client.stub_responses(:get_role_credentials,
                                    role_credentials: sso_resp[:role_credentials].merge(expiration: missing,
                                                                                         access_key_id: 'new'))
              allow(Time).to receive(:now).and_return(expiration - 10 * 60)

              expect(sso_creds.credentials.access_key_id).to eq('akid')
              expect(sso_creds.expiration).to eq(expiration)
              expect(sso_creds.rate_limited?).to be(true)
            end
          end
        end
      end

      describe '#expiration' do
        it 'parses expiration as Time' do
          sso_creds = SSOCredentials.new(sso_opts)
          expect(sso_creds.expiration).to be_a(Time)
          expect(sso_creds.expiration).to eq(expiration)
        end
      end
    end

    context 'legacy profile' do
      let(:sso_start_url) { 'start_url' }
      let(:sso_opts) do
        {
          sso_start_url: sso_start_url,
          sso_region: sso_region,
          sso_role_name: sso_role_name,
          sso_account_id: sso_account_id
        }
      end
      let(:cached_token) do
        {
          'accessToken' =>  legacy_token,
          'expiresAt' => expiration
        }
      end

      describe '#initialize' do

        it 'constructs an client with passed arguments when not given' do
          expect(SSO::Client).to receive(:new)
                                   .with({region: sso_region, credentials: nil})
                                   .and_return(client)
          client.stub_responses(:get_role_credentials, sso_resp)

          mock_token_file(sso_start_url, cached_token)

          creds = SSOCredentials.new(sso_opts)
          expect(creds.client).to be(client)
        end

        it 'excludes before_refresh from client construction' do
          expect(SSO::Client).to receive(:new)
                                   .with({region: sso_region, credentials: nil})
                                   .and_return(client)
          client.stub_responses(:get_role_credentials, sso_resp)

          mock_token_file(sso_start_url, cached_token)

          creds = SSOCredentials.new(sso_opts.merge(before_refresh: proc {}))
          expect(creds.client).to be(client)
        end

        it 'raises an argument error when arguments are missing' do
          expect { SSOCredentials.new }.to raise_error(
                                             ArgumentError, /Missing required keys/
                                           )
        end

        it 'raises an argument error when arguments are unset' do
          expect do
            SSOCredentials.new(sso_opts.merge(sso_region: nil))
          end.to raise_error(ArgumentError, /Missing required keys/)
        end

        it 'raises an InvalidSSOCredentials error when  token file is missing' do
          start_url_sha1 = OpenSSL::Digest::SHA1.hexdigest(sso_start_url.encode('utf-8'))
          allow(Dir).to receive(:home).and_return('HOME')
          path = File.join(Dir.home, '.aws', 'sso', 'cache', "#{start_url_sha1}.json")

          allow(File).to receive(:read).with(path).and_raise(Errno::ENOENT)

          expect do
            SSOCredentials.new(sso_opts)
          end.to raise_error(Aws::Errors::InvalidSSOCredentials)
        end
        it 'raises an InvalidSSOCredentials error when  token file is missing fields' do
          mock_token_file(sso_start_url, {'accessToken' =>  legacy_token})

          expect do
            SSOCredentials.new(sso_opts)
          end.to raise_error(Aws::Errors::InvalidSSOCredentials)
        end

        it 'raises an InvalidSSOCredentials error when token is expired' do
          mock_token_file(sso_start_url,
                          {
                            'accessToken' =>  legacy_token,
                            'expiresAt' => one_hour_ago
                          }
          )

          expect do
            SSOCredentials.new(sso_opts)
          end.to raise_error(Aws::Errors::InvalidSSOCredentials)
        end

        it 'sets the client when passed in and does not create a new one' do
          test_client = client # force construction
          test_client.stub_responses(:get_role_credentials, sso_resp)
          expect(SSO::Client).not_to receive(:new)

          mock_token_file(sso_start_url, cached_token)

          creds = SSOCredentials.new(sso_opts.merge(client: test_client))
          expect(creds.client).to be(test_client)
        end
      end

      describe '#credentials' do

        before do
          allow(SSO::Client).to receive(:new).and_return(client)
          client.stub_responses(:get_role_credentials, sso_resp)
        end

        it 'uses the token from the token file when calling SSO' do
          expect(Aws::SSOTokenProvider).not_to receive(:new)
          mock_token_file(sso_start_url, cached_token)
          expect(client).to receive(:get_role_credentials).with(
            account_id: sso_account_id,
            role_name: sso_role_name,
            access_token: legacy_token
          ).and_call_original
          sso_creds = SSOCredentials.new(sso_opts)
          expect(sso_creds.credentials.access_key_id).to eq('akid')
          expect(sso_creds.credentials.secret_access_key).to eq('secret')
          expect(sso_creds.credentials.session_token).to eq('session')
          expect(sso_creds.credentials.account_id).to eq(sso_account_id)
          expect(sso_creds.expiration).to eq(expiration)
        end

        it 'raises UnauthorizedException immediately instead of backing off' do
          client.stub_responses(:get_role_credentials, 'UnauthorizedException')
          mock_token_file(sso_start_url, cached_token)
          expect { SSOCredentials.new(sso_opts) }
            .to raise_error(SSO::Errors::UnauthorizedException)
        end

        it 'keeps using valid cached role credentials when the token has expired' do
          mock_token_file(sso_start_url, cached_token)
          sso_creds = SSOCredentials.new(sso_opts)
          allow(Time).to receive(:now).and_return(expiration - 10 * 60)
          mock_token_file(sso_start_url, 'accessToken' => legacy_token, 'expiresAt' => one_hour_ago) # DateTime.now is not stubbed

          expect(sso_creds.credentials.access_key_id).to eq('akid')
          expect(sso_creds.rate_limited?).to be(true)
        end

        it 'raises once the cached role credentials have also expired' do
          mock_token_file(sso_start_url, cached_token)
          sso_creds = SSOCredentials.new(sso_opts)
          allow(Time).to receive(:now).and_return(expiration + 60)
          mock_token_file(sso_start_url, 'accessToken' => legacy_token, 'expiresAt' => one_hour_ago) # DateTime.now is not stubbed

          expect { sso_creds.credentials }.to raise_error(Errors::InvalidSSOCredentials)
        end

        it 'reads a new token from disc for each refresh' do
          mock_token_file(sso_start_url, cached_token)
          sso_creds = SSOCredentials.new(sso_opts)

          allow(Time).to receive(:now).and_return(expiration + 60)

          new_token = {
            'accessToken' =>  'new_token',
            'expiresAt' => expiration + 60*60
          }
          mock_token_file(sso_start_url, new_token)

          expect(client).to receive(:get_role_credentials).with(
            account_id: sso_account_id,
            role_name: sso_role_name,
            access_token: 'new_token'
          ).and_call_original

          sso_creds.credentials
        end
      end
    end
  end
end
