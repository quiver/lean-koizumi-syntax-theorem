# lean-koizumi-syntax-theorem

Zennの記事「[小泉構文は論理的に正しいのか?Lean 4で証明してみた](https://zenn.dev/quiver/articles/178e139356907b)」のサンプルコードです。

> 今のままではいけないと思います。<br>
> だからこそ日本は今のままではいけないと思っている。

「だからこそ」の前後を同じ命題 `P` とみなすと、この推論は「`P` ならば `P`」と書けます。では、結論だけを「犬はワンと吠えます」に変えても、同じ証明が通用するでしょうか。

記事では、2つの例をLean 4で検証し、結論が真であることと、前提から結論を導けることの違いを解説しています。続いて、Leanが組み立てた証明を `#print` で表示し、犬の例でなぜプログラムの型エラーが出るのかを、カリー・ハワードの対応から説明します。

## 実行方法

[Leanのインストール手順](https://lean-lang.org/install/)に従って `elan` を導入し、リポジトリのルートで次のコマンドを1つずつ実行します。Leanのバージョンは [`lean-toolchain`](lean-toolchain) で4.37.1に指定しています。

**2番目の例だけは、`Type mismatch` と表示されれば想定どおりです。** そのまま3番目に進んでください。

| コマンド | 確認すること |
| --- | --- |
| [`lean src/01_koizumi.lean`](src/01_koizumi.lean) | `intro` と `exact` で `P → P` を証明する。成功すると何も表示されない |
| [`lean src/02_dog.lean`](src/02_dog.lean) | 結論を `Q` に変えると、`P` の証明をそのまま使う行で型エラーが出る |
| [`lean src/03_function.lean`](src/03_function.lean) | `#print` で最初の証明を表示すると、`fun P h => h` という関数が現れる |
| [`lean src/04_function.lean`](src/04_function.lean) | 証明を `fun h => h` と直接書いても、同じ関数が表示される |
| [`lean src/05_id.lean`](src/05_id.lean) | Leanの標準関数 `id` でも `P → P` を証明できる |

## 参考書籍

萩谷昌己・西崎真也『[論理と計算のしくみ 新装版](https://www.iwanami.co.jp/book/b10155808.html)』岩波書店、2026年、5.3節「型付きλ計算」(p.233)。

同書で紹介されている恒等関数の多相型と、Leanが表示した定理を並べてみます。

| 出典 | 式 |
| --- | --- |
| 『論理と計算のしくみ 新装版』p.233 | `∀α. α → α` |
| `#print koizumi` | `∀ (P : Prop), P → P` |

上の式の `α` は型を、下の式の `P` は命題を表します。

## ライセンス

[MIT](LICENSE)
