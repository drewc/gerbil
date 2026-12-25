;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Texinfo, the format of the manuals of GNU and of Gambit, as markup documents.
(import :std/io/interface/base
        :std/io/util
        ./txi/ast
        ./txi/parse
        ./base/document
        ./base/render)
(export (import: ./txi/ast)
        string->txi
        read-txi
        txi->html
        txi->html-fragment
        txi-node-id)

;;; The document of a Texinfo string. values is an alist of strings for @value, for those
;;; that the document takes from a file it includes.
(def (string->txi (input : :string)
                  values: (values : List := [])) => txi-document
  (let* ((result (parse-txi input values))
         (document (make-txi-document [] [] #f (cdr result) [] [] [] (car result))))
    (check-document-nesting! (markup-container-children document) 0)
    (finalize-headings! document make-txi-reference txi-node-id)
    (sectionize! document make-txi-section)
    document))

;;; Reads all of input with :std/io.
(def (read-txi (input : :t)
               values: (values : List := [])) => txi-document
  (with-buffered-reader (reader input)
    (string->txi (utf8->string (read-all-from-reader (Reader reader))) values: values)))

(def (txi->html (document : txi-document)) => :string
  (markup->html document))

(def (txi->html-fragment (document : txi-document)) => List
  (markup->html-fragment document))
