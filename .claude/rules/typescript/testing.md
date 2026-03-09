---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.js"
  - "**/*.jsx"
---

# TypeScript テスト

## テストフレームワーク

- **推奨**: Vitest（Vite互換、高速）
- **代替**: Jest

## テスト構成

```
src/
  module/
    module.ts
    module.test.ts      # ユニットテスト（コロケーション）
tests/
  integration/          # インテグレーションテスト
  e2e/                  # E2Eテスト
```

## テストパターン

```typescript
describe("ModuleName", () => {
  describe("functionName", () => {
    it("should <expected behavior> when <condition>", () => {
      // Arrange
      // Act
      // Assert
    });
  });
});
```

## モック

- `vi.mock()` / `jest.mock()` で外部依存をモック
- モックは最小限に（実際の実装を優先）
- テストごとにモックをリセット

## 実行コマンド

```bash
# 全テスト
npx vitest run

# 特定ファイル
npx vitest run src/module/module.test.ts

# カバレッジ
npx vitest run --coverage

# ウォッチモード
npx vitest
```
