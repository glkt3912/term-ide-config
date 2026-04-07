#!/usr/bin/env bash
# =============================================================================
# setup.sh — term-ide-config セットアップスクリプト
# 使い方:
#   bash setup.sh           # 通常実行
#   bash setup.sh --force   # 既存ファイルを上書き
# =============================================================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORCE=false

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'
BLUE='\033[0;34m'; BOLD='\033[1m'; RESET='\033[0m'

info()    { echo -e "${BLUE}[INFO]${RESET}  $*"; }
success() { echo -e "${GREEN}[OK]${RESET}    $*"; }
warn()    { echo -e "${YELLOW}[WARN]${RESET}  $*"; }
error()   { echo -e "${RED}[ERROR]${RESET} $*" >&2; }

for arg in "$@"; do
  case "$arg" in
    --force|-f) FORCE=true ;;
    --help|-h)
      echo "使い方: bash setup.sh [--force]"
      exit 0 ;;
  esac
done

# ── 1. Homebrew ───────────────────────────────────────────────────────────────
echo -e "\n${BOLD}▶ Step 1: Homebrew の確認${RESET}"
if ! command -v brew &>/dev/null; then
  info "Homebrew をインストールしています..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)" 2>/dev/null || true
  success "Homebrew をインストールしました"
else
  success "Homebrew 導入済み ($(brew --version | head -1))"
fi

# ── 2. Brewfile ───────────────────────────────────────────────────────────────
echo -e "\n${BOLD}▶ Step 2: ツールのインストール${RESET}"
brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock
success "インストール完了"

# ── 3. stow でシンボリックリンクを作成 ────────────────────────────────────────
echo -e "\n${BOLD}▶ Step 3: 設定ファイルをリンク${RESET}"

PACKAGES=(yazi lazygit warp)

for pkg in "${PACKAGES[@]}"; do
  pkg_dir="$DOTFILES_DIR/$pkg"
  [ -d "$pkg_dir" ] || { warn "$pkg/ が見つかりません。スキップ"; continue; }

  if [ "$FORCE" = true ]; then
    stow --dir="$DOTFILES_DIR" --target="$HOME" --adopt "$pkg" 2>/dev/null || true
    stow --dir="$DOTFILES_DIR" --target="$HOME" --restow "$pkg"
  else
    if ! stow --dir="$DOTFILES_DIR" --target="$HOME" --simulate "$pkg" 2>/dev/null; then
      warn "$pkg: 衝突あり。--force オプションで上書きできます"
      continue
    fi
    stow --dir="$DOTFILES_DIR" --target="$HOME" "$pkg"
  fi
  success "✓ $pkg"
done

# ── 完了 ──────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}セットアップ完了！${RESET}"
echo ""
echo "  yazi  : yy コマンドで起動（終了後に cd）"
echo "  lazygit: lg または lazygit コマンドで起動"
echo ""
echo "  ※ yy 関数は ~/.zshrc に追加してください:"
echo '    yy() {'
echo '      local tmp; tmp="$(mktemp -t yazi-cwd)"'
echo '      yazi "$@" --cwd-file="$tmp"'
echo '      [ -f "$tmp" ] && cd "$(cat "$tmp")" && rm -f "$tmp"'
echo '    }'
