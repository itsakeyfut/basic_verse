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

## 関数

> 関数 は基本的には、名前が付けられた 一連の式 です。

> プログラムでは、関数をその名前で 呼び出す ことによってその関数を使用します。 この呼び出しによって関数が 起動 (アクティブ化) されます。 これが 関数呼び出し です。

```verse
name() : type =
    codeblock
```

ちょっと Python っぽい何か

> GetRandomInt(1, 10) 式を使って 1 ～ 10 のランダムな数値を生成するように式が設定されています。

Verse の組み込み関数。

例えば以下の様にネズミ捕り器の値段をランダムに変更できる。

```verse
using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /Verse.org/Random }

OnBegin<override>()<suspends> : void =
    # Initialize Coins to 500. Because it is a var, you can change it later.
    var Coins : int = 500

    # Initialize CoinsPerMousetrap with a random integer between 1 and 100
    CoinsPerMousetrap : int = GetRandomInt(1, 100)

    # Print the current value of Coins (500) to the log.
    Print("Coins starts at {Coins}.")

    # Decrese Coins by CoinsPerMousetrap, and print the new value to the log.
    set Coins = Coins - CoinsPerMousetrap
    Print("After buying one mousetrap, Coins is {Coins}.")
```

## メソッド

> 型にはその型に属する処理があるのと同じように、その型に属する関数もあります。 そのような関数は メソッド と呼ばれ、特別な方法で呼び出す必要があります。

```verse
Cat.Pounce()
```

## クラス

> クラスは、同じような動作とプロパティを持つ要素の作成に使用できるテンプレートです。 クラスは 複合 型です。つまり、他の型のデータのバンドルで構成されます。

> クラスを定義する場合に、そのクラスのデータを任意の サブクラス に 継承 させることができます。

Epic Games 公式の Verse のレッスンにはクラスの記法を教えてくれなかった。

## 関数シグネチャ

> 関数シグネチャでは、関数の一意の 識別子 を使用し、必要とする入力を記述する パラメータ、そして結果、つまり出力の 戻り値の型 も使用します。

```verse
ここまでが関数シグネチャ
__________________________________
BuyMousetraps(HowMany : int) : int = codeblock
```

## コードブロック
> コード ブロック は、関数シグネチャの後に続く 式 のグループのことです。 関数とそのコード ブロックの構文を次に示しています。

```verse
name() : type =
    codeblock
```

## スコープ

> スコープとは何でしょうか？ 関数の、その関数によって生み出される値への関連付けのことです。

> 関数内にある命令およびその関数から生じる値によって、関数の スコープ が決まります。

## インスタンス化

> インスタンス とは、関数が呼び出されて実行される場合の、その関数の一意の適用のことです。

> インスタンスの作成がインスタンス化です。 インスタンスとインスタンス化はどちらも、非常に短い時間を表す instant という単語に関連があります。

## 存在期間

> インスタンスには 存続期間 があります。つまり、始まりがあって、途中があり、終わりがあります。

> したがって、関数本体内にあるものの 存続期間 は、本体の スコープ に限定されていて、そのスコープ外ではそのローカル変数 (現在のスコープに限定されている変数) にアクセスすることはできません。

## 関数の構文

```verse
name() : type =
    codeblock
```

- name()
  - これは 関数シグネチャ です。 name() と型があり、その間にコロンがあります。 name() には () があること以外は、定数によく似ています。 () の内側には、関数が必要とする入力を表すパラメータを追加します。 (パラメータの詳細についてはレッスン 8 で学びます)。
- type =
  - 関数シグネチャには、使用される入力の 型 が含まれています。関数が返す値 (= の後に続くもの) は、型と一致する必要があります。
- codeblock
  - 関数のコード ブロック、つまり 本体 には、定数、変数、および 関数が呼び出されたときに行う ことを表す式を追加します。

