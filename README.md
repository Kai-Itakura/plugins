# kai-plugins

[cursor/plugins](https://github.com/cursor/plugins) の個人用フォーク。pstack と、その日本語スキルだけを置いている。
Cursor や原作者の公式リポジトリではない。

## プラグイン

| 名前 | 内容 | 編集 |
|---|---|---|
| [`pstack`](pstack/) | Lauren Tan 氏の開発ワークフロー集 | 本家のコピー。編集しない |
| [`cursor-team-kit`](cursor-team-kit/) | Eric Zakariasson 氏のスキル集。pstack が `deslop`、`control-cli`、`control-ui` を使う | 本家のコピー。編集しない |
| [`pstack-ja`](pstack-ja/) | pstack の文章系スキルの日本語版 | このフォークで書いたもの |

`pstack-pi/` は、Cursor 向けに書かれた pstack を Pi で使うための読み替え表と、表の場所を Pi に伝える拡張。
このフォークで書いたもので、pstack のスキル自体は `pstack/` をそのまま読み込む。

`harness/pstack/` は、本家が `pstack/` から生成した Claude Code 用の pstack。これも本家のコピーなので編集しない。

## 入れ方

Claude Code には pstack と pstack-ja を入れられる。

```sh
claude plugin marketplace add Kai-Itakura/plugins
claude plugin install pstack@kai-plugins
claude plugin install pstack-ja@kai-plugins
```

Pi には次の2つを入れる。pstack はサブエージェントを使うので、その拡張も要る。

```sh
pi install git:github.com/Kai-Itakura/plugins
pi install npm:@tintinweb/pi-subagents
```

Pi では pstack、pstack-ja と、`cursor-team-kit` の `deslop`、`control-cli`、`control-ui` が読み込まれる。
`/skill:how` や `/skill:unslop-ja` のように呼ぶ。

## 本家の更新を取り込む

毎週月曜に `.github/workflows/sync-upstream.yml` が本家を調べる。
コピーしているファイルに変更があれば、取り込んで検証した PR を作る。
スキルはエージェントへの指示なので、差分を読んでからマージする。

手元で取り込むときは、次を実行してからコミットする。

```sh
scripts/sync-upstream.sh
```

- コピーするパスは `scripts/sync-upstream.sh` の `PATHS` に書いてある。取り込んだ本家のコミットは `UPSTREAM` に残る。
- 取り込んだ pstack が新しい Cursor の機能を使っていたら、`pstack-pi/adapter.md` に行を足す。
- コピーしたファイルを編集すると、次の取り込みで消える。CI も `scripts/sync-upstream.sh --check` で編集を検出して失敗する。
- 本家の `main` を直接マージしない。このフォークで消したプラグインと衝突する。

PR を自動で作るには、GitHub の **Settings > Actions > General** で
**Allow GitHub Actions to create and approve pull requests** を有効にする。
公開リポジトリでは、60日間動きがないと GitHub が定期実行を止める。その場合は **Actions** から有効にし直す。

## ライセンス

どのプラグインも MIT ライセンス。著作権表示は各フォルダの `LICENSE` にある。
