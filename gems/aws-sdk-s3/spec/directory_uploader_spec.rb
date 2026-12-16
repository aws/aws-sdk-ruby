# frozen_string_literal: true

require_relative 'transfer_manager_spec_helper'

module Aws
  module S3
    describe DirectoryUploader do
      let(:client) { Aws::S3::Client.new(stub_responses: true) }
      let(:executor) { DefaultExecutor.new }
      let(:uploader) { DirectoryUploader.new(client: client, executor: executor) }

      describe '#initialize' do
        it 'accepts client and executor options' do
          expect(uploader.client).to be(client)
          expect(uploader.executor).to be(executor)
        end
      end

      describe '#upload' do
        let(:temp_dir) { Dir.mktmpdir }

        before do
          FileUtils.mkdir_p(temp_dir) unless Dir.exist?(temp_dir)
          TransferManagerSpecHelper.create_test_directory_structure(temp_dir)
        end

        after do
          FileUtils.rm_rf(temp_dir)
        end

        it 'handles empty directory' do
          empty_dir = Dir.mktmpdir
          result = uploader.upload(empty_dir, 'test-bucket')

          expect(result[:completed_uploads]).to eq(0)
          expect(result[:failed_uploads]).to eq(0)
          FileUtils.rm_rf(empty_dir)
        end

        it 'raises when directory does not exist', thread_report_on_exception: false do
          expect do
            uploader.upload('/nonexistent/path', 'test-bucket')
          end.to raise_error(ArgumentError, /Invalid directory/)
        end

        it 'can be aborted mid-upload' do
          call_count = 0
          mutex = Mutex.new
          allow(client).to receive(:put_object) do
            uploader.abort if mutex.synchronize { (call_count += 1) == 2 }
          end

          expect do
            uploader.upload(temp_dir, 'test-bucket')
          end.to raise_error(DirectoryUploadError)
        end

        it 'raises when directory traversal fails', thread_report_on_exception: false do
          allow(File).to receive(:lstat).and_call_original
          allow(File).to receive(:lstat).with(/small\.txt/).and_raise(Errno::EACCES, 'Permission denied')
          expect do
            uploader.upload(temp_dir, 'test-bucket', recursive: true, ignore_failure: true)
          end.to raise_error(DirectoryUploadError, /Directory traversal failed/)
        end

        context 'recursive' do
          it 'uploads recursively when true' do
            result = uploader.upload(temp_dir, 'test-bucket', recursive: true)

            expect(result[:completed_uploads]).to eq(9)
            expect(result[:failed_uploads]).to eq(0)
          end

          it 'uploads only direct files when false' do
            result = uploader.upload(temp_dir, 'test-bucket')

            expect(result[:completed_uploads]).to eq(5)
          end
        end

        context 's3 prefix' do
          it 'applies prefixes to all keys when set' do
            uploaded_keys = []
            mutex = Mutex.new
            allow(client).to receive(:put_object) { |p| mutex.synchronize { uploaded_keys << p[:key] } }
            result = uploader.upload(temp_dir, 'test-bucket', s3_prefix: 'uploads', recursive: true)

            expect(uploaded_keys).to all(start_with('uploads/'))
            expect(uploaded_keys.length).to eq(9)
            expect(result[:completed_uploads]).to eq(9)
          end
        end

        context 'follow_symlinks option' do
          it 'follows symlinks and skips cycles when true' do
            result = uploader.upload(temp_dir, 'test-bucket', recursive: true, follow_symlinks: true)
            expect(result[:completed_uploads]).to eq(14)
            expect(result[:failed_uploads]).to eq(0)
          end
        end

        context 'ignore_failure option' do
          it 'stops uploading after failure by default' do
            client.stub_responses(:put_object, 'AccessDenied')
            expect do
              uploader.upload(temp_dir, 'test-bucket', ignore_failure: false)
            end.to raise_error(DirectoryUploadError)
          end

          it 'continues uploading after failure when true' do
            client.stub_responses(:put_object, lambda { |context|
              %w[small.txt medium.log].include?(context.params[:key]) ? 'AccessDenied' : {}
            })

            result = uploader.upload(temp_dir, 'test-bucket', ignore_failure: true)
            expect(result[:completed_uploads]).to eq(3)
            expect(result[:failed_uploads]).to eq(2)
            expect(result[:errors].length).to eq(2)
          end
        end

        context 'filter callbacks' do
          it 'excludes files' do
            uploaded_keys = []
            mutex = Mutex.new
            allow(client).to receive(:put_object) { |p| mutex.synchronize { uploaded_keys << p[:key] } }
            filter_callback = ->(_path, file) { !file.end_with?('.bin') }
            result = uploader.upload(temp_dir, 'test-bucket', filter_callback: filter_callback)

            expect(uploaded_keys).not_to include('huge.bin')
            expect(result[:completed_uploads]).to eq(4)
          end

          it 'applies only to files when uploading recursively' do
            uploaded_keys = []
            mutex = Mutex.new
            allow(client).to receive(:put_object) { |p| mutex.synchronize { uploaded_keys << p[:key] } }
            filter_callback = ->(_path, file) { File.extname(file) == '.jpg' }
            result = uploader.upload(temp_dir, 'test-bucket', recursive: true, filter_callback: filter_callback)

            expect(uploaded_keys).to contain_exactly('images/photo1.jpg', 'images/thumbnails/thumb.jpg')
            expect(result[:completed_uploads]).to eq(2)
          end

          it 'raises instead of hanging when the callback raises a non-StandardError',
             thread_report_on_exception: false do
            filter_callback = ->(_path, file) { file == 'medium.log' ? raise(SystemStackError, 'filter failed') : true }
            upload = Thread.new { uploader.upload(temp_dir, 'test-bucket', filter_callback: filter_callback) }

            expect { upload.join(5) }.to raise_error(SystemStackError, 'filter failed')
          end
        end

        context 'request callbacks' do
          it 'modifies upload parameters' do
            uploaded_params = []
            mutex = Mutex.new
            allow(client).to receive(:put_object) { |p| mutex.synchronize { uploaded_params << p } }
            request_callback = lambda do |_path, params|
              params[:storage_class] = 'GLACIER'
              params
            end

            uploader.upload(temp_dir, 'test-bucket', request_callback: request_callback)
            expect(uploaded_params).to all(include(storage_class: 'GLACIER'))
          end
        end

      end

      describe '#upload when the tree changes during a follow_symlinks: false upload' do
        let(:source_dir) { Dir.mktmpdir }
        let(:outside_dir) { Dir.mktmpdir }
        let(:sub_dir) { File.join(source_dir, 'sub') }
        let(:uploaded_bodies) { [] }

        before do
          Dir.mkdir(sub_dir)
          File.write(File.join(source_dir, 'root.txt'), 'public root')
          File.write(File.join(sub_dir, 'file.txt'), 'public sub')
          File.write(File.join(outside_dir, 'root.txt'), 'SECRET')
          File.write(File.join(outside_dir, 'file.txt'), 'SECRET')
          mutex = Mutex.new
          allow(client).to receive(:put_object) { |p| mutex.synchronize { uploaded_bodies << p[:body].read } }
        end

        after do
          FileUtils.rm_rf(source_dir)
          FileUtils.rm_rf(outside_dir)
        end

        def replace_with_symlink(path, target)
          File.rename(path, "#{path}.orig")
          File.symlink(target, path)
        end

        it 'uploads the contents of the listed files' do
          result = uploader.upload(source_dir, 'test-bucket', recursive: true)

          expect(result).to eq(completed_uploads: 2, failed_uploads: 0)
          expect(uploaded_bodies).to contain_exactly('public root', 'public sub')
        end

        it 'does not read through a directory replaced with a symbolic link before it is listed' do
          allow(Dir).to receive(:each_child).and_wrap_original do |m, dir, *args, &block|
            replace_with_symlink(sub_dir, outside_dir) if dir == sub_dir
            m.call(dir, *args, &block)
          end

          result = uploader.upload(source_dir, 'test-bucket', recursive: true, ignore_failure: true)

          expect(uploaded_bodies).to eq(['public root'])
          expect(result[:failed_uploads]).to eq(2)
          expect(result[:errors].map(&:message)).to all(match(/is not a directory or is a symbolic link/))
        end

        it 'does not read through a file replaced with a symbolic link after it is listed' do
          request_callback = lambda do |path, params|
            replace_with_symlink(path, File.join(outside_dir, 'root.txt')) if path.end_with?('root.txt')
            params
          end

          result = uploader.upload(source_dir, 'test-bucket', request_callback: request_callback, ignore_failure: true)

          expect(uploaded_bodies).to be_empty
          expect(result[:failed_uploads]).to eq(1)
          expect(result[:errors].first).to be_a(Errno::ELOOP)
        end

        it 'fails a multipart upload whose file is replaced with a symbolic link after it is opened' do
          large_path = File.join(source_dir, 'large.bin')
          File.write(large_path, 'a' * MultipartFileUploader::MIN_PART_SIZE)
          File.delete(File.join(source_dir, 'root.txt'))
          client.stub_responses(:create_multipart_upload, lambda { |_context|
            link = "#{large_path}.link"
            File.symlink(File.join(outside_dir, 'root.txt'), link)
            File.rename(link, large_path)
            { upload_id: 'upload-id' }
          })
          expect(client).to receive(:abort_multipart_upload).and_call_original

          result = uploader.upload(
            source_dir, 'test-bucket', multipart_threshold: MultipartFileUploader::MIN_PART_SIZE, ignore_failure: true
          )

          expect(result[:failed_uploads]).to eq(1)
          expect(result[:errors].first).to be_a(MultipartUploadError)
          expect(result[:errors].first.message).to match(/no longer refers to the file being uploaded/)
        end
      end
    end
  end
end
