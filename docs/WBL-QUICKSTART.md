# 🌟 WBL Apps Studios — Quickstart Guide

*A complete team of 56+ coordinated AI agents capable of building any type of application: web, desktop, and mobile.*

---

## 📋 TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [Installation and Configuration](#2-installation-and-configuration)
3. [First Run](#3-first-run)
4. [Project Structure](#4-project-structure)
5. [Agent System](#5-agent-system)
6. [Commands and Skills](#6-commands-and-skills)
7. [Session Recovery System](#7-session-recovery-system)
8. [Validation Hooks](#8-validation-hooks)
9. [Session Management](#9-session-management)
10. [Workflows](#10-workflows)
11. [Troubleshooting](#11-troubleshooting)
12. [Quick Reference](#12-quick-reference)

---

## 1. Introduction

### What is WBL Apps Studios?

WBL Apps Studios is a **team of 56+ coordinated AI agents** capable of building **any type of application**: web, desktop, and mobile. Each agent owns a specific domain with senior engineering standards (20+ years of experience).

### The AI Team

| Role | Description | Where it runs |
|------|-------------|---------------|
| **Director / CTO** | Owns architecture and product direction | Claude Code (terminal) or VS Code |
| **Project Manager** | Manages the day-to-day delivery | Claude Code (terminal) |
| **ALFA (Human Lead)** | Owns vision and final decisions | User |

### Philosophy
- **Human-first**: You always decide.
- **Professional quality**: SOLID, Clean Architecture, OWASP, testing.
- **Multi-platform**: Web, desktop, mobile with one team.
- **Never lose work**: Checkpoint and recovery system.

---

## 2. Installation and Configuration

### Requirements

| Tool | Purpose |
|------|---------|
| **Claude Code CLI** | Agent execution engine |
| **Git** | Version control |
| **Node.js 18+** | Web development |
| **Python 3.9+** | Backend development |

### Verify Installation
```bash
claude --version
git --version
node --version
python3 --version
```

### Start the Studio
```bash
cd WBL-APPS-STUDIOS
claude
```

---

## 3. First Run

### Step 1: Open the project
1. Open a terminal in the `WBL-APPS-STUDIOS` folder.
2. Run `claude` to start a session.
3. The session will greet you and show the current state.

### Step 2: Configure the project
```
/start
```
The wizard will guide you:
1. Select a type: web, desktop, mobile, fullstack, cross-platform.
2. Define the concept and requirements.
3. Generate the initial structure.
4. Activate the corresponding team.

### Step 3: First checkpoint
When `/start` completes, a `checkpoint-001.md` is created automatically. You can verify:
```
/rewind list
```

---

## 4. Project Structure

```
WBL-APPS-STUDIOS/
│
├── CLAUDE.md                          # Main configuration
├── README.md                          # Project documentation
│
├── .claude/
│   ├── settings.json                  # Hooks and permissions
│   ├── statusline.sh                  # Custom status line
│   │
│   ├── agents/                        # 👥 56+ agents
│   │   ├── universal/                 # 14 base agents
│   │   ├── web-team/                  # 8 web agents
│   │   ├── desktop-team/              # 10 desktop agents
│   │   ├── mobile-team/               # 10 mobile agents
│   │   └── support/                   # 8 support agents
│   │
│   ├── skills/                        # 🛠️ 25+ slash commands
│   │   ├── utility/                   # /start, /rewind, /onboard
│   │   ├── architecture/              # /architecture-decision, /api-design
│   │   ├── production/                # /sprint-plan, /estimate
│   │   ├── release/                   # /release-checklist, /changelog
│   │   ├── platform-web/              # /web-perf, /seo-audit
│   │   ├── platform-desktop/          # /desktop-packaging
│   │   ├── platform-mobile/           # /app-store-checklist
│   │   └── team/                      # /team-feature, /team-release
│   │
│   ├── hooks/                         # 🪝 14 automatic hooks
│   ├── rules/                         # 📏 Code rules
│   ├── workflows/                     # 📋 Pipelines
│   └── docs/                          # 📖 Internal documentation
│
├── production/
│   └── session-state/                 # 💾 State and recovery
│       ├── active.md                  # Current state
│       ├── session-manifest.md        # Manifest
│       ├── session-log.md             # Session log
│       └── checkpoints/               # Numbered checkpoints
│
├── src/                               # Your source code
├── tests/                             # Tests
├── docs/                              # Documentation
└── design/                            # Architecture
```

---

## 5. Agent System

### 3-Tier Hierarchy

```
                    TIER 1 — DIRECTORS (Opus)
              ┌─────────────┬─────────────┬─────────────┐
              │  Product    │     CTO     │  Delivery   │
              │  Visionary  │             │  Manager    │
              └─────────────┴──────┬──────┴─────────────┘
                                   │
                    TIER 2 — LEADS (Sonnet)
              ┌─────────────┬──────┴──────┬─────────────┐
              │  Tech Lead  │  Architect  │    QA Lead  │
              └─────────────┴─────────────┴─────────────┘
                                   │
                    TIER 3 — SPECIALISTS
              ┌─────────────┬──────┴──────┬─────────────┐
              │   Backend   │  Frontend   │    DevOps   │
              └─────────────┴─────────────┴─────────────┘
```

### When to use each tier

| Tier | Use for | Example |
|------|---------|---------|
| **Tier 1** | Strategic decisions | "Which architecture: microservices or monolith?" |
| **Tier 2** | Technical decisions | "Which state management pattern?" |
| **Tier 3** | Implementation | "Implement this endpoint with validation" |

### Delegation
- Director → Lead → Specialist (NEVER skip levels).
- Same-level agents consult each other.
- Conflicts escalate to the shared parent.

---

## 6. Commands and Skills

### Core Skills

| Command | When to Use |
|---------|-------------|
| `/start` | New project kickoff |
| `/code-review` | After implementing functionality |
| `/sprint-plan` | At the start of each sprint |
| `/estimate` | When planning sprints |
| `/scope-check` | To prevent scope creep |
| `/tech-debt` | Periodic technical debt evaluation |
| `/reverse-document` | Generate docs from existing code |

### Release Skills

| Command | Description |
|---------|-------------|
| `/release-checklist` | Pre-release checklist |
| `/changelog` | Generate changelog from commits |
| `/patch-notes` | Notes for users |
| `/hotfix` | Urgent fix with audit trail |
| `/launch-checklist` | Full launch validation |

### Platform Skills

| Command | Platform | Description |
|---------|----------|-------------|
| `/web-perf-audit` | Web | Core Web Vitals, Lighthouse |
| `/seo-audit` | Web | Full SEO audit |
| `/app-store-checklist` | Mobile | App Store/Play Store checklist |
| `/desktop-packaging` | Desktop | Installable packaging |

### Team Skills

| Command | What it does |
|---------|--------------|
| `/team-feature` | Orchestrate team for a complete feature |
| `/team-release` | Coordinate release team |
| `/map-systems` | Decompose into systems and dependencies |

---

## 7. Session Recovery System

### What is it?
A **save-game system** that lets you return to any previous point of the session after a crash, accidental close, or model change.

### Commands

| Command | Action |
|---------|--------|
| `/rewind` | Visually lists all checkpoints |
| `/rewind list` | List only, no restore |
| `/rewind latest` | Jump to the latest checkpoint |
| `/rewind [N]` | Jump to checkpoint number N |
| `/rewind search "text"` | Search text inside checkpoints |
| `/rewind create` | Create a checkpoint NOW |

### When checkpoints are created automatically
1. After completing a significant file.
2. After making architectural decisions.
3. After finishing a project phase.
4. Before compacting context.
5. When the user asks to "save the point".

### Recover after a crash
1. Start a new session: `claude`.
2. The hook automatically shows available checkpoints.
3. Run `/rewind` and pick the one you want.
4. Confirm and continue from where you were.

---

## 8. Validation Hooks

### 14 Automatic Hooks

| Hook | When | What it Validates |
|------|------|-------------------|
| **session-start.sh** | Session start | Shows: checkpoints, state, git, bugs |
| **session-stop.sh** | Session end | Saves summary and updates state |
| **pre-compact.sh** | Before compact | Injects context so it survives |
| **detect-gaps.sh** | Session start | Detects missing docs/tests |
| **validate-commit.sh** | `git commit` | Complete docs, valid JSON, no secrets |
| **validate-push.sh** | `git push` | Safe pre-push validation |
| **validate-assets.sh** | Write/Edit files | Valid JSON, YAML, TOML, safe .env |
| **validate-bundles.sh** | `npm run build` | Bundle sizes |
| **validate-api-schema.sh** | API operations | Valid OpenAPI schemas |
| **validate-migrations.sh** | DB migrations | Down migrations, destructive ops |
| **validate-deployment.sh** | `deploy/release` | Environment variables, CHANGELOG |
| **security-scan.sh** | Code writes | SQL injection, eval, credentials |
| **test-coverage.sh** | Post-write | Tests exist for new code |
| **log-agent.sh** | Always | Logs agent activity |

---

## 9. Session Management

### State File
`production/session-state/active.md` contains:
- Current task and checklist
- Files in progress
- Key decisions made
- Active agents
- Open questions

### At session start
1. The `session-start.sh` hook reads `active.md`.
2. Shows available checkpoints.
3. Shows the project state.
4. If there was a previous session, offers to restore.

### At session end
1. The `session-stop.sh` hook saves a summary.
2. Updates `active.md`.
3. Records to `session-log.md`.

### If the session crashes
1. Restart: `claude`.
2. The hook detects `active.md` automatically.
3. The checkpoint list is shown.
4. `/rewind` → select → restore.

---

## 10. Workflows

### Web Feature (4 Phases)
```
Phase 1: Requirements (analyst + UX + architect)
Phase 2: Implementation (backend + frontend + CSS + QA)
Phase 3: Testing (QA + perf + a11y + security)
Phase 4: Release (CI/CD + SEO + delivery)
```

### Bug Fix (8 Steps)
```
1. QA reproduce → 2. Prioritize → 3. Assign
4. Dev fix → 5. Code review → 6. Tests
7. QA verify → 8. Merge
```

### Sprint Cycle
```
1. Sprint planning → 2. Implementation
3. Review → 4. Retrospective → 5. Next sprint
```

---

## 11. Troubleshooting

| Problem | Solution |
|---------|----------|
| "I lost my work when it closed" | Run `/rewind latest` in a new session |
| "Hooks block something valid" | Read the error message, correct the issue |
| "I don't know which agent to use" | Ask `delivery-manager` or check this guide |
| "Context fills up fast" | Shorter sessions, use `/rewind`, document in files |
| "I want to recover an old session" | Read `production/session-state/checkpoints/` |

### Total Recovery
If everything was lost:
1. Read `CLAUDE.md` — Documents the project's main configuration.
2. Read `README.md` — High-level overview.
3. Read `production/session-state/active.md` — Latest state.
4. Scan project files to reconstruct context.

---

## 12. Quick Reference

### Quick Start
```bash
cd WBL-APPS-STUDIOS
claude
# Session greets you
/start  # Configure a new project
```

### Essential Commands
| Action | Command |
|--------|---------|
| Start project | `/start` |
| View checkpoints | `/rewind list` |
| Jump to latest checkpoint | `/rewind latest` |
| Save now | `/rewind create` |
| Search in history | `/rewind search "text"` |
| Plan sprint | `/sprint-plan` |
| Review code | `/code-review file` |
| Generate changelog | `/changelog` |
| Create feature | `/team-feature` |

### Code Standards
- **SOLID**: Separation of concerns.
- **Testing**: Unit + Integration + E2E.
- **Security**: OWASP, input validation, auth.
- **Documentation**: Docstrings, README, ADRs.

---

## Appendix A: How the AIs Communicate

### Director / CTO → Delivery Manager
When the architecture or infrastructure changes, the project work adapts automatically because the underlying structure improves.

### Delivery Manager → ALFA (Human Lead)
The delivery manager responds directly in the terminal. It always:
1. Asks before writing.
2. Shows options before deciding.
3. Requests approval before executing.

### ALFA → Both
- In terminal: Talk to the delivery manager directly.
- Both read the session state for shared context.

---

*WBL Apps Studios — AI engineering team for web, desktop, and mobile.*
*"Where AI thinks and humans admire"*
