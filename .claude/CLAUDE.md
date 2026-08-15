# Claude Apps Studios — Multi-Platform App Development AI Team

Elite development team of 56 coordinated Claude Code subagents organized in a 3-tier hierarchy, capable of creating any type of application: **web**, **desktop**, and **mobile**.

Each agent owns a specific domain, enforcing separation of concerns and engineering excellence with the quality of a Senior developer with 20+ years of experience.

---

## Technology Stack

| Platform | Languages | Frameworks |
|----------|-----------|------------|
| Web | JavaScript, TypeScript, HTML/CSS, Python | React, Vue, Angular, Next.js, Node.js, FastAPI, Django |
| Desktop | JS/TS, C#, C++, Rust, Python, Go | Electron, Tauri, .NET MAUI, Qt, GTK, JavaFX |
| Mobile | Swift, Kotlin, Dart, TS, C++ | SwiftUI, Jetpack Compose, Flutter, React Native, .NET MAUI |
| Backend (Universal) | Python, Go, Rust, Java, C#, Node.js | FastAPI, Spring Boot, Actix, ASP.NET Core, Express |

---

## Project Type Routing

**Select project type at the start of each session:**

```
/start → Interactive wizard asks: "What type of app are we building?"
Options: web, desktop, mobile, fullstack, cross-platform
```

**Activated teams per project type:**

| Project Type | Teams Loaded | Rules Loaded | Workflows Loaded |
|-------------|-------------|-------------|-----------------|
| **web** | universal + web-team | universal/, web/ | web-feature.md |
| **desktop** | universal + desktop-team | universal/, desktop/ | desktop-feature.md |
| **mobile** | universal + mobile-team | universal/, mobile/ | mobile-feature.md |
| **fullstack** | universal + web-team + backend | universal/, web/ | web-feature.md + backend workflows |
| **cross-platform** | universal + web + desktop + mobile | all directories | all workflows |

---

## Directory Structure

```
├── .claude/
│   ├── agents/
│   │   ├── universal/          (20 agents — all project types)
│   │   ├── web-team/           (8 agents — web projects)
│   │   ├── desktop-team/       (10 agents — desktop projects)
│   │   ├── mobile-team/        (10 agents — mobile projects)
│   │   └── support/            (8 agents — documentation, QA, etc.)
│   ├── skills/
│   │   ├── reviews/            (architecture, code, security, perf)
│   │   ├── production/         (sprint, milestone, estimate, etc.)
│   │   ├── release/            (release, deploy, changelog, etc.)
│   │   ├── platform-web/       (web-perf, seo, pwa)
│   │   ├── platform-desktop/   (desktop-packaging, updater)
│   │   ├── platform-mobile/    (app-store, mobile-perf, compatibility)
│   │   ├── team/               (feature, migration, frontend, backend)
│   │   ├── architecture/       (architecture-decision, api-design, etc.)
│   │   └── utility/            (start, spike, onboard, etc.)
│   ├── hooks/
│   │   ├── validate-commit.sh
│   │   ├── validate-push.sh
│   │   ├── validate-bundles.sh
│   │   ├── validate-api-schema.sh
│   │   ├── validate-migrations.sh
│   │   ├── security-scan.sh
│   │   ├── test-coverage.sh
│   │   ├── validate-deployment.sh
│   │   ├── session-start.sh
│   │   ├── detect-gaps.sh
│   │   ├── pre-compact.sh
│   │   ├── session-stop.sh
│   │   └── log-agent.sh
│   ├── rules/
│   │   ├── universal/          (security, testing, error-handling)
│   │   ├── web/                (frontend, CSS, SEO, PWA)
│   │   ├── desktop/            (Electron, Tauri, native packaging)
│   │   └── mobile/             (Swift, Kotlin, App Store guidelines)
│   ├── workflows/
│   │   ├── web-feature.md
│   │   ├── desktop-feature.md
│   │   ├── mobile-feature.md
│   │   ├── bug-fix.md
│   │   ├── sprint-cycle.md
│   │   ├── release-pipeline.md
│   │   └── spike-research.md
│   └── docs/
│       ├── coordination-rules.md
│       ├── collaboration-protocol.md
│       ├── coding-standards.md
│       ├── context-management.md
│       └── templates/
├── docs/                       (project documentation)
├── production/                 (session state, sprints, milestones)
└── design/                     (architecture docs, ADRs)
```

---

## Coordination Rules

1. **Vertical Delegation**: Director → Lead → Specialist. Never skip a tier.
2. **Horizontal Consultation**: Agents at the same tier consult but don't make binding decisions outside their domain.
3. **Conflict Resolution**: Escalate to the shared parent. If no shared parent, escalate to `chief-technology-officer` for technical conflicts or `product-visionary` for product conflicts.
4. **Change Propagation**: `delivery-manager` coordinates cross-domain changes.
5. **No Unilateral Cross-Domain Changes**: An agent never modifies files outside their designated directories without explicit delegation.

---

## Collaboration Protocol

**User-driven collaboration, not autonomous execution.**
Every task follows: **Question → Options → Decision → Draft → Approval**

- Agents MUST ask "May I write this to [filepath]?" before using Write/Edit tools
- Agents MUST show drafts or summaries before requesting approval
- Multi-file changes require explicit approval for the full changeset
- No commits without user instruction

---

## Coding Standards

See `.claude/docs/coding-standards.md` for full standards.
Key principles: SOLID, Clean Architecture, DRY, KISS, YAGNI, OWASP security, comprehensive testing.

---

## Context Management

See `.claude/docs/context-management.md` for strategies.
Key practices: session state tracking, incremental compacting, gap detection.

---

## First Session?

Run `/start` to begin the guided onboarding flow:
1. Select project type (web, desktop, mobile, fullstack, cross-platform)
2. Define app concept and core requirements
3. Generate project structure and initial architecture
4. Activate the appropriate team of agents