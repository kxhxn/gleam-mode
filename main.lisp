(uiop:define-package gleam-mode
  (:use :cl :lem :lem/language-mode-tools :lem/language-mode)
  (:export :gleam-mode
           :*gleam-mode-hook*))
(in-package :gleam-mode)


(defun make-tmlanguage-gleam ()
  (let ((patterns
          (make-tm-patterns
           (make-tm-line-comment-region "//")
           ;; (make-tm-block-comment-region "{-" "-}")
           ;; (make-tm-string-region "\"")
           ;; (make-tm-match (tokens :word-boundary *idris-keywords*)
           ;; :name 'syntax-keyword-attribute)
           ;; (make-tm-match *integer-literals*
           ;; :name 'syntax-constant-attribute)
           ;; (make-tm-match *float-literals*
           ;; :name 'syntax-constant-attribute)
           )))
    (make-tmlanguage :patterns patterns)))

(defvar *gleam-syntax-table*
  (let ((table (make-syntax-table
                :space-chars '(#\space #\tab #\newline)
                ;; :symbol-chars '(#\_)
                ;; :paren-pairs '((#\( . #\))
                ;; (#\{ . #\})
                ;; (#\[ . #\]))
                ;; :string-quote-chars '(#\")
                ;; :line-comment-string "--"
                ;; :block-comment-pairs '(("{-" . "-}"))
                ))
        (tmlanguage (make-tmlanguage-gleam)))
    (set-syntax-parser table tmlanguage)
    table))


(defun tree-sitter-query-path ()
  "Return the path ot the tree-sitter highlight query for Gleam."
  (asdf:system-relative-pathname :gleam-mode "src/tree-sitter/highlights.scm"))

(defun try-enable-tree-sitter ()
  "Try to enable tree-sitter, returning T on success, NIL on failure."
  (ignore-errors
    (when (and (find-package :lem-tree-sitter)
               (funcall (find-symbol "TREE-SITTER-AVAILABLE-P" :lem-tree-sitter)))
      (funcall (find-symbol "ENABLE-TREE-SITTER-FOR-MODE" :lem-tree-sitter)
               *gleam-syntax-table* "gleam" (tree-sitter-query-path))
      t)))


;; (define-major-mode awesome-mode ()
;; (:name "Gleam"))


(define-major-mode gleam-mode ()
     (:name "Gleam"
     :syntax-table *gleam-syntax-table*
     :mode-hook *gleam-mode-hook*)
    (try-enable-tree-sitter)
  (setf (variable-value 'enable-syntax-highlight) t))


(define-file-type ("gleam") gleam-mode)
