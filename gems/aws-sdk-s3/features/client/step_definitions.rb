# frozen_string_literal: true

require 'openssl'
require 'securerandom'

Before('@s3', '@client') do
  @client = Aws::S3::Client.new
  @created_buckets = []
end

After('@s3', '@client') do
  @created_buckets.each do |bucket|
    loop do
      object_versions = @client.list_object_versions(bucket: bucket)
      objects = object_versions.data.versions.map do |v|
        { key: v.key, version_id: v.version_id }
      end
      break if objects.empty?

      @client.delete_objects(bucket: bucket, delete: { objects: objects })
    end
    @client.delete_bucket(bucket: bucket)
  end
end

def create_bucket(options = {})
  unless options[:bucket]
    @bucket_name = "aws-sdk-test-#{Time.now.to_i}-#{rand(1000)}"
    options[:bucket] = @bucket_name
  end
  if @client.config.region != 'us-east-1' &&
     !options[:create_bucket_configuration]
    options[:create_bucket_configuration] = {
      location_constraint: @client.config.region
    }
  end

  options[:object_ownership] ||= 'ObjectWriter'

  @client.create_bucket(options)
  @client.wait_until(:bucket_exists, bucket: @bucket_name)
  @client.delete_public_access_block(bucket: @bucket_name)
  @created_buckets << @bucket_name
end

When(/^I force path style requests$/) do
  @client = Aws::S3::Client.new(force_path_style: true)
end

Given(/^I am using the S3 "(.*?)" region$/) do |region|
  @client = Aws::S3::Client.new(region: region)
end

When(/^I create a bucket$/) do
  create_bucket
end

Given(/^I create a DNS compatible bucket$/) do
  create_bucket
end

When(/^I create a bucket with the location constraint "(.*?)"$/) do |loc|
  create_bucket(create_bucket_configuration: { location_constraint: loc })
end

Then(/^the bucket should have a location constraint of "(.*?)"$/) do |loc|
  resp = @client.get_bucket_location(bucket: @bucket_name)
  expect(resp.data.location_constraint).to eq(loc)
end

Then(/^the bucket should exist$/) do
  expect do
    @client.get_bucket_location(bucket: @bucket_name)
  end.not_to raise_error
end

Then(/^I should be able to HEAD the bucket$/) do
  expect { @client.head_bucket(bucket: @bucket_name) }.not_to raise_error
end

When(/^I delete the bucket$/) do
  @client.delete_bucket(bucket: @bucket_name)
  @created_buckets.delete(@bucket_name)
end

Then(/^the bucket should not exist$/) do
  eventually(upto: 60) do
    begin
      @client.get_bucket_location(bucket: @bucket_name)
    rescue StandardError => e
      @error = e
    end
    expect(@error).to be_kind_of(Aws::S3::Errors::NoSuchBucket)
  end
end

When(/^I put nothing to the key "(.*?)"$/) do |key|
  @client.put_object(bucket: @bucket_name, key: key)
end

When(/^I put "(.*?)" to the key "(.*?)"$/) do |data, key|
  @response = @client.put_object(bucket: @bucket_name, key: key, body: data)
end

When(/^I put the test png to the key "(.*?)"$/) do |key|
  file = File.open(File.join(File.dirname(__FILE__), 'test.png'), 'rb')
  @client.put_object(bucket: @bucket_name, key: key, body: file)
  file.close
end

Then(/^the object with the key "(.*?)" should have a content length of (\d+)$/) do |key, size|
  resp = @client.head_object(bucket: @bucket_name, key: key)
  expect(resp.data.content_length).to eq(size.to_i)
end

When(/^I page s3 objects prefixed "(.*?)" delimited "(.*?)" limit (\d+)$/) do |prefix, delimiter, max_keys|
  @responses = []
  @client.list_objects(
    bucket: @bucket_name,
    prefix: prefix,
    delimiter: delimiter,
    max_keys: max_keys
  ).each do |resp|
    @responses << resp
  end
end

Then(/^I should have received (\d+) responses$/) do |count|
  expect(@responses.size).to eq(count.to_i)
end

Given(/^I am using the S3 "(.*?)" endpoint$/) do |endpoint|
  @client = Aws::S3::Client.new(endpoint: endpoint)
end

