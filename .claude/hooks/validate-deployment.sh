#!/bin/bash
# PreToolUse hook: Validate before deployment
INPUT=$(cat)
if ! echo "$INPUT" | grep -qiE '(deploy|release|publish|launch)'; then
    exit 0
fi
WARNINGS=""
# Check env vars exist
if [ -f ".env.production" ] && grep -qE '\$\{[A-Z_]+\}' .env.production 2>/dev/null; then
    WARNINGS="$WARNINGS\nDEPLOY: Environment variables may not be set for production"
fi
# Check recent test status
if [ -d "coverage" ] || [ -f "coverage.json" ] || [ -f "test-results.xml" ]; then
    echo "INFO: Test results found for deployment validation" >&2
fi
# Check CHANGELOG
if ! grep -qE "$(git describe --tags --abbrev=0 2>/dev/null)" CHANGELOG.md 2>/dev/null; then
    WARNINGS="$WARNINGS\nDEPLOY: Current version may not be in CHANGELOG"
fi
if [ -n "$WARNINGS" ]; then
    echo -e "=== Deployment Validation ===$WARNINGS\n============================" >&2
fi
exit 0