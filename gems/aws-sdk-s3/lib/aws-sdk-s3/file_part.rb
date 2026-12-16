# frozen_string_literal: true

module Aws
  module S3

    # A utility class that provides an IO-like interface to a portion of a file
    # on disk.
    # @api private
    class FilePart

      # A FIFO swapped in for an open file must not block the reopen; regular files ignore NONBLOCK.
      REOPEN_FLAGS = File::RDONLY | (Gem.win_platform? ? 0 : File::NONBLOCK)
      private_constant :REOPEN_FLAGS

      # @option options [required, String, Pathname, File, Tempfile] :source
      #   The file to upload.
      #
      # @option options [required, Integer] :offset The file part will read
      #   starting at this byte offset.
      #
      # @option options [required, Integer] :size The maximum number of bytes to
      #   read from the `:offset`.
      def initialize(options = {})
        @source = options[:source]
        @first_byte = options[:offset]
        @last_byte = @first_byte + options[:size]
        @size = options[:size]
        @file = nil
      end

      # @return [String, Pathname, File, Tempfile]
      attr_reader :source

      # @return [Integer]
      attr_reader :first_byte

      # @return [Integer]
      attr_reader :last_byte

      # @return [Integer]
      attr_reader :size

      def read(bytes = nil, output_buffer = nil)
        open_file unless @file
        read_from_file(bytes, output_buffer)
      end

      def rewind
        if @file
          @file.seek(@first_byte)
          @position = @first_byte
        end
        0
      end

      def close
        @file.close if @file
      end

      private

      def open_file
        if @source.respond_to?(:to_io)
          @file = File.open(@source, REOPEN_FLAGS, binmode: true)
          check_same_file
        else
          @file = File.open(@source, 'rb')
        end
        rewind
      end

      # An open file is reopened by its path, which may now name a different file.
      def check_same_file
        source = @source.to_io
        return if source.closed?

        opened = @file.stat
        expected = source.stat
        return if opened.dev == expected.dev && opened.ino == expected.ino

        path = @file.path
        @file.close
        @file = nil
        raise IOError, "#{path} no longer refers to the file being uploaded"
      end

      def read_from_file(bytes, output_buffer)
        length = [remaining_bytes, *bytes].min
        data   = @file.read(length, output_buffer)

        @position += data ? data.bytesize : 0

        data.to_s unless bytes && (data.nil? || data.empty?)
      end

      def remaining_bytes
        @last_byte - @position
      end

    end
  end
end
