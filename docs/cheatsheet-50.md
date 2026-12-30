# Coalton 日本語チートシート50項目・Common Lisp 比較付き

Common Lisp (CL) に埋め込まれる静的型付け言語 Coalton を、CL と見比べながら
1項目ずつ思い出せるようにまとめた資料です。各項目は次の5点で構成します。

- 日本語の説明
- Coalton のコード例
- Common Lisp との対比
- 実行結果 (REPL での見え方)
- よくある間違い

実行できる断片は `examples/cheatsheet.ct` に集めてあります。
`tests/run.lisp` で戻り値まで確認できます (検証手順は README 参照)。

## SQ3Rでの読み方

この資料は SQ3R (Survey-Question-Read-Recite-Review) の順で読むことを想定しています。直後の「版の見分け方」表と「50項目の一覧」表も Survey の一部として、本文を読む前に眺めてください。末尾にあった学習の進め方は、ここに統合しました。

- Survey (見渡す): 全体地図・先行登場の注意・逆引き表を眺め、姿をつかむ (5分程度)。
- Question (問う): 各分類の冒頭の問いに、自分なりの答えを立ててから読む。
- Read (読む): 各項目を「説明・Coalton例 (結果コメント付き)・Common Lisp対比コード・実行結果・間違いやすい点・暗唱 (Recite)」の順で読む。
- Recite (暗唱): 項目末尾の1行を、何も見ずに言えるかを確かめる。
- Review (確認): 分類の末尾と巻末の総復習で確認する。項目直後の小テストは置かず、間隔を空けた再訪に使います。

| コース | 読み方 | 目安 (実測ではなく目安) |
|---|---|---|
| 通読コース | 1から50まで順に読む。ただし下の「第0歩」を先に済ませる。 | Surveyのみ15-20分、通読と実習で数時間 |
| 比較コース | CL経験者向け。CL対比コードと間違いやすい点を先に読み、必要な項目だけ深掘りする。入口は項目1, 5, 6, 9, 11, 17, 25, 27, 33, 34, 39, 40, 44, 48。 | 約60分。CL経験者は1-8を速く読み、22-24, 29-36, 42-43, 48-50に時間を割く |
| 辞書コース | 下の逆引き表から対象項目だけを開く。暗唱は検索の邪魔になるため、辞書利用時は無視してよい。 | 対象節のみ、1項目1分程度 |

第0歩 (先行登場の前提): 項目44 (coalton)、45 (coalton-toplevel)、47 (パッケージ定義) の抜粋を先に少し読んでください。項目17の前に25の Seq リテラルの定義を1行だけ先出しします。項目19と27で使う match は33の基本形と34の括弧規則だけ先読みしてください。項目10と15に出る型クラス名 (Reciprocable、Eq) は名前だけ覚え、中身は39-43で回収します。難所は、型推論と the/declare (9, 10, 14, 15)、固定引数と手動カリー化 (3)、Unit/Void (13)、rec/do/for (22-24)、代数的データ型と網羅性 (29-38)、derive (42) です。

逆引き表 (症状 → 項目):

| 症状 | 項目 |
|---|---|
| lambda と書いた | 5 |
| (+ a b c) と書いた | 39 |
| Option と書いた | 27 |
| 裸の None パターン | 34 |
| coalton-toplevel に式を入れた | 1, 44 |
| vec: が未定義 | 31, 47 |
| ƒx. がシンボルとして読まれる | 5 |
| the で変換しようとした | 9, 10 |
| 型クラス制約のある関数を CL から呼べない | 15, 50 |

実習の入口: examples/cheatsheet.ct をロードし、tests/run.lisp で戻り値を確認します。型や生成コードは項目46のツール (type-of、pprint-coalton-codegen) で確認します。

## 版の見分け方: 公式 main の現行表記と旧資料の書き方

本書は、確認時点の Coalton 公式リポジトリ `main` ブランチにある Language Guide を参照基準とします。特定のリリース番号に固定した互換性保証ではありません。公式マニュアルと実際の処理系が異なる場合は、利用する処理系のソース・テスト結果を優先してください。

2026-12-30 時点の参照先は [公式 Language Guide](https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/language-guide.md) です。初回確認時の公式 `main` の HEAD は `9197813d0ab329ed99aff8cc6d2f179bfd16f0f3` で、2026-12-31 の再確認時は `bf9bf3bbcdf05dd2c232f5f043848e4b64dc5aed` でした。両者の差分は Mine の CI・ランタイム関連3ファイルのみで、言語仕様と例集の意味に変更はありません。

古い記事や他言語 (Haskell / Scheme) の資料を持ち込むと混同しやすい箇所を、先に表にします。本書のコードは公式 main のガイドに記載された現行表記に統一しています。

| 論点 | 現行 (本書の書き方) | 旧資料・他言語で見かける書き方 | 備考 |
|---|---|---|---|
| 型変数 | キーワード `:a` / `:b` | `'a` (Scheme/Haskell 風) | 例: `(declare id (:a -> :a))` |
| 制約の書き方 | `Eq :a => ...`、複数なら `((Eq :a) (Eq :b) => ...)` | `(forall (a) ...)` 風の前書き | 項目15 |
| 値のないコンストラクタのパターン | `((None) ...)` `((Nil) ...)` と必ず括弧で包む | 裸の `None` / `Nil` | 裸だと変数パターンになり何にでもマッチする。項目34 |
| 存在を表す型の名前 | `Optional` (`Some` / `None`) | `Option` という呼び名 | 型名は `Optional`。項目27 |
| 真偽値 | `True` / `False` | `t` / `nil` (CL) | `t` は Coalton では普通の変数名に使える。項目11 |
| 等価比較 | `==` / `/=` | `eql` / `=` / CL の `/=` (数値専用) | 項目40 |
| 無名関数 | `fn` | `lambda` (CL) | 項目5 |
| 局所束縛 | ブロック `let ((x e) ...)` とフラットな `(let p = e)` の2形 | CL `let` / `let*` の読み替え | フラット形は本体内での逐次束縛。項目6・7 |
| 列挙型の属性 | 直前の `(derive Eq Ord Show)` / `(repr :enum)` | 型定義の中に書く流儀 | 属性は定義の直前に置く。項目42・49 |
| 複数値 | `(values ...)` とフラット束縛 `(let (values a b) = e)` | CL `multiple-value-bind` の読み替え | 項目32 |

> 版数・互換性について: 本書は特定の Coalton リリース番号ではなく、公式リポジトリ `main` ブランチの Language Guide を参照して更新します。`main` は開発中の内容を含み、リリース版と常に一致するとは限りません。
> 実際に利用する環境で `examples/cheatsheet.ct` をコンパイルし、`tests/run.lisp` が通ることを確認してください。テスト未実施の環境について、本書だけで動作を保証するものではありません。

## 50項目の一覧

| 分類 | 項目 | 主な内容 |
|---|---|---|
| 基本構文 | 1-8 | coalton-toplevel、define、declare、fn、let、条件分岐 |
| 型システム | 9-16 | Integer、Boolean、型変数、関数型、型エイリアス |
| 関数型操作 | 17-24 | map、filter、fold、compose、rec、do、for |
| データ構造 | 25-32 | List、Tuple、Optional、Result、define-type、define-struct、Vector、values |
| パターンマッチ | 33-38 | match、コンストラクタ、リテラル、入れ子、引数パターン |
| 型クラス | 39-43 | Num、Eq、Ord、Show、自作クラスと derive |
| REPL・開発 | 44-47 | coalton、coalton-toplevel、type-of、パッケージ定義 |
| Lisp連携 | 48-50 | lisp、repr、CL からの呼び出し |

---

## 基本構文 (1-8)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - 定義はなぜ coalton-toplevel に入れるのか
> - define と declare の役割の違いは何か
> - let の2形 (ブロックとフラット) はいつ使い分けるか


### 1. `coalton-toplevel` で定義を包む

- 説明: トップレベルの定義・宣言は `coalton-toplevel` の中に入れます。同じブロック内では定義の順序に依存せず、相互再帰もできます。単なる式はここに入れられません (式は項目44の `coalton`)。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare even? (Integer -> Boolean))
    (define (even? n) (if (== 0 (mod n 2)) True False))
    (define answer 42))
  ;; 結果: 定義のみ (answer = 42)
  ```

- Common Lisp 対比コード:

```lisp
(defun even? (n)
  (zerop (mod n 2)))
(defparameter answer 42)
(even? 10) ; => T
```

- CL対比: CL のファイル全体や `eval-when` に相当する入口。ただし中身は型検査される Coalton 定義だけです。
- 実行結果: コンパイルが通り、`answer` は CL 側からも値が見えます。
- 間違いやすい点: `(coalton-toplevel (+ 1 2))` のような式を入れようとする。式は `(coalton (+ 1 2))` と書きます。


- 暗唱 (Recite): 定義は coalton-toplevel に入れ、式は coalton で評価する
### 2. `define` で変数を定義する

- 説明: 値も `define` で束縛します。型は推論されるか、項目4の `declare` で固定します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define x 5)
    (define y (+ x 1)))
  ;; => y は 6
  ```

- Common Lisp 対比コード:

```lisp
(defparameter x 5)
(defparameter y (+ x 1))
```

