# frozen_string_literal: true

require_relative '../spec_helper'

module Aws
  module S3
    module Plugins
      describe 'Redirects' do
        let(:client_opts) do
          {
            region: 'us-east-1',
            credentials: Credentials.new('akid', 'secret', 'token'),
            retry_limit: 0
          }
        end

        let(:client) { Client.new(client_opts) }

        def stub_redirect(url, location)
          headers = location.nil? ? {} : { 'Location' => location }
          stub_request(:get, url).to_return(status: 307, headers: headers)
        end

        def stub_ok(url)
          stub_request(:get, url).to_return(status: 200, body: 'data')
        end

        def expect_not_followed(target_stub = nil)
          expect { client.get_object(bucket: 'bucket', key: 'key') }
            .to raise_error(Errors::Http307Error)
          expect(target_stub).not_to have_been_requested if target_stub
        end

        context 'with an SDK-resolved endpoint' do
          let(:original) { 'https://bucket.s3.amazonaws.com/key' }
          let(:aws_target) { 'https://bucket.s3.us-west-2.amazonaws.com/key' }

          it 'follows a redirect to an Amazon S3 host in the same partition' do
            stub_redirect(original, aws_target)
            stub_ok(aws_target)

            resp = client.get_object(bucket: 'bucket', key: 'key')

            expected_headers = {
              'Host' => 'bucket.s3.us-west-2.amazonaws.com',
              'X-Amz-Security-Token' => 'token'
            }
            expect(resp.body.read).to eq('data')
            expect(a_request(:get, aws_target).with(headers: expected_headers))
              .to have_been_made.once
          end

          {
            'an instance metadata address' => 'http://169.254.169.254/latest/meta-data/',
            'a non-AWS host' => 'https://s3.evil.example/key',
            'a look-alike AWS host' => 'https://bucket.s3.amazonaws.com.evil.example/key',
            'a non-S3 AWS host' => 'https://abc123.execute-api.us-west-2.amazonaws.com/key',
            'an HTTP downgrade' => 'http://bucket.s3.us-west-2.amazonaws.com/key',
            'a non-default port' => 'https://bucket.s3.us-west-2.amazonaws.com:8443/key',
            'another partition' => 'https://bucket.s3.cn-north-1.amazonaws.com.cn/key',
            'a GovCloud S3 host' => 'https://bucket.s3.us-gov-west-1.amazonaws.com/key'
          }.each do |description, target|
            it "does not follow a redirect to #{description}" do
              stub_redirect(original, target)

              expect_not_followed(stub_ok(target))
            end
          end

          [nil, 'http://[::1', 'ftp://bucket.s3.amazonaws.com/key'].each do |location|
            it "does not follow a missing or invalid Location (#{location.inspect})" do
              stub_redirect(original, location)

              expect_not_followed
            end
          end

          it 'does not follow redirects when follow_redirects is false' do
            client_opts[:follow_redirects] = false
            stub_redirect(original, aws_target)

            expect_not_followed(stub_ok(aws_target))
          end

          it 'keeps FIPS requests on their endpoint' do
            client_opts[:use_fips_endpoint] = true
            fips = 'https://bucket.s3-fips.us-east-1.amazonaws.com/key'
            elsewhere = stub_ok(aws_target)
            stub_request(:get, fips).to_return(
              { status: 307, headers: { 'Location' => aws_target } },
              { status: 200, body: 'data' }
            )

            resp = client.get_object(bucket: 'bucket', key: 'key')

            expect(resp.body.read).to eq('data')
            expect(a_request(:get, fips)).to have_been_made.twice
            expect(elsewhere).not_to have_been_requested
          end
        end

        context 'with an SDK-resolved GovCloud endpoint' do
          let(:original) { 'https://bucket.s3.us-gov-west-1.amazonaws.com/key' }

          before { client_opts[:region] = 'us-gov-west-1' }

          it 'follows a redirect to a GovCloud S3 host' do
            target = 'https://bucket.s3.us-gov-east-1.amazonaws.com/key'
            stub_redirect(original, target)
            stub_ok(target)

            resp = client.get_object(bucket: 'bucket', key: 'key')

            expect(resp.body.read).to eq('data')
          end

          {
            'a commercial regional S3 host' => 'https://bucket.s3.us-west-2.amazonaws.com/key',
            'a commercial global S3 host' => 'https://bucket.s3.amazonaws.com/key'
          }.each do |description, target|
            it "does not follow a redirect to #{description}" do
              stub_redirect(original, target)

              expect_not_followed(stub_ok(target))
            end
          end
        end

        context 'with a configured Amazon S3 endpoint' do
          let(:original) { 'https://bucket.s3.amazonaws.com/key' }

          before { client_opts[:endpoint] = 'https://s3.amazonaws.com' }

          it 'follows a redirect to an Amazon S3 host in the same partition' do
            target = 'https://bucket.s3.us-west-2.amazonaws.com/key'
            stub_redirect(original, target)
            stub_ok(target)

            resp = client.get_object(bucket: 'bucket', key: 'key')

            expect(resp.body.read).to eq('data')
          end

          {
            'a non-S3 AWS host' => 'https://abc123.execute-api.us-west-2.amazonaws.com/key',
            'an HTTP downgrade' => 'http://bucket.s3.us-west-2.amazonaws.com/key'
          }.each do |description, target|
            it "does not follow a redirect to #{description}" do
              stub_redirect(original, target)

              expect_not_followed(stub_ok(target))
            end
          end
        end

        context 'with a configured Amazon S3 endpoint over HTTP' do
          let(:original) { 'http://bucket.s3.amazonaws.com/key' }

          before { client_opts[:endpoint] = 'http://s3.amazonaws.com' }

          it 'follows a redirect to an Amazon S3 host in the same partition' do
            target = 'http://bucket.s3-us-west-2.amazonaws.com/key'
            stub_redirect(original, target)
            stub_ok(target)

            resp = client.get_object(bucket: 'bucket', key: 'key')

            expect(resp.body.read).to eq('data')
          end

          it 'does not follow a redirect to a non-S3 host' do
            target = 'http://169.254.169.254/latest/meta-data/'
            stub_redirect(original, target)

            expect_not_followed(stub_ok(target))
          end
        end

        {
          'a non-S3 AWS host' => 'https://abc123.execute-api.us-west-2.amazonaws.com',
          'an S3 website endpoint' => 'http://site.s3-website-us-east-1.amazonaws.com'
        }.each do |description, endpoint|
          context "with a custom endpoint on #{description}" do
            it 'does not follow a redirect to an Amazon S3 host' do
              client_opts.merge!(endpoint: endpoint, force_path_style: true)
              target = 'https://bucket.s3.us-west-2.amazonaws.com/key'
              stub_redirect("#{endpoint}/bucket/key", target)

              expect_not_followed(stub_ok(target))
            end
          end
        end

        context 'with a custom endpoint' do
          let(:original) { 'http://localhost:9000/bucket/key' }

          before do
            client_opts.merge!(endpoint: 'http://localhost:9000', force_path_style: true)
          end

          {
            'an absolute' => 'http://localhost:9000/bucket/key?retry=1',
            'a relative' => '/bucket/key?retry=1'
          }.each do |description, location|
            it "follows #{description} redirect on the same origin" do
              stub_redirect(original, location)
              stub_ok("#{original}?retry=1")

              resp = client.get_object(bucket: 'bucket', key: 'key')

              expect(resp.body.read).to eq('data')
            end
          end

          {
            'an instance metadata address' => 'http://169.254.169.254/latest/meta-data/',
            'another port' => 'http://localhost:9001/bucket/key',
            'another scheme' => 'https://localhost:9000/bucket/key',
            'an Amazon S3 host' => 'https://bucket.s3.us-west-2.amazonaws.com/key'
          }.each do |description, target|
            it "does not follow a redirect to #{description}" do
              stub_redirect(original, target)

              expect_not_followed(stub_ok(target))
            end
          end

          it 'treats an endpoint from AWS_ENDPOINT_URL as custom' do
            client_opts.delete(:endpoint)
            ENV['AWS_ENDPOINT_URL'] = 'http://localhost:9000'
            target = 'https://bucket.s3.us-west-2.amazonaws.com/key'
            stub_redirect(original, target)

            expect_not_followed(stub_ok(target))
          end
        end
      end
    end
  end
end
