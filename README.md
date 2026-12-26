# MacBook Pro セットアップ

## 事前準備

### [Google Chrome](docs/browser.md#google-chrome) のインストール

標準ブラウザの変更。

### GitHub へのログイン

こちらの手順を確認しながら、作業を進めることができる。

## システム設定

### [キーボード設定](docs/keyboard.md)

- キーボードのリピート速度を最速に設定
- キーのリピート開始までの遅延を最短に設定
- 入力ソース（言語）の切替キーバインドの変更
- Spotlight 検索を無効化
- Caps Lock キーを Control キーに変更

### [トラックパッド設定](docs/trackpad.md)

- トラッキング速度を最速に設定
- 調べる機能を 3 本指タップに変更
- タップでクリックを有効化

### [一般設定](docs/general.md)（任意）

- Mac の名前を変更
- 英語環境でボイスメモだけ日本語表示に変更（iPhone の設定も併記）

### [アクセシビリティ設定](docs/accessibility.md)

- スクロール速度を最速に設定
- カメラオプションで内蔵カメラ/外付けカメラの切り替えが可能

### [メニューバー設定](docs/control-center-and-menubar.md)

- Bluetooth をメニューバーに表示
- サウンドをメニューバーに常時表示
- バッテリー残量のパーセンテージを表示

### [デスクトップと Dock 設定](docs/desktop-and-dock.md)

- Dock のサイズを調整
- Dock の自動非表示を有効化
- Dock から不要なアプリケーションを削除

### [ディスプレイ設定](docs/displays.md)

- より多くのスペース（高解像度）を選択

### [スクリーンセーバー設定](docs/screen-saver.md)

- スクリーンセーバーを Hello に変更

### [Touch ID とパスワード設定](docs/touch-id-and-password.md)

- Apple Watch で Mac のアンロックを有効化

### [プライバシーとセキュリティ設定](docs/privacy-and-security.md)

- FileVault の有効化を確認（デフォルト設定）

### [Finder 設定](docs/finder.md)

- サイドバーの表示項目を変更
- すべてのファイル名拡張子を表示
- カラムビューに変更
- タブバーを表示
- パスバーを表示

### [ターミナル設定](docs/terminal.md)

- キーリピートを有効化（長押しによる文字入力の無効化）

## 各種アプリケーション、環境の構築

### [Xcode](docs/xcode.md) のインストール

Apple の統合開発環境（IDE）。iOS/macOS 開発に必須。Command Line Tools が含まれており、環境構築でも必要になることが多い。
これを入れないと、標準インストールされた Git が動作しない。

### [Ghostty](docs/ghostty.md) のインストール

クロスプラットフォームのターミナルエミュレータ。軽量で高速。設定ファイルで細かくカスタマイズ可能。

### [Git / GitHub](docs/git-and-github.md) の設定

バージョン管理システム。コードの履歴管理や共同開発に必須。GitHub はコードホスティングサービスとして広く使われている。

### [Visual Studio Code](docs/vscode.md) の設定

Microsoft 製のコードエディタ。拡張機能が豊富で、多くの言語に対応。無料で高機能。
GitHub 上で管理するセットアップ手順の更新に使用するため、早めにインストール。

### [Raycast](docs/raycast.md) のインストール

macOS 用のランチャー・生産性向上ツール。Alfred の代替として人気。拡張機能が豊富で、アプリ起動、検索、クリップボード履歴などが便利。

### 音声入力ツールの設定

#### Aqua Voice のインストール

音声アシスタント。音声でタスクを実行できる。
スピードが良い。自分の入力した内容を瞬時に文字にしてくれる

`Right Opt` キーをホットキーに設定。

#### Typeless のインストール

音声アシスタント。音声でタスクを実行できる。
整文処理が魅力。メールなどオフィシャルな場面で、誤字脱字の少ない文章を作り出すことが可能。

`Right Cmd + /` をホットキーに設定。

### [Homebrew](docs/homebrew.md)

macOS 用のパッケージマネージャー。コマンドラインからアプリやツールを簡単にインストール・管理できる。

### [mise](docs/mise.md)

ランタイムバージョン管理ツール。複数のプログラミング言語やツールのバージョンを統合管理できる。anyenv の後継として使える。

---

### AI 環境の設定

よく利用するコーディングエージェントは下記のとおり。
デスクトップアプリはブラウザから取得する。

- ChatGPT
- Claude
- Gemini
- Grok / Grok Build
- Devin
- OpenCode

CLI は別途インストールが必要。

```sh
brew install --cask codex
brew install --cask claude-code
curl -fsSL https://antigravity.google/cli/install.sh | bash
curl -fsSL https://x.ai/cli/unified/install.sh | bash
brew install --cask devin-cli
brew install anomalyco/tap/opencode-v2
```