- CL対比: `defparameter` / `defconstant` に近いですが、Coalton の値束縛は原則イミュータブルで、再代入 (`setf`) はしません。
- 実行結果: `y` は `6`。REPL では `(coalton y)` でも読めます。
- 間違いやすい点: トップレベル値同士で循環参照を作ること。値の循環は許されません (循環は関数でのみ)。


- 暗唱 (Recite): 値も define で束縛し、再代入はしない
### 3. `define` で関数を定義する、固定引数と手動カリー化

- 説明: 関数は `(define (name args...) body)` です。Coalton の関数は固定の引数個数を持ちます。`Integer * String -> Boolean` は「2引数を取って Boolean を返す」型で、`Integer -> String -> Boolean` とは別物 (後者は「1引数を取って関数を返す」型) です。自動カリー化や自動部分適用はありません。カリー化したい場合は `fn` で明示的に関数を返す形に書きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define (fma a b c) (+ c (* a b)))
    ;; 明示的なカリー化: 1引数ずつ取る関数を返す
    (define (make-fma a)
      (fn (b)
        (fn (c)
          (+ c (* a b))))))
  ;; (fma 2 3 4) => 10
  ```

- Common Lisp 対比コード:

```lisp
(defun fma (a b c) (+ c (* a b)))
(defun make-fma (a)
  (lambda (b)
    (lambda (c) (+ c (* a b)))))
(((make-fma 2) 3) 4) ; => 10
```

- CL対比: CL `defun` と同じく定義した引数個数で呼びます。少ない引数で呼ぶ部分適用は Coalton にはありません (`(+ 2)` のような書き方もできません。項目5参照)。
- 実行結果: `(coalton (fma 2 3 4))` は `10`。`(((make-fma 2) 3) 4)` も `10` です。
- 間違いやすい点: `(fma 2 3)` が残りの引数の関数になると思うこと。固定引数なので型エラーになります。部分適用には `make-fma` のように明示します。キーワード引数は `&key` で定義し、型では `(Integer &key (:width Integer) -> String)` のように位置引数と `->` の間に書きます (項目15)。


- 暗唱 (Recite): 関数は固定引数。カリー化は fn で明示する
### 4. `declare` で型を宣言する

- 説明: 変数・関数の型を明示します。推論だけでも動きますが、公開関数や再帰の薄い箇所では宣言すると型が安定します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare add2 (Integer -> Integer))
    (define (add2 x) (+ x 2)))
  ;; (add2 3) => 5
  ```

- Common Lisp 対比コード:

```lisp
(declaim (ftype (function (integer) integer) add2))
(defun add2 (x) (+ x 2))
```

- CL対比: CL の `(declaim (ftype ...))` に相当しますが、Coalton では型の食い違いはコンパイルエラーになります。
- 実行結果: 宣言と定義が食い違うと型エラーで止まります。
- 間違いやすい点: 宣言だけして定義を忘れること。逆に定義だけでも推論は効きますが、公開シンボルは宣言が推奨です。


- 暗唱 (Recite): declare は型の固定。推論だけでも動くが公開関数は明示が推奨
### 5. `fn` で無名関数を作る (短縮形 `ƒ`)

- 説明: 無名関数は `fn` です。Coalton のリードテーブルでは `ƒx.(+ 2 x)` のような短縮形 (`ƒ` + 引数 + `.` + 本体) も使えます。自動部分適用はないため、関数を渡す場合は `fn` で包みます。短縮形の `ƒx.` はリードテーブルのマクロなので、読む時点で Coalton のリードテーブルが有効でなければなりません (下記「実行結果」参照)。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define inc-all (map (fn (x) (+ x 1)) (make-list 1 2 3)))
    (define inc-all2 (map ƒx.(+ x 1) (make-list 1 2 3))))
  ;; inc-all, inc-all2 => (2 3 4)
  ```

- Common Lisp 対比コード:

```lisp
(mapcar (lambda (x) (+ x 1)) '(1 2 3)) ; => (2 3 4)
```

- CL対比: CL の `(lambda (x) ...)` に対応します。ただし Coalton 側では `lambda` という名前の束縛を仮定しません。
- 実行結果: どちらも `(2 3 4)` です (List)。公式ガイドでは `[1 2 3 4]` のような Seq リテラル (項目17・25) でも例示されます。REPL で短縮形を含む断片を評価する前に、`(in-package #:coalton-user)` の後に `(named-readtables:in-readtable coalton:coalton)` を評価してリードテーブルを有効化してください。`.ct` ファイルでは先頭の `in-readtable` で有効化済みです (`examples/cheatsheet.ct` の `cs-inc-all-short` で確認済み)。
- 間違いやすい点: `(lambda ...)` と書いてしまうこと。`fn` を使います。また `(+ 2)` のような部分適用は自動では作れません。さらに Coalton のリードテーブルが無効な文脈 (例: 通常の CL REPL や別パッケージで未設定のまま) で `ƒx.(+ x 1)` を読むと、`ƒx.` がシンボル `ƑX.` として読み取られ、`map` が3引数を取る形になって型エラーになります (`Function call has 3 positional arguments`)。その場合はリードテーブルを有効化してから読み直します。


- 暗唱 (Recite): 無名関数は fn。短縮形 ƒ はリードテーブル有効時のみ読める
### 6. `let` ブロック束縛 (再帰的・並列)

- 説明: `(let ((name expr) ...) body)` は再帰的な並列束縛です。束縛された関数同士は相互再帰できます。初期化式は相互に参照できます (後ろに書かれた束縛も参照可能)。ただし値束縛自身の自己参照はできません。束縛をソース順に厳密に評価したい場合は `let*` を使います。項目7のフラット形は本体の残りに対する逐次束縛です。
- Coalton:

  ```lisp
  (coalton-toplevel
    ;; 相互再帰する局所関数 (ブロック let で束縛)
    (declare even-demo (Void -> Boolean))
    (define even-demo
      (let ((even? (fn (n) (if (== n 0) True (odd? (- n 1)))))
            (odd?  (fn (n) (if (== n 0) False (even? (- n 1))))))
        (even? 10))))
  ;; even-demo => True
  ```

- Common Lisp 対比コード:

```lisp
(labels ((even? (n) (if (zerop n) t (odd? (1- n))))
         (odd? (n) (if (zerop n) nil (even? (1- n)))))
  (even? 10)) ; => T
```

- CL対比: CL の `let` は初期化式から同じ束縛リスト内の変数を参照できません。Coalton のブロック `let` は依存関係を解析して初期化順を決め、関数束縛の相互再帰も扱います。
- 実行結果: `even-demo` は `True` です。逐次束縛の例は項目7 (`cs-let-demo` はフラット形で実装し、戻り値 `5` を確認済み)。
- 間違いやすい点: ブロック `let` で後続束縛を参照できないと思い込むこと。依存関係のある束縛は順序を解決して評価されます。値束縛自身の循環は許されません。


- 暗唱 (Recite): ブロック let は再帰的並列束縛。初期化式は他の束縛を相互参照できる
### 7. フラットな `let` (現行の逐次束縛) 【新記法】

- 説明: 本体の途中で `(let pattern = expr)` と書くと、残りの本体で使える束縛が逐次追加されます。パターン分解や複数値の受け取りもこの形です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare sum-tuple ((Tuple Integer Integer) -> Integer))
    (define (sum-tuple t)
      (let (Tuple a b) = t)
      (+ a b)))
  ;; (sum-tuple (Tuple 3 4)) => 7
  ```

- Common Lisp 対比コード:

```lisp
;; CLでは組をリストで表すことが多い
(defun sum-tuple (pair)
  (destructuring-bind (a b) pair (+ a b)))
