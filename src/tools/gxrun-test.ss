;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :std/cli/getopt getopt-error?)
        :std/error
        :std/io/tempfile
        :std/misc/process
        :std/test
        (prefix-in ./gxrun gxrun/))
(export gxrun-test)

(def gxrun-test
  (test-suite "gxrun"
    (test-case "malformed module names are usage errors"
      (parameterize ((exit-on-error? #f))
        (check-exception (gxrun/main ":") getopt-error?)
        (check-exception (gxrun/main "-L" ":" "gerbil/runtime") getopt-error?)))

    (test-case "missing and incompatible modules raise contract violations"
      (parameterize ((exit-on-error? #f))
        (check-exception (gxrun/main) ContractViolation?)
        (check-exception (gxrun/main "--require-version" "different" "gerbil/runtime") ContractViolation?)
        (check-exception (gxrun/main "--allow-version-mismatch" "--require-arch" "different" "gerbil/runtime")
                         ContractViolation?)
        (check-exception (gxrun/main "--entry" "gxrun-test#missing" "gerbil/runtime") ContractViolation?)))

    (test-case "both command names run compiled modules in the child's Gerbil environment"
      (call-with-temporary-directory "gxrun-"
        (lambda (root)
          (def compiled (path-expand "compiled" root))
          (def lib (path-expand "uploads" root))
          (def home (path-expand "worker" root))
          (def args ["--help" "" "two words"])
          (def (run program options (check-status #t))
            (invoke "env"
              [(string-append "GERBIL_PATH=" home)
               (string-append "GERBIL_LOADPATH=" lib ":" (path-expand "~~lib"))
               (path-expand program (path-expand "~~bin")) options ...]
              stdout-redirection: #t stderr-redirection: #t check-status: check-status))
          (create-directory compiled)
          (create-directory home)
          (create-directory* (path-expand "gxrun-test" lib))
          (write-file-string (path-expand "dep.ss" root)
            "package: gxrun-test\n(export (rename: report main))\n(def (report . args) (write (cons (gerbil-path) args)))\n")
          (write-file-string (path-expand "worker.ss" root)
            "package: gxrun-test\n(import (rename-in \"dep\" (main report)))\n(export main)\n(def (main . args) (apply report args))\n")
          (invoke (path-expand "~~bin/gxc")
            ["-d" compiled (path-expand "dep.ss" root) (path-expand "worker.ss" root)])
          ;; Deploy only the fresh native module wrappers and runtime sections.
          (for-each
            (lambda (name)
              (let (relative (string-append "gxrun-test/" name))
                (copy-file (path-expand relative compiled) (path-expand relative lib))))
            (filter (cut string-suffix? ".o1" <>) (directory-files (path-expand "gxrun-test" compiled))))
          (let (expected (object->string (cons home args)))
            (check (run "gxrun" [":gxrun-test/worker" args ...]) => expected)
            (check (run "gxrun" ["--allow-version-mismatch" "--require-version" "different"
                                 "--require-arch" (system-type-string) ":gxrun-test/worker" args ...])
                   => expected)
            (check (run "gerbil" ["run" "-L" "gxrun-test/worker"
                                  "--entry" "gxrun-test/dep#report" "gxrun-test/dep" args ...])
                   => expected))
          (let (output (run "gxrun" ["gxrun-test/dep"]
                         (lambda (status _) (check status ? positive?))))
            (check (string-contains output "module entry point is not a procedure") ? number?))
          (let (output (run "gxrun" ["-L" "gxrun-test/first" "--load" "gxrun-test/second"
                                     "gxrun-test/worker"]
                         (lambda (status _) (check status ? positive?))))
            (check (string-contains output "gxrun-test/first") ? number?))
          (for-each
            (lambda (option message)
              (let (output (run "gxrun" ["-L" "gxrun-test/missing" option "mismatch" "gxrun-test/worker"]
                             (lambda (status _) (check status ? positive?))))
                (check (string-contains output message) ? number?)))
            '("--require-version" "--require-arch")
            '("module Gerbil version mismatch" "module architecture mismatch"))
          (let (output (run "gxrun" ["--allow-version-mismatch" "--require-version" "different"
                                     "--require-arch" "different" "gxrun-test/worker"]
                         (lambda (status _) (check status ? positive?))))
            (check (string-contains output "module architecture mismatch") ? number?))
          (check (string-contains (run "gerbil" ["help" "run"]) "--entry") ? number?))))))
