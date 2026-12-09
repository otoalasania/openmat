#!/bin/bash
# Blocks Claude from editing sensitive files.

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')

PROTECTED_PATTERNS=(".env" "pnpm-lock.yaml" ".git/" ".github/workflows/")

for pattern in "${PROTECTED_PATTERNS[@]}"; do
  if [[ "$FILE_PATH" == *"$pattern"* ]]; then
    echo "Blocked: $FILE_PATH is protected ('$pattern'). Ask Oto if this change is really needed." >&2
    exit 2
  fi
done

exit 0