(sum-tuple '(3 4)) ; => 7
```

- CL対比: CL の `let` の束縛リストを平らにした書き方に近いですが、意味は「以降の文に対する束縛」です。ブロック `let` (項目6) とは別物として区別してください。
- 実行結果: `(sum-tuple (Tuple 3 4))` は `7` です。
- 間違いやすい点: フラット形で多相な関数を束縛しようとすること (値制限のため効きません)。多相な局所関数はブロック `let` を使います。


- 暗唱 (Recite): フラット let は本体内の逐次束縛
### 8. `if` / `cond` / `when` / `unless`

- 説明: 条件は `Boolean` です。複数分岐は `cond`、副作用だけの条件実行は `when` / `unless` を使います。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare grade (Integer -> String))
    (define (grade n)
      (cond ((>= n 90) "A")
            ((>= n 80) "B")
            (True "C"))))
  ;; (grade 95) => "A"
  ```

- Common Lisp 対比コード:

```lisp
(defun grade (n)
  (cond ((>= n 90) "A")
        ((>= n 80) "B")
        (t "C")))
(grade 95) ; => "A"
```

- CL対比: CL の `cond` と似ていますが、条件が `Boolean` で型検査されます。`when` は値を返す用途には使わず、副作用専用にするのが推奨です。
- 実行結果: `(grade 95)` は `"A"`、`(grade 50)` は `"C"` です。
- 間違いやすい点: 論理値を返す分岐に `when` を使うこと。値を返すなら `if` を使います。


- 暗唱 (Recite): 条件は Boolean。値を返す分岐は if、副作用は when

**この節の確認 (Review)**

1. ((coalton-toplevel (+ 1 2)) が書けないのはなぜで、式はどう置くか
    定義専用のため。式は (coalton (+ 1 2)) と書く (項目1, 44))

<details>
<summary>答え</summary>

1. (ブロック let とフラット let のどちらで相互再帰し、どちらで逐次束縛するか
    相互再帰はブロック let、逐次束縛はフラット let (項目6, 7))

</details>
---

## 型システム (9-16)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - the は変換か制約か
> - :a と forall の違いは何か
> - 関数型で * と -> の連鎖はどう違うか


### 9. `Integer` と `the` による型固定

- 説明: 整数リテラルは文脈で型が決まります。曖昧なときは `the` で明示できます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare five Integer)
    (define five (the Integer 5)))
  ;; five => 5 (Integer)
  ```

- Common Lisp 対比コード:

```lisp
(defparameter five 5) ; CLのリテラルは実装依存の整数型
```

- CL対比: CL の数値リテラルは実装依存の型でほぼ決まりますが、Coalton は型変数として残り、必要に応じて `the` で固定します。
- 実行結果: `five` は `Integer` の `5` です。
- 間違いやすい点: 型を固定せずに公開関数を書くこと。推論が1つの型に寄ってしまうことがあります。


- 暗唱 (Recite): 整数リテラルは文脈で型が決まり、the は制約であって変換ではない
### 10. `F32` / `F64` / `Fraction` と割り算 `/`

- 説明: 浮動小数点は `F32` (単精度) と `F64` (倍精度)、正確な分数は `Fraction` です。`/` は `Reciprocable` の同一型除算で、文脈が結果の型を決め、指定がなければ既定で `F64` になります。異なる型同士の除算は `math:general/` を使います。整数を整数で割る確実な書き方は、`fromInt` で `Fraction` に変換してから割り、`floor` で整数化する方法です (`the` は変換ではなく型の制約なので、`Integer` の変数には使えません)。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare half-int (Integer -> Integer))
    (define (half-int n)
      (floor (the Fraction (/ (fromInt n) 2)))))
  ;; (half-int 7) => 3
  ```

- Common Lisp 対比コード:

```lisp
(defun half-int (n) (floor n 2))
(half-int 7) ; => 3
```

- CL対比: CL の `/` は常に数値を返しますが、Coalton の `/` は型クラス演算で、ゼロ除算は実行時エラーになります。
- 実行結果: `(half-int 7)` は `3` です。`(coalton (/ 1 2))` は文脈の既定で `0.5d0` になります。
- 間違いやすい点: `(/ 1 2)` が `0` になると思うこと。整数除算が欲しい場合は `floor` / `ceiling` / `round` を明示します。


- 暗唱 (Recite): / は Reciprocable の同一型除算。整数除算は fromInt で Fraction 化してから floor
### 11. `Boolean`: `True` と `False`

- 説明: 真偽値は `True` / `False` の2コンストラクタです。`t` は通常の変数名として使えます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define ok True)
    (define ng False))
  ;; ok => True、ng => False
  ```

- Common Lisp 対比コード:

```lisp
(defparameter ok t)
(defparameter ng nil)
```

- CL対比: CL では真は `T`、偽は `NIL` です。Coalton の `True` は REPL 表示でも `T` とは区別されます。
- 実行結果: REPL では真は `COMMON-LISP:T` と表示されることがありますが、ソース上は `True` と書きます。
- 間違いやすい点: `(if x ...)` に CL の真理値をそのまま渡すこと。条件は `Boolean` でなければなりません。


- 暗唱 (Recite): 真偽値は True と False。t は通常の変数名
### 12. `String` と `Char`、文字列結合 `<>`

- 説明: 文字列リテラルは `"..."`、文字は `#\a` 形式です。文字列の結合は `<>` (Semigroup) を使います。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare cat (String * String -> String))
    (define (cat a b) (<> a b)))
  ;; (cat "a" "b") => "ab"
  ```

- Common Lisp 対比コード:

```lisp
(concatenate 'string "a" "b") ; => "ab"
```

- CL対比: CL の `concatenate` / `format` に対して、Coalton は演算子で結合します。
- 実行結果: `(cat "a" "b")` は `"ab"` です。
- 間違いやすい点: CL の文字列操作 (`subseq` など) をそのまま Coalton 式に書くこと。`coalton/string` パッケージの関数か `lisp` 埋め込み (項目48) を使います。


- 暗唱 (Recite): 文字列結合は <>。CL の文字列操作は coalton/string か lisp で
### 13. `Unit` と `Void` の区別、零引数関数

- 説明: `Unit` は値を1つ持つ通常の型 (値 `Unit`) です。`Void` は引数にも戻りにも「値がない」ことを表す特別な形です。零引数関数は `(Void -> T)` と宣言し、`(fn () ...)` で定義します。一方 `Unit -> T` は1引数を取る関数なので、呼び出しには `(f Unit)` と明示的に渡します。結果が複数値などの「値なし」形は `Void` と区別して型に書きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare five (Void -> Integer))
    (define five (fn () 5))
    ;; (five) と呼ぶ (引数なし)。Unit -> T の関数は (f Unit) と書く
    (declare always-one (Unit -> Integer))
    (define (always-one _) 1))
  ;; (five) => 5、(always-one Unit) => 1
  ```

- Common Lisp 対比コード:

```lisp
(defun five () 5)
(defun always-one (u) (declare (ignore u)) 1)
(five) ; => 5
```

- CL対比: CL の引数なし関数 `(defun five ())` の感覚は `(Void -> ...)` に、CL の `(values)` (値なし) と `nil`/値ありの区別は型の区別に対応します。
- 実行結果: `(five)` は `5`。`(always-one Unit)` は `1` です。
- 間違いやすい点: 零引数関数の型を `(Unit -> Integer)` と書いて、呼び出し側で `Unit` を渡し忘れること。公式ガイドの推奨は、値なしは `Void`、値を取るなら `Unit` を明示、です。


- 暗唱 (Recite): 零引数は (Void -> T) と (fn () ...)。Unit -> T は1引数
### 14. 型変数 `:a` (キーワード表記) と `forall`

- 説明: 汎用的な型はキーワード `:a`、`:b` で書きます。旧資料の `'a` 表記とは別物として読み替えてください。型変数は暗黙に全称量化されますが、`forall` で明示もできます。`forall` で導入した型変数は定義本体の中でも使える (スコープ内) ため、入れ子の `declare` / `the` / `lisp` でも参照できます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare id (:a -> :a))
    (define (id x) x)
    ;; 明示的な forall (暗黙量化と同じ意味だが型変数が本体で使える)
    (declare keep-second (forall (:left :right) :left * :right -> :right))
    (define (keep-second _x y) y))
  ;; (id 1) => 1、(id "x") => "x"
  ```

- Common Lisp 対比コード:

```lisp
(defun id (x) x) ; CLでは単一の動的な型で扱う
```

- CL対比: CL の `deftype` のパラメータに相当しますが、Coalton では関数の型に直接書けます。
- 実行結果: `(id 1)` も `(id "x")` も通り、それぞれの型で使えます (`cs-id` で確認済み)。
- 間違いやすい点: `'a` と書いてしまうこと。現行は `:a` です。また使わない引数は `_y` のように `_` 始まりにすると未使用警告を避けられます (公式ガイド "Ignoring function parameters")。


- 暗唱 (Recite): 型変数はキーワード :a。forall は明示量化で本文でも使える
### 15. 関数型 `->` と `*`、制約付き型、キーワード引数の型

- 説明: 複数引数は `*` でまとめて書きます: `(Integer * String -> Boolean)` は2引数関数、`Integer -> String -> Boolean` は「1引数を取って関数を返す」型です (項目3)。制約は `Eq :a => ...`、複数制約は `((Eq :a) (Eq :b) => ...)` と括弧で包みます。キーワード引数を持つ関数の型は、位置引数と `->` の間に `&key` の尾を書きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare is-eql (Eq :a => (:a * :a -> String)))
    (define (is-eql a b)
      (if (== a b) "equal" "not equal"))
    ;; キーワード引数: 定義は (name &key (kw default))、型は位置引数の後ろに &key の尾
    (declare render-line (Integer &key (:width Integer) (:pad String) -> String)))
  ;; (is-eql 1 1) => "equal" (render-line は型宣言のみ)
  ```

- Common Lisp 対比コード:

```lisp
(defun is-eql (a b)
  (if (eql a b) "equal" "not equal"))
(is-eql 1 1) ; => "equal"
```

- CL対比: CL の型指定に相当する情報量ですが、制約 (型クラス) まで型に書ける点が決定的に違います。キーワード引数は CL の `&key` と似ていますが、全キーワードパラメータに初期値が必要です。
- 実行結果: `(is-eql 1 1)` は `"equal"` です。`Eq` を持たない型では型エラーになります。キーワード引数は省略時は初期値が使われます。
- 間違いやすい点: 複数制約を括弧なしで並べること。`((Eq :a) (Eq :b) => ...)` とします。キーワード引数の初期値を省略したり、キーワードの後に位置引数を置いたりしないこと。


- 暗唱 (Recite): 複数引数は *、制約は =>、キーワード引数の型は &key の尾
### 16. `define-type-alias` と `as` / `into`

- 説明: 型エイリアスは別名であり、新しい型は作りません。完全な型変換は `into`、型を固定した変換は省略形の `as` が使えます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define-type-alias Score Integer)
    (declare score-label (Score -> String))
    (define (score-label n) (into n)))
  ;; (score-label 42) => "42"
  ```

