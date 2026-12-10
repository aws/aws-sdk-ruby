# frozen_string_literal: true

module AwsDocs
  # Writes YARD's per-object HTML pages with forked worker processes.
  #
  # The parent process parses the code and writes the shared pages (assets,
  # indexes, lists, README). Only the per-object pages are split across
  # workers. Each page depends only on the parsed registry, which the forked
  # workers share with the parent copy-on-write.
  #
  # Pinned group N is rendered first by worker N. After that, every worker
  # pulls the remaining objects from a shared queue (a pipe of indexes), so
  # workers that finish early keep picking up work.
  #
  # Environment:
  #   DOCS_WORKERS  number of worker processes (default 1, which disables this)
  #   DOCS_PIN      comma separated groups, each rendered first by its own worker
  module Parallel
    # These two services have the most pages.
    DEFAULT_PIN = %w[Aws::EC2 Aws::QuickSight].freeze

    # Queue entries are fixed size and smaller than PIPE_BUF, so each write is
    # atomic and each read gets exactly one entry.
    ENTRY = 'L'
    ENTRY_SIZE = 4

    module_function

    def workers
      return 1 unless Process.respond_to?(:fork)

      Integer(ENV.fetch('DOCS_WORKERS', '1'), exception: false) || 1
    end

    def enabled?
      workers > 1
    end

    def pins
      ENV.fetch('DOCS_PIN', DEFAULT_PIN.join(',')).split(',').map(&:strip).reject(&:empty?)
    end

    # "Aws::EC2::Client" => "Aws::EC2", "Seahorse::Client" => "Seahorse"
    def group(path)
      parts = path.to_s.split('::')
      parts[0] == 'Aws' && parts.size > 1 ? parts[0, 2].join('::') : parts[0].to_s
    end

    # Returns [firsts, rest]: firsts[i] is what worker i renders before
    # pulling from the queue; rest is the queue, in path order.
    def plan(objects, workers, pins = [])
      raise ArgumentError, 'workers must be >= 1' if workers < 1

      firsts = Array.new(workers) { [] }
      pinned, rest = objects.partition { |o| pins.include?(group(o.path)) }
      pinned.each { |o| firsts[pins.index(group(o.path)) % workers] << o }
      [firsts, rest.sort_by { |o| o.path.to_s }]
    end

    # Calls +render+ with each object inside a forked worker. +render+ returns
    # false when a page failed (already logged). Raises if any worker fails.
    def each_in_workers(objects, &render)
      firsts, rest = plan(objects, workers, pins)
      log "#{objects.size} objects, #{workers} workers, " \
          "pinned per worker=#{firsts.map(&:size).inspect}, queued=#{rest.size}, pinned=#{pins.inspect}"

      # Move the registry to the old GC generation so workers share more memory.
      Process.respond_to?(:warmup) ? Process.warmup : GC.start
      $stdout.flush
      $stderr.flush

      started = now
      reader, writer = IO.pipe
      pids = {}
      firsts.each_with_index do |first, i|
        pid = Process.fork do
          writer.close
          run_worker(i, first, rest, reader, &render)
        end
        pids[pid] = i
      end
      reader.close

      begin
        rest.each_index { |n| writer.syswrite([n].pack(ENTRY)) }
      rescue Errno::EPIPE
        log 'all workers exited before the queue was drained'
      ensure
        writer.close
      end

      failed = []
      until pids.empty?
        pid, status = Process.wait2
        i = pids.delete(pid)
        failed << "worker #{i} (#{status.inspect})" unless status.success?
      end
      log format('all workers finished after %.1fs', now - started)
      raise "parallel docs workers failed: #{failed.join(', ')}" unless failed.empty?
    end

    # Raises unless every expected page exists, so a worker that silently
    # dropped pages fails the build instead of publishing incomplete docs.
    def verify!(basepath, paths)
      missing = paths.reject { |p| File.exist?(File.join(basepath, p)) }
      return if missing.empty?

      raise "parallel docs: #{missing.size} pages missing, e.g. #{missing.first(5).inspect}"
    end

    def run_worker(index, first, rest, queue, &render)
      YARD::Logger.instance.show_progress = false
      started = now
      errors = first.count { |object| !render.call(object) }
      pinned_secs = now - started
      pages = first.size
      while (n = next_index(queue))
        pages += 1
        errors += 1 unless render.call(rest[n])
      end
      log format('[worker %<i>d] %<n>d pages (%<p>d pinned in %<ps>.1fs) in %<s>.1fs, page errors=%<e>d',
                 i: index, n: pages, p: first.size, ps: pinned_secs, s: now - started, e: errors)
      $stdout.flush
      $stderr.flush
      Process.exit!(0) # skip the parent's at_exit handlers
    rescue Exception => e # rubocop:disable Lint/RescueException
      warn "[docs-par] [worker #{index}] FATAL #{e.class}: #{e.message}"
      warn Array(e.backtrace).first(10).join("\n")
      $stdout.flush
      $stderr.flush
      Process.exit!(1)
    end

    # Next queued index, or nil once the parent has closed the queue.
    def next_index(queue)
      queue.sysread(ENTRY_SIZE).unpack1(ENTRY)
    rescue EOFError
      nil
    end

    def log(message)
      warn "[docs-par] #{message}"
    end

    def now
      Process.clock_gettime(Process::CLOCK_MONOTONIC)
    end
  end
end
