(defpackage gleam-mode/tests/main
  (:use :cl
        :gleam-mode
        :rove))
(in-package :gleam-mode/tests/main)

;; NOTE: To run this test file, execute `(asdf:test-system :gleam-mode)' in your Lisp.

(deftest test-target-1
  (testing "should (= 1 1) to be true"
    (ok (= 1 1))))
