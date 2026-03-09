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

# /implement - サブエージェント駆動TDD実装

フィーチャー「$ARGUMENTS」の実装を開始します。

## 前提条件チェック

1. `docs/impl-plan/` に「$ARGUMENTS」の承認済み実装計画が存在するか確認
2. 存在しない場合: 「先に `/impl-plan $ARGUMENTS` を実行してください」と案内して**停止**

## 手順

### Step 1: 実装計画読み込み

1. `docs/impl-plan/YYYY-MM-DD-$ARGUMENTS.md` を読み込む
2. 全タスクを抽出し、依存関係を確認

### Step 2: Git Worktree作成

```bash
git worktree add -b feature/$ARGUMENTS ../worktrees/$ARGUMENTS main
```

以降の作業はすべてworktree上で実行。

### Step 3: 言語検出

プロジェクトルートのファイルで言語を検出:
- `tsconfig.json` → TypeScript（vitest / jest）
- `pyproject.toml` / `setup.py` → Python（pytest）
- `go.mod` → Go（go test）
- `Cargo.toml` → Rust（cargo test）
- `pom.xml` → Java（mvn test）

### Step 4: タスクごとの実装ループ

各タスクに対して以下を実行:

#### 4a. サブエージェントディスパッチ
- `implementer` エージェントを**新鮮なサブエージェント**として起動
- タスク定義と設計ドキュメントを入力として渡す

#### 4b. TDDサイクル（implementer が実行）
1. **RED**: 失敗するテストを書く → テスト実行 → **失敗を確認**
2. **GREEN**: 最小限の実装 → テスト実行 → **成功を確認**
3. **REFACTOR**: リファクタリング → テスト実行 → **成功を維持**

#### 4c. 仕様準拠レビュー
- `spec-reviewer` エージェントを起動
- 計画との差異をチェック
- CRITICAL/HIGHがあれば修正

#### 4d. コード品質レビュー
- `code-reviewer` エージェントを起動
- 品質チェック
- CRITICAL/HIGHがあれば修正

#### 4e. コミット
```
feat($ARGUMENTS): <タスクの説明>
```

### Step 5: 統合テスト

全タスク完了後:
1. 全テストを実行
2. 全通過を確認
3. 失敗があれば修正

### Step 6: 次のステップ案内

「実装が完了しました。次のステップ:」
- `/review` でレビューを実行
- `/finish` でブランチを完了

## ハードゲート

- 失敗するテストなしにプロダクションコードを書かない
- レビューをスキップしない
- CRITICAL問題未解決のまま次のタスクに進まない

## $ARGUMENTS が未指定の場合

`docs/impl-plan/` 内の最新ドキュメントから対象フィーチャーを推定。推定できない場合はユーザーに確認。