```verse
var Coins : int = 500
CoinsPerMousetrap : int = 100

BuyMousetrap() : void =
    set Coins = Coins - COinsPerMousetrap
    Print("mousetrap bought! You have {Coins} coins left.")
```

## 結果と戻り値

> 結果とは、関数が実行された (動作した) ときにその関数が返す値のことです。

```verse
MyFunction() : int =
    return 5

OnBegin<override>()<suspend> : void =
    MyFunction() # result is 5
```

## 早期の return

> プログラムで return 式が実行されると、関数のコード ブロックはすぐに終了します。 つまり、他のコードの前に return 式を配置すると後続のコードは実行されません。 これは、特定の条件が満たされた時点で関数を早期に終了する場合に便利です。

```
var Coins : int = -10
CoinsPerMousetrap : int = 100

BuyMousetrap() : void =
    if (Coins < ):
        Print("Error: Coins set to negative value")
        return
    set Coins = Coins - CoinsPerMousetrap
    Print("Mousetrap bought! You have {Coins} coins left.")
```

## パラメータ

> 関数シグネチャに パラメータ を追加することで、その関数が必要とする 入力 を定義することができます。

> パラメータは、関数シグネチャで括弧の中に宣言されている定数です。 パラメータを設定すると、その関数の 本体 内で使用することができます。

```verse
name(parameter : type) : type =
    codeblock
```

次の例では、CoinsPerMousetrap が関数 BuyMousetrap() のパラメータになっています。

```verse
var Coins : int = 500

BuyMousetrap(CoinsPerMousetrap : int) : void =
    set Coins = Coins - CoinsPerMousetrap
    Print("Mousetrap bought! You have {Coins} coins left.")
```

## 引数

> パラメータを受け取る関数を呼び出す場合、定数に値を代入する方法と同じ方法で、パラメータに値を代入しなくてはなりません。

> 関数に代入された値は関数の 引数 と呼ばれます。

```verse
var Coins : int = 500
# After this call, Coins is 490
BuyMousetrap(CoinsPerMousetrap := 10)

# After this call, Coins is 485
BuyMousetrap(5)

CoinsPerMousetrap : int = 20
# After this call, Coins is 465
BuyMousetrap(CoinsPerMousetrap)
```

## 複数のパラメータ

> パラメータをカンマで区切れば、関数にいくつでもパラメータを定義することができます。

```verse
name(parameter : type, parameter : type) : type =
    codeblock
```

## 失敗しても大丈夫

> Verse における「失敗」は特定の意味を持ちます。 必ずしも、「何かがうまくいかなかったこと」を指すわけではありません。 Verse では、プログラムの動作を制御する 1 つの方法となります。

```verse
var Tired: logic = false
var WhatToWatch: string = "nothing"

if (Tired?):
    set WhatToWatch = "your eyelids"
else:
    set WhatToWatch = "cartoons"
```

> 質問を行うコードは失敗する可能性がある式として記述されています。 上の例では、Tired? は失敗する可能性がある式です。

> 失敗する可能性がある式は、プログラムが完全に動作しなくなる可能性があるエラーを回避するために使用されます。 たとえば、ゼロを除算するのは不可能であることはご存じだと思います。 コードでこれを実行しようとすると、クラッシュする可能性があります。 ただし、次の Verse コードは問題なく実行されます。

```verse
if (5/0):
    Print("Whoa!")
else:
    Print("You can't do that!")
```

> Verse でこのような類のエラーを回避するには、失敗する可能性がある式を失敗コンテキストで記述する必要があります。 失敗コンテキストを使用すると、失敗する可能性がある式において安全な形で失敗できるようになります。 上の例では、5/0 が失敗する可能性がある式、if() が失敗コンテキストとなっています。

## 失敗する可能性がある式

> Verse で失敗する可能性がある式を記述する方法はたくさんあります。 式が「はい」か「いいえ」で答える質問をしている場合、失敗する可能性が多分にあります。

