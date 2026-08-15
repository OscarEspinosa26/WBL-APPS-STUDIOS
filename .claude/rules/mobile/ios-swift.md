---
paths:
  - "src/ios/**"
  - "src/swift/**"
---

# iOS Rules (Swift/SwiftUI)

## Rules

1. **Swift Concurrency**: Use async/await, actors — avoid completion handlers
2. **SwiftUI**: Declarative first, UIKit only when SwiftUI can't handle it
3. **MVVM**: Observable macro or ObservableObject — never business logic in Views
4. **Data Storage**: Use SwiftData/CoreData properly with background contexts
5. **Security**: Store secrets in Keychain, never UserDefaults or files
6. **Memory**: Weak references for closures, avoid retain cycles
7. **HIG Compliance**: Follow Apple Human Interface Guidelines
8. **Localization**: User-facing strings with NSLocalizedString/LocalizedStringKey