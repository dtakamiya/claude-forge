---
allowed-tools:
  - Read
  - Glob
  - Grep
  - Write
  - Edit
  - WebSearch
  - WebFetch
  - Bash
disable-model-invocation: true
argument-hint: "<feature-name>"
---

# /design - リサーチ＋設計

フィーチャー「$ARGUMENTS」の設計を開始します。

## 前提条件チェック

1. `docs/requirements/` に「$ARGUMENTS」の承認済み要件ドキュメントが存在するか確認
2. 存在しない場合: 「先に `/requirements $ARGUMENTS` を実行してください」と案内して**停止**

## 手順

### Phase 1: リサーチ（researcher エージェント）

`researcher` エージェントをサブエージェントとして起動し、以下を調査:

1. **GitHubコード検索**: `gh search repos` / `gh search code` で既存実装を検索
2. **Web検索**: アーキテクチャパターン、ベストプラクティスを調査
3. **パッケージレジストリ検索**: 関連ライブラリを検索（npm / PyPI / pkg.go.dev 等）

### Phase 2: 設計（architect エージェント）

リサーチ結果を入力として `architect` エージェントを起動:

1. リサーチ結果に基づくアーキテクチャ設計
2. **2-3案を提示**し、各案のトレードオフを明示
3. 推奨案を明示し、理由を説明
4. ADR（Architecture Decision Record）を作成

### Phase 3: ユーザー承認

設計案をユーザーに提示し、承認を待ちます:
- 案の選択
- 修正要望があれば反映
- 承認後にドキュメントを保存

### Phase 4: ドキュメント保存

1. `docs/templates/design.template.md` をテンプレートとして使用
2. `docs/design/YYYY-MM-DD-$ARGUMENTS.md` に保存
3. ステータスを `Approved` に設定

## 出力セクション

1. 要件参照（requirements ドキュメントへのリンク）
2. リサーチ結果
3. アーキテクチャ設計（コンポーネント図・データフロー・データモデル）
4. API設計
5. ADR（Architecture Decision Records）
6. 技術選定と理由
7. リスク・セキュリティ・パフォーマンス考慮

## ハードゲート

- **絶対にコードを書かない**
- 設計の承認なしに次フェーズに進まない

## $ARGUMENTS が未指定の場合

`docs/requirements/` 内の最新ドキュメントから対象フィーチャーを推定。推定できない場合はユーザーに確認。
