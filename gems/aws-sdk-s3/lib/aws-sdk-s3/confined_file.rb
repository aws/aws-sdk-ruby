# frozen_string_literal: true

module Aws
  module S3
    # @api private
    # Opens a file below a root directory without following a symbolic link in any path component below that root.
    #
    # Ruby has no `openat`, so every directory between the root and the file is checked with `lstat`, and the file is
    # then opened by path. A directory swapped for a symbolic link between that check and the open would redirect the
    # open, so where the platform reports it, the opened file must be located at the expected path below the root, and
    # elsewhere it must be the listed file. The root directory itself, and its ancestors, are trusted.
    module ConfinedFile
      # A FIFO swapped in for the file must not block the open; regular files ignore NONBLOCK.
      OPEN_FLAGS = File::RDONLY |
                   (defined?(File::NOFOLLOW) ? File::NOFOLLOW : 0) |
                   (Gem.win_platform? ? 0 : File::NONBLOCK)

      # From macOS <sys/fcntl.h>.
      F_GETPATH = 50

      OPENED_PATH_SOURCE =
        if RUBY_ENGINE != 'ruby'
          nil
        elsif RUBY_PLATFORM.include?('linux') && File.directory?('/proc/self/fd')
          :proc
        elsif RUBY_PLATFORM.include?('darwin')
          :fcntl
        end

      private_constant :OPEN_FLAGS, :F_GETPATH, :OPENED_PATH_SOURCE

      class << self
        # Yields the file opened for binary reading and closes it afterwards.
        #
        # @param [String] root The directory the file must stay below.
        # @param [String] relative_path The path of the file below `root`, using `/` as the separator.
        # @param [File::Stat] listed_stat The `lstat` of the file when the directory was listed.
        # @return The block's value.
        # @raise [IOError] If a directory below `root` is a symbolic link, or the opened file is not a regular
        #   file at the expected path.
        # @raise [SystemCallError] If the file is a symbolic link or cannot be opened.
        def open(root, relative_path, listed_stat)
          file = open_confined(root, relative_path, listed_stat)
          begin
            yield file
          ensure
            file.close
          end
        end

        private

        def open_confined(root, relative_path, listed_stat)
          names = split(relative_path)
          check_directories(root, names)
          path = File.join(root, *names)
          file = File.open(path, OPEN_FLAGS, binmode: true)
          check_opened_file(file, path, root, names, listed_stat)
          file
        rescue StandardError
          file&.close
          raise
        end

        # Each name is resolved one at a time, so a "." or ".." would step outside the walk.
        def split(relative_path)
          names = relative_path.split('/', -1)
          if names.empty? || names.any? { |name| name.empty? || name == '.' || name == '..' }
            raise ArgumentError, "#{relative_path.inspect} is not a path below the root directory"
          end

          names
        end

        def check_directories(root, names)
          names[0...-1].inject(root) do |parent, name|
            dir = File.join(parent, name)
            raise IOError, "#{dir} is not a directory or is a symbolic link" unless File.lstat(dir).directory?

            dir
          end
        end

        # Where the opened file can be located, a file replaced by a rename since the listing is still uploaded, as in
        # the Java SDK. Elsewhere it must be the listed file, since a replacement cannot be told apart from a redirected
        # open.
        def check_opened_file(file, path, root, names, listed_stat)
          stat = file.stat
          raise IOError, "#{path} is not a regular file" unless stat.file?

          opened_path = opened_file_path(file, stat)
          root_path = opened_dir_path(root) if opened_path
          if root_path
            # Paths are compared as bytes: the reported path is binary and the names are in the filesystem encoding.
            expected_path = File.join(root_path, *names.map(&:b))
            raise IOError, "#{path} was opened through a symbolic link" unless opened_path == expected_path
          elsif !same_file?(listed_stat, stat)
            raise IOError, "#{path} was replaced after its directory was listed"
          end
        end

        def same_file?(listed_stat, opened_stat)
          return listed_stat.dev == opened_stat.dev && listed_stat.ino == opened_stat.ino unless Gem.win_platform?

          # On Windows a stat by path reports the drive as its device, unlike a stat of an open file. CRuby takes the
          # inode from the file ID in both, but leaves it 0 when it cannot open the file to stat it.
          RUBY_ENGINE != 'ruby' || listed_stat.ino.zero? || listed_stat.ino == opened_stat.ino
        end

        # The root is located the same way as the file, so case and Unicode normalization differences between the
        # given root and the names on disk do not matter.
        def opened_dir_path(root)
          return unless OPENED_PATH_SOURCE

          Dir.open(root) { |dir| opened_path(dir.fileno) }
        rescue NotImplementedError, SystemCallError
          nil
        end

        def opened_file_path(file, stat)
          return unless OPENED_PATH_SOURCE

          # macOS may report any one of a hard-linked file's names.
          return if OPENED_PATH_SOURCE == :fcntl && stat.nlink > 1

          opened_path(file.fileno)
        end

        def opened_path(descriptor)
          return File.readlink("/proc/self/fd/#{descriptor}").b if OPENED_PATH_SOURCE == :proc

          buffer = "\0" * 1024
          IO.for_fd(descriptor, autoclose: false).fcntl(F_GETPATH, buffer)
          buffer.unpack1('Z*')
        end
      end
    end
  end
end
