;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/encoding/json
        :std/error
        (only-in :std/list/list delete-duplicates/hash)
        :std/string/misc
        :std/text/rx
        :std/time/date
        :std/time/duration
        :std/time/time
        (only-in :std/ensemble/agent agent-socket-path agent-identity agent-new-keystore! agent-list-keystores agent-attach-keystore! agent-export-passphrases!)
        :std/ensemble/agent/server
        (only-in :std/ensemble/ucan/cap capability-includes?)
        (only-in :std/ensemble/ucan/interface Token)
        :std/ensemble/client/util
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!)
        (only-in ./alias profile-did-aliases)
        ./common)
(export with-agent foreground-agent keystore-new keystore-list keystore-attach keystore-export)

;; Use the terminal's own palette, including its default foreground/background.
(def current-agent-color? (make-parameter #f))

(def (agent-color? mode)
  (case mode
    (("always") #t)
    (("never") #f)
    (("auto") (and (tty? (current-error-port))
                   (not (equal? (getenv "TERM" #f) "dumb"))
                   (string-empty? (getenv "NO_COLOR" ""))))
    (else (raise-bad-argument foreground-agent "expected --color auto, always, or never" mode))))

(def (accent code text)
  (if (current-agent-color?)
    (string-append "\x1b;[" code "m" text "\x1b;[0m")
    text))

(def current-agent-title (make-parameter #f))

(def (set-agent-title! title)
  (let (port (current-error-port))
    (display (string-append "\x1b;]2;" title "\x1b;\\") port)
    (force-output port)))

(defrule (with-prompt-title body ...)
  (let (title (current-agent-title))
    (if title
      (unwind-protect!
        (begin (set-agent-title! (string-append "🔑 " title)) body ...)
        (set-agent-title! title))
      (begin body ...))))

(def (agent-password prompt)
  (with-prompt-title (password prompt)))

(def (ask text)
  (with-prompt-title
    (display (accent "1" text) (current-error-port))
    (force-output (current-error-port))
    (read-line)))

(def (yes? text)
  (equal? (ask text) "yes"))

;; The wire permits uint64 expiries beyond the range of a four-digit UTC year.
(def (expiry-label expiry)
  (let* ((left (max 0 (- expiry (current-time-seconds))))
         (remaining
          (cond
           ((>= left 86400) (string-append (number->string (quotient left 86400)) "d"))
           ((>= left 3600)  (string-append (number->string (quotient left 3600)) "h"))
           ((>= left 60)    (string-append (number->string (quotient left 60)) "m"))
           (else (string-append (number->string left) "s")))))
    (if (<= expiry 253402300799) ; 9999-12-31 23:59:59 UTC
      (string-append (date->string (seconds->date expiry)) " UTC (about " remaining " from now)")
      (string-append "Unix time " (number->string expiry) " (about " remaining " from now)"))))

(def (ask-expiry expiry)
  (let loop ()
    (let (line (ask "Expiry [Enter to keep requested expiry, 5m or a UTC date to shorten, no to deny]: "))
      (and (string? line)
           (not (equal? (string-trim line) "no"))
           (time-seconds-before? expiry)
           (let* ((text (string-trim line))
                  (until (if (string-empty? text)
                           expiry
                           (try (exact (ceiling (string->expiry text)))
                                (catch (ContractViolation? _) #f)))))
             (if (and until (time-seconds-before? until) (<= until expiry))
               until
               (begin
                 (displayln "Enter a future expiry at or before " (expiry-label expiry) ".")
                 (loop))))))))

(def (grant-prompt protocol)
  (let (action (case protocol
                 (("/network/connect/v0") "connect to Ensemble peers")
                 (("/ensemble/actor/v0") "exchange actor messages")
                 (("/sys/exec/v0") "use Exec, including starting shells and other processes")
                 (("/") "use all protocols")
                 (else #f)))
    (string-append "Grant " (json->string protocol)
                   (if action (string-append " (" action ")") "")
                   "? [yes/no, or enter a broader capability path] ")))

(def (choose-grant protocol selected)
  (if (ormap (cut capability-includes? <> protocol) selected)
    selected
    (let loop ()
      (let* ((answer (ask (grant-prompt protocol)))
             (text (and (string? answer) (string-trim answer)))
             (scope (if (equal? text "yes") protocol text)))
        (cond
         ((or (not scope) (string-empty? scope) (equal? scope "no")) selected)
         ((capability-includes? scope protocol)
          (unless (equal? scope protocol)
            (displayln (accent "33" "Selected ") (json->string scope) " including all subpaths."))
          (cons scope (filter (lambda (prior) (not (capability-includes? scope prior))) selected)))
         (else
          (displayln "Enter yes, no, or a parent path of " (json->string protocol) ".")
          (loop)))))))

(def (confirm-trust tokens)
  (for-each
   (lambda ((token : Token))
     (displayln "Trust issuer " token.issuer " for audience " token.audience
                " on " token.subject " through " (expiry-label token.expire))
     (displayln "  protocol " (json->string token.protocol)
                (if token.group (string-append "  group " (json->string token.group)) "")))
   tokens)
  (yes? "Install these input anchors? [yes/no] "))

(def (approval-aliases directory did)
  (delete-duplicates/hash (append (profile-did-aliases directory did)
                                  (client-contact-aliases directory did))))

(def (approve directory did protocols expiry (target #f) (required #f) (description #f))
  (let (aliases (approval-aliases directory did))
    (newline)
    (displayln (accent "1;36" "Capability request"))
    (when description
      (displayln "Caller-supplied context: " (json->string description)))
    (displayln "Recipient DID: " did)
    (displayln (accent "36" "Profile contact: ")
               (if (pair? aliases)
                 (string-join (map json->string aliases) ", ")
                 "no saved alias"))
    (displayln "Grant subject: " (or target "* (any trusting server)"))
    (when target
      (let (names (approval-aliases directory target))
        (when (pair? names)
          (displayln (accent "36" "Peer contact: ") (string-join (map json->string names) ", ")))))
    (when required
      (displayln "This operation needs authority through " (expiry-label required) "."))
    (displayln "Requested expiry: " (expiry-label expiry))
    (displayln "The recipient can use and delegate each approved protocol and its subpaths."))
  (let (selected (reverse! (foldl choose-grant [] protocols)))
    (cond
     ((null? selected) (values [] expiry))
     ((ask-expiry expiry)
      => (lambda (until)
           (displayln (accent "32" "Approving ") (string-join (map json->string selected) ", ")
                      " until " (expiry-label until) ".")
           (values selected until)))
     (else (values [] expiry)))))

(def auto-passphrases? (make-parameter #f))

(def (unlock-prompt name did saved?)
  (if (or (auto-passphrases?) (yes? (string-append "Release console/" name " (" did ")? [yes/no] ")))
    (if saved?
      (values #t (if (and (not (auto-passphrases?)) (yes? "Remember this approval until agent exit? [yes/no] ")) 'session 'once))
      (let (mode (if (auto-passphrases?) "profile"
                   (ask "Keep passphrase once, for this session, or in the encrypted profile? [once/session/profile] ")))
        (cond
         ((and (string? mode) (member mode '("once" "session" "profile")))
          (values (agent-password "Console passphrase: ") (string->symbol mode)))
         (else (values #f 'once)))))
    (values #f 'once)))

;; Only this agent terminal can establish a session-wide rule. Match the whole
;; canonical server name, independently of the caller's description or aliases.
(def (make-server-confirmation)
  (let (rules [])
    (lambda (slot target create?)
      (or (auto-passphrases?) (ormap (cut rx-match? <> slot) rules)
          (begin
            (displayln (if create? "Provision " "Unlock ") (json->string slot)
                       " for " (json->string target))
            (let loop ()
              (let (answer (ask "Allow? [yes/no, or regex PATTERN for this agent session] "))
                (cond
                 ((equal? answer "yes") #t)
                 ((and (string? answer) (string-prefix? "regex " answer))
                  (let* ((pattern (substring answer 6 (string-length answer)))
                         (rx (try (compile-rx (string-append "^(?:" pattern ")$")) (catch (_) #f))))
                    (if (and rx (rx-match? rx slot))
                      (begin (set! rules (cons rx rules)) #t)
                      (begin (displayln "Enter a regular expression that matches this server name.") (loop)))))
                 (else #f)))))))))

(def (store-password action prefix path)
  (let (export? (equal? action "export-passphrases"))
    (displayln (if export? "Export " "Attach ") (json->string prefix) " at " (json->string path))
    (and (or (auto-passphrases?) (yes? "Proceed? [yes/no] "))
         (if export?
           (let (bytes (agent-password "New archive passphrase: "))
             (try
              (let (again (agent-password "Confirm archive passphrase: "))
                (unwind-protect!
                  (unless (equal? bytes again)
                    (raise-bad-argument store-password "passphrases differ"))
                  (wipe-keystore-bytes! again)))
              bytes
              (catch (e) (wipe-keystore-bytes! bytes) (raise e))))
           (agent-password "Secondary keystore passphrase (saved in the encrypted profile): ")))))

(def (with-agent opt proc)
  (let-values (((config home) (existing-profile opt)))
    (using (config : ClientConfig)
      (let (socket (or (hash-get opt 'agent-socket) (agent-socket-path config.name home)))
        (let-values (((name did) (agent-identity socket)))
          (unless (and (equal? did config.identity) (equal? name config.name))
            (raise-context-error gxensemble "agent belongs to a different profile")))
        (proc socket)))))

(def (keystore-new opt)
  (with-agent opt (cut agent-new-keystore! <> (hash-ref opt 'prefix))))

(def (keystore-list opt)
  (with-agent opt
    (lambda (socket)
      (for-each (match <> ([prefix path] (displayln prefix "  " path))) (agent-list-keystores socket)))))

(def (keystore-attach opt) (with-agent opt (cut agent-attach-keystore! <> (hash-ref opt 'prefix) (hash-ref opt 'path))))

(def (keystore-export opt) (with-agent opt (cut agent-export-passphrases! <> (hash-ref opt 'prefix) (hash-ref opt 'path))))

(def (foreground-agent opt)
  (parameterize ((auto-passphrases? (hash-get opt 'auto-passphrases))
                 (current-agent-color? (agent-color? (hash-ref opt 'color))))
    (let-values (((config directory) (existing-profile opt)))
      (let (title (and (not (hash-get opt 'no-title)) (tty? (current-error-port))
                       (not (member (getenv "TERM" "") '("" "dumb")))
                       (string-append "ensemble agent | " (ClientConfig-name config))))
        (parameterize ((current-agent-title title))
          (if title
            (let (port (current-error-port))
              (display "\x1b;[22;2t" port)
              (unwind-protect!
                (begin (set-agent-title! title) (run-profile-agent opt config directory))
                (display "\x1b;[23;2t" port)
                (force-output port)))
            (run-profile-agent opt config directory)))))))

(def (run-profile-agent opt config directory)
  (let ((path (or (hash-get opt 'agent-socket) (agent-socket-path (ClientConfig-name config) directory)))
        (secret (agent-password (accent "1" "Operator passphrase: "))))
    (unwind-protect!
      (call-with-client-keystore directory secret
        (lambda (keys)
          (wipe-keystore-bytes! secret)
          (parameterize ((current-output-port (current-error-port)))
            (displayln (accent "36" "Agent socket ") path)
            (run-agent directory path keys (cut approve directory <...>) unlock-prompt
                       (lambda (name)
                         (or (auto-passphrases?)
                             (yes? (string-append "Create console " name " in profile "
                                     (ClientConfig-name config) " and save its passphrase? [yes/no] "))))
                       confirm-trust: confirm-trust
                       confirm-server: (make-server-confirmation) store-password: store-password
                       confirm-create-store: (lambda (prefix)
                                               (or (auto-passphrases?)
                                                   (yes? (string-append "Create keystore for " prefix "? [yes/no] "))))))))
      (wipe-keystore-bytes! secret))))
