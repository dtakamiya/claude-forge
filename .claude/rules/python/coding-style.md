---
paths:
  - "**/*.py"
---

# Python コーディングスタイル

## 基本設定

- Python 3.10+ を対象
- 型ヒントを必須とする
- `ruff` でフォーマット＋リント

## 型ヒント

- すべての関数に引数と戻り値の型ヒントを付ける
- `Any` の使用を避ける
- `TypeAlias`, `TypeVar`, `Protocol` を活用

```python
def get_user(user_id: str) -> User | None:
    ...
```

## イミュータビリティ

- `dataclasses(frozen=True)` を使用
- `tuple` を `list` より優先（不変の場合）
- `MappingProxyType` で辞書を不変に

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class User:
    name: str
    email: str
```

## エラーハンドリング

- カスタム例外クラスを定義
- `except Exception` は最上位のみ
- 具体的な例外をキャッチ

```python
class AppError(Exception):
    def __init__(self, message: str, code: str):
        super().__init__(message)
        self.code = code
```

## インポート

- 標準ライブラリ → サードパーティ → ローカル の順
- `from module import *` は禁止
- 相対インポートは同一パッケージ内のみ

## 非同期処理

- `asyncio` を使用
- `async/await` パターン
- `asyncio.gather()` で並列実行
