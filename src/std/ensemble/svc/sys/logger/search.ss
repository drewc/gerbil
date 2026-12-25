;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Snapshot-owned, paginated regular-expression searches
(import :std/ensemble/svc/util
        :std/error
        :std/interface
        :std/actor
        :std/io
        :std/text/rx
        :std/time/time
        :std/ensemble/host/interface
        (only-in :std/ensemble/ucan/interface DELEGATE)
        (only-in :std/log deflogger)
        (only-in :std/encoding/zlib open-inflate-reader)
        (only-in :std/ensemble/host/util defer-reaction with-first-error)
        ./interface
        ./proto
        ./files)
(export (struct-out log-search)
        open-log-search
        log-search-next!
        log-search-close!
        logger-search-thread
        proto:logger/search
        (struct-out !LoggerSearchDone))

(deflogger log name: "/ensemble/svc/sys/logger")
(def proto:logger/search "/sys/logger/search/local")

(defclass !LoggerSearchDone
  ((thread : :thread))
  final: #t)

(defclass search-file
  ((name   : :string)
   (reader : BufferedReader)
   (line   : :integer := 0))
  final: #t)

(defclass log-search
  ((config  :  LogSearchConfig)
   (cursor  :  LogSearchCursor)
   (pattern :~ rx?)
   (files   :  List := [])
   (pending :? LogMatch := #f)
   (closed  :  :boolean := #f))
  final: #t)

(def (open-search-file (files : LogFiles)
                      (name  : :string))
  => search-file
  (using (source (files.open-log name) : LogSource)
    (let (transferred? #f)
      (unwind-protect!
        (begin0
          (search-file name: name
                       reader: (open-buffered-reader
                                (case source.compression
                                  ((none) source.reader)
                                  ((gzip) (open-inflate-reader source.reader)))))
          (set! transferred? #t))
        (unless transferred? (source.reader.close))))))

;; Open the selected inventory once. Each descriptor has its own captured length,
;; so later appends, renames, and retention do not change this search's input.
(def (open-log-search (files   : LogFiles)
                     (pattern : :string)
                     (config  : LogSearchConfig)
                     (cursor  : LogSearchCursor))
  => log-search
  (using (self (log-search config: config cursor: cursor pattern: (compile-rx pattern)) : log-search)
    (let ((inventory (files.list-logs))
          (transferred? #f))
      (when (and (fxpositive? config.max-files)
                 (> (length inventory) config.max-files))
        (raise-io-error open-log-search "too many files for a log search" config.max-files))
      (unwind-protect!
        (begin
          (for-each
           (lambda ((file :- LogFile))
             (unless (time-seconds-before? cursor.token.expire)
               (raise-io-closed open-log-search "search cursor expired"))
             (set! self.files (cons (open-search-file files file.name) self.files)))
           inventory)
          (set! self.files (reverse! self.files))
          (set! transferred? #t)
          self)
        (unless transferred? (log-search-close! self))))))

(def (log-search-close! (self : log-search))
  => :void
  (let (files self.files)
    (set! self.closed #t)
    (set! self.files [])
    (set! self.pending #f)
    (with-first-error (attempt failed? failure)
      (for-each (lambda ((file :- search-file))
                  (attempt (lambda () (file.reader.close)))) files)
      (when failed? (raise failure)))))

;; Page limits count returned text characters and matches. The scan budget counts
;; complete lines (including one separator), and may exceed its limit by one line.
;; A matching line that does not fit is retained for the next page, not rescanned.
(def (log-search-next! (self : log-search))
  => LogSearchPage
  (when self.closed
    (raise-io-closed log-search-next! "search cursor closed"))
  (let ((matches [])
        (count (and (fxpositive? self.config.page-matches) self.config.page-matches))
        (chars (and (fxpositive? self.config.page-chars) self.config.page-chars))
        (scan (and (fxpositive? self.config.scan-chars) self.config.scan-chars)))
    (let/cc page-full
      (def (emit! (match : LogMatch))
        => :void
        (let (size (string-length match.text))
          (when (and chars (fx> size chars))
            (set! self.pending match)
            (page-full (void)))
          (set! matches (cons match matches))
          (when count (set! count (fx1- count)))
          (when chars (set! chars (fx- chars size)))))
      (while (and (or (not count) (fxpositive? count))
                  (or (not chars) (fxpositive? chars))
                  (or (not scan) (fxpositive? scan))
                  (or self.pending (pair? self.files)))
        (unless (time-seconds-before? self.cursor.token.expire)
          (raise-io-closed log-search-next! "search cursor expired"))
        (if self.pending
          (let (match self.pending)
            (set! self.pending #f)
            (emit! match))
          (using (file (car self.files) : search-file)
            (let (line (file.reader.read-line-utf8 #\newline #f self.config.page-chars))
              (if (eof-object? line)
                (begin
                  (set! self.files (cdr self.files))
                  (file.reader.close))
                (let (size (string-length line))
                  (when (and (fxpositive? self.config.page-chars)
                             (fx>= size self.config.page-chars))
                    (raise-io-error log-search-next! "log line exceeds search page character limit"
                                    file.name self.config.page-chars))
                  (set! file.line (+ file.line 1))
                  (when scan (set! scan (- scan size 1)))
                  (when (rx-match? self.pattern line)
                    (emit! (LogMatch name: file.name line: file.line text: line))))))))))
    (LogSearchPage matches: (reverse! matches)
                   cursor: (and (or self.pending (pair? self.files)) self.cursor))))

;; The cursor protocol is an ordinary actor interaction. The grant carries both
;; authority and lifetime; no separate cursor identifier or expiry is needed.
(def (new-search-cursor (request : Envelope)
                       (config  : LogSearchConfig))
  => LogSearchCursor
  (using ((host (current-host) : Host)
          (control (host.network-control) : NetworkControl)
          (context (host.capability-context) : CapabilityContext))
    (let ((client (request-source-host request (control.host)))
          (protocol (actor-next-interaction-protocol!)))
      (LogSearchCursor peer: (register-actor!)
                       token: (context.grant! DELEGATE client (control.host) protocol
                                              (+ (current-time-seconds) config.ttl))))))

;; The child answers clients directly. Its only owner notification retires the
;; thread after cleanup; it carries neither pages nor client reply authority.
(def (logger-search-thread (owner   : LocalActor)
                          (files   : LogFiles)
                          (pattern : :string)
                          (config  : LogSearchConfig)
                          (initial : Envelope))
  => :void
  (def self #f)
  (def request initial)
  (def result (!Error "search cursor expired"))
  (try
   (using (cursor (new-search-cursor initial config) : LogSearchCursor)
     (set! self (open-log-search files pattern config cursor))
     (let/cc done
       (def (send-page!)
         => :void
         (using (page (log-search-next! self) : LogSearchPage)
           (if page.cursor
             (let (reply request)
               (set! request #f)
               (send-reply! (!OK page) reply))
             (begin
               (set! result (!OK page))
               (done (void))))))
       (send-page!)
       (while (time-seconds-before? cursor.token.expire)
         (let (react
               (try
                (<- timeout: (seconds->time cursor.token.expire)
                    protocol: cursor.token.protocol
                    ,(defer-reaction (!SearchNext)
                       (set! request @envelope)
                       (send-page!))
                    ,(defer-reaction (!SearchClose)
                       (set! request @envelope)
                       (set! result (!OK (void)))
                       (done (void)))
                    protocol: proto:/actor/control
                    ,(defer-reaction (!Ping) (--> (!OK 'OK)))
                    ,(defer-reaction (!Shutdown)
                       (set! request @envelope)
                       (set! result (!OK 'shutdown))
                       (done (void)))
                    ,@(@unexpected log.warn))
                (catch (e) (if (Timeout? e) #f (raise e)))))
           ;; Keep operation timeouts outside the receive-only timeout handler.
           (when (procedure? react) (react))))))
   (catch (e)
     (log.debug "log search request failed" exception: (exception->string e))
     (set! result (!Error (exception->string e))))
   (finally
    (try
     (when self (log-search-close! self))
     (catch (e)
       (set! result (!Error (exception->string e)))
       (log.warn "error closing log search" exception: (exception->string e)))
     (finally
      ;; Notify before the terminal reply: a subsequent start request sees the
      ;; retirement first, and the owner joins this child before admitting it.
      (-> owner (!LoggerSearchDone thread: (current-thread)) proto:logger/search)
      (when request
        (try (send-reply! result request)
             (catch (e)
               (log.debug "log search reply refused" exception: (exception->string e))))))))))
