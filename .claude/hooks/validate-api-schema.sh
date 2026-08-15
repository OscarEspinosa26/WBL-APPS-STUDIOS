#!/bin/bash
# PreToolUse hook: Validate API schema files
INPUT=$(cat)
if ! echo "$INPUT" | grep -qiE 'openapi|swagger|schema|api'; then
    exit 0
fi
API_FILES=$(find . -name "*openapi*" -o -name "*swagger*" -o -name "*api-schema*" 2>/dev/null)
if [ -n "$API_FILES" ]; then
    for file in $API_FILES; do
        if [[ "$file" == *.json ]] || [[ "$file" == *.yml ]] || [[ "$file" == *.yaml ]]; then
            if ! python3 -c "import yaml; yaml.safe_load(open('$file'))" 2>/dev/null && ! python3 -m json.tool "$file" >/dev/null 2>&1; then
                echo "BLOCKED: Invalid API schema in $file" >&2
                exit 2
            fi
        fi
    done
fi
exit 0