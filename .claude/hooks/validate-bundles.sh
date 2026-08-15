#!/bin/bash
# PreToolUse hook: Validate build bundles
# Only triggers on build commands

INPUT=$(cat)
if ! echo "$INPUT" | grep -qiE 'build'; then
    exit 0
fi

WARNINGS=""

# Check bundle sizes if dist exists
if [ -d "dist" ]; then
    for f in dist/**/*.js; do
        if [ -f "$f" ]; then
            SIZE=$(wc -c < "$f")
            if [ "$SIZE" -gt 500000 ]; then
                WARNINGS="$WARNINGS\nBUNDLE: $f is $(echo "scale=1; $SIZE/1024" | bc)KB — consider code splitting"
            fi
        fi
    done
fi

if [ -n "$WARNINGS" ]; then
    echo -e "=== Build Validation ===$WARNINGS\n===================" >&2
fi

exit 0