#!/bin/bash
# PostToolUse hook: Security scan on code changes
# Exit 0 = pass, Exit 2 = block

INPUT=$(cat)
if command -v jq >/dev/null 2>&1; then
    COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
    FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty' 2>/dev/null)
else
    COMMAND=$(echo "$INPUT" | grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/"command"[[:space:]]*:[[:space:]]*"//;s/"$//')
    FILE_PATH=""
fi

# Only scan code-related operations
if ! echo "$COMMAND" | grep -qiE '(write|edit|save|code|src|api)'; then
    exit 0
fi

WARNINGS=""

# Find recently modified files (last 5 minutes)
RECENT_FILES=$(find . -name "*.js" -o -name "*.ts" -o -name "*.py" -o -name "*.jsx" -o -name "*.tsx" -o -name "*.jsx" -newer /tmp/.scan_marker 2>/dev/null)
touch /tmp/.scan_marker 2>/dev/null

# Check for common security issues
if [ -n "$RECENT_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            # SQL injection check
            if grep -nE '(query|execute|cursor\.execute).*%.*\+' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nSECURITY: Possible SQL injection in $file"
            fi
            # eval/exec check
            if grep -nE '\b(eval|exec|Function\()|setTimeout\(' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nSECURITY: eval/exec usage in $file"
            fi
            # Hardcoded credentials
            if grep -inE '(api_key|secret|password|token)[[:space:]]*=.*["'"'"']' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nSECURITY: Possible hardcoded credentials in $file"
            fi
        fi
    done <<< "$RECENT_FILES"
fi

if [ -n "$WARNINGS" ]; then
    echo -e "=== Security Scan Warnings ===$WARNINGS\n============================" >&2
fi

exit 0