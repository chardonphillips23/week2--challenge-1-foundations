#!/usr/bin/env bash
set -euo pipefail

PAYLOAD=$(cat)
COMMAND=$(printf '%s' "$PAYLOAD" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
except Exception:
    data = {}
tool_input = data.get("tool_input") or {}
cmd = tool_input.get("command") or data.get("command") or ""
print(cmd)
')

if [[ -z "$COMMAND" ]]; then
  printf '{"decision":"allow"}\n'
  exit 0
fi

if printf '%s' "$COMMAND" | grep -Eq '(^|[[:space:];|&])(sudo[[:space:]]+)?rm([[:space:]]|$)'; then
  printf '{"decision":"deny","reason":"Blocked destructive rm command by PreToolUse hook."}\n'
  exit 0
fi

printf '{"decision":"allow","reason":"Command passed safety check."}\n'
