#!/usr/bin/env bash
set -euo pipefail

# AI駆動バックエンド開発基盤 - セットアップスクリプト
# 既存プロジェクトにこの基盤を導入するためのスクリプト

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.}"

echo "=== AI駆動バックエンド開発基盤 セットアップ ==="
echo ""

# ターゲットディレクトリの確認
if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: ディレクトリが存在しません: $TARGET_DIR"
    exit 1
fi

TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
echo "ターゲット: $TARGET_DIR"

# Git リポジトリの確認
if [ ! -d "$TARGET_DIR/.git" ]; then
    echo "Warning: Git リポジトリではありません。git init を実行しますか？ [y/N]"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        git -C "$TARGET_DIR" init
    else
        echo "中止しました。"
        exit 1
    fi
fi

# 言語選択
echo ""
echo "プロジェクトの言語を選択してください（複数可、カンマ区切り）:"
echo "  1) TypeScript"
echo "  2) Python"
echo "  3) Go"
echo "  4) なし（共通ルールのみ）"
echo ""
read -rp "選択 [1-4]: " lang_choice

# ディレクトリ作成
echo ""
echo "ディレクトリを作成中..."
mkdir -p "$TARGET_DIR/.claude/commands"
mkdir -p "$TARGET_DIR/.claude/agents"
mkdir -p "$TARGET_DIR/.claude/rules/common"
mkdir -p "$TARGET_DIR/docs/templates"
mkdir -p "$TARGET_DIR/docs/plans"
mkdir -p "$TARGET_DIR/docs/requirements"
mkdir -p "$TARGET_DIR/docs/design"
mkdir -p "$TARGET_DIR/docs/impl-plan"
mkdir -p "$TARGET_DIR/docs/reviews"

# 共通ファイルのコピー
echo "共通ファイルをコピー中..."

# コマンド
cp "$SCRIPT_DIR/.claude/commands/"*.md "$TARGET_DIR/.claude/commands/"

# エージェント
cp "$SCRIPT_DIR/.claude/agents/"*.md "$TARGET_DIR/.claude/agents/"

# 共通ルール
cp "$SCRIPT_DIR/.claude/rules/common/"*.md "$TARGET_DIR/.claude/rules/common/"

# テンプレート
cp "$SCRIPT_DIR/docs/templates/"*.md "$TARGET_DIR/docs/templates/"

# settings.json（既存がなければ）
if [ ! -f "$TARGET_DIR/.claude/settings.json" ]; then
    cp "$SCRIPT_DIR/.claude/settings.json" "$TARGET_DIR/.claude/settings.json"
fi

# 言語別ルールのコピー
copy_lang_rules() {
    local lang="$1"
    local dir_name="$2"
    if [ -d "$SCRIPT_DIR/.claude/rules/$dir_name" ]; then
        echo "  $lang ルールをコピー中..."
        mkdir -p "$TARGET_DIR/.claude/rules/$dir_name"
        cp "$SCRIPT_DIR/.claude/rules/$dir_name/"*.md "$TARGET_DIR/.claude/rules/$dir_name/"
    fi
}

IFS=',' read -ra LANGS <<< "$lang_choice"
for lang in "${LANGS[@]}"; do
    lang=$(echo "$lang" | tr -d ' ')
    case "$lang" in
        1) copy_lang_rules "TypeScript" "typescript" ;;
        2) copy_lang_rules "Python" "python" ;;
        3) copy_lang_rules "Go" "golang" ;;
        4) ;; # 共通のみ
        *) echo "  不明な選択: $lang (スキップ)" ;;
    esac
done

# CLAUDE.md の生成（既存がなければ）
if [ ! -f "$TARGET_DIR/CLAUDE.md" ]; then
    echo "CLAUDE.md を生成中..."
    cat > "$TARGET_DIR/CLAUDE.md" << 'CLAUDE_EOF'
# プロジェクト名

## 概要

<!-- プロジェクトの説明 -->

## ワークフロー

このプロジェクトはAI駆動開発ワークフローを使用します。

```
/requirements → /design → /impl-plan → /implement → /review → /finish
```

詳細は `.claude/rules/common/workflow-phases.md` を参照。

## プロジェクト構造

<!-- プロジェクト固有の構造を記述 -->

## 開発ガイド

<!-- プロジェクト固有の開発ガイドを記述 -->
CLAUDE_EOF
fi

# .gitignore の更新
if [ -f "$TARGET_DIR/.gitignore" ]; then
    if ! grep -q ".claude/settings.local.json" "$TARGET_DIR/.gitignore" 2>/dev/null; then
        echo "" >> "$TARGET_DIR/.gitignore"
        echo "# Claude Code" >> "$TARGET_DIR/.gitignore"
        echo ".claude/settings.local.json" >> "$TARGET_DIR/.gitignore"
    fi
else
    cat > "$TARGET_DIR/.gitignore" << 'GITIGNORE_EOF'
# Claude Code
.claude/settings.local.json
GITIGNORE_EOF
fi

echo ""
echo "=== セットアップ完了 ==="
echo ""
echo "次のステップ:"
echo "  1. CLAUDE.md を編集してプロジェクト情報を記入"
echo "  2. /status で初期状態を確認"
echo "  3. /requirements <feature> で要件定義を開始"
