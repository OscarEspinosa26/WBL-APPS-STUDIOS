#!/bin/bash
# PreToolUse hook: Validate database migrations
INPUT=$(cat)
if ! echo "$INPUT" | grep -qiE 'migration|migrate'; then
    exit 0
fi
WARNINGS=""
MIGRATION_FILES=$(find . -path "*/migrations/*" -name "*.sql" -o -path "*/migrations/*" -name "*.py" -o -path "*/migrations/*" -name "*.js" 2>/dev/null)
if [ -n "$MIGRATION_FILES" ]; then
    for file in $MIGRATION_FILES; do
        if [ -f "$file" ]; then
            # Check for DOWN migration
            if ! grep -qiE '(down|drop|rollback|revert|UNDO|undo)' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nMIGRATION: $file may be missing down/rollback section"
            fi
            # Check for destructive operations
            if grep -qiE '(drop table|drop column|alter table.*drop)' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nMIGRATION: $file contains destructive operations — verify backup strategy"
            fi
        fi
    done
fi
if [ -n "$WARNINGS" ]; then
    echo -e "=== Migration Validation ===$WARNINGS\n========================" >&2
fi
exit 0