- Common Lisp 対比コード:

```lisp
(defun score-label (n) (princ-to-string n))
(score-label 42) ; => "42"
```

- CL対比: CL の `deftype` (別名) に近いですが、変換の保証 (`Into` クラスがある型同士) まで型で検査されます。
- 実行結果: `(score-label 42)` は `"42"` です。
- 間違いやすい点: エイリアスを「別型」と思い込むこと。`Score` と `Integer` は同じ型です。


- 暗唱 (Recite): エイリアスは別名で別型ではない。変換は into

**この節の確認 (Review)**

1. ((Integer * String -> Boolean) と Integer -> String -> Boolean の違いを引数の個数で述べよ
    前者は2引数関数、後者は1引数を取って関数を返す型 (項目3, 15))

<details>
<summary>答え</summary>

1. (the は変換か制約か。Integer の変数を Fraction にするにはどうするか
    the は制約のみ。変換には fromInt を使う (項目9, 10))

</details>
---

## 関数型操作 (17-24)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - map / filter / fold で要素の型はどう決まるか
> - rec が末尾再帰として効く条件は何か
> - do と for はいつ使い分けるか


### 17. `map`

- 説明: 関数をコレクションに適用します。List のほか `Functor` な型にも使えます。公式ガイドの短い例では `[1 2 3 4]` のようなコレクションリテラル (Seq、項目25) を直接渡します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define inc-all (map (fn (x) (+ x 1)) (make-list 1 2 3)))
    (define nums [2 3 4 5])
    (define nums2 (map ƒx.(+ 2 x) nums)))
  ;; inc-all => (2 3 4)、nums2 => #<SEQ [4 5 6 7]>
  ```

- Common Lisp 対比コード:

```lisp
(mapcar (lambda (x) (+ x 1)) '(1 2 3)) ; => (2 3 4)
```

- CL対比: CL `mapcar` に相当しますが、戻り型と要素型が型検査されます。
- 実行結果: List 版は `(2 3 4)` です。Seq 版は `#<SEQ [4 5 6 7]>` のように表示されます。
- 間違いやすい点: CL のリストリテラル `(1 2 3)` をそのまま書くこと。List は `make-list` で、Seq は `[1 2 3]` で作ります (項目25)。


- 暗唱 (Recite): map は Functor 全般に効く。List は make-list、Seq は [...]
### 18. `filter`

- 説明: 述語を満たす要素だけ残します。述語は `Boolean` を返す関数です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare evens ((List Integer) -> (List Integer)))
    (define (evens xs)
      (filter (fn (x) (== 0 (mod x 2))) xs)))
  ;; (evens (make-list 1 2 3 4)) => (2 4)
  ```

- Common Lisp 対比コード:

```lisp
(remove-if-not (lambda (x) (zerop (mod x 2))) '(1 2 3 4)) ; => (2 4)
```

- CL対比: CL `remove-if-not` に相当します。
- 実行結果: `(evens (make-list 1 2 3 4))` は `(2 4)` です (`cs-evens` で確認済み)。
- 間違いやすい点: 述語の戻り値に CL の真理値を持ち込むこと。`==` の結果 (`Boolean`) を返します。


- 暗唱 (Recite): filter の述語は Boolean を返す
### 19. 畳み込み `fold-left` と `fold` / `reduce`

- 説明: 左から畳む処理は末尾再帰 (項目22) で自前で書くのが基本形です。標準ライブラリの `fold` / `foldr` / `reduce` もありますが、引数の順序が異なるため、自前実装で意味を固定してから置き換えるのが安全です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare fold-left ((Integer * Integer -> Integer) * Integer * (List Integer) -> Integer))
    (define (fold-left f init xs)
      (rec % ((acc init) (rest xs))
        (match rest
          ((Nil) acc)
          ((Cons x more) (% (f acc x) more))))))
  ;; (fold-left + 0 (make-list 1 2 3 4)) => 10 相当
  ```

- Common Lisp 対比コード:

```lisp
(reduce #'+ '(1 2 3 4) :initial-value 0) ; => 10
```

- CL対比: CL `reduce` と似ていますが、初期値の有無と方向を型で固定できます。
- 実行結果: `(+ 0)` を畳むと合計になります (`cs-sum-list` で確認済み)。
- 間違いやすい点: `fold` と `reduce` の引数順を混同すること。迷ったら自前 `fold-left` を書きます。


- 暗唱 (Recite): 左畳み込みは末尾再帰の rec で自前実装するのが基本形
### 20. `compose` / `flip` / `id`

- 説明: 関数合成は `compose`、引数交換は `flip`、恒等関数は `id` です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define add4 ((compose (fn (x) (+ x 2)) (fn (x) (+ x 2)))) 10))
  ;; add4 => 14
  ```

- Common Lisp 対比コード:

```lisp
((lambda (x) (+ x 2)) ((lambda (x) (+ x 2)) 10)) ; => 14
```

- CL対比: CL には標準の合成演算子がありません。Coalton では第一級の値として渡せます。
- 実行結果: 上の式は `14` です (`cs-add4` で確認済み)。
- 間違いやすい点: `compose` はマクロではなく関数です。引数に関数を渡す形で使います。


- 暗唱 (Recite): 合成は compose、交換は flip、恒等は id
### 21. `pipe` と `nest`

- 説明: 値の流れを読みやすくするマクロです。`(pipe x f g)` は `x` に `f`、`g` の順に適用します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define r (pipe 3 (fn (x) (+ x 1)) (fn (x) (* x 10)))))
  ;; r => 40
  ```

- Common Lisp 対比コード:

```lisp
(* (+ 3 1) 10) ; => 40 (ネストした呼び出しで書く)
```

- CL対比: CL の `->` 系マクロに近い読みやすさですが、Coalton では型検査されます。
- 実行結果: `r` は `40` です。
- 間違いやすい点: `pipe` / `nest` は関数として渡せないマクロであること。関数値が欲しい場合は `compose` を使います。


- 暗唱 (Recite): pipe と nest はマクロ。関数値が欲しければ compose
### 22. `rec` による末尾再帰ループ

