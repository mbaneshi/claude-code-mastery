#!/bin/bash
# Hook: Auto-format files after edits
# Usage: PostToolUse hook matcher "Edit|Write"

FILE_PATH=$(jq -r '.tool_input.file_path // empty' < /dev/stdin)

if [ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ]; then
  exit 0
fi

case "$FILE_PATH" in
  *.rs)
    rustfmt "$FILE_PATH" 2>/dev/null
    ;;
  *.ts|*.tsx|*.js|*.jsx|*.json|*.md|*.yaml|*.yml)
    npx prettier --write "$FILE_PATH" 2>/dev/null
    ;;
  *.py)
    ruff format "$FILE_PATH" 2>/dev/null
    ;;
esac

exit 0
