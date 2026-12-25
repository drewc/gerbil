;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/interface
        :std/actor
        :std/actor/serde
        :std/format
        :std/io/tempfile
        (only-in :std/log LogSink BasicLogger Record INFO DEBUG VERBOSE
                 deflogger current-log-sinks add-system-sink! remove-system-sink!)
        (prefix-in (only-in :std/log/interface Logger) log/)
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/serde/marshal
        :std/serde/unmarshal
        :std/test
        :std/ensemble/host/supervisor/interface
        ./logger
        ./logger/proto
        (only-in ./logger/search !LoggerSearchDone proto:logger/search))
(export logger-test)

(deflogger test-log name: "/test/ensemble/logger" level: VERBOSE)

;; Run the ActorParams contract without creating a Host for these lifecycle tests.
;; The supervisor also turns a pre-readiness actor exit into startup failure.
(def (launch-logger (params : ActorParams))
  => (Values :thread Completion)
  (let* ((ready (make-completion))
         (worker
          (spawn/name params.name
            (lambda ()
              (try (params.run ready)
                   (catch (e)
                     (unless (completion-ready? ready) (completion-error! ready e))
                     e))))))
    (values worker ready)))

(def (stop-logger (worker : :thread))
  => :void
  (shutdown-actor (LocalActor worker))
  (check (thread-join! worker 5 'timeout) ? void?))

(defclass (capture-sink BasicLogger)
  ((events  : Channel)
   (records : Channel))
  final: #t)

(implement log/Logger capture-sink
  (log (lambda (self record)
         (when (string=? record.source "/test/ensemble/logger")
           (channel-put self.records record.msg)))))

(implement LogSink capture-sink
  (start! (lambda (self) (channel-put self.events ['startup self.name])))
  (stop! (lambda (self)
           (channel-put self.records 'stopped)
           (channel-put self.events ['shutdown self.name]))))

(def logger-test
  (test-suite "Logger service lifecycle"
    (test-case "configuration and requests are format-readable and wire-readable"
      (check (unmarshal (marshal (!Status))) ? !Status?)
      (check (read-object-from-string (format "%s" (!Status))) ? !Status?)
      (let (config (LoggerConfig file: (LogFileConfig compression: 'none)
                                sinks: [(LoggerSinkConfig name: "extra" kind: 'capture options: #f)]))
        (using (copy (read-object-from-string (format "%s" config)) : LoggerConfig)
          (check copy.file.compression => 'none)
          (check copy.file.flush => .1)
          (check (length copy.sinks) => 1))
        (using (copy (unmarshal (marshal (!AttachSink config: (car (LoggerConfig-sinks config)))))
                    : !AttachSink)
          (check copy.config.name => "extra")
          (check copy.config.kind => 'capture))))

    (test-case "file configuration validates its own fields"
      (check (LoggerConfig-download-ttl (LoggerConfig)) => 300)
      (check-exception (LoggerConfig download-ttl: 0) ContractViolation?)
      (check-exception (LoggerConfig download-ttl: 1.5) ContractViolation?)
      (check (LogFileConfig-flush (LogFileConfig)) => .1)
      (check-exception (LogFileConfig size: -1) ContractViolation?)
      (check-exception (LogFileConfig backlog: -1) ContractViolation?)
      (for-each (lambda (flush)
                  (check-exception (LogFileConfig flush: flush) ContractViolation?))
                [0 -1 +inf.0 +nan.0])
      (check-exception (!SetLevel level: "INFO") ContractViolation?))

    (test-case "startup failure never posts success and releases process ownership"
      (call-with-temporary-directory "ensemble-logger-"
        (lambda (dir)
          (let ((alerts (make-channel))
                (block (path-expand "block" dir)))
            (call-with-output-file block (cut display "file" <>))
            (let-values (((worker ready)
                          (launch-logger
                           (new-logger-params
                            (LoggerConfig file: (LogFileConfig directory: "block/log"))
                            directory: dir on-error: (cut channel-put alerts <>)))))
              (let (failure (try (completion-wait! ready) (catch (e) e)))
                (check failure ? exception?)
                (check-eq? (channel-get alerts 5 'timeout) failure)
                (check-eq? (thread-join! worker 5 'timeout) failure)
                (check (member sink:/system/log/rotate (current-log-sinks)) => #f)))))))

    (test-case "failed search joins leave the Logger running without invoking failure policy"
      (call-with-temporary-directory "ensemble-logger-join-"
        (lambda (dir)
          (let (alerts (make-channel))
            (let-values (((worker ready)
                          (launch-logger (new-logger-params directory: dir
                                                            on-error: (cut channel-put alerts <>)))))
              (using (client (new-logger (LocalActor worker)) : Logger)
                (unwind-protect!
                  (begin
                    (completion-wait! ready)
                    (let* ((failure (Error "search child failed"))
                           (child (spawn-thread (lambda () (raise failure)))))
                      (check-exception (thread-join!/error child) (lambda (e) (eq? e failure)))
                      (-> (LocalActor worker) (!LoggerSearchDone thread: child) proto:logger/search)
                      ;; Ordered after the retirement message in the same mailbox.
                      (check (LoggerStatus-state (client.status)) => 'running)
                      (check (channel-try-get alerts 'empty) => 'empty)))
                  (stop-logger worker))))))))

    (test-case "optional failure stays local and shutdown preserves pre-existing sinks"
      (call-with-temporary-directory "ensemble-logger-"
        (lambda (dir)
          (let ((events (make-channel))
                (records (make-channel))
                (alerts (make-channel)))
            (call-with-output-file (path-expand "block" dir) (cut display "file" <>))
            (add-system-sink!
             (LogSink (capture-sink name: "pre-existing" level: VERBOSE events: events records: records)))
            (check (channel-get events 5 'timeout) => '(startup "pre-existing"))
            (unwind-protect!
              (let-values (((worker ready)
                            (launch-logger (new-logger-params directory: dir
                                                              on-error: (cut channel-put alerts <>)))))
                (using (client (new-logger (LocalActor worker)) : Logger)
                  (unwind-protect!
                    (begin
                      (completion-wait! ready)
                      (check-exception
                       (client.attach-sink!
                        (LoggerSinkConfig name: "optional"
                                          options: (LogFileConfig directory: "block/log")))
                       actor-error?)
                      (check (LoggerStatus-state (client.status)) => 'running)
                      (check (member "optional" (client.sinks)) => #f)
                      (client.remove-sink! "optional")
                      (check (channel-try-get alerts 'empty) => 'empty))
                    (stop-logger worker)))
                (check (member "pre-existing" (current-log-sinks)) ? pair?)
                (test-log.info "after service shutdown")
                (check (channel-get records 5 'timeout) => "after service shutdown"))
              (remove-system-sink! "pre-existing"))
            (check (channel-get records 5 'timeout) => 'stopped)
            (check (channel-get events 5 'timeout) => '(shutdown "pre-existing"))))))

    (test-case "failure policy, administration and additional sinks"
      (call-with-temporary-directory "ensemble-logger-"
        (lambda (dir)
          (let ((alerts (make-channel))
                (release-policy (make-channel))
                (records (make-channel)))
            (let-values (((worker ready)
                          (launch-logger
                           (new-logger-params
                            (LoggerConfig file: (LogFileConfig file: "test.log" size: 0 compression: 'none))
                            directory: dir
                            factories: [(cons 'capture
                                          (lambda (name options events)
                                            (LogSink (capture-sink name: name level: INFO
                                                                   events: events records: records))))]
                            on-error: (lambda (e)
                                        (channel-put alerts e)
                                        (channel-get release-policy))))))
              (using (client (new-logger (LocalActor worker)) : Logger)
                (unwind-protect!
                  (begin
                    (completion-wait! ready)
                    (check (LoggerStatus-state (client.status)) => 'running)
                    (check (client.level) => INFO)
                    (check (length (client.list-logs)) => 1)
                    (check (->> (LocalActor worker) 'unexpected proto:/sys/logger) ? !Error?)
                    (check (ping-actor (LocalActor worker)) => 'OK)
                    (client.set-level! VERBOSE)
                    (check (client.level) => VERBOSE)
                    (client.set-source-level! "/test/ensemble/logger" INFO)
                    (check (member "/test/ensemble/logger" (client.sources)) ? pair?)
                    ;; A second owner must fail without disturbing the first one.
                    (let-values (((other other-ready)
                                  (launch-logger (new-logger-params directory: dir on-error: void))))
                      (check-exception (completion-wait! other-ready) ContractViolation?)
                      (check (thread-join! other 5 'timeout) ? ContractViolation?))
                    (client.attach-sink! (LoggerSinkConfig name: "capture" kind: 'capture options: #f))
                    (check (member "capture" (client.sinks)) ? pair?)
                    (check-exception (client.list-logs "capture") ActorError?)
                    (test-log.debug "filtered")
                    (test-log.info "captured")
                    (check (channel-get records 5 'timeout) => "captured")
                    (check (channel-try-get records 'empty) => 'empty)
                    (client.set-sink-level! "capture" DEBUG)
                    (client.set-sink-level! sink:/system/log/rotate DEBUG)
                    (check-exception (client.remove-sink! sink:/system/log/rotate) actor-error?)
                    ;; A missing log is recoverable. Replace its parent directory
                    ;; with a file so the required sink cannot reopen the log.
                    (let (log-dir (path-expand "log" dir))
                      (rename-file log-dir (path-expand "old-log" dir))
                      (call-with-output-file log-dir (cut display "file" <>)))
                    (test-log.info "fail rotation")
                    (check (channel-get alerts 5 'timeout) ? exception?)
                    (check (LoggerStatus-state (client.status)) => 'failed)
                    (check (member sink:/system/log/rotate (client.sinks)) => #f)
                    ;; The hook is still blocked, but administration remains live.
                    (test-log.info "after sink failure")
                    (check (channel-get records 5 'timeout) => "fail rotation")
                    (check (channel-get records 5 'timeout) => "after sink failure")
                    (client.remove-sink! "capture")
                    (check (channel-get records 5 'timeout) => 'stopped)
                    (check (member "capture" (client.sinks)) => #f))
                  (channel-put release-policy 'done)
                  (stop-logger worker))
                (check (member sink:/system/log/rotate (current-log-sinks)) => #f)
                (check (channel-try-get alerts 'empty) => 'empty)))))))))
