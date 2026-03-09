---
allowed-tools:
  - Read
  - Glob
  - Grep
  - Write
  - Edit
  - Bash
disable-model-invocation: true
argument-hint: "<feature-name>"
---

# /review - 2段階レビュー

現在のブランチの変更に対して2段階レビューを実行します。

フィーチャー: 「$ARGUMENTS」（未指定の場合は現在のブランチ名から推定）

## 前提条件チェック

1. 現在のブランチが `main` でないことを確認
2. コミットされた変更が存在することを確認
3. 対応する要件・設計・実装計画ドキュメントが存在することを確認

## 手順

### Step 1: 変更ファイル取得

```bash
git diff main...HEAD --name-only
git diff main...HEAD
```

### Step 2: 1段階目 - 仕様準拠チェック（spec-reviewer）

`spec-reviewer` エージェントを起動:

- 入力: 要件ドキュメント + 設計ドキュメント + 実装計画 + git diff
- チェック内容:
  - P0/P1要件がすべて実装されているか
  - 設計通りのアーキテクチャか
  - 実装計画通りのタスクが完了しているか
  - 受入基準を満たしているか

### Step 3: 2段階目 - コード品質チェック（code-reviewer）

`code-reviewer` エージェントを起動:

- 入力: git diff
- チェック内容:
  - 関数サイズ（50行未満）
  - ファイルサイズ（800行未満）
  - ネスト深さ（4階層以内）
  - 命名の適切さ
  - テストカバレッジ（80%以上）
  - イミュータビリティ
  - エラーハンドリング

### Step 4: 3段階目 - セキュリティチェック（security-reviewer）

`security-reviewer` エージェントを起動:

- 入力: git diff
- チェック内容:
  - OWASP Top 10
  - シークレット検出
  - 入力バリデーション

### Step 5: レポート生成

3段階のレビュー結果を統合して `docs/reviews/YYYY-MM-DD-$ARGUMENTS-review.md` に保存。

`docs/templates/review-report.template.md` をテンプレートとして使用。

## 総合判定

- **APPROVE**: 全段階でCRITICAL/HIGHなし
- **APPROVE WITH CHANGES**: MEDIUMの指摘あり
- **BLOCK**: CRITICAL/HIGHが1つ以上あり → 修正が必要

## BLOCKの場合

1. CRITICAL/HIGHの問題を一覧表示
2. 修正を促す
3. 修正後に `/review` を再実行するよう案内

## $ARGUMENTS が未指定の場合

現在のブランチ名から推定（例: `feature/user-auth` → `user-auth`）。
