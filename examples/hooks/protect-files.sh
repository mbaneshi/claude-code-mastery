#!/bin/bash
# Hook: Block edits to protected files
# Usage: PreToolUse hook matcher "Edit|Write"

PROTECTED_PATTERNS=(
  "*.lock"
  ".env*"
  ".github/workflows/*"
)

FILE_PATH=$(jq -r '.tool_input.file_path // .tool_input.path // empty' < /dev/stdin)

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == $pattern ]]; then
    echo "Blocked: $FILE_PATH matches protected pattern '$pattern'" >&2
    exit 2
  fi
done

exit 0