- 説明: 局所的な再帰関数は `rec` で作ります。末尾呼び出しは反復として最適化されます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define (reverse-it xs)
      (rec % ((result Nil) (rest xs))
        (match rest
          ((Nil) result)
          ((Cons x more) (% (Cons x result) more))))))
  ;; (reverse-it (make-list 1 2 3)) => (3 2 1)
  ```

- Common Lisp 対比コード:

```lisp
(do ((in '(1 2 3) (cdr in))
     (out nil (cons (car in) out)))
    ((null in) out)) ; => (3 2 1)
```

- CL対比: CL の `do` / `tagbody` の蓄積変数パターンに相当しますが、型が付きます。
- 実行結果: 末尾再帰なので大きなリストでもスタックを増やしません。
- 間違いやすい点: 再帰呼び出しを末尾位置に置かないこと。蓄積変数に結果を集める形にします。


- 暗唱 (Recite): 局所ループは rec。呼び出しは末尾位置に置く
### 23. `do` (モナドの逐次実行)

- 説明: `do` はモナドの手続きを `<-` でつなぐ記法です。失敗 (`None` / `Err`) があれば途中で全体が失敗します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define (both ax bx)
      (do (a <- ax)
          (b <- bx)
          (let c = (+ a b))
          (pure c))))
  ;; 両方 Some のときのみ Some (合計)。片方でも None なら None
  ```

- Common Lisp 対比コード:

```lisp
;; CLには Optional がないため、nil で代用する例
(let ((a (first ax)) (b (first bx)))
  (when (and a b) (+ a b)))
```

- CL対比: CL に直接の対応はありません。`catch` / `let` の制御の代わりに型で失敗を表します。
- 実行結果: 両方 `Some` のときだけ `Some` の合計が返ります。
- 間違いやすい点: `do` の中で `let` の書き方を混同すること。`do` 内の束縛は `(let c = ...)` です。


- 暗唱 (Recite): do はモナドの逐次実行。失敗したら途中で終わる
### 24. `for` ループ (`for*`、`:returns`、`break` / `continue`)

- 説明: 副作用のある反復は `for` で書きます。形は `(for [ラベル] (束縛節...) [:returns 式] [(:while|:until|:repeat) 式] 本体...)` で、束縛リストは必須ですが空 `()` も可です。各束縛は初期化式とステップ式を持ち、定数変数は `(x 10 x)` とします。`for` は並列スコープ・並列ステップ、`for*` は逐次スコープ・逐次ステップです。終了句がなければ `break` まで無限ループし、`:returns` がなければ戻り値は `Unit` です。`break` はステップ式を評価せず終了し、`continue` は残りの本体を飛ばしてステップ式を評価します。外側ループへは `(break :outer)` のようにラベル付きで抜けられます (公式ガイド "for/for*")。
- Coalton:

  ```lisp
  ;; coalton-user では cell ニックネームが使えます (自前パッケージでは定義が必要)
  (coalton
    (let ((counter (cell:new 0)))
      (for ()
        :while (< (cell:read counter) 3)
        (cell:increment! counter))
      (cell:read counter)))
  ;; => 3
  ```

- Common Lisp 対比コード:

```lisp
(let ((counter 0))
  (loop while (< counter 3) do (incf counter))
  counter) ; => 3
```

- CL対比: CL `loop` / `dotimes` に相当しますが、変数の更新は `Cell` などの可変コンテナを通して行い、束縛は初期化式とステップ式で明示します。純粋な蓄積ループは項目22の `rec` の方が適します。
- 実行結果: 上の式は `3` です。実験的な `coalton/experimental/loops` の `dotimes` などは、公式ガイドでも実験的として原則 `Unit` を返します。本書では標準の `for` / `rec` を推奨します。
- 間違いやすい点: ループ変数への再代入を CL の感覚で書くこと。ステップ式で次の値を明示します。また束縛リストを省略しないこと (空でも `()` が必要です)。


- 暗唱 (Recite): for は束縛リスト必須、:returns がなければ Unit。for* は逐次

**この節の確認 (Review)**

1. (map と filter で戻り値の型はどう決まるか 対象コレクションの Functor/要素型から推論される (項目17, 18))

<details>
<summary>答え</summary>

1. (rec が末尾再帰として効く条件は何か 自己呼び出しを末尾位置に置き、蓄積変数で回す (項目22))

</details>
---

## データ構造 (25-32)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - List と Seq ([...] リテラル) の違いは何か
> - Optional と Result の型パラメータの順序は
> - Tuple3 の要素はどう取り出すか


### 25. `List`: `Nil` / `Cons` と `make-list`、Seq リテラル `[…]`

- 説明: リストは `Nil` (空) と `Cons` (先頭と残り) の代数的データ型です。List を作るときは `make-list` マクロを使います。要素の型はそろっていなければなりません。一方 `[1 2 3]` のような角括弧リテラルは `Seq` (別のコレクション型) を表し、表示は `#<SEQ [1 2 3]>` になります。用途で使い分けます (公式ガイドの例は多くが Seq リテラルです)。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define nums (make-list 1 2 3))   ; List Integer
    (define empty-list Nil)
    (define seq-nums [1 2 3]))        ; Seq 相当のリテラル
  ;; nums は List Integer (1 2 3)、seq-nums は Seq
  ```

- Common Lisp 対比コード:

```lisp
(defparameter nums '(1 2 3))
(defparameter seq-nums #(1 2 3)) ; CLのベクタは Seq 寄り
```

- CL対比: CL のリストは混合型が普通ですが、Coalton の `List :a` は単一の要素型しか持ちません。Seq は CL のベクタ/シーケンス寄りの型です。
- 実行結果: `(nums)` の型は `List Integer` です。
- 間違いやすい点: `(make-list 1 "a")` のように型を混ぜること。型エラーになります。`[1 2 3]` と `make-list` の戻り型が違う (Seq と List) ことを混同しないこと。


- 暗唱 (Recite): List は Nil/Cons と make-list、[...] は Seq
### 26. `Tuple` と `fst` / `snd`

- 説明: 異なる型の組は `Tuple` (2要素) から `Tuple8` までです。取り出しは `fst` / `snd` を使います。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define p (Tuple 1 "one"))
    (define p1 (fst p)))
  ;; p1 => 1
  ```

- Common Lisp 対比コード:

```lisp
(defparameter p (cons 1 "one"))
(car p) ; => 1
```

- CL対比: CL の複数値 (`values`) とは別で、1つの値として扱えます。
- 実行結果: `p1` は `1` です。REPL では `#.(TUPLE 1 "one")` と表示されます。
- 間違いやすい点: `Tuple3` など要素数違いのコンストラクタを取り違えること。


- 暗唱 (Recite): Tuple は2要素、3要素は Tuple3 でパターン分解する
### 27. `Optional`: `Some` / `None` (Option と呼ばない)

- 説明: 値があるかないかは `Optional :a` です。コンストラクタは `Some` と `None`。他資料の `Option` は別名として読んでください。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare head-or ((List Integer) -> Integer))
    (define (head-or xs)
      (match xs
        ((Cons x _) x)
        ((Nil) 0))))
  ;; (head-or Nil) => 0、要素があれば先頭
  ```

- Common Lisp 対比コード:

```lisp
(defun head-or (xs)
  (if xs (car xs) 0))
```

- CL対比: CL の `nil` による欠損表現の代わりに、存在を型で表します。
- 実行結果: 空リストでは `0`、先頭があればその値が返ります (`cs-head-or` で確認済み)。
- 間違いやすい点: 型名を `Option` と書くこと。現行は `Optional` です。


- 暗唱 (Recite): 存在は Optional の Some/None、型名は Optional
### 28. `Result`: `Ok` / `Err`

- 説明: 成功と失敗を型で持ちます。型パラメータの順序は `(Result エラー型 成功値型)` です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare result-demo (Boolean -> (Result String Integer)))
    (define (result-demo success)
      (if success (Ok 42) (Err "ng"))))
  ;; (result-demo True) => (Ok 42)、False では (Err "ng")
  ```

- Common Lisp 対比コード:

```lisp
(defun result-demo (ok)
  (if ok (values 42) (error "ng"))) ; CLでは条件システムで失敗を表す
```

- CL対比: CL の条件システム (`error` / `handler-case`) の代わりに、失敗を値として返します。
- 実行結果: `(result-demo True)` は `Ok 42`、`False` では `Err "ng"` です。
- 間違いやすい点: パラメータ順を取り違えること。`(Result String Integer)` は「エラーが String、成功が Integer」です。


- 暗唱 (Recite): Result は (Result エラー型 成功値型) の順
### 29. `define-type` で代数的データ型を定義する

- 説明: 新しい型はコンストラクタの列で定義します。パラメータ付き型は `(Tree :a)` のように書きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define-type (Tree :a)
      (Leaf :a)
      (Branch (Tree :a) (Tree :a))))
  ;; (Branch (Leaf 1) (Leaf 2)) : (Tree Integer)
  ```

- Common Lisp 対比コード:

```lisp
;; 複数コンストラクタの直和型は CL にない
(defstruct tree-leaf value)
```

- CL対比: CL の `defstruct` / CLOS クラスに相当しますが、複数コンストラクタの直和型を持てます。
- 実行結果: `(Branch (Leaf 1) (Leaf 2))` のような値が作れます。
- 間違いやすい点: 型パラメータを括弧なしで書くこと。`(Tree :a)` とします。


- 暗唱 (Recite): define-type は直和型。パラメータ付き型は (Tree :a)
### 30. `define-struct` とフィールドアクセス `.x`

- 説明: 単一コンストラクタの型は構造体として定義し、ドット記法でフィールドを読みます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define-struct Point
      (x Integer)
      (y Integer))
    (define (point-sum p) (+ (.x p) (.y p))))
  ;; (point-sum (Point 1 2)) => 3
  ```

- Common Lisp 対比コード:

```lisp
(defstruct point x y)
(defun point-sum (p) (+ (point-x p) (point-y p)))
(point-sum (make-point :x 1 :y 2)) ; => 3
```

- CL対比: CL `defstruct` のスロットアクセスに相当しますが、`.x` 自体が関数値として渡せます (`(map .x points)`)。
- 実行結果: `(point-sum (Point 1 2))` は `3` です (`cs-point-sum` で確認済み)。
- 間違いやすい点: アクセサを CL 風の関数名で呼ぶこと。Coalton では `.x` です。


- 暗唱 (Recite): 構造体は define-struct、読み取りは .field
### 31. `Vector` (`coalton/vector`)

- 説明: ランダムアクセスしたいときは `Vector` を使います。パッケージのローカルニックネームを付けると `vec:` と短く書けます。
- Coalton:

  ```lisp
  ;; パッケージ定義で (:local-nicknames (#:vec #:coalton/vector)) が必要
  (coalton-toplevel
    ;; コレクションビルダに the で具象型 (Vector Integer) を制約する (公式ガイド)
    (define v (the (Vector Integer) [1 2 3]))
    ;; 空の可変ベクタから始める場合は vec:new を使う
    (define w (vec:new)))
  ;; v は Vector (1 2 3)、w は空の可変ベクタ
  ```

- Common Lisp 対比コード:

```lisp
(defparameter v (vector 1 2 3))
(defparameter w (make-array 0 :adjustable t))
```

- CL対比: CL の配列に相当しますが、境界外アクセスは `Optional` で返る API があります。`vec:push!` / `vec:pop!` で末尾操作ができます。
- 実行結果: `v` は要素数3のベクタです。文脈で型が決まらない場合は `(the (Vector Integer) [...])` のように制約します (既定では Seq になります、項目17・25)。
- 間違いやすい点: ニックネームなしで `vec:` と書くこと。定義側にローカルニックネームが必要です。また `[1 2 3]` だけでは Seq になるため、Vector が欲しい場合は `the` で制約すること。


- 暗唱 (Recite): Vector が欲しいときは the で (Vector T) に制約する
### 32. 複数値 `values` とその受け取り

