---
paths:
  - "src/android/**"
  - "src/kotlin/**"
---

# Android Rules (Kotlin/Jetpack Compose)

## Rules

1. **Coroutines**: Use coroutines and flows — never block main thread
2. **Compose**: Declarative first — state hoisting, immutable state
3. **MVVM/MVI**: Clean architecture — never business logic in Composables
4. **Room**: Use Room for SQLite with proper DAO pattern
5. **Hilt**: Dependency injection with Hilt — no manual DI
6. **Security**: Store secrets in BiometricPrompt/Keystore, never SharedPreferences
7. **Material 3**: Follow Material Design 3 guidelines
8. **Navigation**: Use Navigation Compose with type-safe arguments