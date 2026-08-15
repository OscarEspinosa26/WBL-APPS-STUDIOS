#!/bin/bash
# PostToolUse hook: Check test coverage after code changes
INPUT=$(cat)
if ! echo "$INPUT" | grep -qiE '(write|edit|code|src)'; then
    exit 0
fi
WARNINGS=""
# Check if coverage directory exists
if [ -d "coverage" ] || [ -d ".nyc_output" ] || [ -d "test-results" ]; then
    echo "INFO: Test coverage artifacts found" >&2
fi
# Flag if new code without tests
if echo "$INPUT" | grep -qiE '(src/|api/)'; then
    TEST_FILES=$(find . -path "*/test*" -o -path "*/spec*" -o -path "*/__tests__*" 2>/dev/null | head -1)
    if [ -z "$TEST_FILES" ]; then
        WARNINGS="$WARNINGS\nTESTING: No test directory found — tests recommended for new code"
    fi
fi
if [ -n "$WARNINGS" ]; then
    echo -e "=== Test Coverage Check ===$WARNINGS\n===========================" >&2
fi
exit 0