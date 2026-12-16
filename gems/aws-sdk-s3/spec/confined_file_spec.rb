# frozen_string_literal: true

require_relative 'spec_helper'
require 'tmpdir'

module Aws
  module S3
    describe ConfinedFile do
      let(:root) { Dir.mktmpdir }
      let(:outside) { Dir.mktmpdir }
      let(:dir) { File.join(root, 'dir') }

      before do
        Dir.mkdir(dir)
        File.write(File.join(dir, 'file.txt'), 'public')
        File.write(File.join(outside, 'file.txt'), 'secret')
      end

      after do
        FileUtils.rm_rf(root)
        FileUtils.rm_rf(outside)
      end

      def listed_stat(relative_path)
        File.lstat(File.join(root, relative_path))
      end

      def read_confined(relative_path, stat = listed_stat(relative_path))
        ConfinedFile.open(root, relative_path, stat, &:read)
      end

      def replace_dir_with_symlink_after_check
        allow(File).to receive(:lstat).and_wrap_original do |m, path|
          m.call(path).tap do
            if path == dir
              File.rename(dir, "#{dir}.orig")
              File.symlink(outside, dir)
            end
          end
        end
      end

      def location_reported?
        RUBY_ENGINE == 'ruby' && RUBY_PLATFORM.match?(/linux|darwin/)
      end

      describe '.open' do
        it 'yields the listed file opened for binary reading and closes it' do
          yielded = nil
          result = ConfinedFile.open(root, 'dir/file.txt', listed_stat('dir/file.txt')) do |file|
            yielded = file
            [file.external_encoding, file.read]
          end

          expect(result).to eq([Encoding::BINARY, 'public'])
          expect(yielded).to be_closed
        end

        it 'opens a file with a non-ASCII name below a root with a non-ASCII name' do
          accented_root = File.join(root, 'José')
          Dir.mkdir(accented_root)
          File.write(File.join(accented_root, 'café.txt'), 'accent')
          stat = File.lstat(File.join(accented_root, 'café.txt'))

          expect(ConfinedFile.open(accented_root, 'café.txt', stat, &:read)).to eq('accent')
        end

        it 'opens a hard-linked file while another of its names is opened' do
          other_name = File.join(dir, 'file.txt')
          File.link(other_name, File.join(root, 'link.txt'))
          held = []
          allow(File).to receive(:open).and_wrap_original do |m, *args, **kwargs|
            m.call(*args, **kwargs).tap { held << m.call(other_name) if args.first.to_s.end_with?('link.txt') }
          end

          expect(read_confined('link.txt')).to eq('public')
        ensure
          held&.each(&:close)
        end

        context 'where the platform reports where an open file is' do
          before do
            skip 'only CRuby on Linux and macOS report where an open file is' unless location_reported?
            expect(ConfinedFile.send(:opened_dir_path, root)).not_to be_nil
          end

          it 'raises when a directory is replaced with a symbolic link after it is checked' do
            replace_dir_with_symlink_after_check
            stat = File.lstat(File.join(outside, 'file.txt'))

            expect do
              read_confined('dir/file.txt', stat)
            end.to raise_error(IOError, /was opened through a symbolic link/)
          end

          it 'opens a file replaced by a rename after it was listed' do
            stat = listed_stat('dir/file.txt')
            File.write(File.join(dir, 'new.txt'), 'new')
            File.rename(File.join(dir, 'new.txt'), File.join(dir, 'file.txt'))

            expect(read_confined('dir/file.txt', stat)).to eq('new')
          end
        end

        context 'where the platform cannot report where an open file is' do
          before { allow(ConfinedFile).to receive(:opened_dir_path).and_return(nil) }

          it 'raises and closes the file when a directory is replaced with a symbolic link after it is checked' do
            stat = listed_stat('dir/file.txt')
            replace_dir_with_symlink_after_check
            opened = nil
            allow(File).to receive(:open).and_wrap_original do |m, *args, **kwargs|
              opened = m.call(*args, **kwargs)
            end

            expect do
              read_confined('dir/file.txt', stat)
            end.to raise_error(IOError, /was replaced after its directory was listed/)
            expect(opened).to be_closed
          end
        end

        it 'raises without blocking when the file is replaced with a FIFO', thread_report_on_exception: false do
          stat = listed_stat('dir/file.txt')
          path = File.join(dir, 'file.txt')
          File.delete(path)
          File.mkfifo(path)

          opener = Thread.new { read_confined('dir/file.txt', stat) }
          # join returns nil, without raising, if the open is still blocked after the timeout.
          expect { opener.join(5) }.to raise_error(IOError, /is not a regular file/)
        ensure
          opener&.kill
        end

        ['', './file.txt', '../file.txt', 'dir//file.txt'].each do |relative_path|
          it "rejects #{relative_path.inspect}" do
            expect do
              read_confined(relative_path, listed_stat('dir/file.txt'))
            end.to raise_error(ArgumentError, /is not a path below the root directory/)
          end
        end
      end
    end
  end
end
