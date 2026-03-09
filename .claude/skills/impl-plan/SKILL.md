---
allowed-tools:
  - Read
  - Glob
  - Grep
  - Write
  - Edit
disable-model-invocation: true
argument-hint: "<feature-name>"
---

# /impl-plan - 実装計画

フィーチャー「$ARGUMENTS」の実装計画を作成します。

## 前提条件チェック

1. `docs/design/` に「$ARGUMENTS」の承認済み設計ドキュメントが存在するか確認
2. 存在しない場合: 「先に `/design $ARGUMENTS` を実行してください」と案内して**停止**

## 手順

### Step 1: ドキュメント読み込み

1. 設計ドキュメント（`docs/design/`）を読み込む
2. 要件ドキュメント（`docs/requirements/`）を読み込む

### Step 2: コードベース分析

`planner` エージェントを起動して以下を実行:

1. 対象ファイルを特定（Glob/Grep）
2. 既存コードのパターン・規約を把握
3. 変更が必要なファイルをリストアップ

### Step 3: タスク分解（2-5分粒度）

各タスクに以下を含める:
- 正確なファイルパス
- 具体的なアクション（コードスニペット含む）
- 先に書くテストの内容
- 実行コマンドと期待出力
- 依存タスク

### Step 4: ドキュメント保存

1. `docs/templates/impl-plan.template.md` をテンプレートとして使用
2. `docs/impl-plan/YYYY-MM-DD-$ARGUMENTS.md` に保存
3. ステータスを `Approved` に設定（ユーザー承認後）

## 計画ヘッダー

- フィーチャー名
- ゴール
- アーキテクチャ概要
- 技術スタック

## 実行方法の選択肢提示

計画完了後、ユーザーに以下を提示:

1. **サブエージェント駆動**: `/implement $ARGUMENTS` で自動実行
2. **手動実行**: タスクを1つずつ手動で実行

## ハードゲート

- **コードは一切書かない**（計画ドキュメント内のスニペットのみ）
- **ファイルの作成・編集を行わない**
- 計画のみに集中すること

## $ARGUMENTS が未指定の場合

`docs/design/` 内の最新ドキュメントから対象フィーチャーを推定。推定できない場合はユーザーに確認。
