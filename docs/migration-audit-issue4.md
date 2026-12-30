---
type: "Migration Audit"
title: "Issue #4: Coalton 版表記・Wiki 整合性の棚卸しと監査記録"
description: "Coalton 処理系と Mine の版を区別し、リポジトリ本体と GitHub Wiki の記述を公式 main 基準へ揃えるための棚卸し・照合結果"
tags:
  - Coalton
  - Mine
  - GitHub-Wiki
  - Documentation-Audit
sources:
  - "https://github.com/coalton-lang/coalton"
  - "https://github.com/coalton-lang/coalton/releases"
  - "https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/language-guide.md"
  - "https://github.com/bluehive/my-calton-notes/issues/4"
status: "active"
verified: "2026-12-31"
---

# Issue #4: 版表記と Wiki 整合性の棚卸し・監査記録

## 1. 結論と版の方針

「Coalton 0.4 系」という単独リリースは確認できません。Formula `coalton-lang/coalton` の公開リリース 27 件と全タグは `mine-v*` で、最新リリースは `mine-v0.4.0`（2026-12-27）、タグには `mine-v0.4.1` もあります。つまり **0.4 は IDE「Mine」の版番号**であり、Coalton 処理系本体の版ではありません。

したがって本プロジェクトは、特定のリリース番号へ固定せず、確認時点の公式 `main` ブランチにある Language Guide とライブラリ実装を参照基準とします。単純なバージョン番号の置換は行いません。

| 対象 | 確認できた版・参照点 | 扱い |
|---|---|---|
| Coalton 処理系（コンパイラ・ランタイム） | 単独リリース未確認。公式 `main` の `9197813d`（2026-12-30）→ `bf9bf3bb`（2026-12-31） | Language Guide と実装を参照基準にする |
| Mine（IDE） | `mine-v0.4.0` リリース、`mine-v0.4.1` タグ | IDE 側の版として区別して記す |

`9197813d` と `bf9bf3bb` の差分は `mine/ci/fetch-deps.lisp`、`mine/ci/miser-version.txt`、`mine/src/runtime/image.lisp` の 3 ファイルだけで、言語仕様・例集の意味に変更はありません。

## 2. 棚卸し結果

### リポジトリ本体

| ファイル | 役割 | 今回の扱い |
|---|---|---|
| `README.md` | 入口・使い方 | 版の方針、Mine との区別、Wiki と本記録へのリンクを追加 |
| `docs/cheatsheet-50.md` | 50 項目の本文 | PR #3 で公式 `main` 基準へ修正済み。再確認コミットを明記 |
| `docs/migration-audit-issue4.md` | 本記録 | 新規作成（棚卸し・監査・未完了項目） |
| `examples/cheatsheet.ct` | 実行可能な例集 | PR #3 で前方参照 `let` と `derive Ord` の例を追加済み |
| `tests/run.lisp` | SBCL 検証スクリプト | PR #3 で上記 2 例の assertion を追加済み |
| `.github/workflows/coalton-sbcl.yml` | CI | 参照した上流 `main` の HEAD をログに出すよう追加 |
| `my-calton-notes.asd` | ASDF 定義 | 変更なし |

### GitHub Wiki（別リポジトリ `bluehive/my-calton-notes.wiki`）

| ページ | 今回の扱い |
|---|---|
| `Home.md` | 「0.2 系」表記を公式 `main` 基準へ更新。版の方針と Mine との区別を追記 |
| `01-基本構文.md` | 項目 6 のブロック `let` 説明・CL 対比・間違いやすい点・暗唱を本体と同期 |
| `06-型クラス.md` | 項目 25 の `+`、項目 42 の `derive`、項目 43 の `define-class` 例を本体と同期 |
| `08-Lisp連携.md` | 項目 48 の `lisp` 境界と節末復習の答えを本体と同期 |
| `02-型システム.md`, `03-関数型操作.md`, `04-データ構造.md`, `05-パターンマッチ.md`, `07-REPL開発.md`, `巻末総復習.md`, `付録.md` | 旧版表記・今回の修正対象記述なし。変更なし |

