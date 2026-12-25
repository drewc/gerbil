(declare (block) (standard-bindings) (extended-bindings))
(define gxc#builtin-predicate-type
  (lambda (_%pred486866%_)
    (let ((_%$e486868%_
           (let () (##fast-call gxc#unary-predicate-domain _%pred486866%_))))
      (if _%$e486868%_
          (let () (##fast-call gxc#optimizer-lookup-class-name _%$e486868%_))
          't::t))))
