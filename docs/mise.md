# mise

ランタイムバージョン管理ツール。複数のプログラミング言語やツールのバージョンを統合管理できる。anyenv の後継として使える。

## インストール

[公式ページ](https://mise.jdx.dev/)にある方法でインストールする。

```sh
curl https://mise.run | sh
```

または Homebrew でインストールする。

```sh
brew install mise
```

## 設定

シェルの設定ファイル（`.zshrc` など）に以下を追加する。

```sh
eval "$(mise activate zsh)"
```

## 使い方

### ツールのインストール

`mise install` はインストールするだけ、`mise use` はインストールして使用するバージョンとして設定。

```sh
mise install node@lts
mise install python@latest
mise install rust@latest
```

グローバルインストールの場合はこちら。

```sh
mise use -g node@lts
mise use -g python@latest
mise use -g pnpm@latest
mise use -g uv@latest
mise use -g bun@latest
```

### プロジェクトごとのバージョン指定

プロジェクトのルートに `.mise.toml` を作成する。

```toml
[tools]
node = "20.0.0"
python = "3.12.0"
```
