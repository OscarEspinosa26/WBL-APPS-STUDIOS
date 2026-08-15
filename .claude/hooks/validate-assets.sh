#!/bin/bash
# ============================================================================
# WBL Apps Studios — Validate Assets Hook
# ============================================================================
# Valida archivos de configuración JSON, YAML, y assets del proyecto.
# Se ejecuta cuando se escriben o editan archivos.
# ============================================================================

INPUT=$(cat)

# Extraer archivo de la entrada (formato varies según Claude Code)
FILE_PATH=$(echo "$INPUT" | grep -o '"[^"]*"' | head -1 | tr -d '"')

if [ -z "$FILE_PATH" ]; then
    exit 0
fi

# ============================================================================
# 1. Validar archivos JSON
# ============================================================================
if [[ "$FILE_PATH" == *.json ]]; then
    if [ -f "$FILE_PATH" ]; then
        if command -v python &>/dev/null; then
            ERROR=$(python -m json.tool "$FILE_PATH" 2>&1 >/dev/null)
            if [ $? -ne 0 ]; then
                echo "❌ JSON inválido en $FILE_PATH:"
                echo "$ERROR"
                echo ""
                echo "Usa python -m json.tool para validar el formato"
                exit 2
            fi
        elif command -v python3 &>/dev/null; then
            ERROR=$(python3 -m json.tool "$FILE_PATH" 2>&1 >/dev/null)
            if [ $? -ne 0 ]; then
                echo "❌ JSON inválido en $FILE_PATH:"
                echo "$ERROR"
                exit 2
            fi
        elif command -v jq &>/dev/null; then
            ERROR=$(jq . "$FILE_PATH" 2>&1 >/dev/null)
            if [ $? -ne 0 ]; then
                echo "❌ JSON inválido en $FILE_PATH"
                exit 2
            fi
        fi
    fi
fi

# ============================================================================
# 2. Validar archivos YAML/YML (package.json, configs, etc.)
# ============================================================================
if [[ "$FILE_PATH" == *.yaml ]] || [[ "$FILE_PATH" == *.yml ]]; then
    if [ -f "$FILE_PATH" ]; then
        if command -v python &>/dev/null; then
            ERROR=$(python -c "import yaml; yaml.safe_load(open('$FILE_PATH'))" 2>&1)
            if [ $? -ne 0 ]; then
                echo "❌ YAML inválido en $FILE_PATH:"
                echo "$ERROR"
                exit 2
            fi
        elif command -v python3 &>/dev/null; then
            ERROR=$(python3 -c "import yaml; yaml.safe_load(open('$FILE_PATH'))" 2>&1)
            if [ $? -ne 0 ]; then
                echo "❌ YAML inválido en $FILE_PATH:"
                echo "$ERROR"
                exit 2
            fi
        fi
    fi
fi

# ============================================================================
# 3. Validar package.json específico
# ============================================================================
if [[ "$FILE_PATH" == *"package.json" ]]; then
    if [ -f "$FILE_PATH" ]; then
        # Verificar que tenga los campos requeridos
        if command -v python &>/dev/null; then
            python -c "
import json, sys
with open('$FILE_PATH') as f:
    data = json.load(f)
    if 'name' not in data:
        print('⚠️ package.json sin campo name')
        sys.exit(1)
    if 'version' not in data:
        print('⚠️ package.json sin campo version')
        sys.exit(1)
" 2>&1
        fi
    fi
fi

# ============================================================================
# 4. Validar archivos TOML
# ============================================================================
if [[ "$FILE_PATH" == *.toml ]]; then
    if [ -f "$FILE_PATH" ]; then
        if command -v python &>/dev/null; then
            ERROR=$(python -c "import tomllib; tomllib.load(open('$FILE_PATH', 'rb'))" 2>&1) || \
            ERROR=$(python -c "import toml; toml.load('$FILE_PATH')" 2>&1)
            if [ $? -ne 0 ]; then
                echo "❌ TOML inválido en $FILE_PATH:"
                echo "$ERROR"
                exit 2
            fi
        fi
    fi
fi

# ============================================================================
# 5. Validar archivos de entorno (no deben tener valores expuestos)
# ============================================================================
if [[ "$FILE_PATH" == *".env"* ]]; then
    # Verificar que no se esté commiteando un .env con datos sensibles
    if [ -f "$FILE_PATH" ]; then
        if grep -qiE "(password|secret|key|token)" "$FILE_PATH" 2>/dev/null; then
            echo "⚠️ ADVERTENCIA: Archivo .env con posibles secretos detectado"
            echo "   Asegúrate de que este archivo esté en .gitignore"
            exit 0  # Warning, no bloquear
        fi
    fi
fi

# ============================================================================
# 6. Validar tamaños de archivos de assets
# ============================================================================
if [[ "$FILE_PATH" == *".png" ]] || [[ "$FILE_PATH" == *".jpg" ]] || [[ "$FILE_PATH" == *".gif" ]]; then
    if [ -f "$FILE_PATH" ]; then
        FILE_SIZE=$(stat -f%z "$FILE_PATH" 2>/dev/null || stat -c%s "$FILE_PATH" 2>/dev/null || echo "0")
        MAX_SIZE=$((10 * 1024 * 1024))  # 10MB
        
        if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
            echo "⚠️ ADVERTENCIA: Imagen grande detectada ($(numfmt --to=iec "$FILE_SIZE" 2>/dev/null || echo "${FILE_SIZE} bytes"))"
            echo "   Considera optimizar la imagen para web"
            exit 0  # Warning only
        fi
    fi
fi

exit 0