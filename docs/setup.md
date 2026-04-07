# セットアップ

## 前提条件

- macOS（Apple Silicon 推奨）
- インターネット接続

## 手順

### 1. リポジトリをクローン

内蔵SSDのホームディレクトリに置くことで、外部ストレージの状態に依存しない。

```bash
git clone https://github.com/glkt3912/term-ide-config.git ~/term-ide-config
cd ~/term-ide-config
```

### 2. セットアップスクリプトを実行

```bash
bash setup.sh
```

**自動で行われること:**

| ステップ | 内容 |
|---------|------|
| Homebrew 確認 | 未インストールの場合はインストール |
| brew bundle | yazi / lazygit / stow / git-delta をインストール |
| stow | yazi・lazygit・warp の設定をホームへリンク |
| docs-mcp-server | `~/tools/docs-mcp-server/` にクローン＆ビルド |

### 3. yazi の cd 連携を .zshrc に追加

setup.sh では .zshrc を変更しない（既存の dotfiles 設定を尊重するため）。  
以下を手動で `~/.zshrc` に追記する。

```bash
# yazi — 終了後にそのディレクトリへ cd
yy() {
  local tmp; tmp="$(mktemp -t yazi-cwd)"
  yazi "$@" --cwd-file="$tmp"
  [ -f "$tmp" ] && cd "$(cat "$tmp")" && rm -f "$tmp"
}
```

### 4. シンボリックリンクを確認

```bash
ls -la ~/.config/yazi     # → ~/term-ide-config/yazi/.config/yazi
ls -la ~/.config/lazygit  # → ~/term-ide-config/lazygit/.config/lazygit
ls -la ~/.warp/workflows  # → ~/term-ide-config/warp/.warp/workflows
```

## 設定を別の Mac に反映する

```bash
cd ~/term-ide-config
git pull
bash setup.sh   # 差分だけ再リンク
```

## トラブルシューティング

### stow で衝突エラーが出る

既存の設定ファイルと衝突している場合:

```bash
bash setup.sh --force
```

`--force` は既存ファイルを dotfiles に取り込んでから restow する。

### 特定のパッケージだけ再リンクする

```bash
stow --dir=~/term-ide-config --target=$HOME --restow yazi
stow --dir=~/term-ide-config --target=$HOME --restow lazygit
```

### docs-mcp-server のビルドに失敗する

```bash
cd ~/tools/docs-mcp-server
npm install
npm run build
```
