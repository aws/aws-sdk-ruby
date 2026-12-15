# frozen_string_literal: true

require_relative '../spec_helper'
require 'timeout'

module Aws
  # Runs the credential refresh test cases with the credential daemon as the
  # source. `error` is a daemon that isn't running (NOT_RUNNING),
  # `nonRecoverableError` is each non-recoverable error a daemon reply can
  # cause, and `staleCredentials` is a reply whose `expires_at` has passed.
  describe CredentialDaemonCredentials do
    tests = JSON.load_file(File.join(File.dirname(__FILE__), 'resilient_refreshing_credentials_tests.json'))

    # The non-recoverable errors a daemon reply can cause.
    reply_non_recoverable = %w[REAUTH_REQUIRED CREDENTIAL_NOT_FOUND UNSUPPORTED_MATERIAL]

    around(:each) do |example|
      Timeout.timeout(10) { example.run }
    end

    before(:each) do
      @now = Time.at(Time.now.to_i)
      allow(Time).to receive(:now) { @now }
      @response = nil
      @lifetime = 3600
      @fresh = 0
      @daemon = start_credential_daemon { |_request, _line| reply }
      @not_running = File.join(File.dirname(@daemon.path), 'not-running.sock')
      ENV['AWS_CREDENTIAL_DAEMON_SOCKET'] = @daemon.path
    end

    after(:each) do
      stop_credential_daemons
    end

    # How long the seeded credentials have left, by `cachedCredentials`.
    def seed_lifetime(kind)
      { 'valid' => 20 * 60, 'advisory' => 4 * 60, 'mandatory' => 30, 'expired' => -30 }.fetch(kind)
    end

    def expires_at(lifetime)
      (@now + lifetime).utc.strftime('%Y-%m-%dT%H:%M:%SZ')
    end

    # The fake daemon's reply to the armed response.
    def reply
      case @response
      when 'seed'
        daemon_session_reply(material: { 'access_key_id' => @seed_key }, expires_at: expires_at(@seed_lifetime))
      when 'freshCredentials'
        @fresh += 1
        daemon_session_reply(material: { 'access_key_id' => "ASIAFRESH#{@fresh}" }, expires_at: expires_at(@lifetime))
      when 'staleCredentials'
        daemon_session_reply(material: { 'access_key_id' => 'ASIASTALE' }, expires_at: expires_at(-1))
      when 'sameCredentials'
        daemon_session_reply(material: { 'access_key_id' => cached_key }, expires_at: expires_at(@lifetime))
      when 'REAUTH_REQUIRED', 'CREDENTIAL_NOT_FOUND'
        daemon_error_reply(@response)
      when 'UNSUPPORTED_MATERIAL'
        daemon_session_reply(material: { 'type' => 'bearer' })
      else
        raise "the daemon was called with no response armed (#{@response.inspect})"
      end
    end

    def arm(step, non_recoverable)
      @lifetime = step['lifetimeSeconds'] || 3600
      @response = step['response'] == 'nonRecoverableError' ? non_recoverable : step['response']
      ENV['AWS_CREDENTIAL_DAEMON_SOCKET'] = @response == 'error' ? @not_running : @daemon.path
    end

    def build_provider(given)
      opts = { credential: 'dev' }
      window = given['configuredAdvisoryWindowSeconds']
      opts[:advisory_refresh_window] = window if window
      provider = CredentialDaemonCredentials.new(opts)
      allow(provider).to receive(:refresh_backoff).and_return(given['refreshBackoffSeconds'] || 300)
      allow(provider).to receive(:warn)
      provider
    end

    # The access key ID the provider holds, read without a refresh.
    def cached_key
      @provider&.instance_variable_get(:@credentials)&.access_key_id
    end

    # Resolves credentials once. With no cached credentials, building the
    # provider is the resolution: it fetches. A failed build leaves no
    # provider, so the next step builds a new one, as a Ruby client would.
    def get_credentials(given)
      return @provider.credentials if @provider

      @provider = build_provider(given)
      @provider.instance_variable_get(:@credentials)
    end

    # Returns the result, whether the daemon was called and whether a
    # refresh backoff was active.
    def run_get(step, given, non_recoverable)
      arm(step, non_recoverable)
      rate_limited = @provider ? @provider.rate_limited? : false
      before_key = cached_key
      calls = @fetches
      begin
        creds = get_credentials(given)
        result = creds.access_key_id == before_key ? 'cachedCredentials' : 'newCredentials'
      rescue Errors::CredentialDaemonError => e
        # A recoverable error with nothing cached is raised as the daemon
        # error, which is the provider's no-credentials error.
        result = if e.code == non_recoverable
                   'nonRecoverableError'
                 elsif before_key.nil?
                   'noCredentialsError'
                 else
                   raise
                 end
      ensure
        @response = nil
      end
      [result, @fetches > calls, rate_limited]
    end

    # Builds the provider with the cached credentials the case gives.
    def seed(given)
      @seed_key = given['accessKeyId'] || 'ASIACACHED'
      @seed_lifetime = seed_lifetime(given['cachedCredentials'])
      @response = 'seed'
      @provider = build_provider(given)
      @response = nil
    end

    def check_get(step, given, non_recoverable)
      result, contacted, rate_limited = run_get(step, given, non_recoverable)
      expected = step['expected']
      expect(result).to eq(expected['result'])
      expect(contacted).to eq(expected['sourceContacted'])
      expect(rate_limited).to eq(expected['rateLimited']) if expected.key?('rateLimited')
      window = expected['advisoryWindowSeconds']
      expect(@provider.advisory_window).to eq(window) if window
    end

    def run_case(test, non_recoverable)
      given = test['given']
      @fetches = 0
      allow_any_instance_of(CredentialDaemonCredentials).to receive(:fetch).and_wrap_original do |m, *args|
        @fetches += 1
        m.call(*args)
      end
      seed(given) unless given['cachedCredentials'] == 'none'
      test['steps'].each do |step|
        case step['type']
        when 'advanceTime' then @now += step['seconds']
        when 'invalidate' then @provider.invalidate(double('identity', access_key_id: step['rejectedAccessKeyId']))
        when 'getCredentials' then check_get(step, given, non_recoverable)
        end
      end
    end

    context 'credential refresh test cases with the daemon as the source' do
      tests.each do |test|
        uses_non_recoverable = test['steps'].any? { |s| s['response'] == 'nonRecoverableError' }
        codes = uses_non_recoverable ? reply_non_recoverable : [nil]
        codes.each do |code|
          name = code ? "#{test['id']} [#{code}]" : test['id']
          it "#{name}: #{test['documentation']}" do
            run_case(test, code)
          end
        end
      end
    end
  end
end
