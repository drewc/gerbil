(declare (block) (standard-bindings) (extended-bindings))
(define replx
  (lambda ()
    (letrec ((_%write-reason230268%_
              (lambda (_%exn230296%_)
                (lambda (_%cont230298%_ _%port230299%_)
                  (##display-exception-in-context
                   _%exn230296%_
                   _%cont230298%_
                   _%port230299%_)
                  '#f))))
      (let* ((_%handler230286%_
              (lambda (_%exn230278%_)
                (##continuation-capture
                 (lambda (_%cont230284%_)
                   (##repl-within
                    _%cont230284%_
                    (let ()
                      (declare (not safe))
                      (_%write-reason230268%_ _%exn230278%_))
                    _%exn230278%_)))))
             (_%thunk230289%_ ##repl))
        (if (procedure? _%thunk230289%_)
            (let ()
              (##fast-call
               __with-exception-handler
               _%handler230286%_
               _%thunk230289%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/runtime/repl
                 'contract:
                 'procedure?
                 'value:
                 _%thunk230289%_))
              '#!void))))))
