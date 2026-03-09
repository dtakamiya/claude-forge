---
allowed-tools:
  - Read
  - Glob
  - Grep
  - Bash
disable-model-invocation: true
argument-hint: "[feature-name]"
---

# /status - フェーズ確認

現在のワークフローフェーズと進捗状況を表示します。

## 手順

### 1. ドキュメント検索

`docs/` 内のドキュメントを検索し、各フェーズの状態を確認:

```
docs/requirements/  → 要件定義フェーズ
docs/design/        → 設計フェーズ
docs/impl-plan/     → 実装計画フェーズ
docs/reviews/       → レビューフェーズ
```

### 2. Git状態確認

```bash
git branch --list 'feature/*'
git worktree list
```

### 3. ステータス表示

以下のフォーマットで表示:

```markdown
## ワークフローステータス

### アクティブフィーチャー

| フィーチャー | フェーズ | ステータス | ドキュメント |
|-------------|---------|-----------|-------------|
| <name> | <phase> | <status> | <doc path> |

### フェーズ詳細: <feature>

- [x] 要件定義 → `docs/requirements/YYYY-MM-DD-<feature>.md` (Approved)
- [x] 設計 → `docs/design/YYYY-MM-DD-<feature>.md` (Approved)
- [ ] 実装計画
- [ ] 実装
- [ ] レビュー
- [ ] 完了

### アクティブブランチ
- `feature/<name>` (worktree: ../worktrees/<name>)

### 次のアクション
> `/design <feature>` を実行してください
```

### 4. フィーチャーが未指定の場合

`$ARGUMENTS` が指定されている場合はそのフィーチャーの詳細を表示。
未指定の場合は全フィーチャーの一覧を表示。

## フェーズ判定ロジック

1. `docs/requirements/` にドキュメントなし → **未開始**
2. requirements あり、design なし → **要件定義完了** → 次: `/design`
3. design あり、impl-plan なし → **設計完了** → 次: `/impl-plan`
4. impl-plan あり → worktree確認:
   - worktreeあり → **実装中** → 次: 実装継続 or `/review`
   - worktreeなし → **実装計画完了** → 次: `/implement`
5. reviews あり → レビュー結果確認:
   - APPROVE → **レビュー完了** → 次: `/finish`
   - BLOCK → **レビュー要修正** → 次: 修正 → `/review`
6. mainにマージ済み → **完了**
