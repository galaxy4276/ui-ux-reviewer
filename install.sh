#!/bin/bash
# UI/UX Reviewer Skill Installer for Claude Code
# Usage: bash install.sh

set -e

SKILL_DIR="$HOME/.claude/skills/ui-ux-reviewer"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🎨 Installing ui-ux-reviewer skill for Claude Code..."

# Create skill directory
mkdir -p "$SKILL_DIR/references"

# Copy files
cp "$REPO_DIR/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$REPO_DIR/references/"*.md "$SKILL_DIR/references/"

echo "✅ Installed to $SKILL_DIR"
echo ""
echo "Reload Claude Code and use triggers like:"
echo "  - \"UX 리뷰해줘\""
echo "  - \"ux review\""
echo "  - \"ui audit\""
echo "  - \"이 화면 괜찮아?\""
