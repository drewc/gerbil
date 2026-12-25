;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Scheme in infix syntax (SIX), with Gambit's semantics.
;;;
;;; The reader reads \expr as (six.infix ast). Gambit's expander gives the nodes of the ast
;;; their meaning with its own macros: (six.x+y x y) is (+ x y), (six.literal 3) is '3,
;;; and so on. Gerbil's expander doesn't know those macros, so this one expands the ast
;;; with them and gives the result to Gerbil's expander, in the lexical context of the use.
;;; The expressions of Gerbil in the ast, as \datum reads, are named while Gambit expands
;;; it and put back afterwards, so that they keep their own lexical context.
(export six.infix)

(begin-syntax
  ;; the macros of gambit's interaction environment, where the six.xxx ones are
  (def (six-macro head)
    (and (six-name? head)
         (let (descr (##macro-lookup (##cte-top-cte ##interaction-cte) head))
           (and (vector? descr) descr))))

  (def (six-name? head)
    (and (symbol? head)
         (let (str (symbol->string head))
           (and (> (string-length str) 4)
                (string=? (substring str 0 4) "six.")))))

  ;; expand each node of six in a datum with gambit's macro for it
  (def (six-expand form)
    (cond
     ((and (pair? form) (six-macro (car form)))
      => (lambda (descr)
           (six-expand
            (##desourcify
             (##macro-expand (##cte-top-cte ##interaction-cte)
                             (##make-source form #f)
                             descr)))))
     ((and (pair? form) (eq? (car form) 'quote))
      form)
     ((pair? form)
      (cons (six-expand (car form)) (six-expand (cdr form))))
     (else form)))

  ;; stx-car and stx-cdr, not stx-e, so that the parts keep the marks of a macro
  (def (items stx)
    (if (stx-pair? stx) (cons (stx-car stx) (items (stx-cdr stx))) []))

  (def (six-head stx)
    (and (stx-pair? stx)
         (let (head (stx-e (stx-car stx)))
           (and (six-name? head) head)))))

(defsyntax (six.infix stx)
  (def exprs [])
  (def (gerbil-expr stx)
    (let (name (gensym 'six))
      (set! exprs (cons (cons name stx) exprs))
      name))
  (def (name-node head parts)
    (case head
      ((six.literal six.identifier)
       (cons head (map syntax->datum parts)))
      ;; the type and the parameters, then the body
      ((six.procedure)
       (cons head (append (map syntax->datum (list (car parts) (cadr parts)))
                          (map name-exprs (cddr parts)))))
      ;; the identifier, the type and dimensions, then the value
      ((six.define-variable)
       (cons head (append (list (name-exprs (car parts)))
                          (map syntax->datum (list (cadr parts) (caddr parts)))
                          (map name-exprs (cdddr parts)))))
      (else
       (cons head (map name-exprs parts)))))
  (def (name-exprs stx)
    (cond
     ((six-head stx)
      => (lambda (head) (name-node head (cdr (items stx)))))
     ((or (stx-pair? stx) (symbol? (stx-e stx)))
      (gerbil-expr stx))
     (else (syntax->datum stx))))
  (def (restore ctx form)
    (cond
     ((and (symbol? form) (assq form exprs))
      => cdr)
     ((pair? form)
      (cons (restore ctx (car form)) (restore ctx (cdr form))))
     (else (datum->syntax ctx form))))
  (syntax-case stx ()
    ((macro ast)
     (restore #'macro (six-expand (name-exprs #'ast))))))
