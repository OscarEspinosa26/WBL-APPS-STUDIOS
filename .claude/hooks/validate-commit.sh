#!/bin/bash
# Claude Code PreToolUse hook: Validates git commit commands
# Exit 0 = allow, Exit 2 = block

INPUT=$(cat)

# Parse command
if command -v jq >/dev/null 2>&1; then
    COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
else
    COMMAND=$(echo "$INPUT" | grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/"command"[[:space:]]*:[[:space:]]*"//;s/"$//')
fi

# Only process git commit commands
if ! echo "$COMMAND" | grep -qE '^git[[:space:]]+commit'; then
    exit 0
fi

STAGED=$(git diff --cached --name-only 2>/dev/null)
if [ -z "$STAGED" ]; then
    exit 0
fi

WARNINGS=""

# Check design/architecture docs for required sections
DESIGN_FILES=$(echo "$STAGED" | grep -E '^(design|docs/architecture)/')
if [ -n "$DESIGN_FILES" ]; then
    while IFS= read -r file; do
        if [[ "$file" == *.md ]] && [ -f "$file" ]; then
            for section in "Overview" "Requirements" "Architecture" "Dependencies" "Acceptance Criteria"; do
                if ! grep -qi "$section" "$file"; then
                    WARNINGS="$WARNINGS\nDOC: $file missing required section: $section"
                fi
            done
        fi
    done <<< "$DESIGN_FILES"
fi

# Validate JSON files
DATA_FILES=$(echo "$STAGED" | grep -E '\.json$')
if [ -n "$DATA_FILES" ]; then
    PYTHON_CMD=""
    for cmd in python python3 py; do
        if command -v "$cmd" >/dev/null 2>&1; then
            PYTHON_CMD="$cmd"
            break
        fi
    done
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if [ -n "$PYTHON_CMD" ]; then
                if ! "$PYTHON_CMD" -m json.tool "$file" > /dev/null 2>&1; then
                    echo "BLOCKED: $file is not valid JSON" >&2
                    exit 2
                fi
            fi
        fi
    done <<< "$DATA_FILES"
fi

# Check for hardcoded secrets/secrets patterns
if echo "$STAGED" | grep -qE '\.(env|conf|config|yml|yaml|json)$'; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if grep -qiE '(password|secret|api_key|token|access_key)[[:space:]]*[:=][[:space:]]*["\x27]?[a-zA-Z0-9]' "$file" 2>/dev/null; then
                echo "BLOCKED: $file may contain hardcoded secrets" >&2
                exit 2
            fi
        fi
    done <<< "$(echo "$STAGED" | grep -E '\.(env|conf|config|yml|yaml|json)$')"
fi

# Check for secrets in code
SRC_FILES=$(echo "$STAGED" | grep -E '^src/')
if [ -n "$SRC_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if grep -nE '(password|secret|api_key|token)[[:space:]]*[:=][[:space:]]*["'"'"'][^$]{"'"'"']' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nSECURITY: $file may contain hardcoded secrets"
            fi
        fi
    done <<< "$SRC_FILES"
fi

if [ -n "$WARNINGS" ]; then
    echo -e "=== Commit Validation Warnings ===$WARNINGS\n================================" >&2
fi

exit 0