# Verse の導入

## 学習目標

- Verse を現在の UEFN における位置づけと、UE6の中核として計画されている役割を理解する
- 単純な Verse の関数を読取り、その名前、引数、戻り値の型、および本体を特定する

## Verse 入門

Verse は Epics Games が UEFN（Unreal Editor For Fortnite）向けに開発したプログラミング言語です。
現在、フォートナイトの島に独自のゲームロジックを追加する際には、この言語が使用されています。
例えば、プレイヤーがアイテムを拾ったことを検知したり、ダメージを計算したり、敵の波をスポーンさせたりといった処理です。

将来的には、Epic は Verse を「フォートナイト」の枠を超えて、Unreal Engine 6 自体のコア言語とする計画です。
今 Verse を学ぶことは、単なるニッチなツールではなく、今後ますます重要になっていく言語への投資を意味します。

VerseTrainer が存在するのは、Verse には他の言語（Blueprint、C++、C#）から移行してくるほぼすべての人がつまずいてしまうような特徴があるからです。
それは Verse の制御フローが、従来のブール値ではなく「失敗」という概念に基づいて構築されているという点です。
これについてはモジュール3で詳しく掘り下げますが、ひとまず覚えておいてほしいのは、Verse を習得するには単に読むだけでは不十分で、集中的な練習が必要だということです。
そして、このトラックが提供するのはまさにそれです。短いレッスンを受けた後、すぐに自動採点される演習に取り掛かることができます。

> [!TIP]
> The concept that surprises people most when coming from another language: Verse doesn't think in true/false booleans for its control flow, but in failure. You'll see this in detail in module 3 — for now, just remember that it exists.
