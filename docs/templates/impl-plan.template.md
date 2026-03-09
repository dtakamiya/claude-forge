---
title: "実装計画: <FEATURE_NAME>"
feature: <FEATURE_NAME>
phase: impl-plan
reference: "docs/design/<DATE>-<FEATURE_NAME>.md"
created: <DATE>
status: Draft
---

# 実装計画: <FEATURE_NAME>

## 計画ヘッダー

- **フィーチャー**: <FEATURE_NAME>
- **ゴール**:
- **アーキテクチャ概要**:
- **技術スタック**:
- **参照**:
  - 要件: `docs/requirements/<DATE>-<FEATURE_NAME>.md`
  - 設計: `docs/design/<DATE>-<FEATURE_NAME>.md`

## タスクリスト

### Task 1: <タスク名>

**ファイル**: `path/to/file.ext`
**アクション**: 新規作成 | 修正 | 削除
**依存タスク**: なし
**推定時間**: 2-5分

#### テスト（RED）
```
// テストコード
```

#### 実装（GREEN）
```
// 実装コード
```

#### 実行コマンド
```bash
# テスト実行コマンド
```

#### 期待出力
```
# テスト結果の期待値
```

---

### Task 2: <タスク名>

<!-- 同形式で繰り返し -->

---

## 実行順序

```
Task 1 → Task 2 → Task 3
                 ↗
Task 4 → Task 5
```

### 並列実行可能なタスク

- Task X と Task Y は並列実行可能

### クリティカルパス

- Task 1 → Task 2 → Task 5

## 実行方法

- [ ] **サブエージェント駆動**: `/implement <FEATURE_NAME>` で自動実行
- [ ] **手動実行**: タスクを1つずつ手動で実行
