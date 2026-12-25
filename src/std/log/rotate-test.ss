;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/types
        :std/io/tempfile
        :std/list/walist
        (only-in :std/misc/ports read-all-as-string)
        :std/misc/process
        :std/os/error
        :std/sync/channel
        :std/test
        :std/time/precise
        ./api)
(export rotate-test)

(def (record message)
  (Record (current-time-coarse) INFO "test" message (wanull)))

(def (write-message (writer : BufferedWriter) (record : Record))
  (writer.write-string-utf8 record.msg))

(def (contents dir)
  (call-with-input-file (path-expand "test.log" dir) read-all-as-string))

(def (next-event events)
  (channel-get events 5 'timeout))

(def (archive-paths (dir  : :string)
                    (file : :string))
  => List
  (filter-map
   (lambda (name)
     (and (string-prefix? (string-append file "~") name)
          (path-expand name dir)))
   (directory-files dir)))

;; Fail after writing a real prefix, as a full disk can do. The buffered writer
;; retains its usual retry behavior and owns cleanup.
(defclass fault-writer
  ((base     :- Writer)
   (failures :  :fixnum)
   (closed?  :  :boolean := #f))
  final: #t)

(implement Closer fault-writer
  (close (lambda (self)
           (self.base.close)
           (set! self.closed? #t))))

(implement Writer fault-writer
  (write (lambda (self input start end)
           (when (and (fx> self.failures 0) (fx< start end))
             (set! self.failures (fx1- self.failures))
             (self.base.write input start (fx1+ start))
             (raise-os-error fault-writer ENOSPC))
           (self.base.write input start end))))

(def (install-fault-writer! (writer : BufferedWriter) failures)
  (using (buffer (interface-instance-object writer) : writer-output-buffer)
    (let (fault (fault-writer base: buffer.writer failures: failures))
      (set! buffer.writer (Writer fault))
      fault)))

(def rotate-test
  (test-suite "rotating log sink events"
    (test-case "restart reconstructs the backlog and rotation evicts the oldest file"
      (call-with-temporary-directory "gerbil-log-rotate-"
        (lambda (dir)
          (let* ((old (path-expand "app.log~previous" dir))
                 (unrelated (path-expand "other.log~previous" dir))
                 (record (Record (current-time-coarse) INFO "test" "x" (wanull)))
                 (sink (new-log-rotate-sink
                        (LogRotateOpt
                         dir: dir file: "app.log" size: 0 backlog: 1
                         write: (lambda (writer _) (BufferedWriter-write-u8 writer 120))
                         compress: (lambda (path)
                                     (let (archive (string-append path ".saved"))
                                       (rename-file path archive)
                                       archive))))))
            (for-each (lambda (file)
                        (call-with-output-file file (cut display "old" <>)))
                      [old unrelated])
            (LogSink-start! sink)
            (LogSink-stop! sink)
            (LogSink-start! sink)
            (try (Logger-log sink record)
                 (finally (LogSink-stop! sink)))
            (check (file-exists? old) => #f)
            (check (file-exists? unrelated) => #t)
            (let (archives (filter (cut string-suffix? ".saved" <>) (directory-files dir)))
              (check (length archives) => 1)
              (check (call-with-input-file (path-expand (car archives) dir) read-char)
                     => #\x))))))

    (test-case "optional channel receives startup and shutdown and remains open"
      (for-each
       (lambda (events)
         (call-with-temporary-directory "gerbil-log-"
           (lambda (dir)
             (using (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log"
                                         flush: 60.0 write: write-message)
                           events: events) : LogSink)
               (sink.stop!)
               (sink.start!)
               (unwind-protect!
                 (begin
                   (when events (check (next-event events) => '(startup "test")))
                   (sink.log (record "one\n"))
                   (sink.log (record "two\n")))
                 (sink.stop!))
               (sink.stop!)
               (when events
                 (check (next-event events) => '(shutdown "test"))
                 (check (channel-closed? events) => #f)
                 (check (channel-try-get events 'empty) => 'empty))
               (check (contents dir) => "one\ntwo\n")))))
       [#f (make-channel)]))

    (test-case "existing archives count toward retention across sink restarts"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (call-with-output-file (path-expand "test.log~1" dir)
            (cut display "old" <>))
          (using ((events (make-channel) : Channel)
                  (sink (new-log-rotate-sink
                         (LogRotateOpt name: "test" dir: dir file: "test.log"
                                       size: 0 backlog: 6 flush: 60.0
                                       write: write-message compress: values compress-suffix: "")
                         events: events) : LogSink))
            ;; An idle start/stop must not cause the next scan to count archives twice.
            (sink.start!)
            (sink.stop!)
            (check (next-event events) => '(startup "test"))
            (check (next-event events) => '(shutdown "test"))
            (for-each
             (lambda (message)
               (sink.start!)
               (unwind-protect!
                 (begin
                   (check (next-event events) => '(startup "test"))
                   (sink.log (record message)))
                 (sink.stop!))
               (check (next-event events) => '(shutdown "test"))
               (let (files (archive-paths dir "test.log"))
                 (check (length files) => 2)
                 (check (apply + (map (lambda (file) (file-info-size (file-info file))) files))
                        => 6))
               (check (contents dir) => ""))
             '("one" "two" "tri"))))))

    (test-case "time limits are checked before the sink starts"
      (for-each
       (lambda (value)
         (check-exception (new-log-rotate-sink (LogRotateOpt interval: value))
                          contract-violation-error?))
       [0 -1 +inf.0 +nan.0])
      (for-each
       (lambda (value)
         (check-exception (new-log-rotate-sink (LogRotateOpt max-age: value))
                          contract-violation-error?))
       [-1 +inf.0 +nan.0])
      (check (new-log-rotate-sink (LogRotateOpt max-age: 0)) ? LogSink?))

    (test-case "an interval gives each period its own file, and max-age ends archives"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (def now (inexact->exact (floor (time->seconds (current-time)))))
          (def (archive seconds) (path-expand (string-append "test.log~" (number->string seconds)) dir))
          (let ((old (archive (- now 1000))) (recent (archive (- now 100))))
            (for-each (lambda (path) (call-with-output-file path (cut display "old" <>))) [recent old])
            ;; A fixed earlier period works with both BSD and GNU touch.
            (call-with-output-file (path-expand "test.log" dir) (cut display "before\n" <>))
            (run-process ["touch" "-t" "200001010000" (path-expand "test.log" dir)])
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log" flush: 0.01
                                         max-age: 500 interval: 3600
                                         write: write-message compress: values compress-suffix: "")
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (sink.log (record "after\n"))
                  (thread-sleep! .3))
                (sink.stop!))
              (check (next-event events) => '(shutdown "test")))
            (check (file-exists? old) => #f)
            (check (file-exists? recent) => #t)
            (check (contents dir) => "after\n")
            (check (map (lambda (path) (call-with-input-file path read-all-as-string))
                        (filter (lambda (path) (not (equal? path recent))) (archive-paths dir "test.log")))
                   => '("before\n"))))))

    (test-case "a short interval rotates while nothing is written, and an empty file never"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (using (sink (new-log-rotate-sink
                        (LogRotateOpt name: "test" dir: dir file: "test.log" flush: 0.01 interval: 0.2
                                      write: write-message compress: values compress-suffix: "")) : LogSink)
            (sink.start!)
            (unwind-protect!
              (begin
                (sink.log (record "one\n"))
                (thread-sleep! 1.))
              (sink.stop!)))
          (check (contents dir) => "")
          (check (map (lambda (path) (call-with-input-file path read-all-as-string))
                      (archive-paths dir "test.log"))
                 => '("one\n")))))

    (test-case "archives and the log itself removed by others don't stop the sink"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let (gone (path-expand "test.log~1" dir))
            (call-with-output-file gone (cut display "old" <>))
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log" size: 0 backlog: 3 flush: 60.0
                                         write: write-message compress: values compress-suffix: "")
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (delete-file gone)
                  (sink.log (record "one"))
                  (thread-sleep! .2)
                  (delete-file (path-expand "test.log" dir))
                  (sink.log (record "two"))
                  (sink.log (record "six")))
                (sink.stop!))
              (check (next-event events) => '(shutdown "test")))
            (check (map (lambda (path) (call-with-input-file path read-all-as-string))
                        (archive-paths dir "test.log"))
                   => '("six"))))))

    (test-case "a missing file inside the compressor is still an error"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (using ((events (make-channel) : Channel)
                  (sink (new-log-rotate-sink
                         (LogRotateOpt name: "test" dir: dir size: 0 write: write-message
                                       compress: (lambda (path)
                                                   (delete-file (path-expand "missing" dir))
                                                   path))
                         events: events) : LogSink))
            (sink.start!)
            (unwind-protect!
              (begin
                (check (next-event events) => '(startup "test"))
                (sink.log (record "one"))
                (match (next-event events)
                  (['error "test" error] (check error ? no-such-file-or-directory-exception?))
                  (event (error "unexpected event" event))))
              (sink.stop!))))))

    (test-case "rapid gzip rotations preserve messages and literal filenames"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let ((file "test ; '$ (log).log")
                (messages '("one\n" "two\n" "three\n" "four\n")))
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: file size: 0
                                         flush: 60.0 write: write-message)
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (for-each (lambda (message) (sink.log (record message))) messages))
                (sink.stop!))
              (check (next-event events) => '(shutdown "test"))
              (let (files (archive-paths dir file))
                (check (length files) => (length messages))
                (check (andmap (cut string-suffix? ".gz" <>) files) => #t)
                (check (list-sort string<? (map (lambda (path) (run-process ["gzip" "-cd" "--" path])) files))
                       => (list-sort string<? messages))))))))

    (test-case "custom compressor suffix protects earlier archives"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let (messages '("one" "two" "three" "four"))
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log" size: 0
                                         flush: 60.0 write: write-message
                                         compress-suffix: ".packed"
                                         compress: (lambda (path)
                                                     (let (output (string-append path ".packed"))
                                                       (copy-file path output)
                                                       output)))
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (for-each (lambda (message) (sink.log (record message))) messages))
                (sink.stop!))
              (check (next-event events) => '(shutdown "test"))
              (let (files (archive-paths dir "test.log"))
                (check (length files) => (length messages))
                (check (andmap (cut string-suffix? ".packed" <>) files) => #t)
                (check (list-sort string<? (map (lambda (path)
                                                 (call-with-input-file path read-all-as-string))
                                               files))
                       => (list-sort string<? messages))))))))

    (test-case "write errors notify and stop processing further records"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (using ((events (make-channel) : Channel)
                  (sink (new-log-rotate-sink
                         (LogRotateOpt name: "test" dir: dir file: "test.log" flush: 60.0
                           write: (lambda ((writer : BufferedWriter) (record : Record))
                                    (let (count (writer.write-string-utf8 record.msg))
                                      (when (string=? record.msg "fail\n")
                                        (raise-os-error write-message ENOSPC))
                                      count)))
                         events: events) : LogSink))
            (sink.start!)
            (unwind-protect!
              (begin
                (check (next-event events) => '(startup "test"))
                (sink.log (record "pending\n"))
                (sink.log (record "fail\n"))
                (sink.log (record "not-processed\n"))
                (match (next-event events)
                  (['error "test" (? OSError? error)]
                   (check (OSError-errno error) => ENOSPC))
                  (event (error "unexpected event" event))))
              (sink.stop!))
            (check (channel-try-get events 'empty) => 'empty)
            (check (contents dir) => "pending\nfail\n")))))

    (test-case "periodic flush errors notify once and shut down the sink"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let (fault #f)
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log" flush: 0.01
                             write: (lambda ((writer : BufferedWriter) (record : Record))
                                      (unless fault (set! fault (install-fault-writer! writer 2)))
                                      (write-message writer record)))
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (sink.log (record "pending\n"))
                  (match (next-event events)
                    (['error "test" (? OSError? error)]
                     (check (OSError-errno error) => ENOSPC))
                    (event (error "unexpected event" event))))
                (sink.stop!))
              (check (channel-try-get events 'empty) => 'empty)
              ;; The ordinary close attempts a final flush; its error is ignored.
              (check (contents dir) => "pp")
              (using (fault : fault-writer)
                (check fault.closed? => #t)))))))

    (test-case "explicit stop emits shutdown and ignores close errors"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let (fault #f)
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: dir file: "test.log" flush: 60.0
                             write: (lambda ((writer : BufferedWriter) (record : Record))
                                      (set! fault (install-fault-writer! writer 1))
                                      (write-message writer record)))
                           events: events) : LogSink))
              (sink.start!)
              (unwind-protect!
                (begin
                  (check (next-event events) => '(startup "test"))
                  (sink.log (record "x-lost\n")))
                (sink.stop!))
              (check (next-event events) => '(shutdown "test"))
              (check (channel-try-get events 'empty) => 'empty)
              (check (contents dir) => "x")
              (using (fault : fault-writer)
                (check fault.closed? => #t)))))))

    (test-case "startup failure emits only a startup-error event"
      (call-with-temporary-directory "gerbil-log-"
        (lambda (dir)
          (let (block (path-expand "block" dir))
            (call-with-output-file block (cut display "file" <>))
            (using ((events (make-channel) : Channel)
                    (sink (new-log-rotate-sink
                           (LogRotateOpt name: "test" dir: (path-expand "logs" block))
                           events: events) : LogSink))
              (let (failure (try (sink.start!) (catch (error) error)))
                (match (next-event events)
                  (['startup-error "test" error]
                   (check-eq? error failure))
                  (event (error "unexpected event" event)))
                (check (channel-closed? events) => #f)
                (sink.stop!)
                (check (channel-try-get events 'empty) => 'empty)))))))))
