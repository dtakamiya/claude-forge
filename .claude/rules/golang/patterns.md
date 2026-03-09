---
paths:
  - "**/*.go"
---

# Go パターン

## リポジトリパターン

```go
type UserRepository interface {
    FindAll(ctx context.Context) ([]*User, error)
    FindByID(ctx context.Context, id string) (*User, error)
    Create(ctx context.Context, user *User) error
    Update(ctx context.Context, user *User) error
    Delete(ctx context.Context, id string) error
}
```

## オプションパターン

```go
type Option func(*Config)

func WithTimeout(d time.Duration) Option {
    return func(c *Config) {
        c.Timeout = d
    }
}

func NewService(opts ...Option) *Service {
    cfg := defaultConfig()
    for _, opt := range opts {
        opt(cfg)
    }
    return &Service{config: cfg}
}
```

## APIレスポンスフォーマット

```go
type Response[T any] struct {
    Success bool   `json:"success"`
    Data    T      `json:"data,omitempty"`
    Error   string `json:"error,omitempty"`
    Meta    *Meta  `json:"meta,omitempty"`
}

type Meta struct {
    Total int `json:"total"`
    Page  int `json:"page"`
    Limit int `json:"limit"`
}
```

## 依存性注入

```go
type UserService struct {
    repo   UserRepository
    logger *slog.Logger
}

func NewUserService(repo UserRepository, logger *slog.Logger) *UserService {
    return &UserService{
        repo:   repo,
        logger: logger,
    }
}
```

## バリデーション

```go
func (u *UserCreate) Validate() error {
    if u.Name == "" {
        return errors.New("name is required")
    }
    if len(u.Name) > 100 {
        return errors.New("name must be 100 characters or less")
    }
    if !isValidEmail(u.Email) {
        return errors.New("invalid email format")
    }
    return nil
}
```