- 説明: 関数は `values` で複数値を直接返せます。これは `Tuple` (単一の値) とは別物です。受け取りはフラット形 `(let (values a b) = expr)` です (公式ガイド "Fixed-arity functions" の例)。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare sum-and-product (Integer * Integer -> Integer * Integer))
    (define (sum-and-product x y)
      (values (+ x y) (* x y))))

  ;; (coalton (progn (let (values s p) = (sum-and-product 3 4)) (+ s p)))
  ;; => 19
  ```

- Common Lisp 対比コード:

```lisp
(defun sum-and-product (x y) (values (+ x y) (* x y)))
(multiple-value-bind (s p) (sum-and-product 3 4) (+ s p)) ; => 19
```

- CL対比: CL の `multiple-value-bind` に相当しますが、型に複数値の形が現れます。`Tuple` で包むと単一値になり、扱いが変わります。
- 実行結果: 上の受け取りは `19` です。
- 間違いやすい点: 複数値と `Tuple` を混同すること。返す側の型 `(Integer * Integer -> Integer * Integer)` が複数値であることを示します。


- 暗唱 (Recite): values は複数値、Tuple は単一値

**この節の確認 (Review)**

1. (List と Seq ([...] リテラル) の違いは
    List は make-list、[...] は既定で Seq。具象型が要る場合は the で制約する (項目17, 25, 31))

<details>
<summary>答え</summary>

1. ((Result String Integer) の意味は エラーが String、成功が Integer (項目28))

</details>
---

## パターンマッチ (33-38)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - 値を持たないコンストラクタを括弧で包むのはなぜか
> - パターンの順序が意味を持つのはなぜか
> - 引数パターンが使えるのはどのような型か


### 33. `match` の基本形と網羅性

- 説明: `match` は上から順にパターンを試し、最初に合った枝を実行します。コンストラクタの取り漏れはコンパイラが警告します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare signal-name (CsSignal -> String))
    (define (signal-name s)
      (match s
        ((Red) "red")
        ((Green) "green")
        ((Blue) "blue"))))
  ;; (signal-name Green) => "green" 相当
  ```

- Common Lisp 対比コード:

```lisp
(defun signal-name (s)
  (case s (red "red") (green "green") (blue "blue")))
(signal-name 'green) ; => "green"
```

- CL対比: CL `ecase` / `typecase` に相当しますが、網羅性まで検査されます。
- 実行結果: 対応する文字列が返ります (`cs-signal-name` で確認済み)。
- 間違いやすい点: 枝を取り漏らすこと。警告をエラーとして扱う習慣をつけます。


- 暗唱 (Recite): match は網羅性を検査される
### 34. 値を持たないコンストラクタは必ず括弧で包む 【旧資料との区別】

- 説明: `None` や `Nil`、列挙コンストラクタのパターンは `((None) ...)` のように括弧で包みます。裸の `None` は変数パターンとして「何にでも合う」ため、意図せず全てを奪います。
- Coalton:

  ```lisp
  ;; 正しい
  (match opt
    ((Some x) x)
    ((None) 0))
  ;; 誤り: (None 0) と書くと None という変数パターンになる
  ;; Some なら中の値、None なら 0
  ```

- Common Lisp 対比コード:

```lisp
(defun f (opt) (if opt (car opt) 0)) ; CLではリスト構造で代用する例
```

- CL対比: CL のパターンマッチ的マクロには存在しない落とし穴です。
- 実行結果: 誤った形でもコンパイルが通ることがあるため、特に注意が必要です。
- 間違いやすい点: 括弧の付け忘れ。コンストラクタは常に括弧付き、変数は括弧なし、と覚えます。


- 暗唱 (Recite): nullary コンストラクタは必ず括弧で包む
### 35. リテラルパターンと `_` ワイルドカード

- 説明: 数値・文字列リテラルはその値にだけ合い、`_` は何にでも合って束縛しません。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare is-five-or-seven (Integer -> Boolean))
    (define (is-five-or-seven x)
      (match x
        (5 True)
        (7 True)
        (_ False))))
  ;; (is-five-or-seven 5) => True
  ```

- Common Lisp 対比コード:

```lisp
(defun is-5-or-7 (x) (if (member x '(5 7)) t nil))
(is-5-or-7 5) ; => T
```

- CL対比: CL `case` の定数パターンに相当します。
- 実行結果: `5` と `7` でだけ `True` になります。
- 間違いやすい点: `_` のあとに枝を置くこと。到達不明の枝は警告され、意図が壊れます。


- 暗唱 (Recite): リテラルパターンと _ ワイルドカード
### 36. 入れ子パターンとエイリアスパターン `= pattern`

- 説明: パターンは入れ子にでき、`( = name pattern)` で部分にも名前を付けられます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare flatten-opt ((Optional (Optional :a)) -> (Optional :a)))
    (define (flatten-opt x)
      (match x
        ((Some (Some v)) (Some v))
        (_ None))))
  ;; (flatten-opt (Some (Some 1))) => (Some 1)
  ```

- Common Lisp 対比コード:

```lisp
(defun flatten-opt (x) (and x (car x))) ; CLではリスト構造で代用する例
```

- CL対比: CL `destructuring-bind` に相当する分解を条件付きで書けます。
- 実行結果: `Some (Some 1)` は `Some 1` になり、それ以外は `None` です。
- 間違いやすい点: エイリアスの位置を取り違えること (`(= name pattern)` が部分パターンの位置に来ます)。


- 暗唱 (Recite): 入れ子パターンと (= name pattern) のエイリアス
### 37. 関数引数のパターン (分解して受け取る)

- 説明: 引数位置でもパターンマッチできます。単一コンストラクタ型では特に簡潔です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare first ((Tuple :a :b) -> :a))
    (define (first (Tuple a _)) a))
  ;; (first (Tuple 1 "x")) => 1
  ```

- Common Lisp 対比コード:

```lisp
(defun first-pair (pair) (car pair))
(first-pair (cons 1 "x")) ; => 1
```

- CL対比: CL の `destructuring-bind` を引数宣言の中で行う形です。
- 実行結果: `(first (Tuple 1 "x"))` は `1` です (`cs-first` で確認済み)。
- 間違いやすい点: 網羅できないパターンを引数に置くこと。分解できない型では `match` を使います。


- 暗唱 (Recite): 引数パターンは単一コンストラクタ型で使える
### 38. パターンの順序と到達不能な枝

- 説明: 先の広いパターンが後の狭いパターンを奪います。順序は意味の一部です。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare describe-top ((List (Optional Integer)) -> String))
    (define (describe-top xs)
      (match xs
        ((Cons (Some 0) _) "starts with Some 0")
        ((Cons (Some _) _) "starts with Some")
        ((Cons (None) _) "starts with None")
        ((Nil) "empty"))))
  ;; 空なら "empty"、先頭が Some なら "starts with Some"
  ```

- Common Lisp 対比コード:

```lisp
(defun describe-top (xs)
  (cond ((null xs) "empty")
        ((car xs) "starts with Some")
        (t "starts with None")))
```

- CL対比: CL `cond` の節順序と同じ考え方ですが、到達可能性も検査対象になります。
- 実行結果: 狭いパターンを先に書いた順に判定されます。
- 間違いやすい点: `((Cons x _) ...)` を先に書くこと。後の枝が死にます。


- 暗唱 (Recite): パターンの順序が意味の一部。狭いパターンを先に書く

**この節の確認 (Review)**

1. (((None) 0) と (None 0) の意味の違いは
    前者はコンストラクタ None へのマッチ、後者は変数 None への束縛パターンで何にでも合う (項目34))

<details>
<summary>答え</summary>

1. (狭いパターンを _ の後ろに置くと何が起きるか 広いパターンに奪われ到達不能になる。狭い方を先に書く (項目38))

</details>
---

## 型クラス (39-43)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - == と /= は CL の eql や /= とどう違うか
> - derive できるクラスと手書きが要る場合の違いは
> - 制約付き関数を CL から呼ぶとき何に注意するか


### 39. `Num` と数値演算子

- 説明: `+` `-` `*` は `Num` クラスのメソッドで、引数は2つだけです。制約のない数値型には使えません。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare inc (Num :a => :a -> :a))
    (define (inc x) (+ x 1)))
  ;; (inc 1) => 2
  ```

- Common Lisp 対比コード:

```lisp
(defun inc (x) (+ x 1))
(inc 1) ; => 2
```

- CL対比: CL の `+` は任意引数ですが、Coalton の `+` は固定アリティの2引数演算子です。部分適用は自動では行われません。
- 実行結果: `(inc 1)` は `2`、浮動小数でも使えます。
- 間違いやすい点: `(+ a b c)` と3つ書くこと。`(+ (+ a b) c)` とします。


- 暗唱 (Recite): + - * は2引数の Num メソッド
### 40. `Eq` と `==` / `/=`

- 説明: 等価比較は `==`、不等は `/=` です。CL の `/=` (数値の相異) とは意味が違います。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define both-same (== 42 42))
    (define not-same (/= "a" "b")))
  ;; both-same => True、not-same => True
  ```

- Common Lisp 対比コード:

```lisp
(equal 42 42) ; => T
(string/= "a" "b") ; => T (CL の /= は数値専用)
```

- CL対比: CL `eql` / `equal` の代わりに、型ごとに定義された `==` を使います。
- 実行結果: どちらも `True` です。
- 間違いやすい点: CL の `/=` の感覚で「数値だけ」と思うこと。Coalton では文字列にも使えます。


