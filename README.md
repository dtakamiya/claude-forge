# AI駆動バックエンド開発基盤

チームで共有するAI駆動開発のワークフロー基盤。要件定義→設計→実装計画→実装(TDD)→レビューの5フェーズをClaude Codeのスラッシュコマンドで駆動し、各フェーズの成果物をMarkdownドキュメントとして管理する。

## 特徴

- **ハードゲート原則**: 設計なしにコードを書かない、テストなしに実装しない
- **サブエージェント駆動**: タスクごとに新鮮なサブエージェントでコンテキスト汚染を防止
- **2段階レビュー**: 仕様準拠チェック + コード品質チェック
- **Git Worktree隔離**: メインブランチを汚さない機能開発
- **言語非依存**: TypeScript/Python/Go等をプラグインで追加可能

## クイックスタート

### 既存プロジェクトへの導入

```bash
# このリポジトリをクローン
git clone <this-repo> enterprise-work

# 対象プロジェクトにインストール
./enterprise-work/install.sh /path/to/your/project
```

### ワークフロー

```
/requirements <feature>  → 要件定義（ソクラテス式対話）
/design <feature>        → リサーチ + 設計
/impl-plan <feature>     → 実装計画（2-5分粒度タスク）
/implement <feature>     → TDD実装（サブエージェント駆動）
/review                  → 2段階レビュー
/finish                  → マージ / PR / 保留 / 破棄
/status                  → 現在のフェーズ確認
```

## リポジトリ構造

```
.claude/
├── commands/           # スラッシュコマンド（7ファイル）
│   ├── requirements.md
│   ├── design.md
│   ├── impl-plan.md
│   ├── implement.md
│   ├── review.md
│   ├── finish.md
│   └── status.md
├── agents/             # 専門サブエージェント（9ファイル）
│   ├── requirements-analyst.md
│   ├── researcher.md
│   ├── architect.md
│   ├── planner.md
│   ├── implementer.md
│   ├── spec-reviewer.md
│   ├── code-reviewer.md
│   ├── security-reviewer.md
│   └── build-error-resolver.md
├── rules/              # 常時適用ルール
│   ├── common/         # 言語非依存ルール
│   ├── typescript/     # TypeScript固有ルール
│   ├── python/         # Python固有ルール
│   └── golang/         # Go固有ルール
└── settings.json

docs/
├── templates/          # ドキュメントテンプレート
├── requirements/       # 要件ドキュメント
├── design/             # 設計ドキュメント
├── impl-plan/          # 実装計画
└── reviews/            # レビューレポート
```

## ハードゲート

各フェーズ間には以下のハードゲートが設定されている:

| ゲート | 条件 |
|--------|------|
| 設計ゲート | 承認済み要件ドキュメントが必要 |
| 実装計画ゲート | 承認済み設計ドキュメントが必要 |
| テストゲート | 失敗テストなしにコードを書かない |
| レビューゲート | CRITICAL/HIGH未解決なら停止 |
| マージゲート | レビュー完了が必要 |

## 言語対応

| 言語 | 検出ファイル | テストランナー | リンター |
|------|------------|---------------|---------|
| TypeScript | `tsconfig.json` | vitest / jest | eslint |
| Python | `pyproject.toml` | pytest | ruff |
| Go | `go.mod` | go test | golangci-lint |

## カスタマイズ

### 言語ルールの追加

`.claude/rules/<lang>/` ディレクトリに以下を作成:
- `coding-style.md` - 言語固有のコーディングスタイル
- `testing.md` - テストフレームワークと規約
- `patterns.md` - デザインパターンと慣用句

### エージェントのカスタマイズ

`.claude/agents/` 内のエージェント定義を編集して、チーム固有の規約やチェック項目を追加。

## ライセンス

MIT
