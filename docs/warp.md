# Warp ワークフロー

## 概要

Warp のカスタムワークフロー（よく使うコマンドのテンプレート）を  
`~/.warp/workflows/` で管理し、このリポジトリで Git 管理する。

設定ディレクトリ: `~/term-ide-config/warp/.warp/workflows/`  
リンク先: `~/.warp/workflows/`

## ワークフローとは

Warp の「Workflows」機能。コマンドにパラメータや説明を付けてテンプレート化し、  
`Ctrl+Shift+R`（または `CMD+Shift+R`）で呼び出せる。

繰り返し使うコマンド・引数の多いコマンド・環境ごとに変えたいコマンドに向いている。

## ワークフローファイルの形式

`~/.warp/workflows/` に `.yaml` ファイルを置くと自動的に登録される。

```yaml
---
name: 'ワークフロー名（Warp の検索に表示される）'
command: 'コマンド本体（{{変数名}} でパラメータ化できる）'
tags: ['タグ1', 'タグ2']
description: '説明文'
source_url: ''
author: ''
author_url: ''
shells: []  # 空 = すべてのシェル, ['zsh'] などで限定可
```

## サンプルワークフロー

### Dev-SSD 接続確認

```yaml
---
name: 'Check Dev-SSD mount'
command: '[ -d /Volumes/Dev-SSD ] && echo "✓ Dev-SSD マウント中" || echo "✗ Dev-SSD 未接続"'
tags: ['ssd', 'utility']
description: '外部 Dev-SSD の接続状態を確認する'
source_url: ''
author: ''
author_url: ''
shells: []
```

### プロジェクトへ移動

```yaml
---
name: 'Go to project'
command: 'cd /Volumes/Dev-SSD/dev/{{project_name}}'
tags: ['navigation', 'dev']
description: 'Dev-SSD のプロジェクトディレクトリへ移動'
source_url: ''
author: ''
author_url: ''
shells: []
```

### git log グラフ表示

```yaml
---
name: 'Git log graph'
command: 'git log --graph --oneline --all --decorate -{{count}}'
tags: ['git']
description: 'コミット履歴をグラフで表示'
source_url: ''
author: ''
author_url: ''
shells: []
```

## ワークフローの追加手順

1. `~/term-ide-config/warp/.warp/workflows/` に `.yaml` ファイルを作成
2. Warp を再起動（またはワークフローを再読み込み）
3. `Ctrl+Shift+R` で検索して呼び出す
4. 動作確認したら commit & push

```bash
cd ~/term-ide-config
git add warp/
git commit -m "feat: add warp workflow for ..."
git push
```

## Git 管理の対象外

以下のファイルは `.gitignore` で除外している（認証情報を含む可能性があるため）:

- `.warp/launch_configurations/` — ランチ設定
- `.warp/.config` — 内部設定
- `.warp/keybindings.yaml` — キーバインド（ローカル設定として管理）

## 新しい Mac で同期する

```bash
cd ~/term-ide-config
git pull
# stow が workflows/ を ~/.warp/workflows/ にリンクする
stow --dir=~/term-ide-config --target=$HOME --restow warp
```
