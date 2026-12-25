;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/io/interface/base
        :std/io/util
        (only-in ../html/writer html->u8vector)
        ./ast
        ./parse
        ../base/render)
(export (import: ./ast)
        string->djot
        read-djot
        djot->html-fragment
        djot->html
        write-djot-html)

;;; The renderer of all markup documents, for djot-document.
(def (djot->html-fragment (document : djot-document)) => List
  (markup->html-fragment document))

(def (djot->html (document : djot-document)) => :string
  (markup->html document))

(def (read-djot (input : :t)
                source-locations: (locations? : :boolean := #f))
  => djot-document
  (with-buffered-reader (reader input)
    (string->djot (utf8->string (read-all-from-reader (Reader reader)))
                  source-locations: locations?)))

;;; The document is written to memory first, so a rendering error writes
;;; nothing.
(def (write-djot-html (output   : :t)
                      (document : djot-document)) => :t
  (let (bytes (html->u8vector (djot->html-fragment document)))
    (with-buffered-writer (writer output)
      (writer.write bytes))))
