# Git ワークフロー

## コミットメッセージフォーマット

```
<type>: <説明>

<任意の本文>
```

Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`

## Git Worktree隔離

機能開発はworktreeで隔離して実施:

```bash
git worktree add -b feature/<name> ../worktrees/<name> main
```

### Worktreeルール

- メインブランチで直接開発しない
- 1機能1worktree
- 完了時にクリーンアップ

## ブランチ命名

```
feature/<feature-name>
fix/<bug-description>
refactor/<target>
```

## コミット粒度

- 1タスク1コミット
- テストと実装は同一コミット
- コミット前にテスト全通過を確認

## プルリクエスト

1. 全コミット履歴を分析
2. `git diff [base-branch]...HEAD` で全変更を確認
3. 包括的なPRサマリーを作成
4. テスト計画を記載
