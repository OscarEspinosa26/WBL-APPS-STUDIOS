---
name: rewind
description: "💾 Sistema AVANZADO de recuperación de contexto. Permite volver a puntos anteriores de la sesión si se pierde conexión, se cambia de modelo o se llega al límite de tokens. Muestra lista visual de checkpoints y restaura con confirmación."
argument-hint: "[numero | list | latest | search 'texto' | create]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash
---

# ⏪ /rewind — Sistema AVANZADO de Recuperación de Contexto

## Propósito

Sistema tipo **"guardado de partida"** para WBL Apps Studios. Cuando ocurre un fallo de conexión, se cambia de modelo, se agotan los tokens o necesitas recuperar exactamente lo que se estaba haciendo en un punto anterior de la sesión.

## Cómo Funciona — EJECUCIÓN PASO A PASO

Cuando el usuario ejecuta `/rewind`, `/rewind list`, o menciona "rewind"/"recuperar"/"volver", SIGUE ESTOS PASOS **EN ORDEN** sin saltar ninguno:

### PASO 1: Verificar y crear estructura de checkpoints

```bash
mkdir -p production/session-state/checkpoints
```

Si el directorio ya existe, continua al paso 2.

### PASO 2: Escanear TODOS los checkpoints

Busca y lee CADA archivo `checkpoint-*.md` en `production/session-state/checkpoints/`:

1. Usa Glob para encontrar: `production/session-state/checkpoints/checkpoint-*.md`
2. Lee CADA archivo encontrado con `read_file`
3. Extrae de cada uno: número, timestamp, prompt, archivos creados, progreso

### PASO 3: Mostrar lista visual completa

Muestra este formato exactamente:

```
⏪ ═══════════════════════════════════════════════════════
   💾 SISTEMA DE RECUPERACIÓN DE CONTEXTO
   WBL Apps Studios
═════════════════════════════════════════════════════════

📂 Checkpoints disponibles:

   [1] checkpoint-001.md
       🕐 [timestamp]
       📝 [primeras 60 caracteres del prompt]...
       📁 [X] archivos creados/modificados
       📊 Progreso: [X]%
       👥 [agentes activos]

   [2] checkpoint-002.md
       🕐 [timestamp]
       📝 [primeras 60 caracteres del prompt]...
       📁 [X] archivos creados/modificados
       📊 Progreso: [X]%
       👥 [agentes activos]

   [N] checkpoint-NNN.md
       🕐 [timestamp]
       📝 [primeras 60 caracteres del prompt]...
       📁 [X] archivos creados/modificados
       📊 Progreso: [X]%
       👥 [agentes activos]

═════════════════════════════════════════════════════════
📊 Total: [X] checkpoints guardados
🕐 Más reciente: [tiempo relativo — ej: "hace 5 minutos"]
═════════════════════════════════════════════════════════

¿A qué checkpoint deseas volver?

Opciones:
  → Escribe un número: 1, 2, 3, etc.
  → "latest" o "último" para el más reciente
  → "resumen" para ver detalles completos
  → "search [texto]" para buscar en checkpoints
  → "cancelar" para continuar sesión actual
```

### PASO 4: Esperar respuesta del usuario

**NO procedas** hasta que el usuario indique qué checkpoint quiere:
- Si da un número → PASO 5
- Si dice "latest" → ir al checkpoint con número más alto → PASO 5
- Si dice "resumen" → expandir detalles de cada checkpoint → esperar nueva selección
- Si dice "search [texto]" → buscar en contenido → mostrar resultados
- Si dice "cancelar" → terminar rewind amablemente

### PASO 5: Mostrar preview del checkpoint seleccionado

Lee el archivo COMPLETO del checkpoint y muestra:

```
🔄 ════════════════════════════════════════════════
   Restaurar Checkpoint #[X]
   [timestamp]
════════════════════════════════════════════════════

📝 Contexto original:
   "[primeras 3-5 líneas del prompt]"

📁 Archivos que existían:
  → [ruta/archivo-1] — [descripción]
  → [ruta/archivo-2] — [descripción]
  → ...

👥 Agentes activos: [lista]
🔧 Decisiones tomadas:
  → [decisión 1]
  → [decisión 2]

📊 Estado del proyecto:
  → Fase: [phase]
  → Progreso: [X%]

════════════════════════════════════════════════════

¿Deseas restaurar este punto y continuar desde aquí?
Responde: sí / no
```

### PASO 6: Confirmar y restaurar

Si el usuario confirma:

1. Actualiza session-manifest.md marcando este checkpoint como "restaurado"
2. Actualiza active.md con el contexto restaurado
3. Muestra confirmación:

