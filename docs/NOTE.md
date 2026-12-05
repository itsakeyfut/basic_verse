# Verse とは

> Verse は、ビデオゲームやシミュレーションを念頭に設計されたプログラミング言語です。
> ゲーム固有のニーズに非常に適しています。

UEFN 専用の言語だったが、 UE6 から主要言語として採用される。
直近はゲーム開発に専念するけど、ゆくゆくは Verse を覚えないといけないので、息抜きに書いてみる。


---

> 可変 (mutable) とは、変わることが可能であることを意味します。 英語では、突然変異によって DNA コードが変化した「ミュータント (mutant)」と同じ語源です。

> 不変 (immutable) とは、変わることができないことを意味します。 地震や高波、爆発や浸食のことを考えなければ、ビーチ沿いの崖は「不変」であると言えます。

Verse にも可変と不変が登場するが、Rust の可変と不変というよりは一般的なプログラミング言語の変数と定数みたい。

変数には `var` を付けて、定数には付けない。const を付けない。
変数名は大文字から始める。アンダースコアは使わないキャメルケースを使う。

## 命名規則

> Verse での名前の付け方にはルールがあります。変数や定数を作成する場合、次の命名規則に留意してください。
> ・可能な限り、変数 (およびその他の式) の名前は それらの動作を表すもの にする。
> ・グッド プラクティスとして、コードを読みやすくするために変数の名前に一貫性を持たせる。こうすることで、他のデベロッパーがコードを理解しやすくなるだけでなく、自分でも覚えやすくなります。
> ・識別子の最初の文字は、文字またはアンダースコア (_) のいずれかにする。
> ・最初の文字の後には、文字、数字、またはアンダースコアを使用する。 名前には複数のアンダースコアを使用でき、それらを連続して使用することもできます。
> ・変数または定数の識別子にスペースを含めることはできない。
> ・Verse は大文字小文字を区別する。大文字と小文字を統一することが重要です。 統一されていないと、コードにエラーが発生する原因となります。

Verse のコードスタイルガイドは後ほど読む
[Verse コードのスタイルガイド](https://dev.epicgames.com/documentation/fortnite/verse-code-style-guide-in-unreal-editor-for-fortnite?lang=ja)

## 変数の宣言

> 変数または定数は、それぞれ 識別子 (名前)、格納できる値の 型、そして 値 自体の 3 つの基本的要素で構成されています。

```verse
var name : type = value
```

### 初期化

> `: =` 演算子を使用することで、値を定数または変数に初期化できます。

#### 変数の場合

```verse
var Coins : int = 500
```

#### 定数の場合

```verse
CoinsPerMousetrap : int = 100
```

### 値を変数に割り当てる

```verse
set Coins = Coins - CoinsPerMousetrap
```

`set` は Verse に組み込まれたキーワード。
変数の値を変更する際に明示的に書いて使用できる。

## コードコメント

Verse にはコメントの書き方がいくつかあるみたい。

### 単一行のコメント

```verse
1+2 # Hello
```

### インラインのブロックコメント

```verse
`<# inline comment #>+2
```

### 複数行のブロックコメント

```verse
DoThis()
<# And they
can run multiple
long lines #>
DoThat()
```

### ネスティングされたブロックコメント

```verse
<# Block comments nest <# like this #> #>
```

### インデントされたコメント

```verse
<#>
    Here is a long
    description spanning
    multiple lines.
DoThis() # This expression is
not part of the indented
comment
```

## 条件式

```verse
var Tired : logic = false
var SchoolTomorrow : logic = true
```

bool 型ではなく logic 型ってこと？

```verse
if (Tired? or SchoolTomorrow?):
    set WhatToWatch = "your eyelids"
else if (FriendsAvailable?):
    set WhatToWatch = "a movie with your friends"
else:
    set WhatToWatch = "cartoons"
```

Python のような C のような。logic 型の評価は `?` を末尾に付ける？