> 失敗する可能性がある式で尋ねられる質問には、次のようなものがあります。

> ・これら 2 つの変数は互いに大きいか、小さいか、または等しいのか？

> ・この変数は true に設定されているか？

> ・この変数には値が設定されているか？

> ・この式はエラーを引き起こすか？

> これらの質問のいずれかの答えが「はい」であれば、式は成功します。 答えが「いいえ」の場合、式は失敗します。 成功または失敗の後に何が起こるかは、コードの記述方法によって異なります。

## 比較式

> < (より小さい)、 > (より大きい)、または <> (等しくない) などの比較演算子を使用する 比較式 は失敗する可能性があります。 次の例のうち、5 < 4 は失敗する可能性がある式です。

```verse
if (5 < 4):
    Print("This will never print.")
```

> 5 < 4 という式は、「5 は 4 より小さいか？」と尋ねていることになります。 答えは いいえ です。式は失敗し、コード ブロック (if 式の下にインデントされている) は実行 されません。

> 次の例と、失敗する可能性がある式 MousetrapsSet <> MiceCaught を見てみましょう。 これは、「MousetrapsSet と MiceCaught の値は等しくないか？」と尋ねています。

```verse
MousetrapsSet := 3
MiceCaught := 0

if (MousetrapsSet<>MiceCaught):
    Print("Need more cheese!")
```

> 今回は、MousetrapsSet が 3 で MiceCaught が 0 であるため、質問に対する答えは「はい」となり、式は成功し、コード ブロックは実行されます。

## 判定式

> 演算子 and、or、not を使用する判定式は失敗する可能性があります。 次の例の失敗する可能性がある式 MousetrapsForSale > 0 and Coins >= MousetrapCost は、MousetrapsForSale は 5 (0 より大きい)、Coins は 30、 MousetrapCost は 20 (30 は 20 より大きい) であるため、成功します。 どちらの式も単独で成功するため、式全体が成功します。

```verse
MousetrapsForSale := 5
MousetrapCost := 20
Coins := 30

if (MousetrapsForSale > 0 and Coins >= MousegrapCost):
    Print("You can buy mouse traps.")
```

## クエリ式

> クエリ式も失敗する可能性があります。 特定の値の確認に ? 演算子を使用して、クエリ式は、logic の値が true であるかどうかを確認します。 次の例では、MousetrapStoreOpen? は失敗する可能性がある式ですが、MousetrapStoreOpen が false であることから失敗します。

```verse
var MousetrapStoreOpen : logic = false

if (MousetrapStoreOpen?):
    Print("Come on in!")
```

## 失敗コンテキスト

> 上記のすべてのコード例では、if 式は、() 内に含まれる失敗する可能性がある式の失敗コンテキストでした。 失敗コンテキストは、失敗した場合に何が起こるかを決定します。したがって、失敗する可能性がある式を安全な形で失敗させることができます。

```verse
MousetrapsSet:int = 5
var MiceCaught:int = 0
var BreakTime:logic = false

if:
    MousetrapsSet > 0
    set BreakTime = true
    MiceCaught > 0

if (BreakTime?):
    Print("Take a break!")
else:
    Print("Catch some mice!")
```

## ここまで学んでみて

現状の Verse は UEFN の中でしか使えないため、多くを語ることはできないし、まだ重要な要素を学んでいない気がする。
例えば、クラスや非同期処理など。
UEFN をサンドボックスとするなら、Verse は今テスト期間であり、UE6が来年あたりに公開されることから、テスト期間はおおむね完了しているのかもしれない。

構文の説明も少ない印象を感じた少なくとも Epic Games 公式のチュートリアルを一読した時点での感想だが。

まだ学習は続くだろう。

## 出典

- [Learn the Basics of Writing Code in Verse](https://dev.epicgames.com/documentation/fortnite/learn-the-basics-of-writing-code-in-verse?lang=ja)