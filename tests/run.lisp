;;;; tests/run.lisp
;;;; SBCL から例集をロードし、Common Lisp 側で戻り値を確認する。
;;;;
;;;; 使い方 (リポジトリのルートで):
;;;;   sbcl --script tests/run.lisp
;;;; Quicklisp で coalton が入っている環境を前提にする。
;;;; ローカルの Coalton ソースを使う場合は COALTON_DIR を指定する:
;;;;   COALTON_DIR=/path/to/coalton sbcl --script tests/run.lisp
;;;;
;;;; Coalton の値 (Tuple/Result/Optional など) の構築と比較は
;;;; examples/cheatsheet.ct のヘルパー関数内で閉じ、CL 側では
;;;; 整数・文字列・リスト・真理値だけを比較する。

(require :asdf)

(let ((dir (uiop:getenv "COALTON_DIR")))
  (when (and dir (uiop:directory-exists-p dir))
    (pushnew (uiop:ensure-directory-pathname dir)
             asdf:*central-registry* :test #'equal)))

;; Quicklisp がある環境では setup を試みる (無ければ無視)
(ignore-errors
  (load (merge-pathnames "quicklisp/setup.lisp" (user-homedir-pathname))))

;; このリポジトリのルート (my-calton-notes.asd がある場所) を registry に入れる
(let ((here (uiop:getcwd)))
  (when (probe-file (merge-pathnames "my-calton-notes.asd" here))
    (pushnew (uiop:ensure-directory-pathname here)
             asdf:*central-registry* :test #'equal)))

(asdf:load-system "my-calton-notes")

(defpackage #:my-calton-notes-tests
  (:use #:cl))

(in-package #:my-calton-notes-tests)

(defvar *failures* 0)

(defun check (label expected actual)
  (if (equalp expected actual)
      (format t "ok   ~A => ~S~%" label actual)
      (progn
        (incf *failures*)
        (format t "FAIL ~A: expected ~S, got ~S~%" label expected actual))))

(defun check-true (label actual)
  (check label t (if actual t nil)))

;; 値は examples/cheatsheet.ct の Coalton 関数 / 変数 (内部シンボル経由)
;; block let の依存順解決と derive Ord の動作もここで確認する。
(check "cs-y" 6 my-calton-notes::cs-y)
(check "cs-add2" 5 (my-calton-notes::cs-add2 3))
(check "cs-inc-all" '(2 3 4) (my-calton-notes::cs-inc-all '(1 2 3)))
(check "cs-inc-all-short" '(2 3 4) (my-calton-notes::cs-inc-all-short '(1 2 3)))
(check "cs-let-demo" 5 (my-calton-notes::cs-let-demo))
(check "cs-let-forward-demo" 5 (my-calton-notes::cs-let-forward-demo))
(check "cs-sum-pair34" 7 (my-calton-notes::cs-sum-pair34))
(check "cs-grade 95" "A" (my-calton-notes::cs-grade 95))
(check "cs-grade 50" "C" (my-calton-notes::cs-grade 50))
(check "cs-id int" 9 (my-calton-notes::cs-id 9))
(check "cs-first-demo" 1 (my-calton-notes::cs-first-demo))
(check "cs-add4" 14 (my-calton-notes::cs-add4 10))
(check "cs-evens" '(2 4) (my-calton-notes::cs-evens '(1 2 3 4)))
(check "cs-sum-list" 10 (my-calton-notes::cs-sum-list '(1 2 3 4)))
(check "cs-half-int 7" 3 (my-calton-notes::cs-half-int 7))
(check "cs-score-label" "42" (my-calton-notes::cs-score-label 42))
(check "cs-cat" "ab" (my-calton-notes::cs-cat "a" "b"))
(check "cs-signal-name-red" "red" (my-calton-notes::cs-signal-name-red))
(check "cs-show-red" "Red" (my-calton-notes::cs-show-red))
(check "cs-repr-enum-demo" "green" (my-calton-notes::cs-repr-enum-demo))
(check-true "cs-signal-order-demo" (my-calton-notes::cs-signal-order-demo))
(check "cs-tree-sum-demo" 5 (my-calton-notes::cs-tree-sum-demo))
(check "cs-point-sum-demo" 5 (my-calton-notes::cs-point-sum-demo))
(check "cs-head-or some" 9 (my-calton-notes::cs-head-or '(9 8)))
(check "cs-head-or nil" 0 (my-calton-notes::cs-head-or 'nil))
(check "cs-result-ok-int" 42 (my-calton-notes::cs-result-ok-int))
(check "cs-result-err-int" 9 (my-calton-notes::cs-result-err-int))
(check "cs-optional-map-demo" 3 (my-calton-notes::cs-optional-map-demo))
(check "cs-is-eql eq" "equal" (my-calton-notes::cs-is-eql-demo))
(check "cs-is-eql ne" "not equal" (my-calton-notes::cs-is-eql-ne-demo))
(check "cs-max-demo" 7 (my-calton-notes::cs-max-demo 3))
(check "cs-bit-length" 4 (my-calton-notes::cs-bit-length 9))
(check "cs-format-pair" "n: 3" (my-calton-notes::cs-format-pair 3 "n"))
(check-true "cs-bool-fst" (my-calton-notes::cs-bool-fst))

(format t "~&~:[ALL OK~;~D FAILURES~]~%" (plusp *failures*) *failures*)
(sb-ext:exit :code (if (plusp *failures*) 1 0))
