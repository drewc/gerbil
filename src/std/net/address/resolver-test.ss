;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Host lookup exception translation regression
(import :std/test
        :std/error
        (only-in :gerbil/runtime/error RuntimeException-exception)
        :std/net/address
        :std/net/address/resolver)
(export resolver-test)

(def resolver-test
  (test-suite "resolver errors"
    (test-case "lookup failure preserves original arguments and source context"
      (let* ((host "gerbil-source-exception-test.invalid")
              (native (with-catch values (lambda () (host-info host))))
              (raw (RuntimeException-exception native))
              (error (with-catch values
                       (lambda () (resolve->endpoint (DNSAddress host 1))))))
         (check native ? RuntimeException?)
         (check native ? os-exception?)
         (check raw ? os-exception?)
         (check (os-exception-arguments raw) => [host])
         (check (eq? (os-exception-arguments native)
                     (os-exception-arguments raw)) => #t)
         (check error ? ResolverError?)
         (check error ? IOError?)
         (check (Error-where error) ? string?)
         (check (Error-irritants error)
           => ['DNSAddress::resolve (os-exception-arguments native) host: host])))
     (test-case "host-info type errors propagate without translation"
       (let (address (DNSAddress "localhost" 1))
         ;; Deliberately bypass the slot contract to exercise host-info's own check.
         (slot-set! address 'host #f)
         (let (error (with-catch values (lambda () (resolve->endpoint address))))
           (check error ? type-exception?)
           (check (ResolverError? error) => #f)
           (check (type-exception-procedure error) => host-info)
           (check (type-exception-arguments error) => [#f]))))
     (test-case "endpoint conversion contract errors propagate without translation"
       (let (address (DNSAddress "localhost" 1))
         (slot-set! address 'port -1)
         (let (error (with-catch values (lambda () (resolve->endpoint address))))
           (check error ? ContractViolation?)
           (check (ResolverError? error) => #f))))
    (test-case "resolution preserves address equality and table lookup"
      (def address (DNSAddress "localhost" 80))
      (def table (make-hash-table))
      (hash-put! table address 'local)
      (resolve->endpoint address)
      (check address => (DNSAddress "localhost" 80))
      (check (hash-get table (DNSAddress "localhost" 80)) => 'local)
      (check (equal? address (DNSAddress "localhost" 81)) => #f)
      (check (equal? address (DNSAddress "example.org" 80)) => #f))
    (test-case "fresh and cached lookups return endpoints from the same list"
      (let* ((address (DNSAddress "localhost" 1))
             (first (resolve->endpoint address))
             (cached address.resolved))
        (check first ? InetAddress?)
        (check (memq first cached) ? pair?)
        (check (memq (resolve->endpoint address) cached) ? pair?)
        (check (eq? cached address.resolved) => #t)))))
