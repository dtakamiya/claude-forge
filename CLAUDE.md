# AI駆動バックエンド開発基盤

AI駆動開発のワークフロー基盤。要件定義→設計→実装計画→実装(TDD)→レビューの5フェーズをスラッシュコマンドで駆動し、各フェーズの成果物をMarkdownドキュメントとして管理する。

## ワークフロー概要

```
/requirements → /design → /impl-plan → /implement → /review → /finish
```

### フェーズ

| フェーズ | コマンド | 成果物 |
|---------|---------|--------|
| 要件定義 | `/requirements <feature>` | `docs/requirements/YYYY-MM-DD-<feature>.md` |
| 設計 | `/design <feature>` | `docs/design/YYYY-MM-DD-<feature>.md` |
| 実装計画 | `/impl-plan <feature>` | `docs/impl-plan/YYYY-MM-DD-<feature>.md` |
| 実装 | `/implement <feature>` | コード + テスト（worktree上） |
| レビュー | `/review` | `docs/reviews/YYYY-MM-DD-<feature>-review.md` |
| 完了 | `/finish` | マージ / PR / 保留 / 破棄 |
| 状態確認 | `/status` | 現在のフェーズ表示 |

### ハードゲート原則

- 設計が承認されるまでコードを書かない
- 失敗するテストなしにプロダクションコードを書かない
- レビューをスキップしない
- CRITICAL/HIGH問題が未解決のまま進めない

### サブエージェント駆動開発

- タスクごとに新鮮なサブエージェントをディスパッチ（コンテキスト汚染防止）
- 2段階レビュー: 仕様準拠チェック → コード品質チェック
- タスク粒度: 2-5分単位の小さなタスク

### Git Worktree隔離

- 機能開発はworktreeで隔離して実施
- メインブランチを汚さない
- 完了時に4つの選択肢を提示（マージ/PR作成/保留/破棄）

## プロジェクト構造

```
.claude/commands/   - スラッシュコマンド（各フェーズ）
.claude/agents/     - 専門サブエージェント
.claude/rules/      - 常時適用ルール（common/ + 言語別）
docs/               - フェーズ成果物ドキュメント
docs/templates/     - ドキュメントテンプレート
```

## 言語対応

言語非依存の汎用基盤。以下の言語ルールをプラグイン可能:
- TypeScript (`rules/typescript/`)
- Python (`rules/python/`)
- Go (`rules/golang/`)

言語検出: `tsconfig.json` / `pyproject.toml` / `go.mod` / `Cargo.toml` / `pom.xml`

## セットアップ

```bash
./install.sh
```