```
✅ ════════════════════════════════════════════════
   CONTEXTO RESTAURADO AL CHECKPOINT #[X]
════════════════════════════════════════════════════

📍 Punto de recuperación:
   "[texto del prompt guardado]"

📁 Archivos disponibles: [lista]
👥 Agentes listos: [lista]

════════════════════════════════════════════════════

Puedo continuar exactamente desde donde estábamos.
¿Quieres que siga con la tarea pendiente o necesitas algo más?
```

---

## CREACIÓN DE CHECKPOINTS — Automático y Manual

### Creación Automática (al completar acciones importantes)

Un checkpoint se crea AUTOMÁTICAMENTE cuando:

1. **Se completa un archivo significativo** (componente, módulo, feature)
2. **Se toma una decisión arquitectónica** (ADR, cambio de tecnología)
3. **Se termina una fase del proyecto** (requirements → design → implementation)
4. **El contexto alcanza ~75%** (antes de compactar)
5. **Antes de operaciones destructivas** (eliminar, overwrite grande)
6. **Usuario pide explícitamente** "/checkpoint" o "guardar punto" o "crear checkpoint"

### Creación Manual — PASO A PASO

Cuando el usuario pide crear un checkpoint o se detecta un momento importante:

**PASO 1:** Determinar siguiente número
```bash
# Encontrar el checkpoint con número más alto
ls production/session-state/checkpoints/checkpoint-*.md 2>/dev/null | sort | tail -1
```
Si el último es `checkpoint-003.md` → nuevo es `checkpoint-004.md`

**PASO 2:** Recopilar información completa
- Timestamp actual (YYYY-MM-DD HH:MM:SS)
- Fecha de sesión
- Prompt/contexto actual del usuario
- Proyecto activo y tipo
- Stack tecnológico
- Agentes involucrados
- Archivos creados/modificados en este turno
- Resumen de la respuesta
- Decisiones tomadas
- Fase del proyecto
- Progreso estimado (%)

**PASO 3:** Crear el archivo checkpoint-NNN.md

```markdown
---
checkpoint: NNN
timestamp: YYYY-MM-DD HH:MM:SS
session-date: YYYY-MM-DD
restaurado: no
---

# Checkpoint #[NNN]

## Prompt del Usuario
[texto completo del prompt o contexto actual]

## Contexto de la Sesión
- **Proyecto:** [nombre de la app]
- **Tipo:** [web/desktop/mobile/fullstack/cross-platform]
- **Stack:** [tecnologías]
- **Fase:** [requirements/design/implementation/testing/release]

## Agentes Involucrados
- [agente-1] — [rol en este turno]
- [agente-2] — [rol en este turno]

## Archivos Creados/Modificados
- [ruta/archivo-1] — [breve descripción de qué es]
- [ruta/archivo-2] — [breve descripción]
- [ruta/archivo-3] — [breve descripción]

## Respuesta del Asistente (Resumen)
[primeras 200-300 palabras de la respuesta/acción realizada]

## Decisiones Tomadas
- [decisión 1 + razón]
- [decisión 2 + razón]

## Próximos Pasos
- [ ] [paso siguiente 1]
- [ ] [paso siguiente 2]
- [ ] [paso siguiente 3]

## Estado del Proyecto
- **Fase actual:** [phase]
- **Progreso estimado:** [X%]
- **Última tarea completada:** [descripción breve]
```

**PASO 4:** Actualizar session-manifest.md

```markdown
---
session-date: YYYY-MM-DD
last-checkpoint: NNN
last-timestamp: YYYY-MM-DD HH:MM:SS
project: [nombre]
type: [tipo]
stage: [fase]
---

# Session Manifest — WBL Apps Studios

## Estado Actual
- **Último checkpoint:** #[NNN]
- **Timestamp:** [YYYY-MM-DD HH:MM:SS]
- **Fase:** [stage]
- **Progreso:** [X%]

## Historial de Checkpoints
| # | Timestamp | Descripción | Archivos |
|---|-----------|-------------|----------|
| 001 | [ts] | [desc] | [archivos] |
| 002 | [ts] | [desc] | [archivos] |
| ... | ... | ... | ... |

## Archivos Principales
- [lista de archivos clave del proyecto]
```

---

## Comandos Disponibles

### /rewind
Muestra la lista completa de checkpoints y permite seleccionar (flujo completo PASOS 1-6).

### /rewind list
Muestra solo la lista de checkpoints sin preguntar por restauración. Ejecuta PASOS 1-3.

