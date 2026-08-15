#!/bin/bash
# ============================================================================
# WBL Apps Studios — Detect Gaps Hook
# ============================================================================
# Detecta gaps en documentación y archivos importantes del proyecto.
# Sugiere skills para llenar los gaps encontrados.
# ============================================================================

INPUT=$(cat)

echo "=== WBL Apps Studios — Gap Detection ==="
echo ""

GAPS_FOUND=0

# ============================================================================
# 1. Verificar archivos esenciales del proyecto
# ============================================================================

# README.md
if [ ! -f "README.md" ]; then
    echo "⚠️  GAP: Falta README.md"
    echo "   💡 Sugiere: /reverse-document para generarlo desde el código"
    GAPS_FOUND=$((GAPS_FOUND + 1))
fi

# design/ o docs/ directorio
if [ ! -d "design" ] && [ ! -d "docs" ]; then
    echo "⚠️  GAP: No existen directorios de diseño o documentación"
    echo "   💡 Sugiere: /project-stage-detect para evaluar el estado"
    GAPS_FOUND=$((GAPS_FOUND + 1))
fi

# ============================================================================
# 2. Verificar si hay código pero no documentación
# ============================================================================
if [ -d "src" ]; then
    SRC_FILES=$(find src/ -type f \( -name "*.ts" -o -name "*.js" -o -name "*.py" -o -name "*.tsx" -o -name "*.jsx" \) 2>/dev/null | wc -l)
    
    if [ "$SRC_FILES" -gt 5 ]; then
        # Hay código, verificar si hay docs técnicos
        if [ ! -d "docs/api" ] && [ ! -f "docs/architecture.md" ]; then
            echo "⚠️  GAP: $SRC_FILES archivos de código sin documentación técnica"
            echo "   💡 Sugiere: /reverse-document para generar docs desde el código"
            GAPS_FOUND=$((GAPS_FOUND + 1))
        fi
    fi
fi

# ============================================================================
# 3. Verificar pruebas
# ============================================================================
if [ -d "src" ] && [ ! -d "tests" ] && [ ! -d "test" ]; then
    echo "⚠️  GAP: Código fuente sin directorio de tests"
    echo "   💡 Sugiere: Pedir al qa-lead que cree el plan de tests"
    GAPS_FOUND=$((GAPS_FOUND + 1))
fi

# ============================================================================
# 4. Verificar sesión activa
# ============================================================================
if [ ! -f "production/session-state/active.md" ]; then
    echo "⚠️  GAP: No hay archivo de estado de sesión"
    echo "   💡 Crea production/session-state/active.md con tu estado actual"
    GAPS_FOUND=$((GAPS_FOUND + 1))
fi

# ============================================================================
# 5. Verificar si es proyecto fresco sin configurar
# ============================================================================
if [ ! -f ".apps-project-type" ]; then
    echo "⚠️  GAP: Tipo de proyecto no configurado"
    echo "   💡 Sugiere: Ejecuta /start para configurar el proyecto"
    GAPS_FOUND=$((GAPS_FOUND + 1))
fi

# ============================================================================
# 6. Verificar CHANGELOG
# ============================================================================
if [ ! -f "CHANGELOG.md" ] && [ ! -f "CHANGELOG.md" ]; then
    echo "ℹ️  INFO: No hay CHANGELOG.md"
    echo "   💡 Sugiere: /changelog para generarlo automáticamente"
fi

# ============================================================================
# Resumen
# ============================================================================
echo ""
if [ "$GAPS_FOUND" -gt 0 ]; then
    echo "📊 Resultado: $GAPS_FOUND gap(s) encontrado(s)"
    echo ""
    echo "🎯 Prioridades:"
    echo "   1. Si tienes código sin docs → /reverse-document"
    echo "   2. Si proyecto nuevo → /start"
    echo "   3. Si necesitas evaluar estado → /project-stage-detect"
else
    echo "✅ No se encontraron gaps críticos"
fi

echo "=== Fin Gap Detection ==="

exit 0