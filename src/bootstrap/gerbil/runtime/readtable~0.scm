(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (not safe))
  (define make-scheme-readtable__%
    (lambda (_%brackets230229%_ _%braces230230%_)
      (let ((_%rt230232%_ (##make-standard-readtable)))
        (macro-readtable-bracket-handler-set! _%rt230232%_ _%brackets230229%_)
        (macro-readtable-brace-handler-set! _%rt230232%_ _%braces230230%_)
        _%rt230232%_)))
  (define make-scheme-readtable__0
    (lambda ()
      (let* ((_%brackets230238%_ '#f) (_%braces230240%_ '#f))
        (make-scheme-readtable__% _%brackets230238%_ _%braces230240%_))))
  (define make-scheme-readtable__1
    (lambda (_%brackets230242%_)
      (let ((_%braces230244%_ '#f))
        (make-scheme-readtable__% _%brackets230242%_ _%braces230244%_))))
  (define make-scheme-readtable
    (lambda (#!optional
             (_g230260_ '#!missing-argument)
             (_g230261_ '#!missing-argument))
      (cond ((##eq? _g230260_ '#!missing-argument) (make-scheme-readtable__0))
            ((##eq? _g230261_ '#!missing-argument)
             (make-scheme-readtable__1 _g230260_))
            (else (make-scheme-readtable__% _g230260_ _g230261_)))))
  (define __make-readtable
    (lambda ()
      (let ((_%rt230226%_ (make-scheme-readtable__% '@list '@method)))
        (macro-readtable-write-extended-read-macros?-set! _%rt230226%_ '#t)
        (##readtable-char-sharp-handler-set!
         _%rt230226%_
         '#\!
         __read-sharp-bang)
        (##readtable-char-sharp-handler-set!
         _%rt230226%_
         '#\"
         __read-sharp-template)
        (##readtable-char-sharp-handler-set!
         _%rt230226%_
         '#\$
         __read-sharp-template)
        _%rt230226%_)))
  (define __readtable-bracket-keyword-set!
    (lambda (_%rt230222%_ _%kw230223%_)
      (macro-readtable-bracket-handler-set! _%rt230222%_ _%kw230223%_)
      _%rt230222%_))
  (define __read-sharp-bang
    (lambda (_%re230213%_ _%next230214%_ _%start-pos230215%_)
      (if (eq? _%start-pos230215%_ '0)
          (let* ((_%line230217%_
                  (##read-line
                   (macro-readenv-port _%re230213%_)
                   '#\newline
                   '#f
                   (##greatest-fixnum)))
                 (_%script-line230219%_
                  (substring
                   _%line230217%_
                   '1
                   (string-length _%line230217%_))))
            (macro-readenv-script-line-set! _%re230213%_ _%script-line230219%_)
            (##script-marker))
          (##read-sharp-bang
           _%re230213%_
           _%next230214%_
           _%start-pos230215%_))))
  (define __read-sharp-template
    (lambda (_%re230072%_ _%next230073%_ _%start-pos230074%_)
      (letrec* ((_%port230076%_ (macro-readenv-port _%re230072%_))
                (_%rt230079%_ (macro-readenv-readtable _%re230072%_))
                (_%fail230080%_
                 (lambda (_%kind230210%_ . _%args230211%_)
                   (apply ##raise-datum-parsing-exception
                          _%kind230210%_
                          _%re230072%_
                          _%args230211%_)))
                (_%wrap-at230081%_
                 (lambda (_%pos230207%_ _%x230208%_)
                   (macro-readenv-filepos-set! _%re230072%_ _%pos230207%_)
                   (macro-readenv-wrap _%re230072%_ _%x230208%_)))
                (_%read-next230082%_
                 (lambda ()
                   (let ((_%c230205%_ (read-char _%port230076%_)))
                     (if (eof-object? _%c230205%_)
                         (begin
                           (_%fail230080%_ 'incomplete-form-eof-reached)
                           '#!eof)
                         _%c230205%_))))
                (_%code->char230083%_
                 (lambda (_%n230199%_)
                   (if (or (fx> _%n230199%_ '1114111)
                           (and (fx>= _%n230199%_ '55296)
                                (fx<= _%n230199%_ '57343)))
                       (begin (_%fail230080%_ 'character-out-of-range) '#\null)
                       (integer->char _%n230199%_))))
                (_%digit230084%_
                 (lambda (_%c230190%_ _%radix230191%_)
                   (if (char? _%c230190%_)
                       (let ((_%n230197%_
                              (if (and (##char>=? _%c230190%_ '#\0)
                                       (##char<=? _%c230190%_ '#\9))
                                  (let ((_g230249_
                                         (##char->integer _%c230190%_))
                                        (_g230250_ '48))
                                    (let ((_g230251_
                                           (##fx-? _g230249_ _g230250_)))
                                      (if _g230251_
                                          _g230251_
                                          (fx- _g230249_ _g230250_))))
                                  (if (and (##char>=? _%c230190%_ '#\a)
                                           (##char<=? _%c230190%_ '#\f))
                                      (let ((_g230253_
                                             (##char->integer _%c230190%_))
                                            (_g230254_ '87))
                                        (let ((_g230255_
                                               (##fx-? _g230253_ _g230254_)))
                                          (if _g230255_
                                              _g230255_
                                              (fx- _g230253_ _g230254_))))
                                      (if (and (##char>=? _%c230190%_ '#\A)
                                               (##char<=? _%c230190%_ '#\F))
                                          (let ((_g230257_
                                                 (##char->integer _%c230190%_))
                                                (_g230258_ '55))
                                            (let ((_g230259_
                                                   (##fx-? _g230257_
                                                           _g230258_)))
                                              (if _g230259_
                                                  _g230259_
                                                  (fx- _g230257_ _g230258_))))
                                          _%radix230191%_)))))
                         (if (fx< _%n230197%_ _%radix230191%_)
                             _%n230197%_
                             '#f))
                       '#f)))
                (_%read-number230085%_
                 (lambda (_%radix230179%_ _%count230180%_ _%n230181%_)
                   (let _%loop230183%_ ((_%i230185%_ '0)
                                        (_%n230186%_ _%n230181%_))
                     (let ((_%d230188%_
                            (if (fx< _%i230185%_ _%count230180%_)
                                (_%digit230084%_
                                 (peek-char _%port230076%_)
                                 _%radix230179%_)
                                '#f)))
                       (if _%d230188%_
                           (begin
                             (read-char _%port230076%_)
                             (_%loop230183%_
                              (fx+ _%i230185%_ '1)
                              (if (fx> _%n230186%_ '1114111)
                                  _%n230186%_
                                  (fx+ (fx* _%n230186%_ _%radix230179%_)
                                       _%d230188%_))))
                           (values _%i230185%_ _%n230186%_))))))
                (_%read-hex-semicolon230086%_
                 (lambda ()
                   (let ((_g230262_
                          (_%read-number230085%_ '16 (##greatest-fixnum) '0)))
                     (begin
                       #!void
                       (let ((_%count230172%_ (##values-ref _g230262_ 0))
                             (_%n230173%_ (##values-ref _g230262_ 1)))
                         (if (fx= _%count230172%_ '0)
                             (let ()
                               (_%fail230080%_ 'invalid-hex-escape)
                               '#\null)
                             (if (macro-readtable-r7rs-compatible-read?
                                  _%rt230079%_)
                                 (if (eqv? (peek-char _%port230076%_) '#\;)
                                     (let ()
                                       (read-char _%port230076%_)
                                       (_%code->char230083%_ _%n230173%_))
                                     (let ()
                                       (_%fail230080%_ 'invalid-hex-escape)
                                       '#\null))
                                 (_%code->char230083%_ _%n230173%_))))))))
                (_%read-hex230087%_
                 (lambda (_%count230166%_)
                   (let ((_g230263_
                          (_%read-number230085%_ '16 _%count230166%_ '0)))
                     (begin
                       #!void
                       (let ((_%i230168%_ (##values-ref _g230263_ 0))
                             (_%n230169%_ (##values-ref _g230263_ 1)))
                         (if (fx= _%i230168%_ _%count230166%_)
                             (_%code->char230083%_ _%n230169%_)
                             (begin
                               (_%fail230080%_ 'invalid-hex-escape)
                               '#\null)))))))
                (_%read-escape230088%_
                 (lambda ()
                   (let ((_%c230141%_ (_%read-next230082%_)))
                     (if (char? _%c230141%_)
                         (let ((_%$e230144%_ (_%digit230084%_ _%c230141%_ '8)))
                           (if _%$e230144%_
                               (let* ((_%d230147%_ _%$e230144%_)
                                      (_g230264_
                                       (_%read-number230085%_
                                        '8
                                        (if (fx< _%d230147%_ '4) '2 '1)
                                        _%d230147%_)))
                                 (begin
                                   #!void
                                   (let ((_%_230149%_
                                          (##values-ref _g230264_ 0))
                                         (_%n230150%_
                                          (##values-ref _g230264_ 1)))
                                     (_%code->char230083%_ _%n230150%_))))
                               (if (eqv? _%c230141%_ '#\x)
                                   (_%read-hex-semicolon230086%_)
                                   (if (eqv? _%c230141%_ '#\u)
                                       (_%read-hex230087%_ '4)
                                       (if (eqv? _%c230141%_ '#\U)
                                           (_%read-hex230087%_ '8)
                                           (if (eqv? _%c230141%_ '#\$)
                                               '#\$
                                               (if (eqv? _%c230141%_
                                                         '#\newline)
                                                   (let ()
                                                     (let _%skip230157%_ ()
                                                       (let ((_%c230160%_
                                                              (peek-char
                                                               _%port230076%_)))
                                                         (if (and (char? _%c230160%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (char-whitespace? _%c230160%_)
                          (not (eqv? _%c230160%_ '#\newline)))
                     (begin (read-char _%port230076%_) (_%skip230157%_))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)
                                                   (let ((_%$e230162%_
                                                          (assq _%c230141%_
                                                                (macro-readtable-escaped-char-table
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%rt230079%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e230162%_
                                                         (##cdr _%$e230162%_)
                                                         (let ()
                                                           (_%fail230080%_
                                                            'invalid-escaped-character
                                                            _%c230141%_)
                                                           '#\null))))))))))
                         '#\null))))
                (_%read-datum230089%_
                 (lambda ()
                   (let ((_%pos230136%_
                          (##readenv-current-filepos _%re230072%_)))
                     (macro-readenv-filepos-set! _%re230072%_ _%pos230136%_)
                     (let ((_%datum230138%_
                            (##read-datum-or-label _%re230072%_)))
                       (macro-readenv-filepos-set!
                        _%re230072%_
                        (##readenv-current-filepos _%re230072%_))
                       (if (and (eq? (##read-datum-or-label-or-none
                                      _%re230072%_)
                                     (##none-marker))
                                (eqv? (peek-char _%port230076%_) '#\}))
                           '#!void
                           (_%fail230080%_ 'invalid-token))
                       (read-char _%port230076%_)
                       _%datum230138%_))))
                (_%read-parts230090%_
                 (lambda ()
                   (let _%loop230109%_ ((_%pos230111%_
                                         (##readenv-current-filepos
                                          _%re230072%_))
                                        (_%chars230112%_ '())
                                        (_%texts230113%_ '())
                                        (_%data230114%_ '()))
                     (letrec ((_%text230116%_
                               (lambda ()
                                 (_%wrap-at230081%_
                                  _%pos230111%_
                                  (list->string (reverse _%chars230112%_))))))
                       (let ((_%c230118%_ (_%read-next230082%_)))
                         (if (or (eof-object? _%c230118%_)
                                 (eqv? _%c230118%_ '#\"))
                             (values (reverse (cons (_%text230116%_)
                                                    _%texts230113%_))
                                     (reverse _%data230114%_))
                             (if (eqv? _%c230118%_ '#\\)
                                 (let ((_%c230125%_ (_%read-escape230088%_)))
                                   (_%loop230109%_
                                    _%pos230111%_
                                    (if (char? _%c230125%_)
                                        (cons _%c230125%_ _%chars230112%_)
                                        _%chars230112%_)
                                    _%texts230113%_
                                    _%data230114%_))
                                 (if (and (eqv? _%c230118%_ '#\$)
                                          (eqv? (peek-char _%port230076%_)
                                                '#\{))
                                     (let ()
                                       (read-char _%port230076%_)
                                       (let* ((_%texts230128%_
                                               (cons (_%text230116%_)
                                                     _%texts230113%_))
                                              (_%datum230130%_
                                               (_%read-datum230089%_)))
                                         (_%loop230109%_
                                          (##readenv-current-filepos
                                           _%re230072%_)
                                          '()
                                          _%texts230128%_
                                          (cons _%datum230130%_
                                                _%data230114%_))))
                                     (_%loop230109%_
                                      _%pos230111%_
                                      (cons _%c230118%_ _%chars230112%_)
                                      _%texts230113%_
                                      _%data230114%_)))))))))
                (_%old-pos230091%_ (macro-readenv-filepos _%re230072%_)))
        (let* ((_%tagged?230093%_ (eqv? (read-char _%port230076%_) '#\$))
               (_%tag230095%_
                (if _%tagged?230093%_
                    (begin
                      (macro-readenv-filepos-set!
                       _%re230072%_
                       (##readenv-current-filepos _%re230072%_))
                      (##read-datum-or-label _%re230072%_))
                    (_%wrap-at230081%_ _%start-pos230074%_ '#f))))
          (macro-readenv-filepos-set! _%re230072%_ _%start-pos230074%_)
          (if (or (not _%tagged?230093%_)
                  (eqv? (read-char _%port230076%_) '#\"))
              (let ((_g230265_ (_%read-parts230090%_)))
                (begin
                  #!void
                  (let ((_%texts230101%_ (##values-ref _g230265_ 0))
                        (_%data230102%_ (##values-ref _g230265_ 1)))
                    (letrec ((_%wrap230104%_
                              (lambda (_%x230106%_)
                                (_%wrap-at230081%_
                                 _%start-pos230074%_
                                 _%x230106%_))))
                      (_%wrap230104%_
                       (cons (_%wrap230104%_ '@template)
                             (cons _%tag230095%_
                                   (cons (_%wrap230104%_ _%texts230101%_)
                                         _%data230102%_))))))))
              (begin
                (_%fail230080%_ 'invalid-token)
                (macro-readenv-filepos-set! _%re230072%_ _%old-pos230091%_)
                (##read-datum-or-label-or-none-or-dot _%re230072%_)))))))
  (##readtable-setup-for-language-set! void)
  (define __*readtable* (__make-readtable)))
