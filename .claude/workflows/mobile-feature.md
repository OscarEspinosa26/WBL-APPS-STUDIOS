# Mobile Feature Workflow

## Objective
Implement a complete mobile application feature from design to app store submission.

---

## Phase 1: Requirements & Design
1. `requirements-analyst` writes user stories and edge cases
2. `product-manager` prioritizes and validates with user research
3. `system-architect` designs architecture impact
4. `ux-design-lead` designs UX flows for mobile
5. `mobile-ui-designer` creates platform-native interface (HIG / Material 3)

---

## Phase 2: Implementation
1. `tech-lead` assigns tasks and sets code standards
2. `[platform-dev]` (ios-developer/android-developer/flutter-developer/react-native-developer) implements feature
3. `mobile-backend-connector` integrates APIs, offline sync, push notifications
4. `backend-developer` implements/updates backend endpoints if needed
5. `database-engineer` designs local data layer (Room/CoreData/Hive)
6. `qa-lead` reviews test plan for device matrix

---

## Phase 3: Testing & QA
1. `qa-lead` creates test plan
2. `mobile-tester-qa` tests across device matrix on real devices
3. `mobile-perf-analyst` profiles startup, memory, rendering, battery
4. `security-lead` audits data storage, network security, permissions

---

## Phase 4: Release
1. `release-engineer` configures CI/CD for mobile (EAS, Fastlane, GitHub Actions)
2. `mobile-app-store-specialist` prepares metadata, screenshots, keywords
3. `content-writer` writes release notes and in-app copy
4. `delivery-manager` coordinates submission to App Store / Google Play