When(/^I create a bucket with a DNS compatible name that contains a dot$/) do
  @bucket_name = "aws.#{Time.now.to_i}.sdk"
  create_bucket(bucket: @bucket_name)
end

Then(/^I should be able to delete the bucket$/) do
  @client.delete_bucket(bucket: @bucket_name)
  @created_buckets.delete(@bucket_name)
end

Then(/^the bucket name should be in the request path$/) do
  endpoint = @response.context.http_request.endpoint
  expect(endpoint.path).to include(@bucket_name)
end

Then(/^the bucket name should not be in the request host$/) do
  endpoint = @response.context.http_request.endpoint
  expect(endpoint.host).not_to include(@bucket_name)
end

Then(/^the bucket name should be in the request host$/) do
  endpoint = @response.context.http_request.endpoint
  expect(endpoint.host).to include(@bucket_name)
end

Then(/^the bucket name should not be in the request path$/) do
  endpoint = @response.context.http_request.endpoint
  expect(endpoint.path).not_to include(@bucket_name)
end

When(/^I get the object with the key "(.*?)"$/) do |key|
  @response = @client.get_object(bucket: @bucket_name, key: key)
end

Then(/^the body should be an IO object$/) do
  expect(@response.body).to be_kind_of(StringIO)
end

Then(/^the body #read method should return "(.*?)"$/) do |str|
  expect(@response.body.read).to eq(str)
end

When(/^I put a large object with a broken content-md5$/) do
  begin
    @client.put_object(
      bucket: @bucket_name,
      key: 'key',
      body: '.' * 1024 * 1024,
      content_md5: 'abc'
    )
  rescue StandardError => e
    @error = e
  end
end

Then(/^I should receive an invalid digest error$/) do
  expect(@error).to be_kind_of(Aws::S3::Errors::InvalidDigest)
end

When(/^I put a large object$/) do
  @key = 'large-object'
  @client.put_object(bucket: @bucket_name, key: @key, body: '.' * 1024 * 1024)
end

Then(/^the object should exist$/) do
  @client.head_object(bucket: @bucket_name, key: @key)
end

When(/^I create a (non-secure )?presigned url for "(.*?)" with:$/) do |non_secure, method, params|
  presigner = Aws::S3::Presigner.new(client: @client)
  params = symbolized_params(params)
  params[:bucket] = @bucket_name
  params[:secure] = false if non_secure
  @url = presigner.presigned_url(method.to_sym, params)
end

When(/^I send an HTTP get request for the presigned url$/) do
  uri = URI(@url)
  @resp = Net::HTTP.get_response(uri)
end

Then(/^the response should be "(.*?)"$/) do |expected|
  expect(@resp.body).to eq(expected)
end

When(/^I send an HTTP put request for the presigned url with body "(.*?)"$/) do |body|
  uri = URI(@url)
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = uri.scheme == 'https'
  req = Net::HTTP::Put.new(
    uri.request_uri, 'content-length' => body.bytesize.to_s
  )
  req.body = body
  @resp = http.request(req)
  expect(@resp.code).to eq('200')
end

When(/^I get an object that doesn't exist with a read block$/) do
  @yielded = []
  begin
    @client.get_object(bucket: @bucket_name, key: 'bad-key') do |chunk|
      @yielded << chunk
    end
  rescue StandardError => e
    @error = e
  end
end

Then(/^an error should be raise and the block should not yield$/) do
  expect(@error).to be_kind_of(Aws::S3::Errors::NoSuchKey)
  expect(@yielded).to eq([])
end

When(/^I send an HTTP put request with the content type as "(.*?)"$/) do |content_type|
  uri = URI(@url)
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = uri.scheme == 'https'
  req = Net::HTTP::Put.new(uri.request_uri, 'content-type' => content_type)
  req.body = 'data'
  @resp = http.request(req)
end

When(/^the response should have a (\d+) status code$/) do |code|
  expect(@resp.code.to_i).to eq(code)
end

Then(/^the object "([^"]*)" should have a "([^"]*)" storage class$/) do |key, sc|
  resp = @client.list_objects(bucket: @bucket_name, prefix: key, max_keys: 1)
  expect(resp.contents.first.storage_class).to eq(sc)
end

Then(/^the keys in my bucket should be$/) do |table|
  keys = @client.list_objects(bucket: @bucket_name).contents.map(&:key)
  expect(keys.sort).to eq(table.rows.map(&:first).sort!)
end

Then(/^the presigned URL should use virtual-hosted bucket addressing$/) do
  uri = URI(@url)
  expect(uri.host).to start_with("#{@bucket_name}.")
  expect(uri.path).not_to include(@bucket_name)
end

When(/^I get the bucket location$/) do
  @response = @client.get_bucket_location(bucket: @bucket_name)
end

Then(/^the location constraint should be "([^"]*)"$/) do |lc|
  expect(@response.location_constraint).to eq(lc)
end

Then(/^I can streaming download key "([^"]*)"$/) do |key|
  resp = @client.get_object(bucket: @bucket_name, key: key) do |chunk|
    expect(chunk).to eq('hello world')
  end
  expect(resp.body).to be_a(Aws::S3::Plugins::RetryableBlockIO)
  expect(resp.context[:response_target]).to be_a(Proc)
