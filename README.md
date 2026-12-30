# my-calton-notes

Coalton 日本語チートシート50項目・Common Lisp 比較付き

Common Lisp (CL) に埋め込まれる静的型付け言語 Coalton を、CL と見比べながら
学ぶための日本語資料です。リポジトリ名は依頼どおり `my-calton-notes` とし、
言語名は Coalton です。

## 内容

- [`docs/cheatsheet-50.md`](docs/cheatsheet-50.md) — 50項目のチートシート
  (基本構文8、型システム8、関数型操作8、データ構造8、パターンマッチ6、
  型クラス5、REPL・開発4、Lisp連携3)。各項目に日本語の説明、Coalton のコード例、
  Common Lisp との対比、実行結果、よくある間違いを付けています。
- [`examples/cheatsheet.ct`](examples/cheatsheet.ct) — チートシートに対応する
  実行可能な Coalton の例集。型検査を通る断片に絞っています。
- [`tests/run.lisp`](tests/run.lisp) — 例集をロードして戻り値を確認する検証スクリプト。

公式リポジトリ `main` ブランチの [Coalton language guide](https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/language-guide.md)
を参照基準とし、自動カリー化がないこと、零引数関数は `(Void -> T)`、
`forall` のスコープ内型変数、キーワード引数の型、コレクションビルダは既定で `Seq`、
複数値 `values` と `Tuple` の区別などを本文と付録に取り込んでいます。旧資料の書き方
(`'a` 型変数、括弧のない `None` パターン、`Option` という呼び名、フラットな属性の位置など)
とも区別して表にまとめています。特定リリースへの固定・互換性保証ではありません。

版表記の方針と棚卸し結果は [`docs/migration-audit-issue4.md`](docs/migration-audit-issue4.md) にまとめています。
Coalton 処理系本体と IDE「Mine」の版は別物です。公式リポジトリのリリースタグは `mine-v0.4.0` など
Mine の版番号であり、Coalton 0.4 という単独リリースは確認されていません。
GitHub Wiki (<https://github.com/bluehive/my-calton-notes/wiki>) は別リポジトリとして管理し、
本体と同じ参照基準に合わせています。

## 使い方 (SLIME + REPL)

1. SBCL に Quicklisp で `coalton` を入れておく (`(ql:quickload :coalton)` で確認)。
2. Emacs の SLIME で接続し、`(in-package #:coalton-user)` とする。
3. `examples/cheatsheet.ct` をロードする。定義ブロックは `coalton-toplevel` ごと評価します。
4. 各項目のコード断片を `(coalton ...)` で1つずつ試します。

## 例集の検証

リポジトリのルートで:

```sh
sbcl --script tests/run.lisp
```

ローカルの Coalton ソースを使う場合は `COALTON_DIR` を指定します:

```sh
COALTON_DIR=/path/to/coalton sbcl --script tests/run.lisp
```

全チェックが `ok` になり、最後に `ALL OK` が表示されれば一致しています。

## ライセンス

BSD 2-Clause License です。詳細は [`LICENSE`](LICENSE) を参照してください。

## 参考

- Coalton 公式ドキュメント / リファレンス: <https://coalton-lang.github.io/>
- Coalton language guide: <https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/language-guide.md>
- Coalton debugging: <https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/debugging.md>
