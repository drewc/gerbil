;;; -*- Gerbil -*-
;;; © vyzo
;;; file system rotating loger
(import :std/error
        :std/interface
        :std/io
        :std/time/time
        :std/struct/queue
        :std/os/fcntl
        :std/sync/channel
        ./interface
        ./proto
        ./level
        ./macros
        ./console
        ./format
        ./compress)
(export (struct-out LogRotateOpt)
        new-log-rotate-sink)

(defclass LogRotateOpt
  ((name            : :string    := "/system/log/rotate")
   (level           : :fixnum    := INFO)
   (dir             : :string    := (log-directory)) ; log directory
   (file            : :string    := "gerbil.log")    ; log base file name
   (size            : :integer   := (expt 2 22))     ; log file size rotation trigger
   (backlog         : :integer   := (expt 2 24))     ; aggregate backlog size
   (max-age         : (Maybe :real) := #f)           ; seconds a rotated file is kept; #f: as long as the backlog allows
   (interval        : (Maybe :real) := #f)           ; seconds a file covers at most; #f: only size rotates
   (flush           : :flonum    := 0.1)             ; log flush interval, seconds
   (compress        : (Fn (:string) :string) := compress-gzip)   ; file compressor procedure lambda (path) => path
   (compress-suffix : :string    := ".gz")           ; compressor output suffix; empty for identity
   (write           : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept          : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)

(defstruct BacklogFile
  ((path : :string)
   (size : :integer)
   (time : :real))                      ; when it was rotated, seconds
  final: #t)

(definstance BacklogQueue (QueueOf BacklogFile))

(defclass (LogRotateSink BasicLogger)
  ((opt      :- LogRotateOpt)
   (events   :? Channel := #f)
   (thread   :- :thread)
   (path     :- :string)
   (size     :- :fixnum)
   (period   :- :t)                     ; which interval the file is for, or #f
   (backlog  :- :integer)
   (backlogq :- BacklogQueue)
   (file     :- Writer)
   (buffer   :- BufferedWriter))
  final: #t)

;; The optional caller-owned channel receives (startup name), (error name exn),
;; and (shutdown name). Use an unbounded channel and keep it open until the sink stops;
;; the sink does not close it. Startup failure emits (startup-error name exn)
;; instead of startup/shutdown, and raises.
;; A background error stops the sink and emits only error; an explicit stop emits shutdown.
;; The owning logger service decides how to respond to the failure.
(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt))
                         events: (events :? Channel := #f))
  => LogSink
  (when (and opt.interval
             (not (and (finite? opt.interval) (positive? opt.interval))))
    (raise-bad-argument new-log-rotate-sink "finite positive interval in seconds" opt.interval))
  (when (and opt.max-age
             (not (and (finite? opt.max-age) (>= opt.max-age 0))))
    (raise-bad-argument new-log-rotate-sink "finite nonnegative maximum age in seconds" opt.max-age))
  (LogSink
   (LogRotateSink
    name: opt.name
    level: opt.level
    opt: opt
    events: events)))

(def (log-rotate-notify! (self  : LogRotateSink)
                        (event : :t))
  => :void
  (when self.events
    (channel-put self.events event)))

(def (accept-all _) #t)

(defmethod {start! LogRotateSink}
  (lambda (self)
    (unless self.thread
      (try
       {self.__start}
       (set! self.thread
         (spawn-thread (lambda () {self.__background})
                       'system/log/rotate))
       (catch (error)
         (log-rotate-notify! self ['startup-error self.name error])
         (raise error)))))
  interface: LogSink)

(defmethod {stop! LogRotateSink}
  (lambda (self)
    (when self.thread
      (thread-send self.thread !STOP!)
      (unwind-protect!
        (thread-join! self.thread)
        (set! self.thread #f))))
  interface: LogSink)

(defmethod {log LogRotateSink}
  (lambda (self record)
    (when self.thread
      (when (self.opt.accept record)
        (thread-send self.thread record))))
  interface: Logger)

(defmethod {__start LogRotateSink}
  (lambda (self)
    (let* ((path (path-expand self.opt.file self.opt.dir))
           (dir (path-directory path))
           (prefix (string-append (path-strip-directory path) "~"))
           (backlogq (BacklogQueue)))
      (unless (file-exists? dir)
        (create-directory* dir))
      (let* ((files (filter-map
                     (lambda (name)
                       (and (string-prefix? prefix name)
                            (let* ((file (path-expand name dir))
                                   (info (file-info file))
                                   (created (time->seconds (file-info-creation-time info)))
                                   (time (or (archive-timestamp name (string-length prefix)) created)))
                              (cons created (BacklogFile file (file-info-size info) time)))))
                     (directory-files dir)))
             ;; oldest rotation first; those of one second by the file's own time
             (files (list-sort (lambda ((a :- :pair) (b :- :pair))
                                 (let ((ta (BacklogFile-time (cdr a))) (tb (BacklogFile-time (cdr b))))
                                   (or (< ta tb) (and (= ta tb) (< (car a) (car b))))))
                               files)))
        (set! self.backlog
          (foldl (lambda ((file :- :pair) total)
                   (let (entry (cdr file) :- BacklogFile)
                     (enqueue! backlogq entry)
                     (+ total entry.size)))
                 0 files))
        (set! self.backlogq backlogq))
      (set! self.path path)
      {self.__prepare})))

(defmethod {__prepare LogRotateSink}
  (lambda (self)
    (let* ((path self.path)
           (exists? (file-exists? path))
           (size
            (if exists?
              (file-info-size (file-info path))
              0))
           (_ (unless exists?
                (create-directory* (path-directory path))))
           (file
            (open-file-writer path flags: (if exists? O_APPEND O_CREAT)))
           (buffer
            (open-buffered-writer file)))
      (set! self.size size)
      ;; a file from before is for the interval it was last written in
      (set! self.period
        (and self.opt.interval
             (log-period self.opt.interval
                         (if (> size 0)
                           (time->seconds (file-info-last-modification-time (file-info path)))
                           (##current-time-point)))))
      (set! self.file file)
      (set! self.buffer buffer))))

(defmethod {__rotate LogRotateSink}
  (lambda (self)
    {self.__close}
    ;; Only a missing source at rename time is benign. Compressor errors
    ;; must still reach the owner of the sink.
    (let (next-file (path-with-timestamp self.path self.opt.compress-suffix))
      (when (try
             (move-file self.path next-file)
             #t
             (catch (no-such-file-or-directory-exception? _) #f))
        {self.__archive next-file}))
    {self.__prepare}))

(defmethod {__archive LogRotateSink}
  (lambda (self (next-file : :string))
    (let* ((compressed-file (self.opt.compress next-file))
           (compressed-size (file-info-size (file-info compressed-file)))
           (backlog         (+ compressed-size self.backlog)))
      ;; remove the file if the compressor didn't
      (when (and (not (string=? next-file compressed-file))
                 (file-exists? next-file))
        (delete-archive! next-file))
      ;; adjust the backlog
      (enqueue! self.backlogq (BacklogFile compressed-file compressed-size (##current-time-point)))
      (let loop ((backlog backlog))
        (if (and (> backlog self.opt.backlog)
                 (non-empty-queue? self.backlogq))
          (let (entry (dequeue! self.backlogq))
            (delete-archive! entry.path)
            (loop (- backlog entry.size)))
          (set! self.backlog backlog))))))

;; what time asks for: a file for the new interval, the end of archives past their age
(defmethod {__tick LogRotateSink}
  (lambda (self)
    (when self.opt.interval
      (let (period (log-period self.opt.interval (##current-time-point)))
        (unless (equal? period self.period)
          (if (> self.size 0)
            {self.__rotate}
            (set! self.period period)))))
    (when self.opt.max-age
      (let (since (- (##current-time-point) self.opt.max-age))
        (let loop ()
          (when (non-empty-queue? self.backlogq)
            (let (entry (queue-peek self.backlogq) :- BacklogFile)
              (when (< entry.time since)
                (dequeue! self.backlogq)
                (delete-archive! entry.path)
                (set! self.backlog (- self.backlog entry.size))
                (loop)))))))))

(defmethod {__close LogRotateSink}
  (lambda (self)
    (when self.buffer
      (ignore-errors (self.buffer.close)))
    (set! self.buffer #f)
    (set! self.file #f)))

(defmethod {__background LogRotateSink}
  (lambda (self)
    (try
     (let/cc exit
       (log-rotate-notify! self ['startup self.name])
       (while #t
         (let (next (thread-receive self.opt.flush #f))
           (when (or self.opt.interval self.opt.max-age)
             {self.__tick})
           (match next
             ((? Record? record)
              (let (wr (self.opt.write self.buffer record))
                (set! self.size (+ self.size wr))
                (when (> self.size self.opt.size)
                  {self.__rotate})))
             (#f
              (self.buffer.flush))
             ((!STOP)
              (log-rotate-notify! self ['shutdown self.name])
              (exit 'STOP))
             (else
              (void))))))
     (catch (error)
       (log-rotate-notify! self ['error self.name error])
       (using (console (console-log-sink) :- LogSink)
         (deflogger-macros console "/system/log/rotate")
         (console.error "log sink failed" sink: self.name exception: (exception->string error))))
     (finally
      {self.__close}))))

(@implement Logger LogRotateSink)
(@implement LogSink LogRotateSink)

;; the number of the interval a time is in, counted from the epoch
(def (log-period (interval : :real) (time : :real))
  => (:- :integer)
  (inexact->exact (floor (/ time interval))))

;; An archive may be gone already: someone made room, or another program looks after the directory.
(def (delete-archive! (path : :string))
  => :void
  (try
   (delete-file path)
   (catch (no-such-file-or-directory-exception? _) (void))))

;; The seconds in an archive's name, app.log~1766500000.gz, or #f when it has none; start: where they begin.
(def (archive-timestamp (name : :string) (start : :fixnum))
  => (Maybe :real)
  (let loop ((end start :- :fixnum))
    (if (and (fx< end (string-length name)) (char-numeric? (string-ref name end)))
      (loop (fx1+ end))
      (and (fx> end start)
           (string->number (substring name start end))))))

(def (path-with-timestamp (path            : :string)
                          (compress-suffix : :string))
  => :string
  ;; A sink owns its log path; avoid both raw and compressed archives from earlier rotations.
  (let (base (string-append path "~" (number->string (current-time-seconds))))
    (let loop ((next base :- :string) (suffix 0 :- :fixnum))
      => :string
      (if (or (file-exists? next)
              (file-exists? (string-append next compress-suffix)))
        (let (suffix (fx1+ suffix))
          (loop (string-append base "." (number->string suffix)) suffix))
        next))))
