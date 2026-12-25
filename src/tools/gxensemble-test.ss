;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/cli/getopt
          :std/error
          :std/io/tempfile
          :std/encoding/json
          :std/misc/process
          :std/net/address
          (only-in :std/string/misc string-contains)
          :std/test
          :std/ensemble/client
          :std/ensemble/client/util
          (prefix-in :std/ensemble/client/console console/)
          :std/ensemble/server/definition
          (only-in :std/ensemble/host/interface Host Host-resolver Resolver Resolver-lookup-addresses
                   Resolver-lookup-hosts)
          (only-in ./gxensemble/common profile-options)
          ./gxensemble/options
          (only-in ./gxensemble/server prepare-server-options!)
          (prefix-in ./gxensemble gxensemble/))
  (export gxensemble-test)

  (def gxensemble-test
    (test-suite "gxensemble command line"
      (test-case "help and identity show load only the command modules they use"
        ;; The test process imports several handlers. Inspect a fresh CLI instead.
        (call-with-temporary-directory "gxensemble-startup-"
          (lambda (root)
            (def profile (path-expand "work" root))
            (def did (ClientConfig-identity (create-client! "work" #u8(1) directory: profile)))
            (def probe
              `(begin
                 (def (loaded-handlers)
                   (let (modules (list-modules))
                     (filter (lambda (name) (assoc (string-append "gerbil/tools/gxensemble/" name) modules))
                             '("identity" "console" "remote" "server" "agent" "cap" "addr" "alias"))))
                 (with-output-to-string "" (lambda () (gx/main "client" "logs" "--help")))
                 (write (loaded-handlers))
                 (newline)
                 (gx/main "-p" "work" "--profile-dir" ,profile "identity" "show")
                 (write (loaded-handlers))
                 (write (filter (lambda (name) (assoc name (list-modules)))
                                '("std/ensemble/agent" "std/ensemble/client/util")))))
            (check (invoke (path-expand "~~bin/gxi")
                           ["-e" "(import (prefix-in :gerbil/tools/gxensemble gx/))"
                            "-e" (object->string probe)]
                           stdout-redirection: #t)
                   => (string-append "()\n" did "\n(\"identity\")()")))))
      (test-case "server create collects aliases and publication destinations independently"
        (let-values (((path opts) (getopt-parse (getopt server-command)
                                    ["server" "create" "-a" "web" "--publish-to" "site"
                                     "--alias" "garden" "--publish-to" "backup" "dev.ss"])))
          (check path => '(server create))
          (check (hash-ref opts 'aliases) => ["web" "garden"])
          (check (hash-ref opts 'publish-to) => ["site" "backup"])))
      (test-case "shell preserves script order and accepts an interactive follow-up"
        (let-values (((path options)
                      (getopt-parse (getopt client-command)
                        ["client" "shell" "--script" "first.sh" "-i" "--script" "second.sh" "dev" "/bin/bash"])))
          (check path => '(client shell))
          (check (hash-ref options 'scripts) => ["first.sh" "second.sh"])
          (check (hash-ref options 'interactive) => #t)
          (check (hash-ref options 'program) => "/bin/bash")))
      (test-case "shell pipe mode preserves remote arguments"
        (let-values (((path options)
                      (getopt-parse (getopt client-command)
                        ["client" "shell" "-T" "dev" "/bin/sh" "-c" "printf hello"])))
          (check path => '(client shell))
          (check (hash-ref options 'no-tty) => #t)
          (check (hash-ref options 'arguments) => ["-c" "printf hello"])))
      (test-case "listing registries takes no destinations; setting them may clear the list"
        (def parser (getopt client-command))
        (let-values (((path _) (getopt-parse parser ["client" "publisher" "registries" "dev"])))
          (check path => '(client publisher registries)))
        (check-exception (getopt-parse parser ["client" "publisher" "registries" "dev" "peer"])
                         getopt-error?)
        (for-each
         (lambda (destinations)
           (let-values (((path opts)
                         (getopt-parse parser ["client" "publisher" "set-registries" "dev" destinations ...])))
             (check path => '(client publisher set-registries))
             (check (hash-ref opts 'registries) => destinations)))
         [[] ["peer/registry" "other"]]))
      (test-case "file transfers default to none and accept zlib in either direction"
        (def parser (getopt client-command))
        (def (encoding op options)
          (let (files (if (equal? op "put") ["file" "source"] ["file"]))
            (let-values (((_ opts) (getopt-parse parser ["client" "fs" op options ... "dev" files ...])))
              (hash-ref opts 'encoding))))
        (for-each
         (lambda (op)
           (check (encoding op []) => 'none)
           (check (encoding op ["--encoding" "none"]) => 'none)
           (check (encoding op ["--encoding" "zlib"]) => 'zlib)
           (check-exception (encoding op ["--encoding" "gzip"]) getopt-error?))
         ["get" "put"]))
      (test-case "a remote sink name is independent of the selected profile"
        (let-values (((path options)
                      (getopt-parse (getopt profile-option client-command)
                        ["-p" "work" "client" "logs" "set-sink-level" "dev" "/test/sink" "WARN"])))
          (check path => '(client logs set-sink-level))
          (check (hash-get options 'name) => "/test/sink")
          (let-values (((profile _) (profile-options options)))
            (check profile => "work"))))
      (test-case "SSH target preserves login, port and IPv6 address"
        (def (destination input)
          (let-values (((path options) (getopt-parse (getopt server-command)
                                         ["server" "sync" "--ssh" input "site.ss"])))
            (using (target (hash-ref options 'ssh) : SSHTarget)
              [target.host target.remote target.port])))
        (check (destination "builder") => ["builder" "builder" #f])
        (check (destination "site:2222") => ["site" "site" "2222"])
        (check (destination "build@[::1]:2222") => ["build@::1" "build@[::1]" "2222"])
        (check (destination "2001:db8::1") => ["2001:db8::1" "[2001:db8::1]" #f])
        (for-each (lambda (target) (check-exception (destination target) getopt-error?))
                  '("host:" "host:abc" "host:65536" "host:0" "[::1]oops" "-p")))
      (test-case "sync reuses the profile SSH destination and keeps overrides local to the invocation"
        (call-with-temporary-directory "gxensemble-sync-"
          (lambda (root)
            (def declaration (path-expand "project.ss" root))
            (def profile (path-expand "work" root))
            (def did (ClientConfig-identity (create-client! "work" #u8(1) directory: profile)))
            (def contact (json->string ["site" did ["dns:site:8443"] [] #f]))
            (def (script name body)
              (call-with-output-file [path: (path-expand name root) permissions: #o700]
                (lambda (port) (display "#!/bin/sh\n" port) (display body port))))
            (def (cli . args)
              (invoke "env" [(string-append "PATH=" root ":" (getenv "PATH"))
                             (string-append "CONTACT=" contact)
                             (string-append "TRACE=" (path-expand "trace" root))
                             (path-expand "~~bin/gerbil") "ensemble" "--config-dir" root args ...]
                stdout-redirection: #t))
            (def (sync . flags)
              (string-split (apply cli "-p" "work" "server" "sync" (append flags [declaration])) #\newline))
            (create-directory (path-expand "public" root))
            (write-file-string declaration #<<GERBIL
prelude: :std/ensemble/server/lang
(defserver site
  (service "/app/web/v0" (factory :test/web 'new-web)
    (external-content "public" "/srv/site")))
GERBIL
              )
            (script "ssh" "printf '%s\\n' \"$@\" > \"$TRACE\"\necho \"$CONTACT\"\n")
            (script "rsync" "printf '%s\\n' \"$@\"\n")
            (check (member "/srv/site/" (sync)) ? pair?)
            (cli "-p" "work" "server" "contact" "--save" "--ssh" "web@[::1]:2222" "home")
            ;; Older profiles recorded a local target as #f without a home.
            (write-file-string (path-expand "deployments/dev" profile) "#f\n")
            (call-with-input-string (cli "-p" "work" "server" "list")
              (lambda (port)
                (check (read port) => [name: "dev" target: 'local home: 'unrecorded])
                (check (read port) => [name: "site" target: ['ssh "web@[::1]:2222"] home: "home"])))
            (let (options (make-hash-table-eq))
              (hash-put! options 'profile "work")
              (hash-put! options 'config-dir root)
              (hash-put! options 'definition declaration)
              (prepare-server-options! 'publish options)
              (check (hash-get options 'home) => "home")
              (check (ssh-target->string (hash-get options 'ssh)) => "web@[::1]:2222"))
            (cli "-p" "work" "server" "purge" "--server" "site")
            (let (command (read-file-string (path-expand "trace" root)))
              (check command ? (cut string-contains <> "purge"))
              (check command ? (cut string-contains <> did))
              (check (string-contains command "--force") => #f))
            (cli "-p" "work" "server" "status" "--server" "site")
            (let (command (read-file-string (path-expand "trace" root)))
              (check command ? (cut string-contains <> "status"))
              (check command ? (cut string-contains <> "home")))
            (let (secret (path-expand "test-credential" root))
              (write-file-string secret "test-credential-value")
              (cli "-p" "work" "server" "start" "--server" "site" "--secret-file" secret)
              (let (command (read-file-string (path-expand "trace" root)))
                (check command ? (cut string-contains <> "start"))
                (check command ? (cut string-contains <> "--passphrase-stdin"))
                (check (string-contains command "test-credential") => #f)))
            (cli "-p" "work" "server" "stop" "--server" "site")
            (let (command (read-file-string (path-expand "trace" root)))
              (check command ? (cut string-contains <> "2222"))
              (check command ? (cut string-contains <> "home")))
            (parameterize ((exit-on-error? #f))
              (check-exception
               (gxensemble/main "-p" "work" "--config-dir" root "server" "stop" "--server" "absent")
               ContextError?)
              (check-exception
               (gxensemble/main "-p" "work" "--config-dir" root "server" "stop" "--server" "site" "other")
               ContractViolation?))
            (let (args (sync))
              (check (member "--rsh=ssh -p 2222" args) ? pair?)
              (check (member "web@[::1]:/srv/site/" args) ? pair?))
            (check (member "other:/srv/site/" (sync "--ssh" "other")) ? pair?)
            (check (member "web@[::1]:/srv/site/" (sync)) ? pair?)
            (check (member "/srv/site/" (string-split (cli "server" "sync" declaration) #\newline)) ? pair?))))
      (test-case "profile identity aliases persist without network addresses"
        (call-with-temporary-directory "gxensemble-alias-"
          (lambda (root)
            (def (new-profile name)
              (ClientConfig-identity (create-client! name #u8(1) directory: (path-expand name root))))
            (def owner (new-profile "work"))
            (def fare (new-profile "fare"))
            (def (alias profile . args)
              (with-output-to-string
                (lambda () (apply gxensemble/main "-p" profile "--config-dir" root "alias" args))))
            (parameterize ((exit-on-error? #f))
              (check (alias "work" "list") => "")
              (alias "work" "set" "fare" fare)
              (check (alias "work" "lookup" "fare") => (string-append fare "\n"))
              (check-exception (alias "fare" "lookup" "fare") ContractViolation?)
              (alias "work" "set" "fare" owner)
              (check (alias "work" "list") => (string-append "fare " owner "\n"))
              (check-exception (alias "work" "set" "fare" "invalid") ContractViolation?)
              (check (alias "work" "lookup" "fare") => (string-append owner "\n"))
              (alias "work" "remove" "fare")
              (check-exception (alias "work" "lookup" "fare") ContractViolation?)))))
      (test-case "set replaces a whole contact and lookup is visible to an ephemeral client"
        (call-with-temporary-directory "gxensemble-addr-"
          (lambda (root)
            (def home (path-expand "work" root))
            (def did (ClientConfig-identity (create-client! "work" #u8(1) directory: home)))
            (def inet "inet4:127.0.0.1:443")
            (def scoped "scope:home.internal!dns:site:443")
            (def site-contact (string-append did "\n  " inet "\n  " scoped "\n"))
            (def (addr . args)
              (apply gxensemble/main "-p" "work" "--config-dir" root "addr" args))
            (def (lookup alias)
              (with-output-to-string (cut addr "lookup" alias)))
            (addr "set" "--alias" "site" "--alias" "registry" did inet scoped)
            (check (lookup "site") => site-contact)
            (check (lookup "registry") => (lookup "site"))
            (parameterize ((exit-on-error? #f))
              (check-exception (addr "set" did) getopt-error?)
              (check-exception (addr "set" did inet "invalid-address") ContractViolation?))
            (using (client (new-ephemeral-client home) : Client)
              (unwind-protect
                (using ((host (client.host) : Host)
                        (resolver (host.resolver) : Resolver))
                  (check (resolver.lookup-hosts "registry") => [did])
                  (check (list-sort string<? (map address->string (resolver.lookup-addresses did)))
                         => [inet scoped])
                  (let* ((other (client.identity))
                         (endpoint "dns:mirror.home.internal:8443")
                         (mirror-contact (string-append other "\n  " endpoint "\n")))
                    (addr "set" "--alias" "registry" other endpoint)
                    (check (lookup "registry")
                           => (if (string<? did other)
                                (string-append site-contact mirror-contact)
                                (string-append mirror-contact site-contact)))
                    (parameterize ((current-ensemble-client client))
                      (check (list-sort string<? (map car (console/lookup "registry")))
                             => (list-sort string<? [did other]))
                      (let (site (ServerDefinition settings: (ServerSettings name: "site")))
                        (check (console/lookup site) => (console/lookup "site"))
                        (check (map car (console/lookup site)) => [did])))
                    (addr "set" other endpoint)))
                (client.close)))
            (addr "set" "--alias" "published" did scoped)
            (check (lookup "site") => "")
            (check (lookup "registry") => "")
            (check (lookup "published") => (string-append did "\n  " scoped "\n"))
            (addr "set" did inet)
            (check (lookup "published") => "")))))))
 (else))
