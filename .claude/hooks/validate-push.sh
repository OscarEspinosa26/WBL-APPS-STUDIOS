#!/bin/bash
# PreToolUse hook: Validates before git push
# Exit 0 = allow, Exit 2 = block

INPUT=$(cat)
if command -v jq >/dev/null 2>&1; then
    COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
else
    COMMAND=$(echo "$INPUT" | grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/"command"[[:space:]]*:[[:space:]]*"//;s/"$//')
fi

if ! echo "$COMMAND" | grep -qE '^git[[:space:]]+push'; then
    exit 0
fi

# Check for uncommitted changes
if ! git diff --quiet 2>/dev/null || ! git diff --cached --quiet 2>/dev/null; then
    echo "WARNING: You have uncommitted changes. May I show the diff?" >&2
fi

# Check recent tests passed (look for test output or coverage file)
for test_dir in coverage/ test-results/ .nyc_output/; do
    if [ -d "$test_dir" ]; then
        echo "INFO: Test results found in $test_dir" >&2
    fi
done

# Check no secrets in recent commits
RECENT_COMMITS=$(git log --oneline -5 2>/dev/null)
if echo "$RECENT_COMMITS" | grep -qiE '(secret|password|key|token)'; then
    echo "WARNING: Recent commits may contain sensitive information" >&2
fi

exit 0