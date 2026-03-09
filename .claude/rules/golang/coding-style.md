---
paths:
  - "**/*.go"
---

# Go コーディングスタイル

## 基本設定

- Go 1.21+ を対象
- `gofmt` / `goimports` でフォーマット
- `golangci-lint` でリント

## エラーハンドリング

- エラーは必ず処理する（`_` で無視しない）
- カスタムエラー型を定義
- `errors.Is()` / `errors.As()` でエラー比較
- `fmt.Errorf("...: %w", err)` でラップ

```go
if err != nil {
    return fmt.Errorf("failed to create user: %w", err)
}
```

## 構造体

- フィールドは意味のある順序で並べる
- コンストラクタ関数 `New*` を定義
- 不要なエクスポートを避ける

```go
type User struct {
    ID    string
    Name  string
    Email string
}

func NewUser(name, email string) *User {
    return &User{
        ID:    uuid.New().String(),
        Name:  name,
        Email: email,
    }
}
```

## インターフェース

- 小さなインターフェースを定義（1-3メソッド）
- 消費者側でインターフェースを定義
- `interface{}` より型パラメータを使用

```go
type UserReader interface {
    FindByID(ctx context.Context, id string) (*User, error)
}
```

## コンテキスト

- すべての外部呼び出しに `context.Context` を渡す
- コンテキストは第一引数
- 値の埋め込みは最小限に

## パッケージ設計

- フラットな構造を優先
- 循環依存を避ける
- `internal/` で非公開パッケージを管理
