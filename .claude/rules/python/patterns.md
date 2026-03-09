---
paths:
  - "**/*.py"
---

# Python パターン

## リポジトリパターン

```python
from abc import ABC, abstractmethod

class Repository(ABC, Generic[T]):
    @abstractmethod
    async def find_all(self) -> list[T]: ...

    @abstractmethod
    async def find_by_id(self, id: str) -> T | None: ...

    @abstractmethod
    async def create(self, data: dict) -> T: ...

    @abstractmethod
    async def update(self, id: str, data: dict) -> T: ...

    @abstractmethod
    async def delete(self, id: str) -> None: ...
```

## Result型パターン

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Ok(Generic[T]):
    value: T

@dataclass(frozen=True)
class Err(Generic[E]):
    error: E

Result = Ok[T] | Err[E]
```

## APIレスポンスフォーマット

```python
@dataclass(frozen=True)
class ApiResponse(Generic[T]):
    success: bool
    data: T | None = None
    error: str | None = None
    meta: dict | None = None
```

## 依存性注入

```python
# コンストラクタインジェクション
class UserService:
    def __init__(
        self,
        user_repo: UserRepository,
        logger: Logger,
    ) -> None:
        self._user_repo = user_repo
        self._logger = logger
```

## バリデーション（Pydantic推奨）

```python
from pydantic import BaseModel, EmailStr

class UserCreate(BaseModel):
    name: str = Field(min_length=1, max_length=100)
    email: EmailStr
    age: int | None = Field(default=None, gt=0)
```
