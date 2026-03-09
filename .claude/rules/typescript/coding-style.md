---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.js"
  - "**/*.jsx"
---

# TypeScript コーディングスタイル

## 基本設定

- `strict: true` を必須とする
- `noImplicitAny: true`
- `strictNullChecks: true`

## 型定義

- `any` の使用を禁止（`unknown` を使用）
- 戻り値の型を明示（推論に頼らない）
- `interface` をオブジェクト型に優先（`type` は合成型に使用）
- ジェネリクスに意味のある名前を付ける（`T` → `TItem` 等）

## イミュータビリティ

- `const` をデフォルトで使用（`let` は必要な場合のみ）
- `readonly` プロパティを積極的に使用
- `Readonly<T>`, `ReadonlyArray<T>` を活用
- スプレッド構文でオブジェクト/配列を更新

```typescript
// NG
user.name = "new name";

// OK
const updatedUser = { ...user, name: "new name" };
```

## エラーハンドリング

- `unknown` 型でcatchし、型ガードで処理
- Result型パターンを検討（副作用のない関数）

```typescript
catch (error: unknown) {
  if (error instanceof AppError) { ... }
}
```

## 非同期処理

- `async/await` を優先（`.then()` チェーンは避ける）
- `Promise.all()` で並列実行
- エラーハンドリングを忘れない

## インポート

- 名前付きインポートを使用（`import { X }` ）
- バレルファイル（`index.ts`）は浅い階層のみ
- 循環インポートを避ける
