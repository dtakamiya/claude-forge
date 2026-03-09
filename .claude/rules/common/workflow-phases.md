# ワークフローフェーズ遷移ルール

## フェーズ順序

```
requirements → design → impl-plan → implement → review → finish
```

## ハードゲート

以下のゲートは**絶対に**スキップしてはならない:

### 1. 設計ゲート
- **条件**: `docs/requirements/` に承認済みドキュメントが存在すること
- **制約**: 設計承認なしにコードを書かない
- **確認方法**: ドキュメントの `status: Approved` を確認

### 2. 実装計画ゲート
- **条件**: `docs/design/` に承認済みドキュメントが存在すること
- **制約**: 実装計画なしに実装を開始しない

### 3. テストゲート
- **条件**: 各プロダクションコードに対応する失敗テストが先に存在すること
- **制約**: 失敗するテストなしにプロダクションコードを書かない
- **パターン**: RED → GREEN → REFACTOR

### 4. レビューゲート
- **条件**: CRITICAL/HIGH問題が全て解決済みであること
- **制約**: 未解決のCRITICAL/HIGH問題があるまま次フェーズに進まない

### 5. マージゲート
- **条件**: レビュー完了（APPROVE or APPROVE WITH CHANGES）であること
- **制約**: レビューなしにマージ/PR作成をしない

## トレーサビリティ

各ドキュメントは入力元ドキュメントへの参照を含むこと:

```
requirements → design → impl-plan → code → review
```

監査証跡として、各成果物のヘッダーに以下を記載:
- `reference`: 入力元ドキュメントのパス
- `created`: 作成日
- `status`: Draft / Approved / Superseded

## フェーズ判定ロジック

現在のフェーズは `docs/` 内のドキュメント存在で判定:

1. `docs/requirements/` にドキュメントなし → **未開始**
2. `docs/requirements/` あり、`docs/design/` なし → **要件定義完了**
3. `docs/design/` あり、`docs/impl-plan/` なし → **設計完了**
4. `docs/impl-plan/` あり、実装未着手 → **実装計画完了**
5. worktree上で作業中 → **実装中**
6. `docs/reviews/` にレポートあり → **レビュー完了**
7. マージ/PR済み → **完了**
