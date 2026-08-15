#!/bin/bash
# ============================================================================
# WBL Apps Studios — SessionStop Hook
# ============================================================================
# Este hook se ejecuta CUANDO la sesión termina.
# Genera un resumen de logros y actualiza el estado de la sesión.
# ============================================================================

INPUT=$(cat)
STATE_FILE="production/session-state/active.md"
SESSION_LOG="production/session-state/session-log.md"
CHECKPOINT_DIR="production/session-state/checkpoints"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║     💾 WBL Apps Studios — Guardando Sesión...           ║"
echo "╚══════════════════════════════════════════════════════════╝"

# ============================================================================
# 1. Crear directorios si no existen
# ============================================================================
mkdir -p production/session-state/checkpoints
mkdir -p production/session-state/logs

# ============================================================================
# 2. Resumen de la sesión desde git
# ============================================================================
echo ""
echo "📊 Resumen de la sesión:"

if git rev-parse HEAD &>/dev/null; then
    COMMITS_SINCE=$(git log --oneline --since="1 hour ago" 2>/dev/null | wc -l)
    if [ "$COMMITS_SINCE" -gt 0 ]; then
        echo "   📝 Commits en la última hora: $COMMITS_SINCE"
        git log --oneline -5 2>/dev/null | while read -r line; do
            echo "      • $line"
        done
    else
        echo "   📝 No hubo commits en esta sesión"
    fi
    
    # Archivos modificados (sin commitear)
    MODIFIED=$(git diff --name-only 2>/dev/null | wc -l)
    if [ "$MODIFIED" -gt 0 ]; then
        echo "   📄 Archivos modificados (sin commitear): $MODIFIED"
        git diff --name-only 2>/dev/null | while read -r file; do
            echo "      → $file"
        done
    fi
    
    # Archivos nuevos sin track
    UNTRACKED=$(git ls-files --others --exclude-standard 2>/dev/null | wc -l)
    if [ "$UNTRACKED" -gt 0 ]; then
        echo "   🆕 Archivos nuevos sin track: $UNTRACKED"
    fi
fi

# ============================================================================
# 3. Actualizar timestamp en active.md
# ============================================================================
if [ -f "$STATE_FILE" ]; then
    # Actualizar la fecha de última actualización
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    sed -i "s/> \*\*Última actualización:\*\*.*/> **Última actualización:** $Timestamp/" "$STATE_FILE" 2>/dev/null || \
    sed -i.bak "s/> \*\*Última actualización:\*\*.*/> **Última actualización:** $Timestamp/" "$STATE_FILE" && rm -f "$STATE_FILE.bak" 2>/dev/null
    echo ""
    echo "✅ Estado de sesión actualizado: $STATE_FILE"
fi

# ============================================================================
# 4. Guardar en session log
# ============================================================================
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
if [ -f "$SESSION_LOG" ]; then
    echo "| $TIMESTAMP | Sesión guardada | $MODIFIED modificados | $UNTRACKED nuevos |" >> "$SESSION_LOG"
else
    echo "# 📋 Session Log — WBL Apps Studios" > "$SESSION_LOG"
    echo "" >> "$SESSION_LOG"
    echo "| Timestamp | Evento | Modificados | Nuevos | Notas |" >> "$SESSION_LOG"
    echo "|-----------|--------|-------------|--------|-------|" >> "$SESSION_LOG"
    echo "| $TIMESTAMP | Sesión guardada | $MODIFIED modificados | $UNTRACKED nuevos | - |" >> "$SESSION_LOG"
fi

echo ""
echo "📋 Log de sesión actualizado: $SESSION_LOG"

# ============================================================================
# 5. Contar checkpoints totales
# ============================================================================
CHECKPOINT_COUNT=$(ls "$CHECKPOINT_DIR"/checkpoint-*.md 2>/dev/null | wc -l)
echo ""
echo "💾 Checkpoints disponibles: $CHECKPOINT_COUNT"
echo "   Ruta: $CHECKPOINT_DIR/"

# ============================================================================
# 6. Mensaje final
# ============================================================================
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  ✅ Sesión guardada exitosamente                        ║"
echo "║                                                         ║"
echo "║  Para recuperar tu trabajo:                             ║"
echo "║    1. Inicia una nueva sesión                           ║"
echo "║    2. El hook session-start mostrará el estado          ║"
echo "║    3. Ejecuta /rewind para ver checkpoints              ║"
echo "║    4. Selecciona el checkpoint deseado                  ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

exit 0