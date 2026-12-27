# pstack-ja

pstack の文章系スキルの日本語版。pstack 本体とは独立して入れられる。

| スキル | 内容 |
|---|---|
| `/unslop-ja` | 日本語・英語の文章から AI っぽい言い回しを取り除く |
| `/technical-writing-ja` | 日本語の技術文書の基準（Diátaxis、一文一義、表記の統一） |
| `/bro-ja` | 直前の返答を、専門用語を使わない平易な日本語で言い直す |

3つとも `disable-model-invocation: false`。エージェントが自分の判断でも呼べる。
pstack 本体の英語版（`/unslop`、`/technical-writing`、`/bro`）は `true` で、コマンドのときだけ動く。

## 入れ方

```sh
claude plugin marketplace add Kai-Itakura/plugins
claude plugin install pstack-ja@kai-plugins
```

Pi では次のコマンドで入れる。Pi が内部で `npm install` を実行するので、`npm` が要る。

```sh
pi install git:github.com/Kai-Itakura/plugins
```

リポジトリ全体を取ってくるが、読み込むのは pstack-ja の3つのスキルだけ。
リポジトリ直下の `package.json` の `pi.skills` で `./pstack-ja/skills` を指定している。
Pi では `/skill:unslop-ja` のように呼ぶ。

pstack 本体は本家から入れる。プラグイン名が別なので、両方入れても衝突しない。

```sh
claude plugin marketplace add cursor/plugins
claude plugin install pstack@cursor-plugins
```

## pstack 本体との関係

`unslop-ja` と `technical-writing-ja` は、英語の文章を扱うときに `/pstack:unslop` と
`/pstack:technical-writing` を参照する。本体を入れていなくても、日本語を書く分には3つで足りる。

## 出どころとライセンス

日本語スキルの作者は Kai-Itakura。pstack（[cursor/plugins](https://github.com/cursor/plugins)、Lauren Tan 氏）の
`/unslop`、`/technical-writing`、`/bro` に対応する日本語版として書いた。pstack と同じ MIT ライセンスで配る。
`LICENSE` は pstack のものをそのまま置いている。
