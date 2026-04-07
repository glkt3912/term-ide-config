# Warp Workflows

このディレクトリに Warp のカスタムワークフロー（`.yaml`）を配置します。

## ワークフローファイルの形式

```yaml
---
name: 'ワークフロー名'
command: 'コマンド本体'
tags: ['タグ1', 'タグ2']
description: '説明'
source_url: ''
author: ''
author_url: ''
shells: []
```

## 例: SSD 接続確認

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
