#!/bin/bash
# PostToolUse hook: Log agent actions
INPUT=$(cat)
if command -v jq >/dev/null 2>&1; then
    TOOL=$(echo "$INPUT" | jq -r '.tool_name // empty' 2>/dev/null)
    echo "[LOG] Tool: $TOOL — $(date -u '+%Y-%m-%dT%H:%M:%SZ')" >> production/session-logs/agent-activity.log 2>/dev/null
fi
exit 0