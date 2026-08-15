#!/bin/bash
# ============================================================================
# WBL Apps Studios — SessionStart Hook
# ============================================================================
# Este hook se ejecuta automáticamente al inicio de cada sesión.
# Muestra: contexto del proyecto, checkpoints disponibles, estado activo
# ============================================================================

INPUT=$(cat)
PROJECT_DIR=$(pwd)

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║        🌌 WBL Apps Studios — Session Started 🔧         ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "📁 Proyecto: $PROJECT_DIR"
echo "📅 Fecha:   $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

# ============================================================================
# 1. Project Type Check
# ============================================================================
if [ -f ".apps-project-type" ]; then
    PROJECT_TYPE=$(cat .apps-project-type)
    echo "🎯 Tipo de proyecto: $PROJECT_TYPE"
else
    echo "⚠️  Tipo de proyecto: NO CONFIGURADO"
    echo "   → Ejecuta /start para configurar el proyecto"
fi

# ============================================================================
# 2. Git Context
# ============================================================================
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
if [ -n "$BRANCH" ]; then
    echo ""
    echo "🌿 Branch: $BRANCH"
    echo ""
    echo "📝 Últimos commits:"
    git log --oneline -3 2>/dev/null | while read -r line; do
        echo "   • $line"
    done
fi

# ============================================================================
# 3. Active Session State Recovery
# ============================================================================
STATE_FILE="production/session-state/active.md"
if [ -f "$STATE_FILE" ]; then
    echo ""
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║        🔄 ACTIVE SESSION STATE DETECTADO               ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo ""
    echo "📄 Archivo: $STATE_FILE"
    echo ""
    echo "--- Preview del estado ---"
    head -25 "$STATE_FILE" 2>/dev/null
    TOTAL_LINES=$(wc -l < "$STATE_FILE" 2>/dev/null)
    if [ "$TOTAL_LINES" -gt 25 ]; then
        echo "   ... ($TOTAL_LINES líneas total — lee el archivo completo para más detalles)"
    fi
    echo "--- Fin del preview ---"
    echo ""
    echo "💡 Para recuperar la sesión: Lee el archivo completo y ejecuta /rewind"
fi

# ============================================================================
# 4. Checkpoints Available
# ============================================================================
CHECKPOINT_DIR="production/session-state/checkpoints"
if [ -d "$CHECKPOINT_DIR" ]; then
    CHECKPOINT_COUNT=$(ls "$CHECKPOINT_DIR"/checkpoint-*.md 2>/dev/null | wc -l)
    if [ "$CHECKPOINT_COUNT" -gt 0 ]; then
        echo ""
        echo "╔══════════════════════════════════════════════════════════╗"
        echo "║        💾 CHECKPOINTS DISPONIBLES                       ║"
        echo "╚══════════════════════════════════════════════════════════╝"
        echo ""
        echo "📂 Total: $CHECKPOINT_COUNT checkpoint(s)"
        echo ""
        
        # Listar checkpoints con info
        for cp_file in "$CHECKPOINT_DIR"/checkpoint-*.md; do
            if [ -f "$cp_file" ]; then
                CP_NUM=$(basename "$cp_file" .md | sed 's/checkpoint-//')
                CP_TS=$(grep "timestamp:" "$cp_file" 2>/dev/null | head -1 | cut -d' ' -f2-)
                CP_PROMPT=$(grep -A1 "Prompt del Usuario" "$cp_file" 2>/dev/null | tail -1 | cut -c1-60)
                echo "   [$CP_NUM] $CP_TS"
                echo "       📝 $CP_PROMPT..."
                echo ""
            fi
        done
        
        echo "💡 Ejecuta /rewind para restaurar un checkpoint"
        echo "   /rewind list    — Ver lista completa"
        echo "   /rewind latest  — Ir al último checkpoint"
        echo "   /rewind [N]     — Ir al checkpoint número N"
    fi
fi

# ============================================================================
# 5. Session Manifest
# ============================================================================
MANIFEST_FILE="production/session-state/session-manifest.md"
if [ -f "$MANIFEST_FILE" ]; then
    echo ""
    echo "📋 Session Manifest encontrado"
    LAST_CHECKPOINT=$(grep "last-checkpoint:" "$MANIFEST_FILE" 2>/dev/null | head -1 | awk '{print $2}')
    if [ -n "$LAST_CHECKPOINT" ]; then
        echo "   Último checkpoint: #$LAST_CHECKPOINT"
    fi
fi

# ============================================================================
# 6. Open Issues / Bugs
# ============================================================================
BUG_COUNT=0
for dir in tests bugs issues; do
    if [ -d "$dir" ]; then
        count=$(find "$dir" -name "*.md" 2>/dev/null | grep -i "bug\|issue\|fix" | wc -l)
        BUG_COUNT=$((BUG_COUNT + count))
    fi
done
if [ "$BUG_COUNT" -gt 0 ]; then
    echo ""
    echo "🐛 Bugs/Issues abiertos: $BUG_COUNT"
fi

# ============================================================================
# 7. Code Health Quick Check
# ============================================================================
if [ -d "src" ]; then
    TODO_COUNT=$(grep -r "TODO" src/ 2>/dev/null | wc -l)
    FIXME_COUNT=$(grep -r "FIXME" src/ 2>/dev/null | wc -l)
    if [ "$TODO_COUNT" -gt 0 ] || [ "$FIXME_COUNT" -gt 0 ]; then
        echo ""
        echo "🔧 Code health: $TODO_COUNT TODOs, $FIXME_COUNT FIXMEs en src/"
    fi
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✨ ¡Sesión lista! ¿Qué vamos a construir hoy?"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

exit 0