# frozen_string_literal: true

module AwsDocs
  # Writes YARD's per-object HTML pages with forked worker processes.
  #
  # The parent process parses the code and writes the shared pages (assets,
  # indexes, lists, README). Only the per-object pages are split across
  # workers. Each page depends only on the parsed registry, which the forked
  # workers share with the parent copy-on-write.
  #
  # Environment:
  #   DOCS_WORKERS  number of worker processes (default 1, which disables this)
  #   DOCS_PIN      comma separated groups kept together on worker 0
  module Parallel
    # These two services have the most pages.
    # TEMP: pinning disabled for perf testing. Restore: %w[Aws::EC2 Aws::QuickSight]
    DEFAULT_PIN = [].freeze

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

    # Pinned groups go to worker 0; everything else goes, in path order, to
    # the worker with the fewest objects so far.
    def partition(objects, workers, pins = [])
      raise ArgumentError, 'workers must be >= 1' if workers < 1

      buckets = Array.new(workers) { [] }
      pinned, rest = objects.partition { |o| pins.include?(group(o.path)) }
      buckets[0].concat(pinned)
      loads = buckets.map(&:size)
      rest.sort_by { |o| o.path.to_s }.each do |object|
        i = loads.index(loads.min)
        buckets[i] << object
        loads[i] += 1
      end
      buckets
    end

    # Calls +render+ with each object inside a forked worker. +render+ returns
    # false when a page failed (already logged). Raises if any worker fails.
    def each_in_workers(objects, &render)
      buckets = partition(objects, workers, pins)
      log "#{objects.size} objects, #{workers} workers, " \
          "pages per worker=#{buckets.map(&:size).inspect}, pinned=#{pins.inspect}"

      # Move the registry to the old GC generation so workers share more memory.
      Process.respond_to?(:warmup) ? Process.warmup : GC.start
      $stdout.flush
      $stderr.flush

      started = now
      pids = {}
      buckets.each_with_index do |bucket, i|
        next if bucket.empty?

        pids[Process.fork { run_worker(i, bucket, &render) }] = i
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

    def run_worker(index, bucket, &render)
      YARD::Logger.instance.show_progress = false
      started = now
      errors = bucket.count { |object| !render.call(object) }
      log format('[worker %<i>d] %<n>d pages in %<s>.1fs, page errors=%<e>d',
                 i: index, n: bucket.size, s: now - started, e: errors)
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

    def log(message)
      warn "[docs-par] #{message}"
    end

    def now
      Process.clock_gettime(Process::CLOCK_MONOTONIC)
    end
  end
end