- 暗唱 (Recite): 等価は == と /=。型ごとに定義される
### 41. `Ord` と順序比較

- 説明: 順序付け可能な型は `<` `<=` `>` `>=` と `Ordering` (`LT` / `EQ` / `GT`) を持ちます。`max` / `min` も使えます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare max-demo (Integer -> Integer))
    (define (max-demo n) (max n 7)))
  ;; (max-demo 3) => 7
  ```

- Common Lisp 対比コード:

```lisp
(defun max-demo (n) (max n 7))
(max-demo 3) ; => 7
```

- CL対比: CL の `max` は数値専用ですが、Coalton の `max` は `Ord` な型全般に効きます。
- 実行結果: `(max-demo 3)` は `7` です (`cs-max-demo` で確認済み)。
- 間違いやすい点: 順序を持たない型で比較しようとすること。型エラーで止まります。


- 暗唱 (Recite): Ord で順序比較と max/min が型全般に効く
### 42. `Show` と `derive` による自動生成 【現行の属性記法】

- 説明: `Eq` `Ord` `Hash` `Default` `Show` は `(derive ...)` 属性で自動生成できます。`Default` は単一コンストラクタ型・構造体に限られます。属性は型定義の直前に置きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (derive Eq Ord Show)
    (repr :enum)
    (define-type Signal
      Red Green Blue))
  ;; (show-as-string Red) => "Red"
  ```

- Common Lisp 対比コード:

```lisp
(defun show-signal (s)
  (case s (red "Red") (green "Green") (blue "Blue")))
(show-signal 'red) ; => "Red"
```

- CL対比: CL の `print-object` 手書きに対して、派生で表示と等価性をまとめて得られます。
- 実行結果: `show-as-string Red` は `"Red"` になります (`cs-show-signal` で確認済み)。
- 間違いやすい点: `derive` を `define-type` の中に入れること。直前の属性として置きます。


- 暗唱 (Recite): derive は定義の直前。Eq Show Hash Default Ord が派生可能
### 43. `define-class` / `define-instance` 自作クラス

