# term-ide-config

IDE に頼らず、ターミナルで開発を完結させるための設定リポジトリです。  
`~/term-ide-config` に置くことで内蔵SSDに設定を保持し、新しい Mac でも `bash setup.sh` 一発で環境が整います。

## 含まれるツール

| ツール | 役割 |
|-------|------|
| **yazi** | TUI ファイルマネージャー。ファイル操作・プレビューをキーボードで完結 |
| **lazygit** | TUI の Git クライアント。git-delta と連携し diff を見やすく表示 |
| **Warp** | ターミナル。カスタムワークフローを `.warp/workflows/` で管理 |

## ディレクトリ構造

リポジトリのパス構造がそのままホームディレクトリへのリンク先になります。

```
term-ide-config/
├── setup.sh
├── Brewfile
├── docs/                         # ドキュメント（docs-mcp-server 連携）
│
├── .config/
│   ├── lazygit/
│   │   └── config.yml            → ~/.config/lazygit/config.yml
│   └── yazi/
│       ├── yazi.toml             → ~/.config/yazi/yazi.toml
│       └── keymap.toml           → ~/.config/yazi/keymap.toml
│
└── .warp/
    └── workflows/                → ~/.warp/workflows/
```

## セットアップ

```bash
git clone https://github.com/glkt3912/term-ide-config.git ~/term-ide-config
cd ~/term-ide-config
bash setup.sh
```

**setup.sh がやること:**

1. Homebrew が未インストールの場合はインストール
2. `brew bundle` で yazi / lazygit / git-delta をインストール
3. `ln -s` で各設定ファイルをホームへリンク
4. `~/tools/docs-mcp-server/` をクローン＆ビルド（npm がない場合はスキップ）

### 初回のみ手動設定

**yazi の cd 連携（`~/.zshrc` に追記）:**

```bash
yy() {
  local tmp; tmp="$(mktemp -t yazi-cwd)"
  yazi "$@" --cwd-file="$tmp"
  [ -f "$tmp" ] && cd "$(cat "$tmp")" && rm -f "$tmp"
}
```

## 設定の更新

```bash
cd ~/term-ide-config
git pull
bash setup.sh   # リンクを再作成
```

## トラブルシューティング

### 既存ファイルと衝突する

```bash
bash setup.sh --force
```

### 特定のリンクだけ張り直す

```bash
ln -sf ~/term-ide-config/.config/lazygit ~/.config/lazygit
ln -sf ~/term-ide-config/.config/yazi    ~/.config/yazi
ln -sf ~/term-ide-config/.warp/workflows ~/.warp/workflows
```
