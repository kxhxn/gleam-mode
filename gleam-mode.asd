(defsystem "gleam-mode"
  :version "0.0.1"
  :author ""
  :license ""
  :depends-on ()
  :components ((:module "src"
                :components
                ((:file "main"))))
  :description ""
  :in-order-to ((test-op (test-op "gleam-mode/tests"))))

(defsystem "gleam-mode/tests"
  :author ""
  :license ""
  :depends-on ("gleam-mode"
               "rove")
  :components ((:module "tests"
                :components
                ((:file "main"))))
  :description "Test system for gleam-mode"
  :perform (test-op (op c) (symbol-call :rove :run c)))
