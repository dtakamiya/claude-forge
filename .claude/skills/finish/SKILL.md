---
allowed-tools:
  - Read
  - Glob
  - Grep
  - Bash
disable-model-invocation: true
argument-hint: ""
---

# /finish - ブランチ完了

現在の機能ブランチを完了します。

## 前提条件チェック

1. 現在のブランチが `main` でないことを確認（mainなら停止）
2. `docs/reviews/` にレビューレポートが存在し、APPROVE or APPROVE WITH CHANGES であることを確認
3. レビューがない場合: 「先に `/review` を実行してください」と案内して**停止**
4. BLOCKの場合: 「CRITICAL/HIGHの問題を解決してから `/review` を再実行してください」と案内して**停止**

## 手順

### Step 1: テスト確認

```bash
# 言語に応じたテスト実行
# TypeScript: npx vitest run
# Python: python -m pytest
# Go: go test ./...
```

全テストが通過しない場合は**停止**。

### Step 2: ベースブランチ判定

```bash
# ブランチの分岐元を確認
git merge-base main HEAD
```

### Step 3: 4つの選択肢を提示

ユーザーに以下の選択肢を提示:

---

**ブランチ完了の選択肢:**

1. **ローカルマージ** - ベースブランチにマージ（squash merge）
2. **PR作成** - リモートにプッシュしてPull Requestを作成
3. **保持** - ブランチをそのまま保持（後で判断）
4. **破棄** - 作業を破棄（確認プロンプトあり）

---

### Step 4: 選択に応じた実行

#### 選択肢1: ローカルマージ
```bash
git checkout main
git merge --squash feature/<name>
git commit -m "feat: <feature description>"
```
Worktreeをクリーンアップ。

#### 選択肢2: PR作成
```bash
git push -u origin feature/<name>
gh pr create --title "<title>" --body "<body>"
```
PR URLを表示。

#### 選択肢3: 保持
何もしない。ブランチとworktreeはそのまま保持。
「後で `/finish` を再実行してください」と案内。

#### 選択肢4: 破棄
**確認プロンプト**: 「本当に破棄しますか？この操作は取り消せません。"discard" と入力してください」
```bash
git checkout main
git worktree remove ../worktrees/<name>
git branch -D feature/<name>
```

## Worktreeクリーンアップ

マージまたは破棄の場合:
```bash
git worktree remove ../worktrees/<name> 2>/dev/null
```
