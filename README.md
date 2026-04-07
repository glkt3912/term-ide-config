# term-ide-config

IDE に頼らず、ターミナルで開発を完結させるための設定リポジトリです。  
GNU stow でシンボリックリンクを管理し、新しい Mac でも `bash setup.sh` 一発で環境が整います。

## 含まれるツール

| ツール | 役割 |
|-------|------|
| **yazi** | TUI ファイルマネージャー。ファイル操作・プレビューをキーボードで完結 |
| **lazygit** | TUI の Git クライアント。git-delta と連携し diff を見やすく表示 |
| **Warp** | ターミナル。カスタムワークフローを `.warp/workflows/` で管理 |

## セットアップ

```bash
git clone https://github.com/glkt3912/term-ide-config.git ~/term-ide-config
cd ~/term-ide-config
bash setup.sh
```

以下を自動で行います:

1. Homebrew が未インストールの場合はインストール
2. `brew bundle` で yazi / lazygit / stow をインストール
3. `stow` で各設定ファイルをホームディレクトリへリンク

## ディレクトリ構造

stow の規則に従い、各パッケージはホームディレクトリのパス構造を反映しています。

```
term-ide-config/
├── setup.sh
├── Brewfile
├── .gitignore
│
├── yazi/
│   └── .config/
│       └── yazi/
│           ├── yazi.toml       → ~/.config/yazi/yazi.toml
│           └── keymap.toml     → ~/.config/yazi/keymap.toml
│
├── lazygit/
│   └── .config/
│       └── lazygit/
│           └── config.yml      → ~/.config/lazygit/config.yml
│
└── warp/
    └── .warp/
        └── workflows/          → ~/.warp/workflows/
```

## 使い方

### yazi

```bash
yy        # yazi を起動し、終了後にそのディレクトリへ cd（要: 下記の zshrc 設定）
```

`~/.zshrc` に以下を追加:

```bash
yy() {
  local tmp; tmp="$(mktemp -t yazi-cwd)"
  yazi "$@" --cwd-file="$tmp"
  [ -f "$tmp" ] && cd "$(cat "$tmp")" && rm -f "$tmp"
}
```

**主なキーマップ:**

| キー | 動作 |
|-----|------|
| `h` / `l` | 親ディレクトリ / 入る |
| `j` / `k` | 上下移動 |
| `Space` | 選択 |
| `y` / `x` / `p` | コピー / 切り取り / 貼り付け |
| `a` / `r` | 作成 / リネーム |
| `d` / `D` | ゴミ箱 / 完全削除 |
| `/` | ファイル検索 (fd) |
| `z` | zoxide ジャンプ |
| `.` | 隠しファイル表示切替 |
| `q` | 終了 |

### lazygit

```bash
lazygit   # または lg エイリアス（別途 .zshrc に設定）
```

git-delta と連携しており、diff が自動でシンタックスハイライト表示されます。

### Warp ワークフロー

`~/.warp/workflows/` に `.yaml` ファイルを追加するとカスタムワークフローとして登録されます。  
`workflows/README.md` にフォーマットのサンプルがあります。

## 設定の更新

```bash
cd ~/term-ide-config
git pull
bash setup.sh   # stow --restow で差分だけ再リンク
```

## トラブルシューティング

### stow で衝突エラーが出る

```bash
bash setup.sh --force   # 既存ファイルを上書き
```

### 特定パッケージだけリンクし直す

```bash
stow --dir=~/term-ide-config --target=$HOME --restow yazi
```
