---
paths:
  - "**/*.py"
---

# Python テスト

## テストフレームワーク

- **推奨**: pytest
- **モック**: pytest-mock / unittest.mock

## テスト構成

```
src/
  module/
    __init__.py
    service.py
tests/
  unit/
    test_service.py
  integration/
    test_api.py
  e2e/
    test_flow.py
  conftest.py           # 共通フィクスチャ
```

## テストパターン

```python
class TestUserService:
    def test_create_user_returns_user_when_valid_input(self):
        # Arrange
        # Act
        # Assert
        pass

    def test_create_user_raises_error_when_duplicate_email(self):
        # Arrange
        # Act & Assert
        with pytest.raises(DuplicateEmailError):
            ...
```

## フィクスチャ

```python
@pytest.fixture
def user_service(mock_repo: MockUserRepo) -> UserService:
    return UserService(repo=mock_repo)
```

## 実行コマンド

```bash
# 全テスト
python -m pytest

# 特定ファイル
python -m pytest tests/unit/test_service.py -v

# カバレッジ
python -m pytest --cov=src --cov-report=term-missing

# マーカー指定
python -m pytest -m "not slow"
```