end

def mrap_access_point
  @mrap_control.get_multi_region_access_point(
    account_id: @mrap_account, name: @mrap_name
  ).access_point
rescue Aws::S3Control::Errors::ServiceError => e
  raise unless e.context.http_response.status_code == 404
end

# MRAP control-plane operations can take up to 30 minutes.
def wait_for_mrap(deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 1800)
  loop do
    access_point = mrap_access_point
    return access_point if yield(access_point)

    raise "Timed out waiting for MRAP #{@mrap_name}" if Process.clock_gettime(Process::CLOCK_MONOTONIC) >= deadline

    sleep 10
  end
end

def cleanup_mrap
  return unless @mrap_bucket

  if @mrap_name
    deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 1800
    # A timed-out create can still be running. Wait before requesting delete.
    wait_for_mrap(deadline) { |point| point && point.status != 'CREATING' }
    @mrap_control.delete_multi_region_access_point(
      account_id: @mrap_account, details: { name: @mrap_name }
    )
    wait_for_mrap(deadline, &:nil?)
    @mrap_name = nil
  end
  Aws::S3::Bucket.new(@mrap_bucket, client: @client).delete!
  @client.wait_until(:bucket_not_exists, bucket: @mrap_bucket)
  @mrap_bucket = nil
rescue StandardError => e
  raise "Cleanup failed for MRAP/bucket #{@mrap_bucket}: #{e.class}: #{e.message}"
end

Given(/^I create a temporary MRAP$/) do
  $LOAD_PATH.unshift(File.expand_path('../../../aws-sdk-s3control/lib', __dir__))
  require 'aws-sdk-s3control'

  identity = Aws::STS::Client.new(
    region: @client.config.region, credentials: @client.config.credentials
  ).get_caller_identity
  @mrap_account = identity.account
  @mrap_control = Aws::S3Control::Client.new(
    region: 'us-west-2', credentials: @client.config.credentials
  )
  name = "aws-sdk-mrap-#{SecureRandom.hex(12)}"
  options = { bucket: name }
  if @client.config.region != 'us-east-1'
    options[:create_bucket_configuration] = {
      location_constraint: @client.config.region
    }
  end
  @client.create_bucket(options)
  @mrap_bucket = name
  @client.wait_until(:bucket_exists, bucket: name)

  @mrap_name = name
  begin
    @mrap_control.create_multi_region_access_point(
      account_id: @mrap_account,
      details: {
        name: name,
        public_access_block: {
          block_public_acls: true, ignore_public_acls: true,
          block_public_policy: true, restrict_public_buckets: true
        },
        regions: [{ bucket: name, bucket_account_id: @mrap_account }]
      }
    )
  rescue Aws::S3Control::Errors::ServiceError => error
    # A rejection without retries created no MRAP; still clean up its bucket.
    if error.context.retries.zero? && (400..499).cover?(error.context.http_response.status_code)
      @mrap_name = nil
    end
    raise
  end
  point = wait_for_mrap do |access_point|
    next false if !access_point || access_point.status == 'CREATING'

    raise "MRAP #{name} creation failed: #{access_point.status}" unless access_point.status == 'READY'

    true
  end
  partition = identity.arn.split(':')[1]
  @bucket_name = "arn:#{partition}:s3::#{@mrap_account}:accesspoint/#{point.alias}"
end

After('@mrap') do
  cleanup_mrap
end
