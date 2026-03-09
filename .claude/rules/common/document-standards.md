# ドキュメント標準

## ファイル命名規則

```
docs/<phase>/YYYY-MM-DD-<feature-name>.md
```

例:
- `docs/requirements/2026-03-10-user-auth.md`
- `docs/design/2026-03-10-user-auth.md`
- `docs/impl-plan/2026-03-10-user-auth.md`
- `docs/reviews/2026-03-10-user-auth-review.md`

## 必須メタデータ

すべてのドキュメントのヘッダーに以下を含めること:

```markdown
---
title: <ドキュメントタイトル>
feature: <フィーチャー名>
phase: requirements | design | impl-plan | review
reference: <入力元ドキュメントのパス>
created: YYYY-MM-DD
status: Draft | Approved | Superseded
---
```

## ステータス遷移

```
Draft → Approved → Superseded
```

- **Draft**: 作成中・レビュー待ち
- **Approved**: ユーザー承認済み（次フェーズへの入力として使用可能）
- **Superseded**: 新しいバージョンに置き換えられた

## ドキュメント保存ルール

1. テンプレートは `docs/templates/` から取得
2. ユーザー承認後にステータスを `Approved` に変更
3. 既存ドキュメントを更新する場合は旧版を `Superseded` に変更
4. フィーチャー名はケバブケース（例: `user-auth`, `payment-integration`）
