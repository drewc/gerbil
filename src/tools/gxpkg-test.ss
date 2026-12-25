;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; gxpkg regression tests
(import :std/test
        :std/error
        :std/misc/ports
        :std/io/tempfile
        ./gxpkg)
(export gxpkg-test test-setup! test-cleanup!)

;; A package root of its own, so that nothing here touches ~/.gerbil.
(def test-directory (make-temporary-file-name "gerbil-gxpkg-test-"))
(def (test-path name) (path-expand name test-directory))

(def (test-setup!)
  (create-directory* (test-path "pkg/example.org/user/dep"))
  (write-file-string (test-path "pkg/example.org/user/dep/file") "precious")
  (setenv "GERBIL_PATH" test-directory))

(def (test-cleanup!)
  (clear-temporary-file! test-directory))

(def (invalid-name? thunk)
  (with-catch (lambda (e) (and (Error? e) (equal? (error-message e) "Invalid package name")))
              (lambda () (thunk) #f)))

(def gxpkg-test
  (test-suite "test gxpkg"
    (test-case "package names stay in the package root"
      (check (valid-pkg-name? "github.com/user/repo") => #t)
      (check (valid-pkg-name? "repo") => #t)
      (for-each (lambda (name) (check (valid-pkg-name? name) => #f))
                ["" "." ".." "a/../.." "a//b" "a/./b" "/etc" "~/x" "a\\b" "a/"]))
    (test-case "uninstall refuses a name outside the package root"
      ;; "." was the package root itself: uninstall ran build.ss clean in the current
      ;; directory, then rm -rf on every installed package
      (for-each (lambda (name) (check (invalid-name? (lambda () (pkg-uninstall name #t))) => #t))
                ["." ".." "example.org/../.."])
      (check (read-file-string (test-path "pkg/example.org/user/dep/file")) => "precious")
      ;; a package that isn't installed is nothing to do
      (check (pkg-uninstall "example.org/user/none" #t) => #f))))
