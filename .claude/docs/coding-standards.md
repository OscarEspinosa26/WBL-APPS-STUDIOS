# 📝 Estándares de Código — WBL Apps Studios

## Principios Fundamentales

### SOLID
- **Single Responsibility**: Cada clase/módulo tiene una única razón para cambiar
- **Open/Closed**: Abierto para extensión, cerrado para modificación
- **Liskov Substitution**: Subtipos reemplazables por base sin romper comportamiento
- **Interface Segregation**: Interfaces específicas mejor que genéricas
- **Dependency Inversion**: Depender de abstracciones, no implementaciones

### Clean Architecture
- **Capas**: Entities → Use Cases → Interface Adapters → Frameworks
- **Dependencias**: Fluyen hacia adentro (capas externas → internas)
- **Límites**: Capas separadas por límites claros

### DRY
- No repetir lógica — extraer funciones, clases, componentes reutilizables

### KISS
- Mantener simple — código fácil de entender > código "inteligente"

### YAGNI
- No implementar funcionalidad no necesaria ahora

## Seguridad (OWASP Top 10)
1. Broken Access Control — Validar permisos en cada petición
2. Cryptographic Failures — Cifrar datos en tránsito y reposo
3. Injection — Queries parametrizadas siempre
4. Insecure Design — Seguridad por defecto no como add-on
5. Security Misconfiguration — Hardcodear configuración segura
6. Vulnerable Components — Auditoría de dependencias
7. Authentication Failures — MFA, bloqueo por fuerza bruta
8. Data Integrity — Firmas digitales para datos críticos
9. Logging Failures — Audit trails completos
10. SSRF — Validar URLs internas/externas

## Testing
| Tipo | Cobertura Mínima | Framework |
|------|-----------------|-----------|
| Unit | 80% código | Jest/Vitest/xUnit |
| Integration | 100% APIs | Supertest/TestContainers |
| E2E | Flujos críticos | Playwright/Detox |

## Código
- **TypeScript**: Modo estricto siempre
- **Nomenclatura**: camelCase variables, PascalCase clases, kebab-case archivos
- **Comentarios**: Por qué, no qué — el código dice qué
- **Commits**: Conventional commits (feat, fix, docs, refactor, test)