- 説明: 型クラスは `define-class` で定義し、インスタンスは `define-instance` で与えます。標準クラスの派生で足りなければ自作します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (define-class (Labelled :a)
      (label (:a -> String))))
  ;; 定義のみ (インスタンス側で使う)
  ```

- Common Lisp 対比コード:

```lisp
(defgeneric label (value))
(defmethod label ((value integer)) (write-to-string value))
```

- CL対比: CL のジェネリック関数 (`defgeneric`) に相当しますが、インスタンス選択は型で決まります。
- 実行結果: 自作クラスのメソッドは通常の関数と同じ名前空間で使えます。
- 間違いやすい点: 全メソッドを定義しないこと。現在の実装では原則として全メンバーが必要です。


- 暗唱 (Recite): クラスは define-class、インスタンスは define-instance

**この節の確認 (Review)**

1. ((+ a b c) が型エラーになる理由と正しい書き方は + は2引数のメソッドなので (+ (+ a b) c) と書く (項目39))

<details>
<summary>答え</summary>

1. (derive と手書き define-instance はいつ使い分けるか
    derive は構造的な自動生成。意味が要る場合は手書き (項目42, 43))

</details>
---

## REPL・開発 (44-47)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - coalton と coalton-toplevel の違いは何か
> - 短縮形 ƒx. が読めるのはいつか
> - パッケージで #:cl を :use してはいけないのはなぜか


### 44. `coalton` 式で REPL から式を評価する

- 説明: REPL では `(coalton expr ...)` と包んで式を評価します。`coalton` の中では暗黙の `progn` として1つ以上の式を評価できますが、新しいトップレベル定義は作れません (定義は項目45の `coalton-toplevel`)。
- Coalton:

  ```lisp
  ;; SLIME の REPL (coalton-user) で:
  (coalton (+ 1 2))
  ;; => 3
  (coalton (fst (Tuple 1 2)))
  ;; => 1
  ```

- Common Lisp 対比コード:

```lisp
(+ 1 2) ; => 3 (CL REPL でも同じ式を打つだけ)
```

- CL対比: CL REPL に式をそのまま打つ感覚に近いですが、前置きが必要です。定義済みの名前も `(coalton name)` で参照します。
- 実行結果: 結果は CL の値として返ります。
- 間違いやすい点: `(coalton ...)` なしで `(fst p)` などを打つこと。動作に依存せず、必ず包みます。


- 暗唱 (Recite): 式は coalton で包む。定義は coalton-toplevel
### 45. `coalton-toplevel` を SLIME で評価する

- 説明: 定義ブロックは `coalton-toplevel` ごと評価します。SLIME の `C-c C-c` ではブロックの一部だけを評価する手段がないため、ブロック全体を送ります。
- Coalton:

  ```lisp
  (in-package #:coalton-user)
  (coalton-toplevel
    (define greeting "hello"))
  ;; greeting => "hello"
  ```

- Common Lisp 対比コード:

```lisp
(defparameter greeting "hello")
greeting ; => "hello"
```

- CL対比: CL のフォーム単位評価と違い、Coalton ではブロックが翻訳単位です。
- 実行結果: ブロック内の定義がまとめて環境に入ります。
- 間違いやすい点: 1行ずつ送って相互参照を壊すこと。ブロックで送ります。


- 暗唱 (Recite): 定義ブロックは coalton-toplevel ごと評価する
### 46. `type-of` / `kind-of` で型を確認する (デバッグの入り口)

- 説明: REPL では式や名前の推論された型と種 (kind) を確認できます。公式ガイドの形は `(coalton (type-of fun))` です。Coalton は通常の Lisp コードとしてデバッグします (読みやすいスタックトレースやプロファイラがそのまま使えます)。加えて、型検査と生成コードを見る専用ツールがあります (公式 [debugging.md](https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/debugging.md) 参照。次節47の後の小節にもまとめます)。
- Coalton:

  ```lisp
  ;; COALTON-USER> (coalton (type-of fun))
  ;; STRING → OPTIONAL INTEGER
  ;; COALTON-USER> (kind-of 'Result)
  ;; * -> (* -> *)
  ;; 生成されたコードを確認したいときは coalton-toplevel の代わりに:
  ;; (pprint-coalton-codegen (define (add2 x) (+ x 2)))
  ;; 型表示のみ (値ではない)
  ```

- Common Lisp 対比コード:

```lisp
(type-of 1) ; => INTEGER (CL の型表示で、Coalton の型ではない)
```

- CL対比: CL `describe` の型情報版です。推論結果の確認に使います。表示の矢印は Unicode の `→` になることがあります。生成コードの確認は `pprint-coalton-codegen` (および `-ast` / `-types` 版) が公式の入口です。
- 実行結果: 型変数の表記は現行の `:A` 形式で表示されます。エイリアスを含む表示は `set-type-printing-mode` で `:types` / `:aliases` / `:types-and-aliases` を切り替えられます。
- 間違いやすい点: 変数名の引用を忘れること (`'map`)。式として型を見たい場合は `(coalton (type-of fun))` と包みます。また型エラーは生成コードを見ても直りません。まず `type-of` で推論結果を確認し、必要なら `the` で固定します (項目9)。


- 暗唱 (Recite): 型は (coalton (type-of ...))、生成コードは pprint-coalton-codegen
### 47. パッケージ定義: `coalton` と `coalton-prelude`、CL を `:use` しない

- 説明: Coalton コードのパッケージは `#:coalton` と `#:coalton-prelude` を `:use` します。`#:cl` は使いません。ライブラリはローカルニックネームで短縮します。
- Coalton:

  ```lisp
  (defpackage #:my-package
    (:use #:coalton #:coalton-prelude)
    (:local-nicknames (#:str #:coalton/string)
                      (#:vec #:coalton/vector)))
  (in-package #:my-package)
  (named-readtables:in-readtable coalton:coalton)
  ;; 定義のみ
  ```

- Common Lisp 対比コード:

```lisp
(defpackage #:my-package
  (:use #:cl)) ; Coalton では #:coalton と #:coalton-prelude を使う
```

- CL対比: CL パッケージとほぼ同じですが、前提パッケージが違います。CL 記号は `cl:` で修飾します。
- 実行結果: `str:substring?` のようにライブラリ関数が呼べます。
- 間違いやすい点: `#:cl` を `:use` すること。名前衝突と型検査の混乱の原因になります。

#### デバッグ (公式 debugging.md からの取り込み)

Coalton は通常の Lisp コードとしてデバッグします。スタックトレースが読みやすく、プロファイラなど CL の道具がそのまま使えます。その上で、公式 debugging.md が挙げる検査ツールは次の2系統です。

| 系統 | ツール | 用途 |
|---|---|---|
| Coalton 式の中 | `type-of`、`kind-of` | 推論された型・種を確認する (項目46) |
| CL REPL / 環境検査 | `describe-type-of`、`describe-type-alias` | 定義名やエイリアスの型を表示する |
| 生成コード | `pprint-coalton-codegen`、`coalton-codegen`、`pprint-coalton-codegen-ast` / `-types` | `coalton-toplevel` の代わりに置換すると、実際に生成される CL コードを確認できる |
| 特殊化 | `print-specializations` | `specialize` (公式ガイド Advanced) の適用状況を確認する |
| 表示設定 | `set-type-printing-mode` | 型表示を `:types` / `:aliases` / `:types-and-aliases` に切り替える |

実践手順: (1) エラーが出たら対象の式を `(coalton (type-of ...))` で確認する。(2) 推論が意図と違う場合は `the` (項目9) か `declare` (項目4) で固定する。(3) 実行時表現や特殊化が疑わしい場合は `pprint-coalton-codegen` で生成コードを見て、`print-specializations` で特殊化を確認する。


- 暗唱 (Recite): パッケージは coalton と coalton-prelude を use し、cl は使わない

**この節の確認 (Review)**

1. (coalton と coalton-toplevel の違いは
    coalton は式評価 (定義不可)、coalton-toplevel は定義専用 (項目44, 45))

<details>
<summary>答え</summary>

1. (短縮形 ƒx. が読めるのはいつか Coalton のリードテーブルが有効なときだけ。無効だとシンボル ƑX. として読まれる (項目5))

</details>
---

## Lisp連携 (48-50)

> この節の問い (Question) ― 読み始める前に自分で答えてみてください
> - lisp が型検査を迂回する範囲はどこまでか
> - repr の :enum / :transparent / :native の違いは何か
> - CL から Coalton 関数を呼ぶとき内部表現に依存してはいけないのはなぜか


### 48. `lisp` 埋め込みで CL コードを呼ぶ

- 説明: `(lisp (-> T) (binders) body...)` で CL コードを埋め込めます。内部は型検査されません。小さな境界関数に限定し、戻り値の型は宣言で固定します。
- Coalton:

  ```lisp
  (coalton-toplevel
    (declare bit-length (Integer -> UFix))
    (define (bit-length n)
      (lisp (-> UFix) (n)
        (cl:integer-length n))))
  ;; (bit-length 9) => 4
  ```

- Common Lisp 対比コード:

```lisp
(integer-length 9) ; => 4 (CL 関数を直接呼ぶ)
```

- CL対比: FFI のような逃げ道です。型の保証は宣言した戻り型への信頼に寄ります。
- 実行結果: `(bit-length 9)` は `4` です (`cs-bit-length` で確認済み)。
- 間違いやすい点: 変換や検証まで `lisp` 内に押し込むこと。変換は Coalton 側に集め、小さな呼び出しだけを残します。


- 暗唱 (Recite): lisp は型検査を迂回する。小さな境界に限定する
### 49. `repr` 属性: `:enum` / `:transparent` / `:native` 【現行の属性記法】

- 説明: 型の実行時表現を指定します。列挙は `:enum`、新型ラッパーは `:transparent`、外部 CL 型の包みは `:native` です。属性は定義の直前に置きます。
- Coalton:

  ```lisp
  (coalton-toplevel
    (repr :enum)
    (define-type Mode
      Development Release))
  ;; 定義のみ (Development / Release)
  ```

- Common Lisp 対比コード:

```lisp
(deftype mode () '(member development release))
(defparameter current-mode 'development)
```

- CL対比: CL の表現指定に相当し、`:enum` はシンボル値として表され割当てがありません。
- 実行結果: 列挙の `match` は CL の `case` 的なジャンプ表になります。
- 間違いやすい点: `repr` を定義の中に入れること。直前の属性として置きます (項目42と同形)。


- 暗唱 (Recite): repr は定義の直前の属性。:enum :transparent :native
### 50. CL から Coalton を呼ぶ、境界の作り方

- 説明: 同一プロセス内では公開関数を直接呼びます (JSON は挟みません)。関数値として受け取った Coalton 関数を呼びたい場合は `coalton:call-coalton-function` などの公開 API を使います。内部表現に依存せず、公開コンストラクタとアクセサで境界を作ります。
- Coalton:

  ```lisp
  ;; CL 側から:
  ;; (my-package:cs-add2 3)  ; => 5
  ;; 関数値を CL から呼びたいとき:
  ;; (coalton:call-coalton-function f arg)
  ;; (my-package:cs-add2 3) => 5
  ```

- Common Lisp 対比コード:

```lisp
(my-package:cs-add2 3) ; => 5 (Coalton の公開関数を CL から直接呼ぶ)
```

- CL対比: FFI のような別プロセス境界ではなく、同一イメージ内の関数呼び出しです。
- 実行結果: 具体型に確定した公開関数は CL から通常の関数として呼べます。一方、型クラス制約を持つ多相関数は辞書引数などの呼び出し規約を伴うため、CL 向けには具体型のラッパー関数を用意するのが安全です。`tests/run.lisp` はそのラッパー経由で確認します。
- 間違いやすい点: Coalton の内部表現 (構造体のスロット名など) に依存すること。公開 API で止めます。


- 暗唱 (Recite): CL からは公開関数を直接呼ぶ。内部表現に依存しない

**この節の確認 (Review)**

1. (lisp が型検査を迂回する範囲はどこまでか 本体は Coalton の型検査対象外。戻り型を明記し、小さな境界に限定する (SBCL では通常、戻り型の実行時検査も行われる) (項目48))

<details>
<summary>答え</summary>

1. (repr の :enum / :transparent / :native の違いは
    :enum はシンボル値の列挙、:transparent はラッパーなし、:native は外部 CL 型への対応 (項目49))

</details>
---

## 巻末総復習 (Review)

穴埋めと誤り指摘で確認します。各問は本文の該当項目に戻って答え合わせしてください。

1. 次の誤りを直してください: (None 0)
2. 次の誤りを直してください: (+ a b c)
3. 相互再帰する局所関数の束縛には、ブロック let とフラット let のどちらを使うか
4. (the Fraction n) (ただし n は Integer) が失敗する理由と、正しい書き方を答えてください
5. (Unit -> Integer) の零引数関数を、正しい形に直してください
6. Option と書いた箇所を、正しい型名に直してください
7. lambda と書いた無名関数を、正しい形に直してください
8. vec: が未定義になる原因と直し方を答えてください
9. (coalton-toplevel (+ 1 2)) を、正しい形に直してください
10. (make-list 1 "a") が型エラーになる理由を答えてください

<details>
<summary>答え</summary>

1. ((None) 0) ― 値を持たないコンストラクタは括弧で包む (項目34)
2. (+ (+ a b) c) ― + は2引数 (項目39)
3. ブロック let (項目6)
4. the は変換ではなく制約のため失敗する。(fromInt n) と変換する (項目9, 10)
5. (Void -> Integer) と (fn () ...) (項目13)
6. Optional (項目27)
7. (fn (x) ...) (項目5)
8. coalton/vector のローカルニックネームが未定義 (項目31, 47)
9. (coalton (+ 1 2)) (項目1, 44)
10. リストの要素型がそろっていない (項目25)

</details>

再訪チェックリスト (間隔反復):

- [ ] 1週間後に再訪する: 項目3, 13, 22-24
- [ ] 1週間後に再訪する: 項目29-38 (代数的データ型とパターン)
- [ ] 1週間後に再訪する: 項目42-43, 48-50
- [ ] examples/cheatsheet.ct に1つ例を追記し、tests/run.lisp で確かめる

## 付録: 公式 Language Guide からの取り込み要点

本書は公式 [Coalton language guide](https://github.com/coalton-lang/coalton/blob/main/docs/manual/site/topics/language-guide.md) (main) を正として項目3・5・13・14・15・17・25・32・44・46を合わせています。ガイド全体の章立てと本書の対応は次のとおりです。主な取り込み点は、自動カリー化がないこと (固定引数・手動カリー化)、零引数関数は `(Void -> T)` と `(fn () ...)`、スコープ内型変数としての `forall`、キーワード引数の型の書き方、コレクションビルダ `[…]` は既定で `Seq` になること (具象型が欲しい場合は `(the (List Integer) [1 2 3])` のように制約)、`for` / `for*` の束縛リスト必須と `:returns` / `:while` / `break` / ラベル付き `break`、実験的な `coalton/experimental/loops` は原則使わないこと、`need` による早期終了 (Rust の `?` 相当)、値制限 (可変コンテナを割り当てるトップレベル値は具象型を宣言するか関数定義にする)、複数値 `values` と `Tuple` の区別、です。

| 公式ガイドの主な章 | 本書の項目 |
|---|---|
| Program structure and the REPL | 1, 44, 45, 47 |
| Variables, functions, and static types (`declare`/`forall`/`the`) | 2, 3, 4, 9, 14, 15 |
| Fixed-arity / nullary / keyword arguments | 3, 13, 15 |
| Pipelining and ignore parameters | 21, 14 |
| Data types, structs, pattern matching | 26-30, 33-38 |
| Type aliases, let/let*, progn shorthand | 6, 7, 16, 32 |
| if/cond/when/return/need | 8, 23 |
| Collections, Seq/HashMap, List, Cell/Vector | 17-19, 25, 31 |
| rec, for/for*, break/continue (loops は実験的として言及) | 22, 24 |
| Type classes, instances, derive, Into/TryInto | 39-43, 16 |
| Numbers and division | 9, 10, 39 |
| do notation and monads | 23 |
| Lisp interop (lisp, repr, 公開API) | 48-50 |
