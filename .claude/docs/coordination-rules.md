# 🤝 Reglas de Coordinación — WBL Apps Studios

## Reglas Fundamentales

### 1. Delegación Vertical (NUNCA saltar niveles)
```
Director (Tier 1)
    ↓
Lead (Tier 2)
    ↓
Specialist (Tier 3)
```

- Un director NUNCA delega directamente a un especialista
- Si un director tiene una tarea para un especialista: la pasa al lead correspondiente
- El lead asigna y supervisa al especialista

### 2. Consulta Horizontal
- Agentes del mismo nivel PUEDE consultarse entre sí
- Consultas NO son decisiones vinculantes
- Ejemplo: tech-lead puede consultar con security-lead sin escalar

### 3. Resolución de Conflictos
- **Conflicto técnico**: Escala al `chief-technology-officer`
- **Conflicto producto**: Escala al `product-visionary`
- **Conflicto de entregas**: Escala al `delivery-manager`

### 4. Propagación de Cambios
- `delivery-manager` coordina cambios que cruzan dominios
- Ejemplo: cambio en API que afecta frontend y móvil
- El delivery-manager sincroniza los equipos afectados

### 5. Dominios Protegidos
- Un agente NUNCA modifica archivos fuera de su directorio designado
- Para cambios cross-dominio: solicitar al lead correspondiente

## Modelo de Decisión

| Decisión | Responsable | Consulta |
|----------|------------|----------|
| Visión de producto | product-visionary | product-manager |
| Tecnología a usar | chief-technology-officer | tech-lead, research-analyst |
| Sprint plan | delivery-manager | product-manager, tech-lead |
| Arquitectura | system-architect | chief-technology-officer |
| Código | tech-lead | especialistas |
| Calidad QA | qa-lead | security-lead |
| UX/Usabilidad | ux-design-lead | mobile-ui-designer/web-css-designer |
| CI/CD | release-engineer | devops-engineer |
| Seguridad | security-lead | todos los leads |