(asdf:defsystem "my-calton-notes"
  :description "Coalton 日本語チートシート50項目 (Common Lisp 比較付き) と実行可能な例集"
  :license "BSD-2-Clause"
  :depends-on ("coalton")
  :defsystem-depends-on ("coalton-asdf")
  :serial t
  :components ((:ct-file "examples/cheatsheet")))
