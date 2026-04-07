# term-ide-config 概要

## 目的

重量級 IDE を使わず、ターミナル上で開発を完結させるための設定リポジトリ。  
GNU stow でシンボリックリンクを管理し、新しい Mac でも `bash setup.sh` 一発で同じ環境を再現できる。

## 背景

- IDE（VS Code など）は高機能だが、常に必要なわけではなく起動が重い
- Warp + yazi + lazygit の組み合わせで、ファイル操作・Git 操作・シェル作業をターミナルだけで完結できる
- 外部SSD（Dev-SSD）上にプロジェクトを置く環境でも、設定ファイルは内蔵SSDで安全に管理したい

## 含まれるツール

| ツール | 役割 | 代替する操作 |
|-------|------|------------|
| **Warp** | ターミナル（カスタムワークフロー管理） | ターミナルそのもの |
| **yazi** | TUI ファイルマネージャー | Finder / IDE のファイルツリー |
| **lazygit** | TUI Git クライアント | IDE の Git 機能 / GitKraken |
| **git-delta** | diff ビューア | IDE の diff 表示 |

## リポジトリの構造

```
term-ide-config/
├── setup.sh                    # セットアップスクリプト
├── Brewfile                    # インストールするツール一覧
├── docs/                       # このドキュメント群
├── yazi/.config/yazi/          # yazi 設定（stow → ~/.config/yazi/）
├── lazygit/.config/lazygit/    # lazygit 設定（stow → ~/.config/lazygit/）
└── warp/.warp/workflows/       # Warp ワークフロー（stow → ~/.warp/workflows/）
```

## 関連ドキュメント

- [セットアップ](setup.md) — 新しい Mac での導入手順
- [yazi](yazi.md) — ファイルマネージャーの設定と操作
- [lazygit](lazygit.md) — Git TUI の設定と操作
- [Warp ワークフロー](warp.md) — カスタムコマンドの管理
