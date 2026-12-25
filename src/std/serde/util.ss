;;; -*- Gerbil -*-
;;; © vyzo
;;; serde utilities
(import :std/error)
(export #t)

;; class loader
(def (load-class (name : :string))
  => :class
  (def (reference-it)
    ;; An interned type name need not have a global binding.
    (let (sym (weak-string->symbol name))
      (if (##global-var? sym)
        (##global-var-ref sym)
        #!unbound)))

  ;; get namespace to find the appropriate module; if empty, it is builtin
  (let (klass
	(cond
	 ((string-index name #\#)
	  => (lambda (idx)
	       (let (namespace (substring name 0 idx))
		 (load-module namespace)
		 (reference-it))))
	 (else
	  (reference-it))))
    (when (eq? klass #!unbound)
      (raise-contract-violation load-class class-type-descriptor? name: name))
    (: klass :class)))

;; these only exist in C
(cond-expand
  (,(compilation-target? C))
  (,(compilation-target? js)
   (def (##find-interned-symbol (str :- :string))
     (:- (##inline-host-expression
          "((table, name) => Object.hasOwn(table, name) ? table[name] : false)(@symbol_table@, @scm2host@(@1@))"
          str)
         (Maybe :symbol)))
   (def (##find-interned-keyword (str :- :string))
     (:- (##inline-host-expression
          "((table, name) => Object.hasOwn(table, name) ? table[name] : false)(@keyword_table@, @scm2host@(@1@))"
          str)
         (Maybe :keyword)))))

;; a weak variant of symbol->string that does not inject
;; new entries to the symbol table
(def (weak-string->symbol (str : :string))
  => :symbol
  (cond
   ((##find-interned-symbol str))
   (else
    (runtime-contract-violation! "no interned symbol for string"
                                 (interned? str)
                                 str))))

(def (weak-string->keyword (str : :string))
  => :keyword
  (cond
   ((##find-interned-keyword str))
   (else
    (runtime-contract-violation! "no interned keyword for string"
                                 (interned? str)
                                 str))))
