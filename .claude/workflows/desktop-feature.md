# Desktop Feature Workflow

## Objective
Implement a complete desktop application feature from design to release.

---

## Phase 1: Requirements & Design
1. `requirements-analyst` writes user stories and edge cases
2. `product-manager` prioritizes and approves scope
3. `system-architect` designs architecture impact
4. `ux-design-lead` designs UX flows
5. `desktop-ui-designer` creates interface design (Fluent/MacOS HIG)

---

## Phase 2: Implementation
1. `tech-lead` assigns tasks and sets code standards
2. `[framework-dev]` (electron-developer/tauri-developer/dotnet-developer/qt-developer) implements core logic
3. `desktop-native-bridge` integrates OS-level features
4. `backend-developer` implements backend services if needed
5. `database-engineer` designs and implements data layer
6. `desktop-packager` configures build and packaging tools
7. `qa-lead` reviews test plan coverage

---

## Phase 3: Testing & QA
1. `qa-lead` creates test plan
2. `desktop-tester-qa` tests across Windows, macOS, Linux
3. `desktop-perf-analyst` profiles memory, CPU, startup time
4. `security-lead` audits IPC security and data exposure

---

## Phase 4: Release
1. `desktop-updater-engineer` configures auto-update mechanism
2. `desktop-packager` generates signed installers/bundles
3. `content-writer` writes release notes and user guide
4. `release-engineer` validates deployment pipeline
5. `delivery-manager` coordinates release approval