## 3. 仕様監査と主な修正

PR #3 で本体側を修正した 5 点を、Issue #4 で Wiki 側へ同期しました。

| 項目 | 旧記述 | 修正後の記述 | 根拠 |
|---|---|---|---|
| 6 ブロック `let` | 初期化式は後続束縛を参照できない | 初期化式は相互参照でき、依存関係から初期化順を決める。値束縛自身の自己参照は不可。厳密なソース順は `let*` | 公式ガイドの `let` / `let*` と `tests/run.lisp` の `cs-let-forward-demo` |
| 25 `+` | カリー化された 2 引数演算子 | 固定アリティの 2 引数演算子。自動部分適用なし | 公式ガイドの Fixed-arity の項 |
| 42 `derive` | `Eq Show Hash Default` | `Eq Ord Hash Default Show`。`Default` は単一コンストラクタ型・構造体に限定 | ライブラリの `derive` 実装と `cs-signal-order-demo` |
| 43 `define-class` 例 | 標準クラス `Eq` を再定義する例 | 自作クラス `Labelled` の例 | 標準クラスとの混同を避けるため |
| 48 `lisp` 境界 | すべての関数を CL から直接呼べる／内部は型検査されない | 具体型に確定した公開関数は直接呼べる。多相関数は CL 向けラッパーを経由。本体は型検査対象外で、SBCL では戻り型の実行時検査が通常行われる | 境界の呼び出し規約と `tests/run.lisp` の呼び出し方 |

## 4. 本体と Wiki の整合性

| 比較項目 | 本体 | Wiki | 状態 |
|---|---|---|---|
| 版表記 | 公式 `main` 基準、`9197813d` / `bf9bf3bb` | 同じ | 一致 |
| Mine と Coalton の区別 | `README.md` と本記録に明記 | `Home.md` に明記 | 一致 |
| インストール・実行手順 | `README.md` | `Home.md` | 一致 |
| 型クラス・`derive` | 項目 42・43 | 項目 42・43 | 一致 |
| ブロック `let` | 項目 6 | 項目 6 | 一致 |
| `lisp` 境界 | 項目 48・節末復習 | 項目 48・節末復習 | 一致 |
| 公式リンク | `README.md`・本文 | `Home.md`・`付録.md` | 一致 |

## 5. 検証結果

- PR #3 の GitHub Actions `sbcl-tests` は `SUCCESS`（`coalton-lang/coalton` の `main` を取得し SBCL で `tests/run.lisp` を実行）。
- 編集環境のローカル SBCL には Quicklisp 依存（`alexandria` 等）が未導入で、ローカル実行は未実施です。実行検証は CI 結果に基づきます。
- 上流 `main` の 2 コミット差分を API で照合し、言語仕様に影響がないことを確認しました。

## 6. 未解決事項と残作業

- 50 項目すべてのコード断片を個別に実行する完全監査は未実施です。`tests/run.lisp` がカバーするのは `examples/cheatsheet.ct` の実行可能例です。
- 各項目のコード例と説明文の 1 対 1 照合は、今回の重点 5 項目に留めています。
- Wiki のライブ公開ページは別リポジトリのため、承認後に更新を反映します。

## 7. Issue #4 チェック表（要約）

| 区分 | 完了 | 未完了・対象外 |
|---|---|---|
| 棚卸し（本体・Wiki） | 全対象ファイルを一覧化 | なし |
| 公式仕様・版の確認 | 全 release タグ、main HEAD、差分を照合 | Coalton 単独リリースは未確認（存在しない可能性が高い） |
| 本体の版表記・重点記述 | `README.md`、`docs/cheatsheet-50.md`、CI、本記録 | 全 50 項目の個別実行監査 |
| Wiki の版表記・重点記述 | 4 ページを本体と同期 | ライブ反映は承認待ち |
| テストと CI | PR #3 の CI 成功を確認 | ローカル SBCL 実行（依存未導入） |
| 未検証箇所の明示 | 本記録に記載 | なし |
