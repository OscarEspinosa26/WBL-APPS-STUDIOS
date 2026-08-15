#!/bin/bash
# ============================================================================
# WBL Apps Studios — PreCompact Hook
# ============================================================================
# Este hook se ejecuta ANTES de que el contexto se compacte.
# Inyecta información crítica en la conversación para que sobreviva
# la compactación.
# ============================================================================

INPUT=$(cat)
STATE_FILE="production/session-state/active.md"

echo "=== WBL Apps Studios — Pre-Compact Hook ==="
echo ""

# ============================================================================
# 1. Leer y mostrar el estado activo completo
# ============================================================================
if [ -f "$STATE_FILE" ]; then
    echo "--- ACTIVE SESSION STATE (antes de compactar) ---"
    cat "$STATE_FILE"
    echo ""
    echo "--- FIN ACTIVE SESSION STATE ---"
else
    echo "⚠️ No se encontró archivo de estado activo"
fi

# ============================================================================
# 2. Mostrar archivos modificados en esta sesión
# ============================================================================
echo ""
echo "--- ARCHIVOS MODIFICADOS EN SESIÓN ---"
git diff --name-only HEAD 2>/dev/null | while read -r file; do
    echo "   📄 $file"
done
echo "--- FIN ARCHIVOS MODIFICADOS ---"

# ============================================================================
# 3. Mostrar checkpoint más reciente
# ============================================================================
CHECKPOINT_DIR="production/session-state/checkpoints"
if [ -d "$CHECKPOINT_DIR" ]; then
    LATEST_CP=$(ls -t "$CHECKPOINT_DIR"/checkpoint-*.md 2>/dev/null | head -1)
    if [ -n "$LATEST_CP" ]; then
        echo ""
        echo "--- ÚLTIMO CHECKPOINT ---"
        head -30 "$LATEST_CP"
        echo "..."
        echo "--- FIN CHECKPOINT ---"
    fi
fi

# ============================================================================
# 4. Instrucciones post-compactación para el agente
# ============================================================================
echo ""
echo "=== INSTRUCCIONES POST-COMPACTACIÓN ==="
echo "1. Lee $STATE_FILE para recuperar el contexto completo"
echo "2. Identifica la tarea actual y el paso siguiente"
echo "3. Continúa exactamente donde quedamos"
echo "4. Si hay archivos en progreso, léelos completos"
echo "============================================="

exit 0