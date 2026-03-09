---
paths:
  - "**/*.go"
---

# Go テスト

## テストフレームワーク

- **標準**: `testing` パッケージ
- **アサーション**: `testify`（推奨）
- **モック**: `testify/mock` / `gomock`

## テスト構成

```
pkg/
  user/
    service.go
    service_test.go      # 同パッケージ
    service_integration_test.go
```

## テストパターン

```go
func TestUserService_CreateUser(t *testing.T) {
    t.Run("returns user when valid input", func(t *testing.T) {
        // Arrange
        // Act
        // Assert
    })

    t.Run("returns error when duplicate email", func(t *testing.T) {
        // Arrange
        // Act
        // Assert
    })
}
```

## テーブル駆動テスト

```go
func TestValidateEmail(t *testing.T) {
    tests := []struct {
        name    string
        email   string
        wantErr bool
    }{
        {"valid email", "user@example.com", false},
        {"empty email", "", true},
        {"no at sign", "invalid", true},
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            err := ValidateEmail(tt.email)
            if (err != nil) != tt.wantErr {
                t.Errorf("ValidateEmail(%q) error = %v, wantErr %v", tt.email, err, tt.wantErr)
            }
        })
    }
}
```

## 実行コマンド

```bash
# 全テスト
go test ./...

# 特定パッケージ
go test ./pkg/user/... -v

# カバレッジ
go test ./... -coverprofile=coverage.out
go tool cover -html=coverage.out

# レース検出
go test -race ./...
```