### [Docker Desktop for Mac](docs/docker.md)

コンテナプラットフォーム。アプリケーションをコンテナ化して、環境に依存せず実行できる。

---

### 遠隔操作可能にするための設定

#### Tailscale のセットアップ

接続元、接続先で同じTailnetに接続する。
接続元 PC から `ping` で接続確認する。（デバイス名が `mac-mini` の場合）

```sh
ping mac-mini
```

#### SSH のセットアップ

リモートログイン、画面共有のみ ON にします。

![](./assets/img/sharing_01.webp)

接続元の端末で SSH 鍵の作成。

```sh
ssh-keygen -t ed25519 -C "..."
```

接続元の端末で、SSH の公開鍵を取得。

```sh
ssh-copy-id -i ~/.ssh/id_ed25519.pub ユーザー名@mac-mini
```

接続元側の `~/.ssh/config` に以下を追記する。

```
Host mac-mini
    HostName mac-mini
    User ユーザー名
    IdentityFile ~/.ssh/id_ed25519
    AddKeysToAgent yes
    UseKeychain yes
    ServerAliveInterval 30
    ServerAliveCountMax 3
```

以降は、下記のコマンドで接続可能となる。

```sh
ssh mac-mini
```

#### 電源設定の確認

```sh
pmset -g custom
```

```sh
sudo pmset -a sleep 0
sudo pmset -a autorestart 1
sudo pmset -a womp 1
```

---

### エディター・IDE

#### [Obsidian](docs/obsidian.md)

思考整理ツール。個人用の Notion に近い。Markdown ベースで、リンク機能が強力。ローカルファイル管理でプライバシーも安心。

#### [MacVim](docs/macvim.md)

Vim エディタの macOS 版。GUI と CLI の両方に対応。Vim の操作性を保ちながら macOS の機能を活用できる。

#### [NeoVim](docs/nvim.md)

Vim の後継エディタ。Lua による設定が可能で、拡張性が高い。現状使用していない。

#### [LunarVim](docs/lunar-vim.md)

NeoVim ベースの IDE。設定済みの状態で使える NeoVim ディストリビューション。現状使用していない。

### コミュニケーションツール

- Slack
- Zoom
- Discord
- LINE

### ユーティリティ

#### [Paco](https://paco.tools/)

クリップボード便利化。
Raycast と一部の機能は被るが、クリップボードの使いやすさに特化したアプリ。

### 画像・動画編集

#### [Crafting Apps](https://getartcraft.com/apps)

Adobe の無料版。AI Native で MCP が利用できる。

#### [Blender](https://www.blender.org/)

3D モデリングツール。無料で使えて、MCP が利用可能。

#### [Angelo](https://angelo.studio/download)

Blender の独自フォークで、Blender の定番操作を強烈に早くしたアプリケーション。

#### [Skitch](docs/image-editing.md#skitch)

画面キャプチャ・画像編集ツール。テキストや枠の追加、モザイク加工などが手軽にできる。Evernote 製だが単体でも使える。

#### [Gapplin](docs/image-editing.md#gapplin)

画像ビューア・編集ツール。軽量で高速な画像表示・編集が可能。

### ターミナル（Ghostty メイン化に伴い使わなくなった）

#### [iTerm2](docs/iterm2.md)

macOS 用のターミナルエミュレータ。標準ターミナルより高機能で、分割ペイン、タブ機能などが便利。

#### [Oh My Zsh](docs/oh-my-zsh.md)

Zsh のカスタマイズフレームワーク。テーマやプラグインが豊富で、ターミナルの見た目と機能を大幅に向上できる。

### フォント

#### [Noto Sans JP](docs/fonts.md#noto-sans-jp)

Google が提供する日本語フォント。可読性が高く、日本語表示に適している。

#### [Operator Mono Ligatures](docs/fonts.md#operator-mono-ligatures)

プログラミング用フォント。リガチャ（合字）機能でコードが読みやすくなる。

#### [ラノベ POP V2](docs/fonts.md#ラノベ-pop-v2)

日本語フォント。ポップなデザインで、見出しなどに使える。


### データベース管理

#### [DBeaver](docs/database.md#dbeaver)

データベース管理ツール。多くのデータベースに対応し、無料で高機能。

#### [TablePlus](docs/database.md#tableplus)

データベース管理ツール。UI が美しく、使いやすい。多くのデータベースに対応。

#### [Sequel Ace](docs/database.md#sequel-ace)

MySQL データベース管理ツール。Sequel Pro の後継で、macOS 専用。軽量で高速。