### /rewind latest
Restaura DIRECTAMENTE el último checkpoint (número más alto) sin pedir confirmación:
1. Lee todos los checkpoints
2. Identifica el último
3. Muestra: "✅ Restaurado checkpoint #[N] de [timestamp]"
4. Lee active.md y continúa

### /rewind [N]
Restaura directamente el checkpoint número N:
1. Lee `checkpoint-NNN.md` (con padding: 001, 002, etc.)
2. Muestra confirmación breve
3. Continúa desde ese punto

### /rewind search "texto"
Busca "texto" en TODOS los checkpoints:
1. Lee cada checkpoint
2. Busca coincidencias en: prompt, respuesta, decisiones
3. Muestra resultados con contexto:
   ```
   🔍 Resultados para "autenticación":
   
   [2] checkpoint-002.md — 2026-01-04 21:30
       📝 "...implementar sistema de autenticación con JWT..."
       ✅ Coincide en: Prompt, Decisiones
   
   [4] checkpoint-004.md — 2026-01-04 22:15
       📝 "...configurar middleware de autenticación..."
       ✅ Coincide en: Respuesta, Archivos
   ```

### /rewind create
Crea un checkpoint AHORA manualmente:
1. Recopila contexto actual
2. Genera archivo checkpoint-NNN.md
3. Actualiza session-manifest.md
4. Confirma: "✅ Checkpoint #[N] creado exitosamente"

---

## Manejo de Pérdida Total de Contexto

Si el contexto se perdió completamente (sesión crasheada, sin memoria):

1. El hook `session-start.sh` automáticamente detectará `active.md` y los checkpoints
2. Si existen checkpoints, muestra la lista al iniciar sesión
3. Si NO existen checkpoints ni active.md:

```
⚠️ ════════════════════════════════════════════════
   No encontré checkpoints ni estado guardado
   
   PROTOCOLO DE RECUPERACIÓN ALTERNATIVO
════════════════════════════════════════════════════

No pierdas esperanzas. Puedo reconstruir el contexto:

1. ¿Recuerdas qué estábamos construyendo?
2. ¿Cuál era el último archivo que creamos?  
3. ¿Qué tecnologías habíamos elegido?
4. ¿Recuerdas alguna decisión importante que tomamos?

Con tu ayuda, puedo:
  → Escanear los archivos del proyecto
  → Reconstruir la arquitectura desde el código
  → Regenerar documentación con /reverse-document

¡Cuéntame y recuperaremos todo lo posible!
```

---

## Integración con /start

Cuando el usuario ejecuta `/start`:

1. Muestra bienvenida (según start/SKILL.md)
2. SIEMPRE crea `checkpoint-001.md` con:
   - Tipo de proyecto seleccionado
   - Nombre de la app
   - Tecnologías elegidas
   - Equipo activado
3. Crea/actualiza `session-manifest.md`
4. Continúa con flujo normal de /start

---

## Reglas Importantes

1. **SIEMPRE** ejecuta los pasos en orden — NUNCA te saltes pasos
2. **SIEMPRE** lee TODOS los checkpoints antes de mostrar la lista
3. **SIEMPRE** confirma con el usuario antes de restaurar (excepto con "latest")
4. **NUNCA** elimines checkpoints sin confirmación explícita del usuario
5. Los checkpoints son **PERSISTENTES** entre sesiones
6. Cada sesión nueva **AGREGA** checkpoints, no sobrescribe anteriores
7. Después de restaurar, **ofrece continuar** desde donde estábamos
8. **ACTUALIZA** active.md después de cada restauración
9. Mantén session-manifest.md **SIEMPRE ACTUALIZADO**

---

## Estructura de Archivos

```
production/session-state/
├── active.md                          # Estado actual de la sesión
├── session-manifest.md                # Manifiesto con historial
├── session-log.md                     # Log de sesiones
├── logs/                              # Logs detallados
└── checkpoints/                       # 💾 Checkpoints guardados
    ├── checkpoint-001.md
    ├── checkpoint-002.md
    ├── checkpoint-003.md
    └── ...
```

---

## Troubleshooting

### "No encontré checkpoints"
- Verifica: `ls production/session-state/checkpoints/`
- Si vacío: sugiere /rewind create para crear el primero

### "El checkpoint está corrupto"
- Lee las primeras líneas para ver si es legible
- Si no es válido: sugiere usar otro checkpoint o /reverse-document

### "Hay muchos checkpoints, la lista es muy larga"
- Muestra los últimos 5 primero
- Ofrece: "¿Quieres ver todos o solo los más recientes?"
- Sugiere búsqueda: "Puedes buscar con /rewind search [palabra clave]"