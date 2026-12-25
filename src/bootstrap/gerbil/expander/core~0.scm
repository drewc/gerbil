(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define gx#current-expander-context (make-parameter '#f))
  (define gx#current-expander-marks (make-parameter '()))
  (define gx#current-expander-phi (make-parameter '0))
  (define gx#current-expander-path (make-parameter '()))
  (define gx#current-expander-eval (make-parameter '#f))
  (define gx#current-expander-compile (make-parameter '#f))
  (define gx#current-expander-module-eval (make-parameter '#f))
  (define gx#current-expander-module-import (make-parameter '#f))
  (define gx#current-expander-module-prelude (make-parameter '#f))
  (define gx#current-expander-allow-rebind? (make-parameter '#f))
  (define gx#current-expander-compiling? (make-parameter '#f))
  (define gx#current-compilation-target (make-parameter 'C))
  (define gx#current-portable-fixnums? (make-parameter '#f))
  (define gx#portable-fixnum?
    (lambda (_%x240447%_)
      (if (fixnum? _%x240447%_)
          (let ((_%max240449%_ (macro-max-fixnum32)))
            (if (##fx>= _%x240447%_ (fxnot _%max240449%_))
                (fx<= _%x240447%_ _%max240449%_)
                '#f))
          '#f)))
  (define gx#expander-context::t
    (##fast-call
     make-class-type
     'gx#expander-context::t
     'expander-context
     (list)
     '(id table)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#expander-context?
    (##fast-call __make-class-predicate gx#expander-context::t))
  (define gx#make-expander-context
    (lambda _%$args240444%_
      (##apply make-instance gx#expander-context::t _%$args240444%_)))
  (define gx#expander-context-id
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'id))
  (define gx#expander-context-table
    (##fast-call __make-class-slot-accessor gx#expander-context::t 'table))
  (define gx#expander-context-id-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'id))
  (define gx#expander-context-table-set!
    (##fast-call __make-class-slot-mutator gx#expander-context::t 'table))
  (define gx#&expander-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-context::t
     'table))
  (define gx#&expander-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'id))
  (define gx#&expander-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-context::t
     'table))
  (define gx#root-context::t
    (##fast-call
     make-class-type
     'gx#root-context::t
     'root-context
     (list gx#expander-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#root-context?
    (##fast-call __make-class-predicate gx#root-context::t))
  (define gx#make-root-context
    (lambda _%$args240441%_
      (##apply make-instance gx#root-context::t _%$args240441%_)))
  (define gx#root-context-id
    (##fast-call __make-class-slot-accessor gx#root-context::t 'id))
  (define gx#root-context-table
    (##fast-call __make-class-slot-accessor gx#root-context::t 'table))
  (define gx#root-context-id-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'id))
  (define gx#root-context-table-set!
    (##fast-call __make-class-slot-mutator gx#root-context::t 'table))
  (define gx#&root-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#root-context::t 'id))
  (define gx#&root-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#root-context::t
     'table))
  (define gx#&root-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#root-context::t 'id))
  (define gx#&root-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#root-context::t
     'table))
  (define gx#phi-context::t
    (##fast-call
     make-class-type
     'gx#phi-context::t
     'phi-context
     (list gx#expander-context::t)
     '(super up down)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#phi-context?
    (##fast-call __make-class-predicate gx#phi-context::t))
  (define gx#make-phi-context
    (lambda _%$args240438%_
      (##apply make-instance gx#phi-context::t _%$args240438%_)))
  (define gx#phi-context-super
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'super))
  (define gx#phi-context-up
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'up))
  (define gx#phi-context-down
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'down))
  (define gx#phi-context-id
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'id))
  (define gx#phi-context-table
    (##fast-call __make-class-slot-accessor gx#phi-context::t 'table))
  (define gx#phi-context-super-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'super))
  (define gx#phi-context-up-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'up))
  (define gx#phi-context-down-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'down))
  (define gx#phi-context-id-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'id))
  (define gx#phi-context-table-set!
    (##fast-call __make-class-slot-mutator gx#phi-context::t 'table))
  (define gx#&phi-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'super))
  (define gx#&phi-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'up))
  (define gx#&phi-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'down))
  (define gx#&phi-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#phi-context::t 'id))
  (define gx#&phi-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#phi-context::t
     'table))
  (define gx#&phi-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'super))
  (define gx#&phi-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'up))
  (define gx#&phi-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'down))
  (define gx#&phi-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'id))
  (define gx#&phi-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#phi-context::t 'table))
  (define gx#top-context::t
    (##fast-call
     make-class-type
     'gx#top-context::t
     'top-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-context?
    (##fast-call __make-class-predicate gx#top-context::t))
  (define gx#make-top-context
    (lambda _%$args240435%_
      (##apply make-instance gx#top-context::t _%$args240435%_)))
  (define gx#top-context-id
    (##fast-call __make-class-slot-accessor gx#top-context::t 'id))
  (define gx#top-context-table
    (##fast-call __make-class-slot-accessor gx#top-context::t 'table))
  (define gx#top-context-super
    (##fast-call __make-class-slot-accessor gx#top-context::t 'super))
  (define gx#top-context-up
    (##fast-call __make-class-slot-accessor gx#top-context::t 'up))
  (define gx#top-context-down
    (##fast-call __make-class-slot-accessor gx#top-context::t 'down))
  (define gx#top-context-id-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'id))
  (define gx#top-context-table-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'table))
  (define gx#top-context-super-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'super))
  (define gx#top-context-up-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'up))
  (define gx#top-context-down-set!
    (##fast-call __make-class-slot-mutator gx#top-context::t 'down))
  (define gx#&top-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'id))
  (define gx#&top-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'table))
  (define gx#&top-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-context::t
     'super))
  (define gx#&top-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'up))
  (define gx#&top-context-down
    (##fast-call __make-class-slot-unchecked-accessor gx#top-context::t 'down))
  (define gx#&top-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'id))
  (define gx#&top-context-table-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'table))
  (define gx#&top-context-super-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'super))
  (define gx#&top-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'up))
  (define gx#&top-context-down-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-context::t 'down))
  (define gx#module-context::t
    (##fast-call
     make-class-type
     'gx#module-context::t
     'module-context
     (list gx#top-context::t)
     '(ns path import export e code submodules)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-context?
    (##fast-call __make-class-predicate gx#module-context::t))
  (define gx#make-module-context
    (lambda _%$args240432%_
      (##apply make-instance gx#module-context::t _%$args240432%_)))
  (define gx#module-context-ns
    (##fast-call __make-class-slot-accessor gx#module-context::t 'ns))
  (define gx#module-context-path
    (##fast-call __make-class-slot-accessor gx#module-context::t 'path))
  (define gx#module-context-import
    (##fast-call __make-class-slot-accessor gx#module-context::t 'import))
  (define gx#module-context-export
    (##fast-call __make-class-slot-accessor gx#module-context::t 'export))
  (define gx#module-context-e
    (##fast-call __make-class-slot-accessor gx#module-context::t 'e))
  (define gx#module-context-code
    (##fast-call __make-class-slot-accessor gx#module-context::t 'code))
  (define gx#module-context-submodules
    (##fast-call __make-class-slot-accessor gx#module-context::t 'submodules))
  (define gx#module-context-id
    (##fast-call __make-class-slot-accessor gx#module-context::t 'id))
  (define gx#module-context-table
    (##fast-call __make-class-slot-accessor gx#module-context::t 'table))
  (define gx#module-context-super
    (##fast-call __make-class-slot-accessor gx#module-context::t 'super))
  (define gx#module-context-up
    (##fast-call __make-class-slot-accessor gx#module-context::t 'up))
  (define gx#module-context-down
    (##fast-call __make-class-slot-accessor gx#module-context::t 'down))
  (define gx#module-context-ns-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'ns))
  (define gx#module-context-path-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'path))
  (define gx#module-context-import-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'import))
  (define gx#module-context-export-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'export))
  (define gx#module-context-e-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'e))
  (define gx#module-context-code-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'code))
  (define gx#module-context-submodules-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'submodules))
  (define gx#module-context-id-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'id))
  (define gx#module-context-table-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'table))
  (define gx#module-context-super-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'super))
  (define gx#module-context-up-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'up))
  (define gx#module-context-down-set!
    (##fast-call __make-class-slot-mutator gx#module-context::t 'down))
  (define gx#&module-context-ns
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'ns))
  (define gx#&module-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'path))
  (define gx#&module-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'import))
  (define gx#&module-context-export
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'export))
  (define gx#&module-context-e
    (##fast-call __make-class-slot-unchecked-accessor gx#module-context::t 'e))
  (define gx#&module-context-code
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'id))
  (define gx#&module-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'table))
  (define gx#&module-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'super))
  (define gx#&module-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'up))
  (define gx#&module-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-context::t
     'down))
  (define gx#&module-context-ns-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'ns))
  (define gx#&module-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'path))
  (define gx#&module-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'import))
  (define gx#&module-context-export-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'export))
  (define gx#&module-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'e))
  (define gx#&module-context-code-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'code))
  (define gx#&module-context-submodules-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'submodules))
  (define gx#&module-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'id))
  (define gx#&module-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'table))
  (define gx#&module-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'super))
  (define gx#&module-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-context::t 'up))
  (define gx#&module-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-context::t
     'down))
  (define gx#prelude-context::t
    (##fast-call
     make-class-type
     'gx#prelude-context::t
     'prelude-context
     (list gx#top-context::t)
     '(path import e)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#prelude-context?
    (##fast-call __make-class-predicate gx#prelude-context::t))
  (define gx#make-prelude-context
    (lambda _%$args240429%_
      (##apply make-instance gx#prelude-context::t _%$args240429%_)))
  (define gx#prelude-context-path
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'path))
  (define gx#prelude-context-import
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'import))
  (define gx#prelude-context-e
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'e))
  (define gx#prelude-context-id
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'id))
  (define gx#prelude-context-table
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'table))
  (define gx#prelude-context-super
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'super))
  (define gx#prelude-context-up
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'up))
  (define gx#prelude-context-down
    (##fast-call __make-class-slot-accessor gx#prelude-context::t 'down))
  (define gx#prelude-context-path-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'path))
  (define gx#prelude-context-import-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'import))
  (define gx#prelude-context-e-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'e))
  (define gx#prelude-context-id-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'id))
  (define gx#prelude-context-table-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'table))
  (define gx#prelude-context-super-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'super))
  (define gx#prelude-context-up-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'up))
  (define gx#prelude-context-down-set!
    (##fast-call __make-class-slot-mutator gx#prelude-context::t 'down))
  (define gx#&prelude-context-path
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'e))
  (define gx#&prelude-context-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#prelude-context::t
     'down))
  (define gx#&prelude-context-path-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'path))
  (define gx#&prelude-context-import-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'import))
  (define gx#&prelude-context-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#prelude-context::t 'e))
  (define gx#&prelude-context-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'id))
  (define gx#&prelude-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'table))
  (define gx#&prelude-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'super))
  (define gx#&prelude-context-up-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'up))
  (define gx#&prelude-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#prelude-context::t
     'down))
  (define gx#local-context::t
    (##fast-call
     make-class-type
     'gx#local-context::t
     'local-context
     (list gx#phi-context::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-context?
    (##fast-call __make-class-predicate gx#local-context::t))
  (define gx#make-local-context
    (lambda _%$args240426%_
      (##apply make-instance gx#local-context::t _%$args240426%_)))
  (define gx#local-context-id
    (##fast-call __make-class-slot-accessor gx#local-context::t 'id))
  (define gx#local-context-table
    (##fast-call __make-class-slot-accessor gx#local-context::t 'table))
  (define gx#local-context-super
    (##fast-call __make-class-slot-accessor gx#local-context::t 'super))
  (define gx#local-context-up
    (##fast-call __make-class-slot-accessor gx#local-context::t 'up))
  (define gx#local-context-down
    (##fast-call __make-class-slot-accessor gx#local-context::t 'down))
  (define gx#local-context-id-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'id))
  (define gx#local-context-table-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'table))
  (define gx#local-context-super-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'super))
  (define gx#local-context-up-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'up))
  (define gx#local-context-down-set!
    (##fast-call __make-class-slot-mutator gx#local-context::t 'down))
  (define gx#&local-context-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'id))
  (define gx#&local-context-table
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'table))
  (define gx#&local-context-super
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'super))
  (define gx#&local-context-up
    (##fast-call __make-class-slot-unchecked-accessor gx#local-context::t 'up))
  (define gx#&local-context-down
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-context::t
     'down))
  (define gx#&local-context-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'id))
  (define gx#&local-context-table-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'table))
  (define gx#&local-context-super-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'super))
  (define gx#&local-context-up-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-context::t 'up))
  (define gx#&local-context-down-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-context::t
     'down))
  (define gx#phi-context:::init!__%
    (lambda (_%self240376%_ _%id240377%_ _%super240378%_ _%view240379%_)
      (let ((_%self240389%_ _%self240376%_))
        (##unchecked-structure-set! _%self240389%_ _%id240377%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self240389%_
         (let ((_%$e240402%_ _%view240379%_))
           (if _%$e240402%_
               _%$e240402%_
               (##fast-call make-symbolic-table__% '#f '0)))
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self240389%_
         _%super240378%_
         '3
         '#f
         '#f))))
  (define gx#phi-context:::init!__0
    (lambda (_%self240408%_ _%id240409%_)
      (let* ((_%super240411%_ (gx#current-expander-context))
             (_%view240413%_ '#f))
        (gx#phi-context:::init!__%
         _%self240408%_
         _%id240409%_
         _%super240411%_
         _%view240413%_))))
  (define gx#phi-context:::init!__1
    (lambda (_%self240415%_ _%id240416%_ _%super240417%_)
      (let ((_%view240419%_ '#f))
        (gx#phi-context:::init!__%
         _%self240415%_
         _%id240416%_
         _%super240417%_
         _%view240419%_))))
  (define gx#phi-context:::init!
    (lambda (_g240492_
             _g240493_
             #!optional
             (_g240494_ '#!missing-argument)
             (_g240495_ '#!missing-argument))
      (cond ((##eq? _g240494_ '#!missing-argument)
             (gx#phi-context:::init!__0 _g240492_ _g240493_))
            ((##eq? _g240495_ '#!missing-argument)
             (gx#phi-context:::init!__1 _g240492_ _g240493_ _g240494_))
            (else
             (gx#phi-context:::init!__%
              _g240492_
              _g240493_
              _g240494_
              _g240495_)))))
  (##fast-call
   bind-method!__%
   gx#phi-context::t
   ':init!
   gx#phi-context:::init!
   '#f)
  (define gx#local-context:::init!__%
    (lambda (_%self240215%_ _%super240216%_)
      (let* ((_%self240226%_ _%self240215%_)
             (_%id240238%_ (##gensym 'L))
             (_%table240240%_
              (if _%super240216%_
                  (##fast-call
                   gx#make-local-view__0
                   _%id240238%_
                   (##unchecked-structure-ref _%super240216%_ '2 '#f '#f)
                   _%super240216%_)
                  (##fast-call make-symbolic-table__% '#f '0))))
        (##unchecked-structure-set! _%self240226%_ _%id240238%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self240226%_ _%table240240%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self240226%_
         _%super240216%_
         '3
         '#f
         '#f))))
  (define gx#local-context:::init!__0
    (lambda (_%self240246%_)
      (let ((_%super240248%_ (gx#current-expander-context)))
        (gx#local-context:::init!__% _%self240246%_ _%super240248%_))))
  (define gx#local-context:::init!
    (lambda (_g240496_ #!optional (_g240497_ '#!missing-argument))
      (cond ((##eq? _g240497_ '#!missing-argument)
             (gx#local-context:::init!__0 _g240496_))
            (else (gx#local-context:::init!__% _g240496_ _g240497_)))))
  (##fast-call
   bind-method!__%
   gx#local-context::t
   ':init!
   gx#local-context:::init!
   '#f)
  (define gx#binding::t
    (##fast-call
     make-class-type
     'gx#binding::t
     'binding
     (list)
     '(id key phi properties)
     (cons (cons 'struct: '#t) '((print: id)))
     ':init!))
  (define gx#binding? (##fast-call __make-class-predicate gx#binding::t))
  (define gx#make-binding
    (lambda _%$args240089%_
      (##apply make-instance gx#binding::t _%$args240089%_)))
  (define gx#binding-id
    (##fast-call __make-class-slot-accessor gx#binding::t 'id))
  (define gx#binding-key
    (##fast-call __make-class-slot-accessor gx#binding::t 'key))
  (define gx#binding-phi
    (##fast-call __make-class-slot-accessor gx#binding::t 'phi))
  (define gx#binding-properties
    (##fast-call __make-class-slot-accessor gx#binding::t 'properties))
  (define gx#binding-id-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'id))
  (define gx#binding-key-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'key))
  (define gx#binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'phi))
  (define gx#binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#binding::t 'properties))
  (define gx#&binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'id))
  (define gx#&binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'key))
  (define gx#&binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#binding::t 'phi))
  (define gx#&binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#binding::t
     'properties))
  (define gx#&binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'id))
  (define gx#&binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'key))
  (define gx#&binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#binding::t 'phi))
  (define gx#&binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#binding::t
     'properties))
  (define gx#binding:::init!
    (lambda (_%self240063%_ _%id240064%_ _%key240065%_ _%phi240066%_)
      (let ((_%self240076%_ _%self240063%_))
        (##unchecked-structure-set! _%self240076%_ _%id240064%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self240076%_ _%key240065%_ '2 '#f '#f)
        (##unchecked-structure-set! _%self240076%_ _%phi240066%_ '3 '#f '#f))))
  (##fast-call bind-method!__% gx#binding::t ':init! gx#binding:::init! '#f)
  (define gx#runtime-binding::t
    (##fast-call
     make-class-type
     'gx#runtime-binding::t
     'runtime-binding
     (list gx#binding::t)
     '(type macro mutable?)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#runtime-binding?
    (##fast-call __make-class-predicate gx#runtime-binding::t))
  (define gx#make-runtime-binding
    (lambda _%$args239938%_
      (##apply make-instance gx#runtime-binding::t _%$args239938%_)))
  (define gx#runtime-binding-type
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties
    (##fast-call __make-class-slot-accessor gx#runtime-binding::t 'properties))
  (define gx#runtime-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'type))
  (define gx#runtime-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'macro))
  (define gx#runtime-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'mutable?))
  (define gx#runtime-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'id))
  (define gx#runtime-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'key))
  (define gx#runtime-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'phi))
  (define gx#runtime-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#runtime-binding::t 'properties))
  (define gx#&runtime-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#runtime-binding::t
     'properties))
  (define gx#&runtime-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'type))
  (define gx#&runtime-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'macro))
  (define gx#&runtime-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'mutable?))
  (define gx#&runtime-binding-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'id))
  (define gx#&runtime-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'key))
  (define gx#&runtime-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'phi))
  (define gx#&runtime-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#runtime-binding::t
     'properties))
  (define gx#local-binding::t
    (##fast-call
     make-class-type
     'gx#local-binding::t
     'local-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#local-binding?
    (##fast-call __make-class-predicate gx#local-binding::t))
  (define gx#make-local-binding
    (lambda _%$args239935%_
      (##apply make-instance gx#local-binding::t _%$args239935%_)))
  (define gx#local-binding-id
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'id))
  (define gx#local-binding-key
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'key))
  (define gx#local-binding-phi
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'phi))
  (define gx#local-binding-properties
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'properties))
  (define gx#local-binding-type
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'type))
  (define gx#local-binding-macro
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#local-binding::t 'mutable?))
  (define gx#local-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'id))
  (define gx#local-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'key))
  (define gx#local-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'phi))
  (define gx#local-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'properties))
  (define gx#local-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'type))
  (define gx#local-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'macro))
  (define gx#local-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#local-binding::t 'mutable?))
  (define gx#&local-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#local-binding::t 'id))
  (define gx#&local-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'key))
  (define gx#&local-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'phi))
  (define gx#&local-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#local-binding::t
     'mutable?))
  (define gx#&local-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'id))
  (define gx#&local-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'key))
  (define gx#&local-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#local-binding::t 'phi))
  (define gx#&local-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'properties))
  (define gx#&local-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'type))
  (define gx#&local-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'macro))
  (define gx#&local-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#local-binding::t
     'mutable?))
  (define gx#top-binding::t
    (##fast-call
     make-class-type
     'gx#top-binding::t
     'top-binding
     (list gx#runtime-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#top-binding?
    (##fast-call __make-class-predicate gx#top-binding::t))
  (define gx#make-top-binding
    (lambda _%$args239932%_
      (##apply make-instance gx#top-binding::t _%$args239932%_)))
  (define gx#top-binding-id
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'id))
  (define gx#top-binding-key
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'key))
  (define gx#top-binding-phi
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'phi))
  (define gx#top-binding-properties
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'properties))
  (define gx#top-binding-type
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'type))
  (define gx#top-binding-macro
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#top-binding::t 'mutable?))
  (define gx#top-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'id))
  (define gx#top-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'key))
  (define gx#top-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'phi))
  (define gx#top-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'properties))
  (define gx#top-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'type))
  (define gx#top-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'macro))
  (define gx#top-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#top-binding::t 'mutable?))
  (define gx#&top-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'id))
  (define gx#&top-binding-key
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'key))
  (define gx#&top-binding-phi
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'phi))
  (define gx#&top-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type
    (##fast-call __make-class-slot-unchecked-accessor gx#top-binding::t 'type))
  (define gx#&top-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'macro))
  (define gx#&top-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-binding::t
     'mutable?))
  (define gx#&top-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'id))
  (define gx#&top-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'key))
  (define gx#&top-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'phi))
  (define gx#&top-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'properties))
  (define gx#&top-binding-type-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'type))
  (define gx#&top-binding-macro-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#top-binding::t 'macro))
  (define gx#&top-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-binding::t
     'mutable?))
  (define gx#module-binding::t
    (##fast-call
     make-class-type
     'gx#module-binding::t
     'module-binding
     (list gx#top-binding::t)
     '(context)
     (cons (cons 'struct: '#t) '((print:)))
     ':init!))
  (define gx#module-binding?
    (##fast-call __make-class-predicate gx#module-binding::t))
  (define gx#make-module-binding
    (lambda _%$args239929%_
      (##apply make-instance gx#module-binding::t _%$args239929%_)))
  (define gx#module-binding-context
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'context))
  (define gx#module-binding-id
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'id))
  (define gx#module-binding-key
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'key))
  (define gx#module-binding-phi
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'phi))
  (define gx#module-binding-properties
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'properties))
  (define gx#module-binding-type
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'type))
  (define gx#module-binding-macro
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#module-binding::t 'mutable?))
  (define gx#module-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'context))
  (define gx#module-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'id))
  (define gx#module-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'key))
  (define gx#module-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'phi))
  (define gx#module-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'properties))
  (define gx#module-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'type))
  (define gx#module-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'macro))
  (define gx#module-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#module-binding::t 'mutable?))
  (define gx#&module-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'id))
  (define gx#&module-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-binding::t
     'mutable?))
  (define gx#&module-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'context))
  (define gx#&module-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#module-binding::t 'id))
  (define gx#&module-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'key))
  (define gx#&module-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'phi))
  (define gx#&module-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'properties))
  (define gx#&module-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'type))
  (define gx#&module-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'macro))
  (define gx#&module-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-binding::t
     'mutable?))
  (define gx#extern-binding::t
    (##fast-call
     make-class-type
     'gx#extern-binding::t
     'extern-binding
     (list gx#top-binding::t)
     '()
     (cons (cons 'struct: '#t) '())
     ':init!))
  (define gx#extern-binding?
    (##fast-call __make-class-predicate gx#extern-binding::t))
  (define gx#make-extern-binding
    (lambda _%$args239926%_
      (##apply make-instance gx#extern-binding::t _%$args239926%_)))
  (define gx#extern-binding-id
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'id))
  (define gx#extern-binding-key
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'key))
  (define gx#extern-binding-phi
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'properties))
  (define gx#extern-binding-type
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'type))
  (define gx#extern-binding-macro
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?
    (##fast-call __make-class-slot-accessor gx#extern-binding::t 'mutable?))
  (define gx#extern-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'id))
  (define gx#extern-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'key))
  (define gx#extern-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'phi))
  (define gx#extern-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'properties))
  (define gx#extern-binding-type-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'type))
  (define gx#extern-binding-macro-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'macro))
  (define gx#extern-binding-mutable?-set!
    (##fast-call __make-class-slot-mutator gx#extern-binding::t 'mutable?))
  (define gx#&extern-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'id))
  (define gx#&extern-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#extern-binding::t
     'mutable?))
  (define gx#&extern-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#extern-binding::t 'id))
  (define gx#&extern-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'key))
  (define gx#&extern-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'phi))
  (define gx#&extern-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'properties))
  (define gx#&extern-binding-type-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'type))
  (define gx#&extern-binding-macro-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'macro))
  (define gx#&extern-binding-mutable?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#extern-binding::t
     'mutable?))
  (define gx#runtime-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#runtime-binding::t
   ':init!
   gx#runtime-binding:::init!
   '#f)
  (define gx#local-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#local-binding::t
   ':init!
   gx#local-binding:::init!
   '#f)
  (define gx#top-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#top-binding::t
   ':init!
   gx#top-binding:::init!
   '#f)
  (define gx#module-binding:::init!
    (lambda (_%self239533%_
             _%id239534%_
             _%key239535%_
             _%phi239536%_
             _%ctx239537%_)
      (let ((_%self239547%_ _%self239533%_))
        (gx#binding:::init!
         _%self239547%_
         _%id239534%_
         _%key239535%_
         _%phi239536%_)
        (##unchecked-structure-set! _%self239547%_ _%ctx239537%_ '8 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#module-binding::t
   ':init!
   gx#module-binding:::init!
   '#f)
  (define gx#extern-binding:::init! gx#binding:::init!)
  (##fast-call
   bind-method!__%
   gx#extern-binding::t
   ':init!
   gx#extern-binding:::init!
   '#f)
  (define gx#syntax-binding::t
    (##fast-call
     make-class-type
     'gx#syntax-binding::t
     'syntax-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#syntax-binding?
    (##fast-call __make-class-predicate gx#syntax-binding::t))
  (define gx#make-syntax-binding
    (lambda _%$args239286%_
      (##apply make-instance gx#syntax-binding::t _%$args239286%_)))
  (define gx#syntax-binding-e
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties
    (##fast-call __make-class-slot-accessor gx#syntax-binding::t 'properties))
  (define gx#syntax-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'e))
  (define gx#syntax-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'id))
  (define gx#syntax-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'key))
  (define gx#syntax-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'phi))
  (define gx#syntax-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#syntax-binding::t 'properties))
  (define gx#&syntax-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'id))
  (define gx#&syntax-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#syntax-binding::t
     'properties))
  (define gx#&syntax-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'e))
  (define gx#&syntax-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#syntax-binding::t 'id))
  (define gx#&syntax-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'key))
  (define gx#&syntax-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'phi))
  (define gx#&syntax-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#syntax-binding::t
     'properties))
  (define gx#import-binding::t
    (##fast-call
     make-class-type
     'gx#import-binding::t
     'import-binding
     (list gx#binding::t)
     '(e context weak?)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print:))))
     ':init!))
  (define gx#import-binding?
    (##fast-call __make-class-predicate gx#import-binding::t))
  (define gx#make-import-binding
    (lambda _%$args239283%_
      (##apply make-instance gx#import-binding::t _%$args239283%_)))
  (define gx#import-binding-e
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'e))
  (define gx#import-binding-context
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'context))
  (define gx#import-binding-weak?
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'weak?))
  (define gx#import-binding-id
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'id))
  (define gx#import-binding-key
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'key))
  (define gx#import-binding-phi
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'phi))
  (define gx#import-binding-properties
    (##fast-call __make-class-slot-accessor gx#import-binding::t 'properties))
  (define gx#import-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'e))
  (define gx#import-binding-context-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'context))
  (define gx#import-binding-weak?-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'weak?))
  (define gx#import-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'id))
  (define gx#import-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'key))
  (define gx#import-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'phi))
  (define gx#import-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#import-binding::t 'properties))
  (define gx#&import-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#import-binding::t 'e))
  (define gx#&import-binding-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'id))
  (define gx#&import-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#import-binding::t
     'properties))
  (define gx#&import-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'e))
  (define gx#&import-binding-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'context))
  (define gx#&import-binding-weak?-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'weak?))
  (define gx#&import-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#import-binding::t 'id))
  (define gx#&import-binding-key-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'key))
  (define gx#&import-binding-phi-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'phi))
  (define gx#&import-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#import-binding::t
     'properties))
  (define gx#alias-binding::t
    (##fast-call
     make-class-type
     'gx#alias-binding::t
     'alias-binding
     (list gx#binding::t)
     '(e)
     (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '((print: e))))
     ':init!))
  (define gx#alias-binding?
    (##fast-call __make-class-predicate gx#alias-binding::t))
  (define gx#make-alias-binding
    (lambda _%$args239280%_
      (##apply make-instance gx#alias-binding::t _%$args239280%_)))
  (define gx#alias-binding-e
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'e))
  (define gx#alias-binding-id
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'id))
  (define gx#alias-binding-key
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'key))
  (define gx#alias-binding-phi
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties
    (##fast-call __make-class-slot-accessor gx#alias-binding::t 'properties))
  (define gx#alias-binding-e-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'e))
  (define gx#alias-binding-id-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'id))
  (define gx#alias-binding-key-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'key))
  (define gx#alias-binding-phi-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'phi))
  (define gx#alias-binding-properties-set!
    (##fast-call __make-class-slot-mutator gx#alias-binding::t 'properties))
  (define gx#&alias-binding-e
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'e))
  (define gx#&alias-binding-id
    (##fast-call __make-class-slot-unchecked-accessor gx#alias-binding::t 'id))
  (define gx#&alias-binding-key
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'key))
  (define gx#&alias-binding-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'phi))
  (define gx#&alias-binding-properties
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#alias-binding::t
     'properties))
  (define gx#&alias-binding-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'e))
  (define gx#&alias-binding-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'id))
  (define gx#&alias-binding-key-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'key))
  (define gx#&alias-binding-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#alias-binding::t 'phi))
  (define gx#&alias-binding-properties-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#alias-binding::t
     'properties))
  (define gx#syntax-binding:::init!
    (lambda (_%self239253%_
             _%id239254%_
             _%key239255%_
             _%phi239256%_
             _%e239257%_)
      (let ((_%self239267%_ _%self239253%_))
        (gx#binding:::init!
         _%self239267%_
         _%id239254%_
         _%key239255%_
         _%phi239256%_)
        (##unchecked-structure-set! _%self239267%_ _%e239257%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#syntax-binding::t
   ':init!
   gx#syntax-binding:::init!
   '#f)
  (define gx#import-binding:::init!
    (lambda (_%self239102%_
             _%id239103%_
             _%key239104%_
             _%phi239105%_
             _%e239106%_
             _%ctx239107%_
             _%weak?239108%_)
      (let ((_%self239118%_ _%self239102%_))
        (gx#binding:::init!
         _%self239118%_
         _%id239103%_
         _%key239104%_
         _%phi239105%_)
        (##unchecked-structure-set! _%self239118%_ _%e239106%_ '5 '#f '#f)
        (##unchecked-structure-set! _%self239118%_ _%ctx239107%_ '6 '#f '#f)
        (##unchecked-structure-set!
         _%self239118%_
         _%weak?239108%_
         '7
         '#f
         '#f))))
  (##fast-call
   bind-method!__%
   gx#import-binding::t
   ':init!
   gx#import-binding:::init!
   '#f)
  (define gx#alias-binding:::init!
    (lambda (_%self238953%_
             _%id238954%_
             _%key238955%_
             _%phi238956%_
             _%e238957%_)
      (let ((_%self238967%_ _%self238953%_))
        (gx#binding:::init!
         _%self238967%_
         _%id238954%_
         _%key238955%_
         _%phi238956%_)
        (##unchecked-structure-set! _%self238967%_ _%e238957%_ '5 '#f '#f))))
  (##fast-call
   bind-method!__%
   gx#alias-binding::t
   ':init!
   gx#alias-binding:::init!
   '#f)
  (define gx#expander::t
    (##fast-call
     make-class-type
     'gx#expander::t
     'expander
     (list)
     '(e)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander? (##fast-call __make-class-predicate gx#expander::t))
  (define gx#make-expander
    (lambda _%$args238828%_
      (##apply make-instance gx#expander::t _%$args238828%_)))
  (define gx#expander-e
    (##fast-call __make-class-slot-accessor gx#expander::t 'e))
  (define gx#expander-e-set!
    (##fast-call __make-class-slot-mutator gx#expander::t 'e))
  (define gx#&expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#expander::t 'e))
  (define gx#&expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander::t 'e))
  (define gx#core-expander::t
    (##fast-call
     make-class-type
     'gx#core-expander::t
     'core-expander
     (list gx#expander::t)
     '(id compile-top)
     (cons (cons 'struct: '#t) '((print: id)))
     '#f))
  (define gx#core-expander?
    (##fast-call __make-class-predicate gx#core-expander::t))
  (define gx#make-core-expander
    (lambda _%$args238825%_
      (##apply make-instance gx#core-expander::t _%$args238825%_)))
  (define gx#core-expander-id
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'id))
  (define gx#core-expander-compile-top
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'compile-top))
  (define gx#core-expander-e
    (##fast-call __make-class-slot-accessor gx#core-expander::t 'e))
  (define gx#core-expander-id-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'id))
  (define gx#core-expander-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'compile-top))
  (define gx#core-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#core-expander::t 'e))
  (define gx#&core-expander-id
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#core-expander::t 'e))
  (define gx#&core-expander-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'id))
  (define gx#&core-expander-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#core-expander::t
     'compile-top))
  (define gx#&core-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#core-expander::t 'e))
  (define gx#expression-form::t
    (##fast-call
     make-class-type
     'gx#expression-form::t
     'expression-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#expression-form?
    (##fast-call __make-class-predicate gx#expression-form::t))
  (define gx#make-expression-form
    (lambda _%$args238822%_
      (##apply make-instance gx#expression-form::t _%$args238822%_)))
  (define gx#expression-form-e
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'e))
  (define gx#expression-form-id
    (##fast-call __make-class-slot-accessor gx#expression-form::t 'id))
  (define gx#expression-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#expression-form-e-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'e))
  (define gx#expression-form-id-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'id))
  (define gx#expression-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#expression-form::t 'compile-top))
  (define gx#&expression-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'e))
  (define gx#&expression-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expression-form::t
     'compile-top))
  (define gx#&expression-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expression-form::t 'e))
  (define gx#&expression-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'id))
  (define gx#&expression-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expression-form::t
     'compile-top))
  (define gx#special-form::t
    (##fast-call
     make-class-type
     'gx#special-form::t
     'special-form
     (list gx#core-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#special-form?
    (##fast-call __make-class-predicate gx#special-form::t))
  (define gx#make-special-form
    (lambda _%$args238819%_
      (##apply make-instance gx#special-form::t _%$args238819%_)))
  (define gx#special-form-e
    (##fast-call __make-class-slot-accessor gx#special-form::t 'e))
  (define gx#special-form-id
    (##fast-call __make-class-slot-accessor gx#special-form::t 'id))
  (define gx#special-form-compile-top
    (##fast-call __make-class-slot-accessor gx#special-form::t 'compile-top))
  (define gx#special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'e))
  (define gx#special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'id))
  (define gx#special-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#special-form::t 'compile-top))
  (define gx#&special-form-e
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'e))
  (define gx#&special-form-id
    (##fast-call __make-class-slot-unchecked-accessor gx#special-form::t 'id))
  (define gx#&special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#special-form::t
     'compile-top))
  (define gx#&special-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'e))
  (define gx#&special-form-id-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#special-form::t 'id))
  (define gx#&special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#special-form::t
     'compile-top))
  (define gx#definition-form::t
    (##fast-call
     make-class-type
     'gx#definition-form::t
     'definition-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#definition-form?
    (##fast-call __make-class-predicate gx#definition-form::t))
  (define gx#make-definition-form
    (lambda _%$args238816%_
      (##apply make-instance gx#definition-form::t _%$args238816%_)))
  (define gx#definition-form-e
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'e))
  (define gx#definition-form-id
    (##fast-call __make-class-slot-accessor gx#definition-form::t 'id))
  (define gx#definition-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#definition-form-e-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'e))
  (define gx#definition-form-id-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'id))
  (define gx#definition-form-compile-top-set!
    (##fast-call __make-class-slot-mutator gx#definition-form::t 'compile-top))
  (define gx#&definition-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'e))
  (define gx#&definition-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#definition-form::t
     'compile-top))
  (define gx#&definition-form-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#definition-form::t 'e))
  (define gx#&definition-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'id))
  (define gx#&definition-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#definition-form::t
     'compile-top))
  (define gx#top-special-form::t
    (##fast-call
     make-class-type
     'gx#top-special-form::t
     'top-special-form
     (list gx#special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#top-special-form?
    (##fast-call __make-class-predicate gx#top-special-form::t))
  (define gx#make-top-special-form
    (lambda _%$args238813%_
      (##apply make-instance gx#top-special-form::t _%$args238813%_)))
  (define gx#top-special-form-e
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'e))
  (define gx#top-special-form-id
    (##fast-call __make-class-slot-accessor gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#top-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'e))
  (define gx#top-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#top-special-form::t 'id))
  (define gx#top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#top-special-form::t
     'compile-top))
  (define gx#&top-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'e))
  (define gx#&top-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'id))
  (define gx#&top-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#top-special-form::t
     'compile-top))
  (define gx#module-special-form::t
    (##fast-call
     make-class-type
     'gx#module-special-form::t
     'module-special-form
     (list gx#top-special-form::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#module-special-form?
    (##fast-call __make-class-predicate gx#module-special-form::t))
  (define gx#make-module-special-form
    (lambda _%$args238810%_
      (##apply make-instance gx#module-special-form::t _%$args238810%_)))
  (define gx#module-special-form-e
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'e))
  (define gx#module-special-form-id
    (##fast-call __make-class-slot-accessor gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top
    (##fast-call
     __make-class-slot-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#module-special-form-e-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'e))
  (define gx#module-special-form-id-set!
    (##fast-call __make-class-slot-mutator gx#module-special-form::t 'id))
  (define gx#module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#module-special-form::t
     'compile-top))
  (define gx#&module-special-form-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'e))
  (define gx#&module-special-form-id-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'id))
  (define gx#&module-special-form-compile-top-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#module-special-form::t
     'compile-top))
  (define gx#feature-expander::t
    (##fast-call
     make-class-type
     'gx#feature-expander::t
     'feature-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#feature-expander?
    (##fast-call __make-class-predicate gx#feature-expander::t))
  (define gx#make-feature-expander
    (lambda _%$args238807%_
      (##apply make-instance gx#feature-expander::t _%$args238807%_)))
  (define gx#feature-expander-e
    (##fast-call __make-class-slot-accessor gx#feature-expander::t 'e))
  (define gx#feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#feature-expander::t 'e))
  (define gx#&feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#feature-expander::t
     'e))
  (define gx#&feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#feature-expander::t
     'e))
  (define gx#private-feature-expander::t
    (##fast-call
     make-class-type
     'gx#private-feature-expander::t
     'private-feature-expander
     (list gx#feature-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#private-feature-expander?
    (##fast-call __make-class-predicate gx#private-feature-expander::t))
  (define gx#make-private-feature-expander
    (lambda _%$args238804%_
      (##apply make-instance gx#private-feature-expander::t _%$args238804%_)))
  (define gx#private-feature-expander-e
    (##fast-call __make-class-slot-accessor gx#private-feature-expander::t 'e))
  (define gx#private-feature-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#private-feature-expander::t 'e))
  (define gx#&private-feature-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#private-feature-expander::t
     'e))
  (define gx#&private-feature-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#private-feature-expander::t
     'e))
  (define gx#reserved-expander::t
    (##fast-call
     make-class-type
     'gx#reserved-expander::t
     'reserved-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#reserved-expander?
    (##fast-call __make-class-predicate gx#reserved-expander::t))
  (define gx#make-reserved-expander
    (lambda _%$args238801%_
      (##apply make-instance gx#reserved-expander::t _%$args238801%_)))
  (define gx#reserved-expander-e
    (##fast-call __make-class-slot-accessor gx#reserved-expander::t 'e))
  (define gx#reserved-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#reserved-expander::t 'e))
  (define gx#&reserved-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#reserved-expander::t
     'e))
  (define gx#&reserved-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#reserved-expander::t
     'e))
  (define gx#macro-expander::t
    (##fast-call
     make-class-type
     'gx#macro-expander::t
     'macro-expander
     (list gx#expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#macro-expander?
    (##fast-call __make-class-predicate gx#macro-expander::t))
  (define gx#make-macro-expander
    (lambda _%$args238798%_
      (##apply make-instance gx#macro-expander::t _%$args238798%_)))
  (define gx#macro-expander-e
    (##fast-call __make-class-slot-accessor gx#macro-expander::t 'e))
  (define gx#macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#macro-expander::t 'e))
  (define gx#&macro-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#macro-expander::t 'e))
  (define gx#&macro-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#macro-expander::t 'e))
  (define gx#rename-macro-expander::t
    (##fast-call
     make-class-type
     'gx#rename-macro-expander::t
     'rename-macro-expander
     (list gx#macro-expander::t)
     '()
     (cons (cons 'struct: '#t) '())
     '#f))
  (define gx#rename-macro-expander?
    (##fast-call __make-class-predicate gx#rename-macro-expander::t))
  (define gx#make-rename-macro-expander
    (lambda _%$args238795%_
      (##apply make-instance gx#rename-macro-expander::t _%$args238795%_)))
  (define gx#rename-macro-expander-e
    (##fast-call __make-class-slot-accessor gx#rename-macro-expander::t 'e))
  (define gx#rename-macro-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#rename-macro-expander::t 'e))
  (define gx#&rename-macro-expander-e
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#rename-macro-expander::t
     'e))
  (define gx#&rename-macro-expander-e-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#rename-macro-expander::t
     'e))
  (define gx#user-expander::t
    (##fast-call
     make-class-type
     'gx#user-expander::t
     'user-expander
     (list gx#macro-expander::t)
     '(context phi)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#user-expander?
    (##fast-call __make-class-predicate gx#user-expander::t))
  (define gx#make-user-expander
    (lambda _%$args238792%_
      (##apply make-instance gx#user-expander::t _%$args238792%_)))
  (define gx#user-expander-context
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'context))
  (define gx#user-expander-phi
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'phi))
  (define gx#user-expander-e
    (##fast-call __make-class-slot-accessor gx#user-expander::t 'e))
  (define gx#user-expander-context-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'context))
  (define gx#user-expander-phi-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'phi))
  (define gx#user-expander-e-set!
    (##fast-call __make-class-slot-mutator gx#user-expander::t 'e))
  (define gx#&user-expander-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#user-expander::t
     'phi))
  (define gx#&user-expander-e
    (##fast-call __make-class-slot-unchecked-accessor gx#user-expander::t 'e))
  (define gx#&user-expander-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#user-expander::t
     'context))
  (define gx#&user-expander-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'phi))
  (define gx#&user-expander-e-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#user-expander::t 'e))
  (define gx#expander-mark::t
    (##fast-call
     make-class-type
     'gx#expander-mark::t
     'expander-mark
     (list)
     '(subst context phi trace)
     (cons (cons 'struct: '#t) '((print:)))
     '#f))
  (define gx#expander-mark?
    (##fast-call __make-class-predicate gx#expander-mark::t))
  (define gx#make-expander-mark
    (lambda _%$args238789%_
      (##apply make-instance gx#expander-mark::t _%$args238789%_)))
  (define gx#expander-mark-subst
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'subst))
  (define gx#expander-mark-context
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'context))
  (define gx#expander-mark-phi
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace
    (##fast-call __make-class-slot-accessor gx#expander-mark::t 'trace))
  (define gx#expander-mark-subst-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'subst))
  (define gx#expander-mark-context-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'context))
  (define gx#expander-mark-phi-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'phi))
  (define gx#expander-mark-trace-set!
    (##fast-call __make-class-slot-mutator gx#expander-mark::t 'trace))
  (define gx#&expander-mark-subst
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'phi))
  (define gx#&expander-mark-trace
    (##fast-call
     __make-class-slot-unchecked-accessor
     gx#expander-mark::t
     'trace))
  (define gx#&expander-mark-subst-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'subst))
  (define gx#&expander-mark-context-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'context))
  (define gx#&expander-mark-phi-set!
    (##fast-call __make-class-slot-unchecked-mutator gx#expander-mark::t 'phi))
  (define gx#&expander-mark-trace-set!
    (##fast-call
     __make-class-slot-unchecked-mutator
     gx#expander-mark::t
     'trace))
  (define gx#raise-syntax-error
    (lambda (_%ctx238773%_ _%message238774%_ _%stx238775%_ . _%details238776%_)
      (let ((_%ctx238787%_
             (let ((_%$e238778%_ _%ctx238773%_))
               (if _%$e238778%_
                   _%$e238778%_
                   (let ((_%$e238781%_ (gx#core-context-top__0)))
                     (if _%$e238781%_
                         (let ((_%ctx238784%_ _%$e238781%_))
                           (list 'expand
                                 (##structure-ref
                                  _%ctx238784%_
                                  '1
                                  gx#expander-context::t
                                  '#f)))
                         '#f))))))
        (##fast-call
         raise
         (##fast-call
          make-syntax-error
          _%message238774%_
          (cons _%stx238775%_ _%details238776%_)
          _%ctx238787%_
          (gx#current-expander-context)
          (gx#current-expander-marks)
          (gx#current-expander-phi))))))
  (define gx#eval-syntax__%
    (lambda (_%stx238760%_ _%expression?238761%_)
      (gx#eval-syntax*
       (gx#core-expand__% _%stx238760%_ _%expression?238761%_))))
  (define gx#eval-syntax__0
    (lambda (_%stx238766%_)
      (let ((_%expression?238768%_ '#f))
        (gx#eval-syntax__% _%stx238766%_ _%expression?238768%_))))
  (define gx#eval-syntax
    (lambda (_g240498_ #!optional (_g240499_ '#!missing-argument))
      (cond ((##eq? _g240499_ '#!missing-argument)
             (gx#eval-syntax__0 _g240498_))
            (else (gx#eval-syntax__% _g240498_ _g240499_)))))
  (define gx#eval-syntax+1__%
    (lambda (_%stx238745%_ _%expression?238746%_)
      (##fast-call
       call-with-parameters__1
       (lambda () (gx#eval-syntax__% _%stx238745%_ _%expression?238746%_))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#eval-syntax+1__0
    (lambda (_%stx238752%_)
      (let ((_%expression?238754%_ '#f))
        (gx#eval-syntax+1__% _%stx238752%_ _%expression?238754%_))))
  (define gx#eval-syntax+1
    (lambda (_g240500_ #!optional (_g240501_ '#!missing-argument))
      (cond ((##eq? _g240501_ '#!missing-argument)
             (gx#eval-syntax+1__0 _g240500_))
            (else (gx#eval-syntax+1__% _g240500_ _g240501_)))))
  (define gx#eval-expression+1
    (lambda (_%stx238742%_) (gx#eval-syntax+1__% _%stx238742%_ '#t)))
  (define gx#eval-syntax*
    (lambda (_%stx238740%_)
      ((gx#current-expander-eval)
       ((gx#current-expander-compile) _%stx238740%_))))
  (define gx#core-expand__%
    (lambda (_%stx238723%_ _%expression?238724%_)
      (letrec ((_%expand238726%_
                (lambda ()
                  (if _%expression?238724%_
                      (gx#core-expand-expression _%stx238723%_)
                      (gx#core-expand-top _%stx238723%_)))))
        (if (gx#current-local-index)
            (_%expand238726%_)
            (##fast-call
             call-with-parameters__1
             (lambda () (_%expand238726%_))
             gx#current-local-index
             (##fast-call gx#make-local-index))))))
  (define gx#core-expand__0
    (lambda (_%stx238733%_)
      (let ((_%expression?238735%_ '#f))
        (gx#core-expand__% _%stx238733%_ _%expression?238735%_))))
  (define gx#core-expand
    (lambda (_g240502_ #!optional (_g240503_ '#!missing-argument))
      (cond ((##eq? _g240503_ '#!missing-argument)
             (gx#core-expand__0 _g240502_))
            (else (gx#core-expand__% _g240502_ _g240503_)))))
  (define gx#core-expand-top
    (lambda (_%stx238690%_)
      (let* ((_%stx238692%_ (gx#core-expand*__0 _%stx238690%_))
             (_%$%e238693238700%_ _%stx238692%_)
             (_%$%E238695238704%_
              (lambda () (gx#core-expand-expression _%stx238692%_)))
             (_%$%E238694238718%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238693238700%_)
                    (let ((_%$%e238696238708%_
                           (##fast-call gx#syntax-e _%$%e238693238700%_)))
                      (let ((_%$%hd238697238711%_ (##car _%$%e238696238708%_))
                            (_%$%tl238698238713%_ (##cdr _%$%e238696238708%_)))
                        (let ((_%form238716%_ _%$%hd238697238711%_))
                          (if (gx#core-bound-identifier?__0 _%form238716%_)
                              _%stx238692%_
                              (_%$%E238695238704%_)))))
                    (_%$%E238695238704%_)))))
        (_%$%E238694238718%_))))
  (define gx#core-expand-expression
    (lambda (_%stx238620%_)
      (letrec ((_%sealed-expression?238622%_
                (lambda (_%hd238660%_)
                  (if (##fast-call gx#sealed-syntax? _%hd238660%_)
                      (let* ((_%$%e238661238668%_ _%hd238660%_)
                             (_%$%E238663238672%_ (lambda () '#f))
                             (_%$%E238662238686%_
                              (lambda ()
                                (if (##fast-call
                                     gx#stx-pair?
                                     _%$%e238661238668%_)
                                    (let ((_%$%e238664238676%_
                                           (##fast-call
                                            gx#syntax-e
                                            _%$%e238661238668%_)))
                                      (let ((_%$%hd238665238679%_
                                             (##car _%$%e238664238676%_))
                                            (_%$%tl238666238681%_
                                             (##cdr _%$%e238664238676%_)))
                                        (let ((_%form238684%_
                                               _%$%hd238665238679%_))
                                          (gx#core-bound-identifier?__%
                                           _%form238684%_
                                           gx#expression-form-binding?))))
                                    (_%$%E238663238672%_)))))
                        (_%$%E238662238686%_))
                      '#f)))
               (_%illegal-expression238623%_
                (lambda (_%hd238657%_ . _%_238658%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; illegal expression"
                   _%stx238620%_
                   _%hd238657%_)))
               (_%expand-e238626%_
                (lambda (_%form238649%_ _%hd238650%_)
                  (let ((_%bind238652%_
                         (if (##structure-instance-of?
                              _%form238649%_
                              'gx#binding::t)
                             _%form238649%_
                             (gx#resolve-identifier__0 _%form238649%_))))
                    (if (gx#core-expander-binding? _%bind238652%_)
                        (gx#core-apply-expander__0
                         (##unchecked-structure-ref _%bind238652%_ '5 '#f '#f)
                         (##fast-call
                          gx#stx-wrap-source
                          _%hd238650%_
                          (##fast-call gx#stx-source _%stx238620%_)))
                        (if (##structure-direct-instance-of?
                             _%bind238652%_
                             'gx#syntax-binding::t)
                            (gx#core-expand-expression
                             (gx#core-apply-expander__0
                              (##unchecked-structure-ref
                               _%bind238652%_
                               '5
                               '#f
                               '#f)
                              (##fast-call
                               gx#stx-wrap-source
                               _%hd238650%_
                               (##fast-call gx#stx-source _%stx238620%_))))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; missing expander"
                             _%stx238620%_
                             _%form238649%_)))))))
        (let ((_%hd238628%_ (gx#core-expand-head _%stx238620%_)))
          (if (_%sealed-expression?238622%_ _%hd238628%_)
              _%hd238628%_
              (if (##fast-call gx#stx-pair? _%hd238628%_)
                  (let* ((_%form238632%_ (##fast-call gx#stx-car _%hd238628%_))
                         (_%bind238634%_
                          (if (##fast-call gx#identifier? _%form238632%_)
                              (gx#resolve-identifier__0 _%form238632%_)
                              '#f)))
                    (if (or (not _%bind238634%_)
                            (not (gx#core-expander-binding? _%bind238634%_)))
                        (_%expand-e238626%_ '%%app (cons '%%app _%hd238628%_))
                        (if (eq? (##unchecked-structure-ref
                                  _%bind238634%_
                                  '1
                                  '#f
                                  '#f)
                                 '%#begin)
                            (gx#core-expand-block*
                             _%hd238628%_
                             _%illegal-expression238623%_)
                            (if (gx#expression-form-binding? _%bind238634%_)
                                (_%expand-e238626%_
                                 _%bind238634%_
                                 _%hd238628%_)
                                (if (gx#direct-special-form-binding?
                                     _%bind238634%_)
                                    (gx#core-expand-expression
                                     (_%expand-e238626%_
                                      _%bind238634%_
                                      _%hd238628%_))
                                    (_%illegal-expression238623%_
                                     _%hd238628%_))))))
                  (if (gx#core-bound-identifier?__0 _%hd238628%_)
                      (_%illegal-expression238623%_ _%hd238628%_)
                      (if (##fast-call gx#identifier? _%hd238628%_)
                          (_%expand-e238626%_
                           '%%ref
                           (cons '%%ref (cons _%hd238628%_ '())))
                          (if (##fast-call gx#stx-datum? _%hd238628%_)
                              (_%expand-e238626%_
                               '%#quote
                               (cons '%#quote (cons _%hd238628%_ '())))
                              (_%illegal-expression238623%_
                               _%hd238628%_))))))))))
  (define gx#core-expand-expression+1
    (lambda (_%stx238615%_)
      (##fast-call
       call-with-parameters__1
       (lambda ()
         (let ((_%stx238618%_ (gx#core-expand-expression _%stx238615%_)))
           (values _%stx238618%_ (gx#eval-syntax* _%stx238618%_))))
       gx#current-expander-phi
       (fx+ (gx#current-expander-phi) '1))))
  (define gx#core-expand*__%
    (lambda (_%stx238596%_ _%stop?238597%_)
      (let _%lp238599%_ ((_%stx238601%_ _%stx238596%_))
        (if (_%stop?238597%_ _%stx238601%_)
            _%stx238601%_
            (let ((_%rstx238603%_ (gx#core-expand1 _%stx238601%_)))
              (if (eq? _%stx238601%_ _%rstx238603%_)
                  _%stx238601%_
                  (_%lp238599%_ _%rstx238603%_)))))))
  (define gx#core-expand*__0
    (lambda (_%stx238608%_)
      (let ((_%stop?238610%_ false))
        (gx#core-expand*__% _%stx238608%_ _%stop?238610%_))))
  (define gx#core-expand*
    (lambda (_g240504_ #!optional (_g240505_ '#!missing-argument))
      (cond ((##eq? _g240505_ '#!missing-argument)
             (gx#core-expand*__0 _g240504_))
            (else (gx#core-expand*__% _g240504_ _g240505_)))))
  (define gx#core-expand1
    (lambda (_%stx238548%_)
      (letrec ((_%step238550%_
                (lambda (_%hd238587%_)
                  (let ((_%bind238589%_
                         (gx#resolve-identifier__0 _%hd238587%_)))
                    (if (##structure-instance-of?
                         _%bind238589%_
                         'gx#runtime-binding::t)
                        _%stx238548%_
                        (if (##structure-direct-instance-of?
                             _%bind238589%_
                             'gx#syntax-binding::t)
                            (gx#core-apply-expander__0
                             (##unchecked-structure-ref
                              _%bind238589%_
                              '5
                              '#f
                              '#f)
                             _%stx238548%_)
                            (if _%bind238589%_
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; no binding for head"
                                 _%stx238548%_)
                                _%stx238548%_)))))))
        (let* ((_%$%e238551238559%_ _%stx238548%_)
               (_%$%E238557238563%_ (lambda () _%stx238548%_))
               (_%$%E238553238569%_
                (lambda ()
                  (let ((_%hd238567%_ _%$%e238551238559%_))
                    (if (##fast-call gx#identifier? _%hd238567%_)
                        (_%step238550%_ _%hd238567%_)
                        (_%$%E238557238563%_)))))
               (_%$%E238552238583%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238551238559%_)
                      (let ((_%$%e238554238573%_
                             (##fast-call gx#syntax-e _%$%e238551238559%_)))
                        (let ((_%$%hd238555238576%_
                               (##car _%$%e238554238573%_))
                              (_%$%tl238556238578%_
                               (##cdr _%$%e238554238573%_)))
                          (let ((_%hd238581%_ _%$%hd238555238576%_))
                            (if (##fast-call gx#identifier? _%hd238581%_)
                                (_%step238550%_ _%hd238581%_)
                                (_%$%E238553238569%_)))))
                      (_%$%E238553238569%_)))))
          (_%$%E238552238583%_)))))
  (define gx#core-expand-head
    (lambda (_%stx238514%_)
      (letrec ((_%stop?238516%_
                (lambda (_%stx238518%_)
                  (let* ((_%$%e238519238526%_ _%stx238518%_)
                         (_%$%E238521238530%_ (lambda () '#f))
                         (_%$%E238520238544%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238519238526%_)
                                (let ((_%$%e238522238534%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238519238526%_)))
                                  (let ((_%$%hd238523238537%_
                                         (##car _%$%e238522238534%_))
                                        (_%$%tl238524238539%_
                                         (##cdr _%$%e238522238534%_)))
                                    (let ((_%hd238542%_ _%$%hd238523238537%_))
                                      (gx#core-bound-identifier?__0
                                       _%hd238542%_))))
                                (_%$%E238521238530%_)))))
                    (_%$%E238520238544%_)))))
        (gx#core-expand*__% _%stx238514%_ _%stop?238516%_))))
  (define gx#core-expand-block__%
    (lambda (_%stx238320%_
             _%expand-special238321%_
             _%begin-form238322%_
             _%expand-e238323%_)
      (letrec ((_%expand-splice238325%_
                (lambda (_%hd238488%_
                         _%body238489%_
                         _%rest238490%_
                         _%r238491%_)
                  (if (##fast-call gx#stx-list? _%body238489%_)
                      (_%K238329%_
                       (##fast-call
                        gx#stx-foldr
                        cons
                        _%rest238490%_
                        _%body238489%_)
                       _%r238491%_)
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; splice body isn't a list"
                       _%stx238320%_
                       _%hd238488%_))))
               (_%expand-cond-expand238326%_
                (lambda (_%hd238484%_ _%rest238485%_ _%r238486%_)
                  (_%K238329%_
                   (cons (gx#core-expand-cond-expand% _%hd238484%_)
                         _%rest238485%_)
                   _%r238486%_)))
               (_%expand-include238327%_
                (lambda (_%hd238433%_ _%rest238434%_ _%r238435%_)
                  (let* ((_%$%e238436238446%_ _%hd238433%_)
                         (_%$%E238438238450%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238436238446%_)))
                         (_%$%E238437238480%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238436238446%_)
                                (let ((_%$%e238439238454%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238436238446%_)))
                                  (let ((_%$%hd238440238457%_
                                         (##car _%$%e238439238454%_))
                                        (_%$%tl238441238459%_
                                         (##cdr _%$%e238439238454%_)))
                                    (if (##fast-call
                                         gx#stx-pair?
                                         _%$%tl238441238459%_)
                                        (let ((_%$%e238442238462%_
                                               (##fast-call
                                                gx#syntax-e
                                                _%$%tl238441238459%_)))
                                          (let ((_%$%hd238443238465%_
                                                 (##car _%$%e238442238462%_))
                                                (_%$%tl238444238467%_
                                                 (##cdr _%$%e238442238462%_)))
                                            (let ((_%path238470%_
                                                   _%$%hd238443238465%_))
                                              (if (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl238444238467%_)
                                                  (if (##fast-call
                                                       gx#stx-string?
                                                       _%path238470%_)
                                                      (let* ((_%rpath238472%_
                                                              (gx#core-resolve-path__%
                                                               _%path238470%_
                                                               (##fast-call
                                                                gx#stx-source
                                                                _%hd238433%_)))
                                                             (_%block238474%_
                                                              (gx#core-expand-include%__%
                                                               _%hd238433%_
                                                               _%rpath238472%_))
                                                             (_%rbody238477%_
                                                              (##fast-call
                                                               call-with-parameters__1
                                                               (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#core-expand-block__%
                          _%block238474%_
                          _%expand-special238321%_
                          '#f
                          _%expand-e238323%_))
                       gx#current-expander-path
                       (cons _%rpath238472%_ (gx#current-expander-path)))))
                (_%K238329%_
                 _%rest238434%_
                 (append _%rbody238477%_ _%r238435%_)))
              (_%$%E238438238450%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238438238450%_)))))
                                        (_%$%E238438238450%_))))
                                (_%$%E238438238450%_)))))
                    (_%$%E238437238480%_))))
               (_%expand-expression238328%_
                (lambda (_%hd238429%_ _%rest238430%_ _%r238431%_)
                  (_%K238329%_
                   _%rest238430%_
                   (cons (_%expand-e238323%_ _%hd238429%_) _%r238431%_))))
               (_%K238329%_
                (lambda (_%rest238359%_ _%r238360%_)
                  (let* ((_%$%e238361238368%_ _%rest238359%_)
                         (_%$%E238363238372%_
                          (lambda ()
                            (if _%begin-form238322%_
                                (gx#core-quote-syntax__1
                                 (gx#core-cons
                                  _%begin-form238322%_
                                  (reverse _%r238360%_))
                                 (##fast-call gx#stx-source _%stx238320%_))
                                _%r238360%_)))
                         (_%$%E238362238425%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238361238368%_)
                                (let ((_%$%e238364238376%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238361238368%_)))
                                  (let ((_%$%hd238365238379%_
                                         (##car _%$%e238364238376%_))
                                        (_%$%tl238366238381%_
                                         (##cdr _%$%e238364238376%_)))
                                    (let* ((_%hd238384%_ _%$%hd238365238379%_)
                                           (_%rest238386%_
                                            _%$%tl238366238381%_)
                                           (_%hd238388%_
                                            (gx#core-expand-head _%hd238384%_))
                                           (_%$%e238389238396%_ _%hd238388%_)
                                           (_%$%E238391238400%_
                                            (lambda ()
                                              (_%expand-expression238328%_
                                               _%hd238388%_
                                               _%rest238386%_
                                               _%r238360%_)))
                                           (_%$%E238390238421%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e238389238396%_)
                                                  (let ((_%$%e238392238404%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e238389238396%_)))
                                                    (let ((_%$%hd238393238407%_
                                                           (##car _%$%e238392238404%_))
                                                          (_%$%tl238394238409%_
                                                           (##cdr _%$%e238392238404%_)))
                                                      (let* ((_%form238412%_
                                                              _%$%hd238393238407%_)
                                                             (_%body238414%_
                                                              _%$%tl238394238409%_)
                                                             (_%bind238416%_
                                                              (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           gx#identifier?
                           _%form238412%_)
                          (gx#resolve-identifier__0 _%form238412%_)
                          '#f)))
                (if (gx#special-form-binding? _%bind238416%_)
                    (let ((_%$e238418%_
                           (##unchecked-structure-ref
                            _%bind238416%_
                            '1
                            '#f
                            '#f)))
                      (if (eq? '%#begin _%$e238418%_)
                          (_%expand-splice238325%_
                           _%hd238388%_
                           _%body238414%_
                           _%rest238386%_
                           _%r238360%_)
                          (if (eq? '%#cond-expand _%$e238418%_)
                              (_%expand-cond-expand238326%_
                               _%hd238388%_
                               _%rest238386%_
                               _%r238360%_)
                              (if (eq? '%#include _%$e238418%_)
                                  (_%expand-include238327%_
                                   _%hd238388%_
                                   _%rest238386%_
                                   _%r238360%_)
                                  (_%expand-special238321%_
                                   _%hd238388%_
                                   _%K238329%_
                                   _%rest238386%_
                                   _%r238360%_)))))
                    (_%expand-expression238328%_
                     _%hd238388%_
                     _%rest238386%_
                     _%r238360%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238391238400%_)))))
                                      (_%$%E238390238421%_))))
                                (_%$%E238363238372%_)))))
                    (_%$%E238362238425%_)))))
        (let* ((_%$%e238330238337%_ _%stx238320%_)
               (_%$%E238332238341%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238330238337%_)))
               (_%$%E238331238355%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238330238337%_)
                      (let ((_%$%e238333238345%_
                             (##fast-call gx#syntax-e _%$%e238330238337%_)))
                        (let ((_%$%hd238334238348%_
                               (##car _%$%e238333238345%_))
                              (_%$%tl238335238350%_
                               (##cdr _%$%e238333238345%_)))
                          (let ((_%body238353%_ _%$%tl238335238350%_))
                            (if (##fast-call gx#stx-list? _%body238353%_)
                                (_%K238329%_ _%body238353%_ '())
                                (_%$%E238332238341%_)))))
                      (_%$%E238332238341%_)))))
          (_%$%E238331238355%_)))))
  (define gx#core-expand-block__0
    (lambda (_%stx238496%_ _%expand-special238497%_)
      (let* ((_%begin-form238499%_ '%#begin)
             (_%expand-e238501%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx238496%_
         _%expand-special238497%_
         _%begin-form238499%_
         _%expand-e238501%_))))
  (define gx#core-expand-block__1
    (lambda (_%stx238503%_ _%expand-special238504%_ _%begin-form238505%_)
      (let ((_%expand-e238507%_ gx#core-expand-expression))
        (gx#core-expand-block__%
         _%stx238503%_
         _%expand-special238504%_
         _%begin-form238505%_
         _%expand-e238507%_))))
  (define gx#core-expand-block
    (lambda (_g240506_
             _g240507_
             #!optional
             (_g240508_ '#!missing-argument)
             (_g240509_ '#!missing-argument))
      (cond ((##eq? _g240508_ '#!missing-argument)
             (gx#core-expand-block__0 _g240506_ _g240507_))
            ((##eq? _g240509_ '#!missing-argument)
             (gx#core-expand-block__1 _g240506_ _g240507_ _g240508_))
            (else
             (gx#core-expand-block__%
              _g240506_
              _g240507_
              _g240508_
              _g240509_)))))
  (define gx#core-expand-block*
    (lambda (_%stx238268%_ _%expand-special238269%_)
      (let* ((_%$%g238270238281%_
              (gx#core-expand-block__1
               _%stx238268%_
               _%expand-special238269%_
               '#f))
             (_%$%E238274238285%_
              (lambda ()
                (error '"No clause matching"
                       _%$%g238270238281%_
                       '([])
                       '([expr])
                       '(body))
                '#!void)))
        (let ((_%$%K238279238316%_
               (lambda ()
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; empty block"
                  _%stx238268%_)))
              (_%$%K238276238302%_ (lambda (_%expr238300%_) _%expr238300%_))
              (_%$%K238275238291%_
               (lambda (_%body238289%_)
                 (gx#core-quote-syntax__1
                  (gx#core-cons '%#begin (reverse _%body238289%_))
                  (##fast-call gx#stx-source _%stx238268%_)))))
          (let ((_%$%try-match238272238312%_
                 (lambda ()
                   (if (pair? _%$%g238270238281%_)
                       (let ((_%$%tl238278238307%_ (##cdr _%$%g238270238281%_))
                             (_%$%hd238277238305%_
                              (##car _%$%g238270238281%_)))
                         (if (null? _%$%tl238278238307%_)
                             (let ((_%expr238310%_ _%$%hd238277238305%_))
                               (_%$%K238276238302%_ _%expr238310%_))
                             (let ((_%body238294%_ _%$%g238270238281%_))
                               (_%$%K238275238291%_ _%body238294%_))))
                       (let ((_%body238294%_ _%$%g238270238281%_))
                         (_%$%K238275238291%_ _%body238294%_))))))
            (if (null? _%$%g238270238281%_)
                (_%$%K238279238316%_)
                (_%$%try-match238272238312%_)))))))
  (define gx#core-expand-cond-expand%
    (lambda (_%stx238094%_)
      (letrec ((_%satisfied?238096%_
                (lambda (_%condition238197%_)
                  (let* ((_%$%e238198238213%_ _%condition238197%_)
                         (_%$%E238208238217%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238198238213%_)))
                         (_%$%E238201238236%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238198238213%_)
                                (let ((_%$%e238209238221%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238198238213%_)))
                                  (let ((_%$%hd238210238224%_
                                         (##car _%$%e238209238221%_))
                                        (_%$%tl238211238226%_
                                         (##cdr _%$%e238209238221%_)))
                                    (let* ((_%combinator238229%_
                                            _%$%hd238210238224%_)
                                           (_%body238231%_
                                            _%$%tl238211238226%_))
                                      (if (##fast-call
                                           gx#stx-list?
                                           _%body238231%_)
                                          (let ((_%$e238233%_
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%combinator238229%_)))
                                            (if (eq? 'not _%$e238233%_)
                                                (not (##fast-call
                                                      gx#stx-ormap
                                                      _%satisfied?238096%_
                                                      _%body238231%_))
                                                (if (eq? 'and _%$e238233%_)
                                                    (##fast-call
                                                     gx#stx-andmap
                                                     _%satisfied?238096%_
                                                     _%body238231%_)
                                                    (if (eq? 'or _%$e238233%_)
                                                        (##fast-call
                                                         gx#stx-ormap
                                                         _%satisfied?238096%_
                                                         _%body238231%_)
                                                        (if (eq? 'defined
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$e238233%_)
                    (##fast-call
                     gx#stx-andmap
                     gx#core-resolve-identifier
                     _%body238231%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; bad cond-expannd combinator"
                     _%stx238094%_
                     _%combinator238229%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (_%$%E238208238217%_)))))
                                (_%$%E238208238217%_))))
                         (_%$%E238200238258%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238198238213%_)
                                (let ((_%$%e238202238240%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238198238213%_)))
                                  (let ((_%$%hd238203238243%_
                                         (##car _%$%e238202238240%_))
                                        (_%$%tl238204238245%_
                                         (##cdr _%$%e238202238240%_)))
                                    (if (and (##fast-call
                                              gx#identifier?
                                              _%$%hd238203238243%_)
                                             (gx#core-identifier=?
                                              _%$%hd238203238243%_
                                              'unquote))
                                        (if (##fast-call
                                             gx#stx-pair?
                                             _%$%tl238204238245%_)
                                            (let ((_%$%e238205238248%_
                                                   (##fast-call
                                                    gx#syntax-e
                                                    _%$%tl238204238245%_)))
                                              (let ((_%$%hd238206238251%_
                                                     (##car _%$%e238205238248%_))
                                                    (_%$%tl238207238253%_
                                                     (##cdr _%$%e238205238248%_)))
                                                (let ((_%expr238256%_
                                                       _%$%hd238206238251%_))
                                                  (if (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl238207238253%_)
                                                      (gx#eval-syntax+1__0
                                                       _%expr238256%_)
                                                      (_%$%E238201238236%_)))))
                                            (_%$%E238201238236%_))
                                        (_%$%E238201238236%_))))
                                (_%$%E238201238236%_))))
                         (_%$%E238199238264%_
                          (lambda ()
                            (let ((_%id238262%_ _%$%e238198238213%_))
                              (if (##fast-call gx#identifier? _%id238262%_)
                                  (gx#core-bound-identifier?__%
                                   _%id238262%_
                                   gx#feature-binding?)
                                  (_%$%E238200238258%_))))))
                    (_%$%E238199238264%_))))
               (_%loop238097%_
                (lambda (_%rest238127%_)
                  (let* ((_%$%e238128238136%_ _%rest238127%_)
                         (_%$%E238134238140%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid syntax-case clause"
                             _%$%e238128238136%_)))
                         (_%$%E238130238144%_
                          (lambda ()
                            (if (##fast-call gx#stx-null? _%$%e238128238136%_)
                                '()
                                (_%$%E238134238140%_))))
                         (_%$%E238129238193%_
                          (lambda ()
                            (if (##fast-call gx#stx-pair? _%$%e238128238136%_)
                                (let ((_%$%e238131238148%_
                                       (##fast-call
                                        gx#syntax-e
                                        _%$%e238128238136%_)))
                                  (let ((_%$%hd238132238151%_
                                         (##car _%$%e238131238148%_))
                                        (_%$%tl238133238153%_
                                         (##cdr _%$%e238131238148%_)))
                                    (let* ((_%hd238156%_ _%$%hd238132238151%_)
                                           (_%rest238158%_
                                            _%$%tl238133238153%_)
                                           (_%$%e238159238166%_ _%hd238156%_)
                                           (_%$%E238161238170%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid syntax-case clause"
                                               _%$%e238159238166%_)))
                                           (_%$%E238160238189%_
                                            (lambda ()
                                              (if (##fast-call
                                                   gx#stx-pair?
                                                   _%$%e238159238166%_)
                                                  (let ((_%$%e238162238174%_
                                                         (##fast-call
                                                          gx#syntax-e
                                                          _%$%e238159238166%_)))
                                                    (let ((_%$%hd238163238177%_
                                                           (##car _%$%e238162238174%_))
                                                          (_%$%tl238164238179%_
                                                           (##cdr _%$%e238162238174%_)))
                                                      (let* ((_%condition238182%_
                                                              _%$%hd238163238177%_)
                                                             (_%body238184%_
                                                              _%$%tl238164238179%_))
                                                        (if (##fast-call
                                                             gx#stx-eq?
                                                             _%condition238182%_
                                                             'else)
                                                            (if (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%rest238158%_)
                        _%body238184%_
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; clauses after else"
                         _%stx238094%_
                         _%hd238156%_))
                    (if (_%satisfied?238096%_ _%condition238182%_)
                        _%body238184%_
                        (_%loop238097%_ _%rest238158%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%$%E238161238170%_)))))
                                      (_%$%E238160238189%_))))
                                (_%$%E238130238144%_)))))
                    (_%$%E238129238193%_)))))
        (let* ((_%$%e238098238105%_ _%stx238094%_)
               (_%$%E238100238109%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid syntax-case clause"
                   _%$%e238098238105%_)))
               (_%$%E238099238123%_
                (lambda ()
                  (if (##fast-call gx#stx-pair? _%$%e238098238105%_)
                      (let ((_%$%e238101238113%_
                             (##fast-call gx#syntax-e _%$%e238098238105%_)))
                        (let ((_%$%hd238102238116%_
                               (##car _%$%e238101238113%_))
                              (_%$%tl238103238118%_
                               (##cdr _%$%e238101238113%_)))
                          (let ((_%clauses238121%_ _%$%tl238103238118%_))
                            (if (##fast-call gx#stx-list? _%clauses238121%_)
                                (gx#core-cons
                                 'begin
                                 (_%loop238097%_ _%clauses238121%_))
                                (_%$%E238100238109%_)))))
                      (_%$%E238100238109%_)))))
          (_%$%E238099238123%_)))))
  (define gx#core-expand-include%__%
    (lambda (_%stx238037%_ _%rpath238038%_)
      (let* ((_%$%e238039238049%_ _%stx238037%_)
             (_%$%E238041238053%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid syntax-case clause"
                 _%$%e238039238049%_)))
             (_%$%E238040238080%_
              (lambda ()
                (if (##fast-call gx#stx-pair? _%$%e238039238049%_)
                    (let ((_%$%e238042238057%_
                           (##fast-call gx#syntax-e _%$%e238039238049%_)))
                      (let ((_%$%hd238043238060%_ (##car _%$%e238042238057%_))
                            (_%$%tl238044238062%_ (##cdr _%$%e238042238057%_)))
                        (if (##fast-call gx#stx-pair? _%$%tl238044238062%_)
                            (let ((_%$%e238045238065%_
                                   (##fast-call
                                    gx#syntax-e
                                    _%$%tl238044238062%_)))
                              (let ((_%$%hd238046238068%_
                                     (##car _%$%e238045238065%_))
                                    (_%$%tl238047238070%_
                                     (##cdr _%$%e238045238065%_)))
                                (let ((_%path238073%_ _%$%hd238046238068%_))
                                  (if (##fast-call
                                       gx#stx-null?
                                       _%$%tl238047238070%_)
                                      (if (##fast-call
                                           gx#stx-string?
                                           _%path238073%_)
                                          (let ((_%rpath238078%_
                                                 (let ((_%$e238075%_
                                                        _%rpath238038%_))
                                                   (if _%$e238075%_
                                                       _%$e238075%_
                                                       (gx#core-resolve-path__%
                                                        _%path238073%_
                                                        (##fast-call
                                                         gx#stx-source
                                                         _%stx238037%_))))))
                                            (if (member _%rpath238078%_
                                                        (gx#current-expander-path))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; cyclic expansion"
                                                 _%stx238037%_
                                                 (append (member _%rpath238078%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (reverse (gx#current-expander-path)))
                 (cons _%rpath238078%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#syntax-local-rewrap
                                                 (##fast-call
                                                  gx#stx-wrap-source
                                                  (gx#core-cons
                                                   'begin
                                                   (##fast-call
                                                    read-syntax-from-file
                                                    _%rpath238078%_))
                                                  (##fast-call
                                                   gx#stx-source
                                                   _%stx238037%_)))))
                                          (_%$%E238041238053%_))
                                      (_%$%E238041238053%_)))))
                            (_%$%E238041238053%_))))
                    (_%$%E238041238053%_)))))
        (_%$%E238040238080%_))))
  (define gx#core-expand-include%__0
    (lambda (_%stx238087%_)
      (let ((_%rpath238089%_ '#f))
        (gx#core-expand-include%__% _%stx238087%_ _%rpath238089%_))))
  (define gx#core-expand-include%
    (lambda (_g240510_ #!optional (_g240511_ '#!missing-argument))
      (cond ((##eq? _g240511_ '#!missing-argument)
             (gx#core-expand-include%__0 _g240510_))
            (else (gx#core-expand-include%__% _g240510_ _g240511_)))))
  (define gx#core-apply-expander__%
    (lambda (_%K238003%_ _%stx238004%_ _%method238005%_)
      (if (procedure? _%K238003%_)
          (let ((_%$e238008%_ (##fast-call gx#stx-source _%stx238004%_)))
            (if _%$e238008%_
                (##fast-call
                 gx#stx-wrap-source
                 (_%K238003%_ _%stx238004%_)
                 _%$e238008%_)
                (_%K238003%_ _%stx238004%_)))
          (let ((_%$e238016%_
                 (##fast-call bound-method-ref _%K238003%_ _%method238005%_)))
            (if _%$e238016%_
                (gx#core-apply-expander__%
                 _%$e238016%_
                 _%stx238004%_
                 _%method238005%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; no expander method"
                 _%stx238004%_
                 _%method238005%_))))))
  (define gx#core-apply-expander__0
    (lambda (_%K238027%_ _%stx238028%_)
      (let ((_%method238030%_ 'apply-macro-expander))
        (gx#core-apply-expander__%
         _%K238027%_
         _%stx238028%_
         _%method238030%_))))
  (define gx#core-apply-expander
    (lambda (_g240512_ _g240513_ #!optional (_g240514_ '#!missing-argument))
      (cond ((##eq? _g240514_ '#!missing-argument)
             (gx#core-apply-expander__0 _g240512_ _g240513_))
            (else (gx#core-apply-expander__% _g240512_ _g240513_ _g240514_)))))
  (define gx#expander::apply-macro-expander
    (lambda (_%self237979%_ _%stx237980%_)
      (let ((_%self237990%_ _%self237979%_))
        (gx#raise-syntax-error
         '#f
         '"Bad syntax; no applicable expander"
         _%stx237980%_))))
  (##fast-call
   bind-method!__%
   gx#expander::t
   'apply-macro-expander
   gx#expander::apply-macro-expander
   '#f)
  (define gx#macro-expander::apply-macro-expander
    (lambda (_%self237813%_ _%stx237814%_)
      (let* ((_%self237824%_ _%self237813%_)
             (_%$%self237835237841%_ _%self237824%_)
             (_%$%E237837237844%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self237835237841%_
                       '((macro-expander K)))
                '#!void))
             (_%$%K237838237849%_
              (lambda (_%K237847%_)
                (gx#core-apply-expander__0 _%K237847%_ _%stx237814%_)))
             (_%$%e237839237852%_
              (##unchecked-structure-ref _%$%self237835237841%_ '1 '#f '#f))
             (_%K237855%_ _%$%e237839237852%_))
        (_%$%K237838237849%_ _%K237855%_))))
  (##fast-call
   bind-method!__%
   gx#macro-expander::t
   'apply-macro-expander
   gx#macro-expander::apply-macro-expander
   '#f)
  (define gx#core-expander::apply-macro-expander
    (lambda (_%self237647%_ _%stx237648%_)
      (let ((_%self237658%_ _%self237647%_))
        (if (##fast-call gx#sealed-syntax? _%stx237648%_)
            _%stx237648%_
            (let* ((_%$%self237669237675%_ _%self237658%_)
                   (_%$%E237671237678%_
                    (lambda ()
                      (error '"No clause matching"
                             _%$%self237669237675%_
                             '((core-expander K)))
                      '#!void))
                   (_%$%K237672237683%_
                    (lambda (_%K237681%_)
                      (gx#core-apply-expander__0 _%K237681%_ _%stx237648%_)))
                   (_%$%e237673237686%_
                    (##unchecked-structure-ref
                     _%$%self237669237675%_
                     '1
                     '#f
                     '#f))
                   (_%K237689%_ _%$%e237673237686%_))
              (_%$%K237672237683%_ _%K237689%_))))))
  (##fast-call
   bind-method!__%
   gx#core-expander::t
   'apply-macro-expander
   gx#core-expander::apply-macro-expander
   '#f)
  (define gx#top-special-form::apply-macro-expander__%
    (lambda (_%self237488%_ _%stx237489%_ _%top?237490%_)
      (let ((_%self237500%_ _%self237488%_))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin
              (displayln
               '"@expand "
               (##fast-call gx#syntax->datum _%stx237489%_))
              (force-output))
            '#!void)
        (if (_%top?237490%_ (gx#current-expander-context))
            (gx#core-expander::apply-macro-expander
             _%self237500%_
             _%stx237489%_)
            (gx#raise-syntax-error
             '#f
             '"Bad syntax; illegal context"
             _%stx237489%_)))))
  (define gx#top-special-form::apply-macro-expander__0
    (lambda (_%self237516%_ _%stx237517%_)
      (let ((_%top?237519%_ gx#top-context?))
        (gx#top-special-form::apply-macro-expander__%
         _%self237516%_
         _%stx237517%_
         _%top?237519%_))))
  (define gx#top-special-form::apply-macro-expander
    (lambda (_g240515_ _g240516_ #!optional (_g240517_ '#!missing-argument))
      (cond ((##eq? _g240517_ '#!missing-argument)
             (gx#top-special-form::apply-macro-expander__0
              _g240515_
              _g240516_))
            (else
             (gx#top-special-form::apply-macro-expander__%
              _g240515_
              _g240516_
              _g240517_)))))
  (##fast-call
   bind-method!__%
   gx#top-special-form::t
   'apply-macro-expander
   gx#top-special-form::apply-macro-expander
   '#f)
  (define gx#module-special-form::apply-macro-expander
    (lambda (_%self237342%_ _%stx237343%_)
      (let ((_%self237353%_ _%self237342%_))
        (gx#top-special-form::apply-macro-expander__%
         _%self237353%_
         _%stx237343%_
         gx#module-context?))))
  (##fast-call
   bind-method!__%
   gx#module-special-form::t
   'apply-macro-expander
   gx#module-special-form::apply-macro-expander
   '#f)
  (define gx#rename-macro-expander::apply-macro-expander
    (lambda (_%self237148%_ _%stx237149%_)
      (let* ((_%self237159%_ _%self237148%_)
             (_%$%self237170237176%_ _%self237159%_)
             (_%$%E237172237179%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self237170237176%_
                       '((rename-macro-expander id)))
                '#!void))
             (_%$%K237173237212%_
              (lambda (_%id237182%_)
                (let* ((_%$%e237183237190%_ _%stx237149%_)
                       (_%$%E237185237194%_
                        (lambda ()
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid syntax-case clause"
                           _%$%e237183237190%_)))
                       (_%$%E237184237208%_
                        (lambda ()
                          (if (##fast-call gx#stx-pair? _%$%e237183237190%_)
                              (let ((_%$%e237186237198%_
                                     (##fast-call
                                      gx#syntax-e
                                      _%$%e237183237190%_)))
                                (let ((_%$%hd237187237201%_
                                       (##car _%$%e237186237198%_))
                                      (_%$%tl237188237203%_
                                       (##cdr _%$%e237186237198%_)))
                                  (let ((_%body237206%_ _%$%tl237188237203%_))
                                    (gx#core-cons
                                     _%id237182%_
                                     _%body237206%_))))
                              (_%$%E237185237194%_)))))
                  (_%$%E237184237208%_))))
             (_%$%e237174237215%_
              (##unchecked-structure-ref _%$%self237170237176%_ '1 '#f '#f))
             (_%id237218%_ _%$%e237174237215%_))
        (_%$%K237173237212%_ _%id237218%_))))
  (##fast-call
   bind-method!__%
   gx#rename-macro-expander::t
   'apply-macro-expander
   gx#rename-macro-expander::apply-macro-expander
   '#f)
  (define gx#core-apply-user-expander__%
    (lambda (_%self236975%_ _%stx236976%_ _%method236977%_)
      (if gx#__DEBUG-EXPANDER
          (begin
            (displayln
             '"@expand "
             (##fast-call gx#syntax->datum _%stx236976%_))
            (force-output))
          '#!void)
      (let* ((_%$%self236978236986%_ _%self236975%_)
             (_%$%E236980236989%_
              (lambda ()
                (error '"No clause matching"
                       _%$%self236978236986%_
                       '((user-expander K ctx phi)))
                '#!void))
             (_%$%K236981236996%_
              (lambda (_%phi236992%_ _%ctx236993%_ _%K236994%_)
                (gx#core-apply-user-macro
                 _%K236994%_
                 _%stx236976%_
                 _%ctx236993%_
                 _%phi236992%_
                 _%method236977%_))))
        (if (##structure-instance-of?
             _%$%self236978236986%_
             'gx#user-expander::t)
            (let* ((_%$%e236982236999%_
                    (##unchecked-structure-ref
                     _%$%self236978236986%_
                     '1
                     '#f
                     '#f))
                   (_%K237002%_ _%$%e236982236999%_)
                   (_%$%e236983237004%_
                    (##unchecked-structure-ref
                     _%$%self236978236986%_
                     '2
                     '#f
                     '#f))
                   (_%ctx237007%_ _%$%e236983237004%_)
                   (_%$%e236984237009%_
                    (##unchecked-structure-ref
                     _%$%self236978236986%_
                     '3
                     '#f
                     '#f))
                   (_%phi237012%_ _%$%e236984237009%_))
              (_%$%K236981236996%_ _%phi237012%_ _%ctx237007%_ _%K237002%_))
            (_%$%E236980236989%_)))))
  (define gx#core-apply-user-expander__0
    (lambda (_%self237017%_ _%stx237018%_)
      (let ((_%method237020%_ 'apply-macro-expander))
        (gx#core-apply-user-expander__%
         _%self237017%_
         _%stx237018%_
         _%method237020%_))))
  (define gx#core-apply-user-expander
    (lambda (_g240518_ _g240519_ #!optional (_g240520_ '#!missing-argument))
      (cond ((##eq? _g240520_ '#!missing-argument)
             (gx#core-apply-user-expander__0 _g240518_ _g240519_))
            (else
             (gx#core-apply-user-expander__% _g240518_ _g240519_ _g240520_)))))
  (define gx#core-apply-user-macro
    (lambda (_%K236963%_
             _%stx236964%_
             _%ctx236965%_
             _%phi236966%_
             _%method236967%_)
      (let ((_%mark236969%_
             (##structure
              gx#expander-mark::t
              '#f
              _%ctx236965%_
              _%phi236966%_
              _%stx236964%_)))
        (##fast-call
         call-with-parameters__1
         (lambda ()
           (##fast-call
            gx#stx-apply-mark
            (gx#core-apply-expander__%
             _%K236963%_
             (##fast-call gx#stx-apply-mark _%stx236964%_ _%mark236969%_)
             _%method236967%_)
            _%mark236969%_))
         gx#current-expander-marks
         (cons _%mark236969%_ (gx#current-expander-marks))))))
  (define gx#user-expander::apply-macro-expander gx#core-apply-user-expander)
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-macro-expander
   gx#user-expander::apply-macro-expander
   '#f)
  (define gx#user-expander::apply-type-expander
    (lambda (_%self236817%_ _%stx236818%_)
      (let ((_%self236828%_ _%self236817%_))
        (if (procedure? (##unchecked-structure-ref _%self236828%_ '1 '#f '#f))
            (gx#raise-syntax-error
             '#f
             '"Expected a type macro in type position"
             _%stx236818%_)
            '#!void)
        (gx#core-apply-user-expander__%
         _%self236828%_
         _%stx236818%_
         'apply-type-expander))))
  (##fast-call
   bind-method!__%
   gx#user-expander::t
   'apply-type-expander
   gx#user-expander::apply-type-expander
   '#f)
  (define gx#core-terminal-binding
    (lambda (_%qid236689%_ _%phi236690%_)
      (let ((_%slot236692%_
             (##unchecked-structure-ref _%qid236689%_ '5 '#f '#f)))
        (if (pair? _%slot236692%_)
            (if (fx= _%phi236690%_ (##car _%slot236692%_))
                (##cdr _%slot236692%_)
                '#f)
            (if (fxzero? _%phi236690%_) _%slot236692%_ '#f)))))
  (define gx#resolve-identifier__%
    (lambda (_%stx236652%_ _%phi236653%_ _%ctx236654%_)
      (let ((_%$e236661%_
             (let ((_%$%qid236655236657%_
                    (##fast-call gx#sealed-syntax-unwrap _%stx236652%_)))
               (if _%$%qid236655236657%_
                   (let ((_%qid236659%_ _%$%qid236655236657%_))
                     (gx#core-terminal-binding _%qid236659%_ _%phi236653%_))
                   '#f))))
        (if _%$e236661%_
            _%$e236661%_
            (let _%lp236664%_ ((_%bind236666%_
                                (gx#core-resolve-identifier__%
                                 _%stx236652%_
                                 _%phi236653%_
                                 _%ctx236654%_)))
              (if (##structure-direct-instance-of?
                   _%bind236666%_
                   'gx#import-binding::t)
                  (_%lp236664%_
                   (##unchecked-structure-ref _%bind236666%_ '5 '#f '#f))
                  (if (##structure-direct-instance-of?
                       _%bind236666%_
                       'gx#alias-binding::t)
                      (_%lp236664%_
                       (gx#core-resolve-identifier__%
                        (##unchecked-structure-ref _%bind236666%_ '5 '#f '#f)
                        _%phi236653%_
                        _%ctx236654%_))
                      _%bind236666%_)))))))
  (define gx#resolve-identifier__0
    (lambda (_%stx236674%_)
      (let* ((_%phi236676%_ (gx#current-expander-phi))
             (_%ctx236678%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx236674%_ _%phi236676%_ _%ctx236678%_))))
  (define gx#resolve-identifier__1
    (lambda (_%stx236680%_ _%phi236681%_)
      (let ((_%ctx236683%_ (gx#current-expander-context)))
        (gx#resolve-identifier__% _%stx236680%_ _%phi236681%_ _%ctx236683%_))))
  (define gx#resolve-identifier
    (lambda (_g240521_
             #!optional
             (_g240522_ '#!missing-argument)
             (_g240523_ '#!missing-argument))
      (cond ((##eq? _g240522_ '#!missing-argument)
             (gx#resolve-identifier__0 _g240521_))
            ((##eq? _g240523_ '#!missing-argument)
             (gx#resolve-identifier__1 _g240521_ _g240522_))
            (else (gx#resolve-identifier__% _g240521_ _g240522_ _g240523_)))))
  (define gx#bind-identifier!__%
    (lambda (_%stx236607%_
             _%val236608%_
             _%rebind?236609%_
             _%phi236610%_
             _%ctx236611%_)
      (let ((_%rebind?236616%_
             (if _%rebind?236609%_
                 (if (procedure? _%rebind?236609%_) _%rebind?236609%_ true)
                 gx#core-context-rebind?)))
        (gx#core-bind!__%
         (gx#core-identifier-key _%stx236607%_)
         _%val236608%_
         _%rebind?236616%_
         _%phi236610%_
         _%ctx236611%_))))
  (define gx#bind-identifier!__0
    (lambda (_%stx236621%_ _%val236622%_)
      (let* ((_%rebind?236624%_ '#f)
             (_%phi236626%_ (gx#current-expander-phi))
             (_%ctx236628%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236621%_
         _%val236622%_
         _%rebind?236624%_
         _%phi236626%_
         _%ctx236628%_))))
  (define gx#bind-identifier!__1
    (lambda (_%stx236630%_ _%val236631%_ _%rebind?236632%_)
      (let* ((_%phi236634%_ (gx#current-expander-phi))
             (_%ctx236636%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236630%_
         _%val236631%_
         _%rebind?236632%_
         _%phi236634%_
         _%ctx236636%_))))
  (define gx#bind-identifier!__2
    (lambda (_%stx236638%_ _%val236639%_ _%rebind?236640%_ _%phi236641%_)
      (let ((_%ctx236643%_ (gx#current-expander-context)))
        (gx#bind-identifier!__%
         _%stx236638%_
         _%val236639%_
         _%rebind?236640%_
         _%phi236641%_
         _%ctx236643%_))))
  (define gx#bind-identifier!
    (lambda (_g240524_
             _g240525_
             #!optional
             (_g240526_ '#!missing-argument)
             (_g240527_ '#!missing-argument)
             (_g240528_ '#!missing-argument))
      (cond ((##eq? _g240526_ '#!missing-argument)
             (gx#bind-identifier!__0 _g240524_ _g240525_))
            ((##eq? _g240527_ '#!missing-argument)
             (gx#bind-identifier!__1 _g240524_ _g240525_ _g240526_))
            ((##eq? _g240528_ '#!missing-argument)
             (gx#bind-identifier!__2 _g240524_ _g240525_ _g240526_ _g240527_))
            (else
             (gx#bind-identifier!__%
              _g240524_
              _g240525_
              _g240526_
              _g240527_
              _g240528_)))))
  (define gx#core-resolve-identifier__%
    (lambda (_%stx236573%_ _%phi236574%_ _%ctx236575%_)
      (let _%lp236577%_ ((_%e236579%_ _%stx236573%_)
                         (_%marks236580%_ (gx#current-expander-marks)))
        (if (symbol? _%e236579%_)
            (gx#core-resolve-binding
             _%e236579%_
             _%phi236574%_
             _%phi236574%_
             _%ctx236575%_
             (reverse _%marks236580%_))
            (if (##fast-call gx#identifier-quote? _%e236579%_)
                (gx#core-resolve-binding
                 (##unchecked-structure-ref _%e236579%_ '1 '#f '#f)
                 _%phi236574%_
                 '0
                 (##unchecked-structure-ref _%e236579%_ '3 '#f '#f)
                 (##unchecked-structure-ref _%e236579%_ '4 '#f '#f))
                (if (##structure-direct-instance-of?
                     _%e236579%_
                     'gx#identifier-wrap::t)
                    (gx#core-resolve-binding
                     (##unchecked-structure-ref _%e236579%_ '1 '#f '#f)
                     _%phi236574%_
                     _%phi236574%_
                     _%ctx236575%_
                     (##fast-call
                      foldl__0
                      gx#apply-mark
                      (##unchecked-structure-ref _%e236579%_ '3 '#f '#f)
                      _%marks236580%_))
                    (if (##structure-direct-instance-of?
                         _%e236579%_
                         'gx#syntax-wrap::t)
                        (_%lp236577%_
                         (##unchecked-structure-ref _%e236579%_ '1 '#f '#f)
                         (##fast-call
                          gx#apply-mark
                          (##unchecked-structure-ref _%e236579%_ '3 '#f '#f)
                          _%marks236580%_))
                        (if (##structure-instance-of? _%e236579%_ 'AST::t)
                            (_%lp236577%_
                             (##unchecked-structure-ref _%e236579%_ '1 '#f '#f)
                             _%marks236580%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad identifier"
                             _%stx236573%_)))))))))
  (define gx#core-resolve-identifier__0
    (lambda (_%stx236591%_)
      (let* ((_%phi236593%_ (gx#current-expander-phi))
             (_%ctx236595%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx236591%_
         _%phi236593%_
         _%ctx236595%_))))
  (define gx#core-resolve-identifier__1
    (lambda (_%stx236597%_ _%phi236598%_)
      (let ((_%ctx236600%_ (gx#current-expander-context)))
        (gx#core-resolve-identifier__%
         _%stx236597%_
         _%phi236598%_
         _%ctx236600%_))))
  (define gx#core-resolve-identifier
    (lambda (_g240529_
             #!optional
             (_g240530_ '#!missing-argument)
             (_g240531_ '#!missing-argument))
      (cond ((##eq? _g240530_ '#!missing-argument)
             (gx#core-resolve-identifier__0 _g240529_))
            ((##eq? _g240531_ '#!missing-argument)
             (gx#core-resolve-identifier__1 _g240529_ _g240530_))
            (else
             (gx#core-resolve-identifier__% _g240529_ _g240530_ _g240531_)))))
  (define gx#core-resolve-binding
    (lambda (_%id236484%_
             _%phi236485%_
             _%src-phi236486%_
             _%ctx236487%_
             _%marks236488%_)
      (letrec ((_%resolve236490%_
                (lambda (_%ctx236557%_ _%src-phi236558%_ _%key236559%_)
                  (let _%lp236561%_ ((_%ctx236563%_
                                      (gx#core-context-shift
                                       _%ctx236557%_
                                       _%phi236485%_))
                                     (_%dphi236564%_
                                      (fx- _%phi236485%_ _%src-phi236558%_)))
                    (let ((_%$e236566%_
                           (gx#core-context-resolve
                            _%ctx236563%_
                            _%key236559%_)))
                      (if _%$e236566%_
                          _%$e236566%_
                          (if (##fxzero? _%dphi236564%_)
                              '#f
                              (if (##fxpositive? _%dphi236564%_)
                                  (_%lp236561%_
                                   (gx#core-context-shift _%ctx236563%_ '-1)
                                   (fx- _%dphi236564%_ '1))
                                  (_%lp236561%_
                                   (gx#core-context-shift _%ctx236563%_ '1)
                                   (fx+ _%dphi236564%_ '1))))))))))
        (let _%lp236492%_ ((_%ctx236494%_ _%ctx236487%_)
                           (_%src-phi236495%_ _%src-phi236486%_)
                           (_%rest236496%_ _%marks236488%_))
          (let* ((_%$%rest236497236505%_ _%rest236496%_)
                 (_%$%else236499236513%_
                  (lambda ()
                    (_%resolve236490%_
                     _%ctx236494%_
                     _%src-phi236495%_
                     _%id236484%_)))
                 (_%$%K236501236545%_
                  (lambda (_%rest236516%_ _%hd236517%_)
                    (let* ((_%$%hd236518236524%_ _%hd236517%_)
                           (_%$%E236520236527%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%hd236518236524%_
                                     '((expander-mark subst)))
                              '#!void))
                           (_%$%K236521236537%_
                            (lambda (_%subst236530%_)
                              (let ((_%$e236534%_
                                     (let ((_%key236532%_
                                            (if _%subst236530%_
                                                (##fast-call
                                                 hash-get
                                                 _%subst236530%_
                                                 _%id236484%_)
                                                '#f)))
                                       (if _%key236532%_
                                           (_%resolve236490%_
                                            _%ctx236494%_
                                            _%src-phi236495%_
                                            _%key236532%_)
                                           '#f))))
                                (if _%$e236534%_
                                    _%$e236534%_
                                    (_%lp236492%_
                                     (##unchecked-structure-ref
                                      _%hd236517%_
                                      '2
                                      '#f
                                      '#f)
                                     (##unchecked-structure-ref
                                      _%hd236517%_
                                      '3
                                      '#f
                                      '#f)
                                     _%rest236516%_))))))
                      (if (##structure-instance-of?
                           _%$%hd236518236524%_
                           'gx#expander-mark::t)
                          (let* ((_%$%e236522236540%_
                                  (##unchecked-structure-ref
                                   _%$%hd236518236524%_
                                   '1
                                   '#f
                                   '#f))
                                 (_%subst236543%_ _%$%e236522236540%_))
                            (_%$%K236521236537%_ _%subst236543%_))
                          (_%$%E236520236527%_))))))
            (if (pair? _%$%rest236497236505%_)
                (let ((_%$%hd236502236548%_ (##car _%$%rest236497236505%_))
                      (_%$%tl236503236550%_ (##cdr _%$%rest236497236505%_)))
                  (let* ((_%hd236553%_ _%$%hd236502236548%_)
                         (_%rest236555%_ _%$%tl236503236550%_))
                    (_%$%K236501236545%_ _%rest236555%_ _%hd236553%_)))
                (_%$%else236499236513%_)))))))
  (define gx#core-bind!__%
    (lambda (_%key236355%_
             _%val236356%_
             _%rebind?236357%_
             _%phi236358%_
             _%ctx236359%_)
      (letrec ((_%update-binding236361%_
                (lambda (_%xval236433%_)
                  (if (or (_%rebind?236357%_
                           _%ctx236359%_
                           _%xval236433%_
                           _%val236356%_)
                          (and (##structure-direct-instance-of?
                                _%xval236433%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%xval236433%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%val236356%_
                                         'gx#binding::t)
                                        (not (##structure-direct-instance-of?
                                              _%val236356%_
                                              'gx#import-binding::t)))))
                          (and (##structure-instance-of?
                                _%xval236433%_
                                'gx#extern-binding::t)
                               (##structure-instance-of?
                                _%val236356%_
                                'gx#runtime-binding::t)
                               (eq? (##unchecked-structure-ref
                                     _%val236356%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%xval236433%_
                                     '1
                                     '#f
                                     '#f))))
                      _%val236356%_
                      (if (and (##structure-direct-instance-of?
                                _%val236356%_
                                'gx#import-binding::t)
                               (or (##unchecked-structure-ref
                                    _%val236356%_
                                    '7
                                    '#f
                                    '#f)
                                   (and (##structure-instance-of?
                                         _%xval236433%_
                                         'gx#binding::t)
                                        (eq? (##unchecked-structure-ref
                                              _%val236356%_
                                              '1
                                              '#f
                                              '#f)
                                             (##unchecked-structure-ref
                                              _%xval236433%_
                                              '1
                                              '#f
                                              '#f)))))
                          _%xval236433%_
                          (if (and (##structure-direct-instance-of?
                                    _%val236356%_
                                    'gx#import-binding::t)
                                   (##structure-instance-of?
                                    _%xval236433%_
                                    'gx#binding::t))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; import conflict"
                               _%key236355%_
                               (cons (##unchecked-structure-ref
                                      _%val236356%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (##structure-ref
                                            (##unchecked-structure-ref
                                             _%val236356%_
                                             '6
                                             '#f
                                             '#f)
                                            '1
                                            gx#expander-context::t
                                            '#f)
                                           '()))
                               (cons (##unchecked-structure-ref
                                      _%xval236433%_
                                      '1
                                      '#f
                                      '#f)
                                     (cons (if (##structure-direct-instance-of?
                                                _%xval236433%_
                                                'gx#import-binding::t)
                                               (##structure-ref
                                                (##unchecked-structure-ref
                                                 _%xval236433%_
                                                 '6
                                                 '#f
                                                 '#f)
                                                '1
                                                gx#expander-context::t
                                                '#f)
                                               _%xval236433%_)
                                           '())))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad binding; rebind conflict"
                               _%key236355%_
                               _%val236356%_
                               _%xval236433%_))))))
               (_%gensubst236362%_
                (lambda (_%subst236428%_ _%id236429%_)
                  (let ((_%eid236431%_
                         (gensym (if (uninterned-symbol? _%id236429%_)
                                     '%
                                     _%id236429%_))))
                    (##fast-call
                     hash-put!
                     _%subst236428%_
                     _%id236429%_
                     _%eid236431%_)
                    _%eid236431%_)))
               (_%subst!236363%_
                (lambda (_%key236365%_)
                  (let* ((_%$%key236366236374%_ _%key236365%_)
                         (_%$%else236368236382%_ (lambda () _%key236365%_))
                         (_%$%K236370236416%_
                          (lambda (_%mark236385%_ _%id236386%_)
                            (let* ((_%$%mark236387236393%_ _%mark236385%_)
                                   (_%$%E236389236396%_
                                    (lambda ()
                                      (error '"No clause matching"
                                             _%$%mark236387236393%_
                                             '((expander-mark subst)))
                                      '#!void))
                                   (_%$%K236390236408%_
                                    (lambda (_%subst236399%_)
                                      (if _%subst236399%_
                                          (let ((_%$e236404%_
                                                 (##fast-call
                                                  hash-get
                                                  _%subst236399%_
                                                  _%id236386%_)))
                                            (if _%$e236404%_
                                                _%$e236404%_
                                                (_%gensubst236362%_
                                                 _%subst236399%_
                                                 _%id236386%_)))
                                          (let ((_%subst236402%_
                                                 (make-hash-table-eq
                                                  'seed:
                                                  '0)))
                                            (##unchecked-structure-set!
                                             _%mark236385%_
                                             _%subst236402%_
                                             '1
                                             '#f
                                             '#f)
                                            (_%gensubst236362%_
                                             _%subst236402%_
                                             _%id236386%_))))))
                              (if (##structure-instance-of?
                                   _%$%mark236387236393%_
                                   'gx#expander-mark::t)
                                  (let* ((_%$%e236391236411%_
                                          (##unchecked-structure-ref
                                           _%$%mark236387236393%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%subst236414%_ _%$%e236391236411%_))
                                    (_%$%K236390236408%_ _%subst236414%_))
                                  (_%$%E236389236396%_))))))
                    (if (pair? _%$%key236366236374%_)
                        (let ((_%$%hd236371236419%_
                               (##car _%$%key236366236374%_))
                              (_%$%tl236372236421%_
                               (##cdr _%$%key236366236374%_)))
                          (let* ((_%id236424%_ _%$%hd236371236419%_)
                                 (_%mark236426%_ _%$%tl236372236421%_))
                            (_%$%K236370236416%_ _%mark236426%_ _%id236424%_)))
                        (_%$%else236368236382%_))))))
        (if (and gx#__DEBUG-EXPANDER gx#__DEBUG-VERBOSE)
            (begin (displayln '"@bind " _%key236355%_) (force-output))
            '#!void)
        (gx#core-context-bind!
         (gx#core-context-shift _%ctx236359%_ _%phi236358%_)
         (_%subst!236363%_ _%key236355%_)
         _%val236356%_
         _%update-binding236361%_))))
  (define gx#core-bind!__0
    (lambda (_%key236454%_ _%val236455%_)
      (let* ((_%rebind?236457%_ false)
             (_%phi236459%_ (gx#current-expander-phi))
             (_%ctx236461%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236454%_
         _%val236455%_
         _%rebind?236457%_
         _%phi236459%_
         _%ctx236461%_))))
  (define gx#core-bind!__1
    (lambda (_%key236463%_ _%val236464%_ _%rebind?236465%_)
      (let* ((_%phi236467%_ (gx#current-expander-phi))
             (_%ctx236469%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236463%_
         _%val236464%_
         _%rebind?236465%_
         _%phi236467%_
         _%ctx236469%_))))
  (define gx#core-bind!__2
    (lambda (_%key236471%_ _%val236472%_ _%rebind?236473%_ _%phi236474%_)
      (let ((_%ctx236476%_ (gx#current-expander-context)))
        (gx#core-bind!__%
         _%key236471%_
         _%val236472%_
         _%rebind?236473%_
         _%phi236474%_
         _%ctx236476%_))))
  (define gx#core-bind!
    (lambda (_g240532_
             _g240533_
             #!optional
             (_g240534_ '#!missing-argument)
             (_g240535_ '#!missing-argument)
             (_g240536_ '#!missing-argument))
      (cond ((##eq? _g240534_ '#!missing-argument)
             (gx#core-bind!__0 _g240532_ _g240533_))
            ((##eq? _g240535_ '#!missing-argument)
             (gx#core-bind!__1 _g240532_ _g240533_ _g240534_))
            ((##eq? _g240536_ '#!missing-argument)
             (gx#core-bind!__2 _g240532_ _g240533_ _g240534_ _g240535_))
            (else
             (gx#core-bind!__%
              _g240532_
              _g240533_
              _g240534_
              _g240535_
              _g240536_)))))
  (define gx#core-identifier-key
    (lambda (_%stx236286%_)
      (if (symbol? _%stx236286%_)
          (let* ((_%$%g236288236296%_ (gx#current-expander-marks))
                 (_%$%else236290236304%_ (lambda () _%stx236286%_))
                 (_%$%K236292236309%_
                  (lambda (_%hd236307%_) (cons _%stx236286%_ _%hd236307%_))))
            (if (pair? _%$%g236288236296%_)
                (let* ((_%$%hd236293236312%_ (##car _%$%g236288236296%_))
                       (_%hd236315%_ _%$%hd236293236312%_))
                  (_%$%K236292236309%_ _%hd236315%_))
                (_%$%else236290236304%_)))
          (if (##fast-call gx#identifier? _%stx236286%_)
              (let* ((_%id236318%_ (gx#syntax-local-unwrap _%stx236286%_))
                     (_%eid236320%_ (##fast-call gx#stx-e _%id236318%_))
                     (_%marks236322%_
                      (##fast-call gx#stx-identifier-marks* _%id236318%_))
                     (_%$%marks236324236332%_ _%marks236322%_)
                     (_%$%else236326236340%_ (lambda () _%eid236320%_))
                     (_%$%K236328236345%_
                      (lambda (_%hd236343%_)
                        (cons _%eid236320%_ _%hd236343%_))))
                (if (pair? _%$%marks236324236332%_)
                    (let* ((_%$%hd236329236348%_
                            (##car _%$%marks236324236332%_))
                           (_%hd236351%_ _%$%hd236329236348%_))
                      (_%$%K236328236345%_ _%hd236351%_))
                    (_%$%else236326236340%_)))
              (gx#raise-syntax-error '#f '"Bad identifier" _%stx236286%_)))))
  (define gx#&phi-context? gx#phi-context?)
  (define gx#core-context-shift
    (lambda (_%ctx236221%_ _%phi236222%_)
      (letrec ((_%make-phi236224%_
                (lambda (_%ctx236280%_ _%super236281%_)
                  (let ((_%id236283%_ (##gensym 'phi))
                        (_%table236284%_
                         (##unchecked-structure-ref _%ctx236280%_ '2 '#f '#f)))
                    (let ((__obj240491
                           (##structure
                            gx#phi-context::t
                            '#f
                            '#f
                            '#f
                            '#f
                            '#f)))
                      (gx#phi-context:::init!__%
                       __obj240491
                       _%id236283%_
                       _%super236281%_
                       (if (##structure-direct-instance-of?
                            _%table236284%_
                            'gx#local-table-view::t)
                           (##fast-call
                            gx#make-local-view__%
                            _%id236283%_
                            (##unchecked-structure-ref
                             _%super236281%_
                             '2
                             '#f
                             '#f)
                            _%super236281%_
                            _%table236284%_)
                           '#f))
                      __obj240491))))
               (_%make-phi/up236225%_
                (lambda (_%ctx236275%_ _%super236276%_)
                  (let ((_%ctx+1236278%_
                         (_%make-phi236224%_ _%ctx236275%_ _%super236276%_)))
                    (##unchecked-structure-set!
                     _%ctx236275%_
                     _%ctx+1236278%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx+1236278%_
                     _%ctx236275%_
                     '5
                     '#f
                     '#f)
                    _%ctx+1236278%_)))
               (_%make-phi/down236226%_
                (lambda (_%ctx236270%_ _%super236271%_)
                  (let ((_%ctx-1236273%_
                         (_%make-phi236224%_ _%ctx236270%_ _%super236271%_)))
                    (##unchecked-structure-set!
                     _%ctx-1236273%_
                     _%ctx236270%_
                     '4
                     '#f
                     '#f)
                    (##unchecked-structure-set!
                     _%ctx236270%_
                     _%ctx-1236273%_
                     '5
                     '#f
                     '#f)
                    _%ctx-1236273%_)))
               (_%shift236227%_
                (lambda (_%ctx236253%_
                         _%delta236254%_
                         _%make-delta-context236255%_
                         _%phi236256%_
                         _%K236257%_)
                  (let ((_%$e236259%_
                         (##unchecked-structure-ref _%ctx236253%_ '3 '#f '#f)))
                    (if _%$e236259%_
                        (let* ((_%super236262%_ _%$e236259%_)
                               (_%super236264%_
                                (_%K236257%_ _%super236262%_ _%delta236254%_))
                               (_%ctx+d236266%_
                                (_%make-delta-context236255%_
                                 _%ctx236253%_
                                 _%super236264%_)))
                          (_%K236257%_
                           _%ctx+d236266%_
                           (fx- _%phi236256%_ _%delta236254%_)))
                        (error '"Bad context" _%ctx236253%_))))))
        (let _%K236229%_ ((_%ctx236231%_ _%ctx236221%_)
                          (_%phi236232%_ _%phi236222%_))
          (if (fxzero? _%phi236232%_)
              _%ctx236231%_
              (if (##structure-instance-of? _%ctx236231%_ 'gx#phi-context::t)
                  (if (fxpositive? _%phi236232%_)
                      (let ((_%$e236236%_
                             (##unchecked-structure-ref
                              _%ctx236231%_
                              '4
                              '#f
                              '#f)))
                        (if _%$e236236%_
                            (_%K236229%_ _%$e236236%_ (fx- _%phi236232%_ '1))
                            (_%shift236227%_
                             _%ctx236231%_
                             '1
                             _%make-phi/up236225%_
                             _%phi236232%_
                             _%K236229%_)))
                      (let ((_%$e236244%_
                             (##unchecked-structure-ref
                              _%ctx236231%_
                              '5
                              '#f
                              '#f)))
                        (if _%$e236244%_
                            (_%K236229%_ _%$e236244%_ (fx+ _%phi236232%_ '1))
                            (_%shift236227%_
                             _%ctx236231%_
                             '-1
                             _%make-phi/down236226%_
                             _%phi236232%_
                             _%K236229%_))))
                  _%ctx236231%_))))))
  (define gx#core-context-get
    (lambda (_%ctx236216%_ _%key236217%_)
      (let ((_%table236219%_
             (##unchecked-structure-ref _%ctx236216%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table236219%_
             'gx#local-table-view::t)
            (##fast-call gx#local-table-ref _%table236219%_ _%key236217%_ '#f)
            (##fast-call
             symbolic-table-ref
             _%table236219%_
             _%key236217%_
             '#f)))))
  (define gx#core-context-put!
    (lambda (_%ctx236210%_ _%key236211%_ _%val236212%_)
      (let ((_%table236214%_
             (##unchecked-structure-ref _%ctx236210%_ '2 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%table236214%_
             'gx#local-table-view::t)
            (##fast-call
             gx#local-table-set!
             _%table236214%_
             _%key236211%_
             _%val236212%_)
            (##fast-call
             symbolic-table-set!
             _%table236214%_
             _%key236211%_
             _%val236212%_)))
      _%val236212%_))
  (define gx#core-context-resolve
    (lambda (_%ctx236183%_ _%key236184%_)
      (let _%walk236186%_ ((_%ctx236188%_ _%ctx236183%_))
        (let ((_%table236190%_
               (##unchecked-structure-ref _%ctx236188%_ '2 '#f '#f)))
          (if (##structure-direct-instance-of?
               _%table236190%_
               'gx#local-table-view::t)
              (let ((_%index236192%_
                     (##unchecked-structure-ref _%table236190%_ '1 '#f '#f))
                    (_%boundary236193%_
                     (##unchecked-structure-ref _%table236190%_ '3 '#f '#f)))
                (let ((_%$e236204%_
                       (if (##fast-call
                            gx#local-name-present?
                            _%index236192%_
                            _%key236184%_)
                           (let _%local236195%_ ((_%ctx236197%_ _%ctx236188%_))
                             (let ((_%$e236199%_
                                    (##fast-call
                                     gx#probe-local-binding
                                     _%index236192%_
                                     (##unchecked-structure-ref
                                      _%ctx236197%_
                                      '1
                                      '#f
                                      '#f)
                                     _%key236184%_
                                     '#f)))
                               (if _%$e236199%_
                                   _%$e236199%_
                                   (let ((_%parent236202%_
                                          (##unchecked-structure-ref
                                           _%ctx236197%_
                                           '3
                                           '#f
                                           '#f)))
                                     (if (eq? _%parent236202%_
                                              _%boundary236193%_)
                                         '#f
                                         (_%local236195%_
                                          _%parent236202%_))))))
                           '#f)))
                  (if _%$e236204%_
                      _%$e236204%_
                      (_%walk236186%_ _%boundary236193%_))))
              (let ((_%$e236207%_
                     (##fast-call
                      symbolic-table-ref
                      _%table236190%_
                      _%key236184%_
                      '#f)))
                (if _%$e236207%_
                    _%$e236207%_
                    (if (##structure-instance-of?
                         _%ctx236188%_
                         'gx#phi-context::t)
                        (if (##unchecked-structure-ref
                             _%ctx236188%_
                             '3
                             '#f
                             '#f)
                            (_%walk236186%_
                             (##unchecked-structure-ref
                              _%ctx236188%_
                              '3
                              '#f
                              '#f))
                            '#f)
                        '#f))))))))
  (define gx#core-context-bind!
    (lambda (_%ctx236172%_ _%key236173%_ _%val236174%_ _%rebind236175%_)
      (let ((_%$e236177%_ (gx#core-context-get _%ctx236172%_ _%key236173%_)))
        (if _%$e236177%_
            (let ((_%xval236180%_ _%$e236177%_))
              (gx#core-context-put!
               _%ctx236172%_
               _%key236173%_
               (_%rebind236175%_ _%xval236180%_)))
            (gx#core-context-put!
             _%ctx236172%_
             _%key236173%_
             _%val236174%_)))))
  (define gx#core-context-top__%
    (lambda (_%ctx236147%_ _%stop?236148%_)
      (let _%lp236150%_ ((_%ctx236152%_ _%ctx236147%_))
        (if (_%stop?236148%_ _%ctx236152%_)
            _%ctx236152%_
            (if (##structure-instance-of? _%ctx236152%_ 'gx#phi-context::t)
                (_%lp236150%_
                 (##unchecked-structure-ref _%ctx236152%_ '3 '#f '#f))
                '#f)))))
  (define gx#core-context-top__0
    (lambda ()
      (let* ((_%ctx236161%_ (gx#current-expander-context))
             (_%stop?236163%_ gx#top-context?))
        (gx#core-context-top__% _%ctx236161%_ _%stop?236163%_))))
  (define gx#core-context-top__1
    (lambda (_%ctx236165%_)
      (let ((_%stop?236167%_ gx#top-context?))
        (gx#core-context-top__% _%ctx236165%_ _%stop?236167%_))))
  (define gx#core-context-top
    (lambda (#!optional
             (_g240537_ '#!missing-argument)
             (_g240538_ '#!missing-argument))
      (cond ((##eq? _g240537_ '#!missing-argument) (gx#core-context-top__0))
            ((##eq? _g240538_ '#!missing-argument)
             (gx#core-context-top__1 _g240537_))
            (else (gx#core-context-top__% _g240537_ _g240538_)))))
  (define gx#core-context-root__%
    (lambda (_%ctx236132%_)
      (let _%lp236134%_ ((_%ctx236136%_ _%ctx236132%_))
        (if (##structure-instance-of? _%ctx236136%_ 'gx#phi-context::t)
            (_%lp236134%_ (##unchecked-structure-ref _%ctx236136%_ '3 '#f '#f))
            _%ctx236136%_))))
  (define gx#core-context-root__0
    (lambda ()
      (let ((_%ctx236142%_ (gx#current-expander-context)))
        (gx#core-context-root__% _%ctx236142%_))))
  (define gx#core-context-root
    (lambda (#!optional (_g240539_ '#!missing-argument))
      (cond ((##eq? _g240539_ '#!missing-argument) (gx#core-context-root__0))
            (else (gx#core-context-root__% _g240539_)))))
  (define gx#core-context-rebind?__%
    (lambda (_%ctx236114%_ . _%ignore236115%_)
      (let ((_%$e236117%_ (gx#current-expander-allow-rebind?)))
        (if _%$e236117%_
            _%$e236117%_
            (if (##structure-instance-of? _%ctx236114%_ 'gx#top-context::t)
                (if (##structure-instance-of?
                     _%ctx236114%_
                     'gx#module-context::t)
                    '#f
                    (not (##structure-instance-of?
                          _%ctx236114%_
                          'gx#prelude-context::t)))
                '#f)))))
  (define gx#core-context-rebind?__0
    (lambda ()
      (let ((_%ctx236124%_ (gx#current-expander-context)))
        (gx#core-context-rebind?__% _%ctx236124%_))))
  (define gx#core-context-rebind?
    (lambda (#!optional (_g240540_ '#!missing-argument) #!rest _g240541_)
      (cond ((##eq? _g240540_ '#!missing-argument)
             (gx#core-context-rebind?__0))
            ((##null? _g240541_) (gx#core-context-rebind?__% _g240540_))
            (else
             ((lambda (_%ctx236128%_ _%ignore236129%_)
                (##apply gx#core-context-rebind?__%
                         _%ctx236128%_
                         _%ignore236129%_))
              _g240540_
              _g240541_)))))
  (define gx#core-context-namespace__%
    (lambda (_%ctx236097%_)
      (let ((_%$e236099%_ (gx#core-context-top__1 _%ctx236097%_)))
        (if _%$e236099%_
            (let ((_%ctx236102%_ _%$e236099%_))
              (if (##structure-instance-of?
                   _%ctx236102%_
                   'gx#module-context::t)
                  (##unchecked-structure-ref _%ctx236102%_ '6 '#f '#f)
                  '#f))
            '#f))))
  (define gx#core-context-namespace__0
    (lambda ()
      (let ((_%ctx236109%_ (gx#current-expander-context)))
        (gx#core-context-namespace__% _%ctx236109%_))))
  (define gx#core-context-namespace
    (lambda (#!optional (_g240542_ '#!missing-argument))
      (cond ((##eq? _g240542_ '#!missing-argument)
             (gx#core-context-namespace__0))
            (else (gx#core-context-namespace__% _g240542_)))))
  (define gx#expander-binding?__%
    (lambda (_%bind236083%_ _%is?236084%_)
      (if (##structure-direct-instance-of?
           _%bind236083%_
           'gx#syntax-binding::t)
          (_%is?236084%_ (##unchecked-structure-ref _%bind236083%_ '5 '#f '#f))
          '#f)))
  (define gx#expander-binding?__0
    (lambda (_%bind236089%_)
      (let ((_%is?236091%_ gx#expander?))
        (gx#expander-binding?__% _%bind236089%_ _%is?236091%_))))
  (define gx#expander-binding?
    (lambda (_g240543_ #!optional (_g240544_ '#!missing-argument))
      (cond ((##eq? _g240544_ '#!missing-argument)
             (gx#expander-binding?__0 _g240543_))
            (else (gx#expander-binding?__% _g240543_ _g240544_)))))
  (define gx#core-expander-binding?
    (lambda (_%bind236080%_)
      (gx#expander-binding?__% _%bind236080%_ gx#core-expander?)))
  (define gx#expression-form-binding?
    (lambda (_%bind236078%_)
      (gx#expander-binding?__% _%bind236078%_ gx#expression-form?)))
  (define gx#direct-special-form-binding?
    (lambda (_%bind236072%_)
      (letrec ((_%direct-special-form?236074%_
                (lambda (_%obj236076%_)
                  (##structure-direct-instance-of?
                   _%obj236076%_
                   (##type-id gx#special-form::t)))))
        (gx#expander-binding?__%
         _%bind236072%_
         _%direct-special-form?236074%_))))
  (define gx#special-form-binding?
    (lambda (_%bind236070%_)
      (gx#expander-binding?__% _%bind236070%_ gx#special-form?)))
  (define gx#feature-binding?
    (lambda (_%bind236061%_)
      (letrec ((_%feature?236063%_
                (lambda (_%e236065%_)
                  (let ((_%$e236067%_
                         (##structure-instance-of?
                          _%e236065%_
                          'gx#feature-expander::t)))
                    (if _%$e236067%_
                        _%$e236067%_
                        (##structure-instance-of?
                         _%e236065%_
                         'gx#module-context::t))))))
        (gx#expander-binding?__% _%bind236061%_ _%feature?236063%_))))
  (define gx#private-feature-binding?
    (lambda (_%bind236059%_)
      (gx#expander-binding?__% _%bind236059%_ gx#private-feature-expander?)))
  (define gx#core-bound-identifier?__%
    (lambda (_%id236046%_ _%bound?236047%_)
      (if (##fast-call gx#identifier? _%id236046%_)
          (_%bound?236047%_ (gx#resolve-identifier__0 _%id236046%_))
          '#f)))
  (define gx#core-bound-identifier?__0
    (lambda (_%id236052%_)
      (let ((_%bound?236054%_ gx#core-expander-binding?))
        (gx#core-bound-identifier?__% _%id236052%_ _%bound?236054%_))))
  (define gx#core-bound-identifier?
    (lambda (_g240545_ #!optional (_g240546_ '#!missing-argument))
      (cond ((##eq? _g240546_ '#!missing-argument)
             (gx#core-bound-identifier?__0 _g240545_))
            (else (gx#core-bound-identifier?__% _g240545_ _g240546_)))))
  (define gx#core-identifier=?
    (lambda (_%x236036%_ _%y236037%_)
      (letrec ((_%y=?236039%_
                (lambda (_%xid236043%_)
                  ((if (list? _%y236037%_) memq eq?)
                   _%xid236043%_
                   _%y236037%_))))
        (let ((_%bind236041%_ (gx#resolve-identifier__0 _%x236036%_)))
          (if (##structure-instance-of? _%bind236041%_ 'gx#binding::t)
              (_%y=?236039%_
               (##unchecked-structure-ref _%bind236041%_ '1 '#f '#f))
              (_%y=?236039%_ (##fast-call gx#stx-e _%x236036%_)))))))
  (define gx#core-extern-symbol?
    (lambda (_%e236034%_)
      (if (##fast-call interned-symbol? _%e236034%_)
          (##fast-call string-index__0 (symbol->string _%e236034%_) '#\#)
          '#f)))
  (define gx#core-quote-syntax__%
    (lambda (_%stx235987%_ _%src235988%_ _%ctx235989%_ _%marks235990%_)
      (if (##structure? _%stx235987%_)
          (let ((_%$e235992%_
                 (##fast-call gx#sealed-syntax-unwrap _%stx235987%_)))
            (if _%$e235992%_
                _%$e235992%_
                (if (##fast-call gx#identifier? _%stx235987%_)
                    (let ((_%id235996%_
                           (##fast-call
                            gx#stx-unwrap__%
                            _%stx235987%_
                            _%marks235990%_)))
                      (##structure
                       gx#syntax-quote::t
                       (##unchecked-structure-ref _%id235996%_ '1 '#f '#f)
                       (let ((_%$e235998%_
                              (##unchecked-structure-ref
                               _%id235996%_
                               '2
                               '#f
                               '#f)))
                         (if _%$e235998%_ _%$e235998%_ _%src235988%_))
                       _%ctx235989%_
                       (##unchecked-structure-ref _%id235996%_ '3 '#f '#f)
                       '#f))
                    (##structure
                     gx#syntax-quote::t
                     (##fast-call gx#stx-e _%stx235987%_)
                     (let ((_%$e236002%_
                            (##fast-call gx#stx-source _%stx235987%_)))
                       (if _%$e236002%_ _%$e236002%_ _%src235988%_))
                     _%ctx235989%_
                     (reverse _%marks235990%_)
                     '#f))))
          (##structure
           gx#syntax-quote::t
           _%stx235987%_
           _%src235988%_
           _%ctx235989%_
           (reverse _%marks235990%_)
           '#f))))
  (define gx#core-quote-syntax__0
    (lambda (_%stx236008%_)
      (let* ((_%src236010%_ '#f)
             (_%ctx236012%_ (gx#current-expander-context))
             (_%marks236014%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236008%_
         _%src236010%_
         _%ctx236012%_
         _%marks236014%_))))
  (define gx#core-quote-syntax__1
    (lambda (_%stx236016%_ _%src236017%_)
      (let* ((_%ctx236019%_ (gx#current-expander-context))
             (_%marks236021%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236016%_
         _%src236017%_
         _%ctx236019%_
         _%marks236021%_))))
  (define gx#core-quote-syntax__2
    (lambda (_%stx236023%_ _%src236024%_ _%ctx236025%_)
      (let ((_%marks236027%_ (gx#current-expander-marks)))
        (gx#core-quote-syntax__%
         _%stx236023%_
         _%src236024%_
         _%ctx236025%_
         _%marks236027%_))))
  (define gx#core-quote-syntax
    (lambda (_g240547_
             #!optional
             (_g240548_ '#!missing-argument)
             (_g240549_ '#!missing-argument)
             (_g240550_ '#!missing-argument))
      (cond ((##eq? _g240548_ '#!missing-argument)
             (gx#core-quote-syntax__0 _g240547_))
            ((##eq? _g240549_ '#!missing-argument)
             (gx#core-quote-syntax__1 _g240547_ _g240548_))
            ((##eq? _g240550_ '#!missing-argument)
             (gx#core-quote-syntax__2 _g240547_ _g240548_ _g240549_))
            (else
             (gx#core-quote-syntax__%
              _g240547_
              _g240548_
              _g240549_
              _g240550_)))))
  (define gx#core-cons
    (lambda (_%hd235983%_ _%tl235984%_)
      (cons (gx#core-quote-syntax__0 _%hd235983%_) _%tl235984%_)))
  (define gx#core-list
    (lambda (_%hd235980%_ . _%rest235981%_)
      (cons (gx#core-quote-syntax__0 _%hd235980%_) _%rest235981%_)))
  (define gx#core-cons*
    (lambda (_%hd235977%_ . _%rest235978%_)
      (##apply cons* (gx#core-quote-syntax__0 _%hd235977%_) _%rest235978%_)))
  (define gx#core-resolve-path__%
    (lambda (_%stx-path235946%_ _%rel235947%_)
      (let ((_%path235964%_ (##fast-call gx#stx-e _%stx-path235946%_))
            (_%reldir235965%_
             (let _%lp235949%_ ((_%relsrc235951%_
                                 (let ((_%$e235961%_
                                        (##fast-call
                                         gx#stx-source
                                         _%stx-path235946%_)))
                                   (if _%$e235961%_
                                       _%$e235961%_
                                       _%rel235947%_))))
               (if (##structure-instance-of? _%relsrc235951%_ 'AST::t)
                   (_%lp235949%_
                    (let ((_%$e235954%_
                           (##fast-call gx#stx-source _%relsrc235951%_)))
                      (if _%$e235954%_
                          _%$e235954%_
                          (##fast-call gx#stx-e _%relsrc235951%_))))
                   (if (##fast-call source-location-path? _%relsrc235951%_)
                       (path-directory
                        (##fast-call source-location-path _%relsrc235951%_))
                       (if (string? _%relsrc235951%_)
                           (path-directory _%relsrc235951%_)
                           (if (null? (gx#current-expander-path))
                               (current-directory)
                               (path-directory
                                (car (gx#current-expander-path))))))))))
        (path-expand _%path235964%_ (path-normalize _%reldir235965%_)))))
  (define gx#core-resolve-path__0
    (lambda (_%stx-path235970%_)
      (let ((_%rel235972%_ '#f))
        (gx#core-resolve-path__% _%stx-path235970%_ _%rel235972%_))))
  (define gx#core-resolve-path
    (lambda (_g240551_ #!optional (_g240552_ '#!missing-argument))
      (cond ((##eq? _g240552_ '#!missing-argument)
             (gx#core-resolve-path__0 _g240551_))
            (else (gx#core-resolve-path__% _g240551_ _g240552_)))))
  (define gx#core-deserialize-mark__%
    (lambda (_%repr235902%_ _%ctx235903%_)
      (let* ((_%$%repr235904235911%_ _%repr235902%_)
             (_%$%E235906235915%_
              (lambda ()
                (error '"No clause matching"
                       _%$%repr235904235911%_
                       '([phi . subs]))
                '#!void))
             (_%$%K235907235923%_
              (lambda (_%subs235918%_ _%phi235919%_)
                (let ((_%subst235921%_
                       (if (null? _%subs235918%_)
                           '#f
                           (list->hash-table-eq _%subs235918%_ 'seed: '0))))
                  (##structure
                   gx#expander-mark::t
                   _%subst235921%_
                   _%ctx235903%_
                   _%phi235919%_
                   '#f)))))
        (if (pair? _%$%repr235904235911%_)
            (let ((_%$%hd235908235926%_ (##car _%$%repr235904235911%_))
                  (_%$%tl235909235928%_ (##cdr _%$%repr235904235911%_)))
              (let* ((_%phi235931%_ _%$%hd235908235926%_)
                     (_%subs235933%_ _%$%tl235909235928%_))
                (_%$%K235907235923%_ _%subs235933%_ _%phi235931%_)))
            (_%$%E235906235915%_)))))
  (define gx#core-deserialize-mark__0
    (lambda (_%repr235938%_)
      (let ((_%ctx235940%_ (gx#current-expander-context)))
        (gx#core-deserialize-mark__% _%repr235938%_ _%ctx235940%_))))
  (define gx#core-deserialize-mark
    (lambda (_g240553_ #!optional (_g240554_ '#!missing-argument))
      (cond ((##eq? _g240554_ '#!missing-argument)
             (gx#core-deserialize-mark__0 _g240553_))
            (else (gx#core-deserialize-mark__% _g240553_ _g240554_)))))
  (define gx#syntax-local-rewrap
    (lambda (_%stx235899%_)
      (##fast-call gx#stx-rewrap _%stx235899%_ (gx#current-expander-marks))))
  (define gx#syntax-local-unwrap
    (lambda (_%stx235897%_)
      (##fast-call
       gx#stx-unwrap__%
       _%stx235897%_
       (gx#current-expander-marks))))
  (define gx#syntax-local-introduce
    (lambda (_%stx235867%_)
      (let* ((_%$%g235868235876%_ (gx#current-expander-marks))
             (_%$%else235870235884%_ (lambda () _%stx235867%_))
             (_%$%K235872235889%_
              (lambda (_%hd235887%_)
                (##fast-call gx#stx-apply-mark _%stx235867%_ _%hd235887%_))))
        (if (pair? _%$%g235868235876%_)
            (let* ((_%$%hd235873235892%_ (##car _%$%g235868235876%_))
                   (_%hd235895%_ _%$%hd235873235892%_))
              (_%$%K235872235889%_ _%hd235895%_))
            (_%$%else235870235884%_)))))
  (define gx#syntax-local-temp
    (lambda (_%sym235865%_)
      (gx#syntax-local-introduce
       (##fast-call make-symbol__0 (gensym _%sym235865%_)))))
  (define gx#syntax-local-e__%
    (lambda (_%stx235852%_ _%E235853%_)
      (gx#compile-resolved-syntax-e
       _%stx235852%_
       _%E235853%_
       (gx#resolve-identifier__0 _%stx235852%_))))
  (define gx#syntax-local-e__0
    (lambda (_%stx235858%_)
      (let ((_%E235860%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-e__% _%stx235858%_ _%E235860%_))))
  (define gx#syntax-local-e
    (lambda (_g240555_ #!optional (_g240556_ '#!missing-argument))
      (cond ((##eq? _g240556_ '#!missing-argument)
             (gx#syntax-local-e__0 _g240555_))
            (else (gx#syntax-local-e__% _g240555_ _g240556_)))))
  (define gx#compile-resolved-syntax-e
    (lambda (_%stx235847%_ _%E235848%_ _%bind235849%_)
      (if (##structure-direct-instance-of?
           _%bind235849%_
           'gx#syntax-binding::t)
          (##unchecked-structure-ref _%bind235849%_ '5 '#f '#f)
          (_%E235848%_ _%stx235847%_))))
  (define gx#syntax-local-value__%
    (lambda (_%stx235834%_ _%E235835%_)
      (gx#compile-unwrap-expander-value
       (gx#syntax-local-e__% _%stx235834%_ _%E235835%_))))
  (define gx#syntax-local-value__0
    (lambda (_%stx235840%_)
      (let ((_%E235842%_ gx#raise-syntax-ref-error))
        (gx#syntax-local-value__% _%stx235840%_ _%E235842%_))))
  (define gx#syntax-local-value
    (lambda (_g240557_ #!optional (_g240558_ '#!missing-argument))
      (cond ((##eq? _g240558_ '#!missing-argument)
             (gx#syntax-local-value__0 _g240557_))
            (else (gx#syntax-local-value__% _g240557_ _g240558_)))))
  (define gx#compile-unwrap-expander-value
    (lambda (_%e235831%_)
      (if (##structure-instance-of? _%e235831%_ 'gx#expander::t)
          (##unchecked-structure-ref _%e235831%_ '1 '#f '#f)
          _%e235831%_)))
  (define gx#raise-syntax-ref-error
    (lambda (_%stx235829%_)
      (gx#raise-syntax-error
       '#f
       '"Bad syntax; not a syntax binding"
       _%stx235829%_))))
