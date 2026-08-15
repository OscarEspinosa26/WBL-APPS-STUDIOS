# 🌟 WBL Apps Studios — Complete Usage Guide

*A multi-platform AI development team of 56+ coordinated agents.*

---

## 📋 TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [Prerequisites](#2-prerequisites)
3. [Installation and Configuration](#3-installation-and-configuration)
4. [Quick Start — Your First Session](#4-quick-start--your-first-session)
5. [Project Structure](#5-project-structure)
6. [How Agents Work](#6-how-agents-work)
7. [Guides by Project Type](#7-guides-by-project-type)
8. [Available Commands and Skills](#8-available-commands-and-skills)
9. [Collaboration Protocol](#9-collaboration-protocol)
10. [Workflows](#10-workflows)
11. [Automatic Validation Hooks](#11-automatic-validation-hooks)
12. [Code Rules by Platform](#12-code-rules-by-platform)
13. [Session and Context Management](#13-session-and-context-management)
14. [Troubleshooting](#14-troubleshooting)
15. [Customization and Extension](#15-customization-and-extension)
16. [Best Practices](#16-best-practices)
17. [Quick Reference](#17-quick-reference)

---

## 1. Introduction

### What is WBL Apps Studios?

WBL Apps Studios is an **elite team of 56+ coordinated AI agents** organized in a 3-tier hierarchy, designed to develop **professional-grade web, desktop, and mobile applications**.

Each agent has a specific role: directors make strategic decisions, leads oversee technical areas, and specialists implement code in their domains of expertise.

### Who is it for?

- **Developers** who want a complete AI engineering team
- **Entrepreneurs** who need to ship apps quickly
- **Communities** of AI practitioners and learners
- **Teams** who want to accelerate delivery without sacrificing quality

### Project Philosophy

1. **Human-first**: You always decide. Agents consult, you approve.
2. **Professional quality**: SOLID code, testing, security, accessibility by default.
3. **Multi-platform**: One project, three app types, team activated on demand.
4. **Multi-model**: Works with any Claude model via Claude Code CLI; can be paired with Ollama for local models.

---

## 2. Prerequisites

### Required Software

| Tool | Minimum Version | Purpose |
|------|-----------------|---------|
| **Claude Code CLI** | Latest | Agent execution engine |
| **Git** | 2.30+ | Version control |
| **Node.js** | 18+ (LTS) | Web development (optional, depends on project) |
| **Python** | 3.9+ | Backend development (optional, depends on project) |

### Verify Installation

```bash
# Verify Claude Code
claude --version

# Verify Git
git --version

# Verify Node.js
node --version

# Verify Python
python3 --version
```

### Required Permissions

- Write access to the project folder
- Permission to execute bash scripts (`.claude/hooks/*.sh`)
- Internet access for WebSearch and dependency installation

---

## 3. Installation and Configuration

### Step 1: Clone the Repository

```bash
git clone https://github.com/OscarEspinosa26/WBL-APPS-STUDIOS.git
cd WBL-APPS-STUDIOS
```

### Step 2: Launch Claude Code

Open the project in your terminal or editor and start a Claude Code session:

```bash
claude
```

### Step 3: First Run

At the start of the session, run the `/start` skill for the guided onboarding flow:

```
/start
```

The wizard will guide you through:
1. Selecting the project type (web, desktop, mobile, fullstack, cross-platform)
2. Defining the app concept
3. Generating the initial structure
4. Activating the corresponding team

### Step 4: Configure Your Specific Project

The system will automatically create:
- `.apps-project-type` — Records the selected project type
- `production/session-states/active.md` — Current session state
- Base folder structure (`src/`, `tests/`, `docs/`, `design/`)

---

## 4. Quick Start — Your First Session

### Method 1: Interactive Wizard (Recommended)

```
/start
```

Answer the wizard questions and the system will configure everything automatically.

### Method 2: Direct Instruction

You can simply tell the assistant what you want:

> "I want to create a task management web app with React, TypeScript, and a Python API with FastAPI"

The system will automatically activate the necessary agents.

### Method 3: Phase by Phase

```
Phase 1: "Let's define the pillars and requirements of our app"
→ product-visionary and requirements-analyst will work with you

Phase 2: "Let's design the architecture"
→ CTO and system-architect will create the technical architecture

Phase 3: "Let's plan the first sprint"
→ delivery-manager will create the work plan

Phase 4: "Let's start implementing"
→ Technical specialists will write code
```

---

## 5. Project Structure

```
WBL-APPS-STUDIOS/
│
├── CLAUDE.md                          # Main configuration
├── README.md                          # Project documentation
├── .gitignore                         # Git exclusions
│
├── .claude/
│   ├── settings.json                  # Configured permissions and hooks
│   │
│   ├── agents/                        # 👥 56+ agents defined
│   │   ├── universal/                 # Teams that apply to all projects
│   │   │   ├── product-visionary.md    # Product director (Tier 1)
│   │   │   ├── chief-technology-officer.md # CTO (Tier 1)
│   │   │   ├── delivery-manager.md     # Delivery manager (Tier 1)
│   │   │   ├── tech-lead.md            # Tech lead (Tier 2)
│   │   │   ├── requirements-analyst.md # Requirements analyst (Tier 2)
│   │   │   ├── system-architect.md     # Systems architect (Tier 2)
│   │   │   ├── qa-lead.md              # QA lead (Tier 2)
│   │   │   ├── ux-design-lead.md       # UX design lead (Tier 2)
│   │   │   ├── release-engineer.md     # Release engineer (Tier 2)
│   │   │   ├── security-lead.md        # Security lead (Tier 2)
│   │   │   ├── backend-developer.md    # Backend developer (Tier 3)
│   │   │   ├── database-engineer.md    # DB engineer (Tier 3)
│   │   │   ├── frontend-developer.md   # Frontend developer (Tier 3)
│   │   │   └── integration-specialist.md # Integrations (Tier 3)
│   │   │
│   │   ├── web-team/                  # Activated for web projects
│   │   │   └── web-frontend-dev.md     # React/Vue/Angular/Next.js dev
│   │   │
│   │   ├── desktop-team/              # Activated for desktop projects
│   │   │
│   │   ├── mobile-team/               # Activated for mobile projects
│   │   │   └── ios-developer.md        # iOS/Swift/SwiftUI dev
│   │   │
│   │   └── support/                   # Support agents
│   │
│   ├── skills/                        # 🛠️ 25+ skills (slash commands)
│   │
│   ├── hooks/                         # 🪝 14 validation hooks
│   │   ├── validate-commit.sh         # Validates before git commit
│   │   ├── validate-push.sh           # Validates before git push
│   │   ├── validate-bundles.sh        # Validates build bundles
│   │   ├── validate-api-schema.sh     # Validates OpenAPI schemas
│   │   ├── validate-migrations.sh     # Validates DB migrations
│   │   ├── security-scan.sh           # Security scanning
│   │   ├── test-coverage.sh           # Verifies test coverage
│   │   ├── validate-deployment.sh     # Validates before deploy
│   │   ├── session-start.sh           # Session setup
│   │   ├── detect-gaps.sh             # Detects documentation gaps
│   │   ├── pre-compact.sh             # Pre-compaction of context
│   │   ├── session-stop.sh            # Session cleanup
│   │   └── log-agent.sh               # Agent activity logging
│   │
│   ├── rules/                         # � Code rules
│   │   ├── universal/
│   │   │   ├── security-practices.md  # Security practices
│   │   │   └── testing-standards.md   # Testing standards
│   │   ├── web/                       # Web-specific rules
│   │   ├── desktop/                   # Desktop-specific rules
│   │   └── mobile/                    # Mobile-specific rules
│   │
│   ├── workflows/                     # 📋 Work pipelines
│   │   ├── web-feature.md             # Pipeline for web features
│   │   ├── desktop-feature.md         # Pipeline for desktop features
│   │   ├── mobile-feature.md          # Pipeline for mobile features
│   │   ├── bug-fix.md                 # Pipeline for bug fixes
│   │   ├── sprint-cycle.md            # Sprint cycle pipeline
│   │   ├── release-pipeline.md        # Release pipeline
│   │   └── spike-research.md          # Technical spike pipeline
│   │
│   └── docs/                          # 📖 Internal documentation
│       ├── coordination-rules.md      # Coordination rules
│       ├── coding-standards.md        # Code standards
│       ├── collaboration-protocol.md  # Collaboration protocol
│       └── context-management.md      # Context management
│
├── src/                               # Your app's source code
├── tests/                             # Automated tests
├── docs/                              # Project documentation
├── design/                            # Architecture and requirements
├── public/                            # Static assets
└── production/                        # Session state
```

---

## 6. How Agents Work

### 3-Tier Hierarchy

```
                    ┌─────────────────────────┐
                    │      TIER 1             │
                    │     DIRECTORS           │
                    │   (Model: Opus)         │
                    │                         │
                    │ • product-visionary     │
                    │ • chief-technology-offi │
                    │ • delivery-manager      │
                    └───────────┬─────────────┘
                                │
                    ┌───────────┴─────────────┐
                    │      TIER 2             │
                    │      LEADS              │
                    │   (Model: Sonnet)       │
                    │                         │
                    │ • tech-lead             │
                    │ • requirements-analyst  │
                    │ • system-architect      │
                    │ • qa-lead               │
                    │ • ux-design-lead        │
                    │ • release-engineer      │
                    │ • security-lead         │
                    └───────────┬─────────────┘
                                │
                    ┌───────────┴─────────────┐
                    │      TIER 3             │
                    │   SPECIALISTS           │
                    │  (Model: Sonnet/Haiku)  │
                    │                         │
                    │ • backend-developer     │
                    │ • database-engineer     │
                    │ • frontend-developer    │
                    │ • integration-specialist│
                    │ + platform teams        │
                    └─────────────────────────┘
```

### How to Interact with Each Tier

**Tier 1 (Directors):** Consult for strategic decisions
- "What should the value proposition of our app be?"
- "Which architecture do we recommend: microservices or monolith?"
- "Can we deliver the MVP in 6 weeks?"

**Tier 2 (Leads):** Consult for technical and design decisions
- "Which state management pattern should we use?"
- "How many tests do we need for this module?"
- "How do we structure the API endpoints?"

**Tier 3 (Specialists):** Consult for implementation
- "Implement this endpoint with validation"
- "Create the authentication component"
- "Write the database migration"

### Delegation Rules

1. **NEVER skip a tier**: A director does not delegate directly to a specialist.
2. **Horizontal consultation**: Agents at the same level may consult each other.
3. **Conflict resolution**: Escalate to the shared parent.
4. **Protected domains**: No agent modifies outside its domain without delegation.

---

## 7. Guides by Project Type

### 🌐 WEB PROJECT

**Activate:** `/start` → select "web"

**Activated Team:**
- All universal agents (14+)
- Web Team (8 agents)

**Supported Technologies:**
- **Frontend:** React, Next.js, Vue, Nuxt, Angular, Svelte
- **Backend:** Node.js, Python (FastAPI, Django), Go, Rust
- **Database:** PostgreSQL, MongoDB, Redis, SQLite

**Typical Flow:**
```
1. /start → Select "web"
2. Define concept with product-visionary
3. Architecture design with CTO + system-architect
4. web-feature workflow for each functionality
5. release-pipeline for publication
```

**Useful Commands:**
```
"Let's design the architecture of our web app"
"Let's implement the authentication system with React and JWT"
"Let's run the web-feature workflow for the dashboard"
"Let's do a Lighthouse audit of our app"
```

---

### 🖥️ DESKTOP PROJECT

**Activate:** `/start` → select "desktop"

**Activated Team:**
- All universal agents (14+)
- Desktop Team (10 agents)

**Supported Technologies:**
- **Electron:** React/Vue/Angular + Node.js
- **Tauri:** Rust + Web frontend
- **Native:** C# (.NET MAUI), C++ (Qt), Swift (macOS)

**Typical Flow:**
```
1. /start → Select "desktop"
2. Define target platforms (Windows, macOS, Linux)
3. Select framework (Electron vs Tauri vs native)
4. desktop-feature workflow for each functionality
5. Packaging with desktop-packager
```

**Useful Commands:**
```
"Electron or Tauri for our app? Compare trade-offs"
"Let's design the desktop architecture with ipcMain/ipcRenderer"
"Let's implement the automatic update system"
"Let's generate installers for Windows (.msi) and macOS (.dmg)"
```

---

### 📱 MOBILE PROJECT

**Activate:** `/start` → select "mobile"

**Activated Team:**
- All universal agents (14+)
- Mobile Team (10 agents)

**Supported Technologies:**
- **Native:** Swift (iOS/SwiftUI), Kotlin (Android/Jetpack Compose)
- **Cross-platform:** Flutter, React Native, .NET MAUI
- **Hybrid:** Capacitor, Ionic

**Typical Flow:**
```
1. /start → Select "mobile"
2. Define platforms (iOS, Android, or both)
3. Select approach (native vs cross-platform)
4. mobile-feature workflow for each functionality
5. app-store-checklist before submission
```

**Useful Commands:**
```
"Flutter or React Native for our app? Compare"
"Let's implement login with Face ID on iOS"
"Let's design the UI with Material You for Android"
"Let's run app-store-checklist before submitting for review"
```

---

### 🔧 FULLSTACK PROJECT

**Activate:** `/start` → select "fullstack"

**Activated Team:** Universal + Web Team + Backend

**Typical Flow:**
```
1. /start → Select "fullstack"
2. API-first design with backend-developer + api-designer
3. Implement backend first (API endpoints, DB)
4. Implement frontend (consuming the API)
5. Full integration with e2e tests
```

---

### 🌍 CROSS-PLATFORM PROJECT

**Activate:** `/start` → select "cross-platform"

**Activated Team:** ALL teams

**Typical Flow:**
```
1. /start → Select "cross-platform"
2. CTO defines shared architecture
3. Implement shared backend
4. Implement each platform in parallel
5. Cross-platform release coordination
```

---

## 8. Available Commands and Skills

### Core Skills

| Command | Description | When to Use |
|---------|-------------|-------------|
| `/start` | Onboarding wizard | At the start of a new project |
| `/code-review` | Code review | After implementing functionality |
| `/architecture-review` | Architecture review | Before important technical decisions |
| `/sprint-plan` | Sprint planning | At the start of each sprint |
| `/api-design` | REST/GraphQL API design | When creating new endpoints |
| `/security-audit` | Security audit | Before releases, periodically |
| `/test-coverage` | Coverage check | After implementing features |
| `/tech-debt` | Technical debt evaluation | Periodically, before releases |
| `/estimate` | Task estimation | When planning sprints |
| `/scope-check` | Scope verification | To prevent scope creep |
| `/spike` | Quick technical research | When prototyping/researching |
| `/database-migration` | DB migrations | When changing the schema |

### Release Skills

| Command | Description |
|---------|-------------|
| `/release-checklist` | Pre-release checklist |
| `/deployment-checklist` | Pre-deployment validation |
| `/changelog` | Generate changelog |
| `/patch-notes` | Patch notes |
| `/hotfix` | Urgent hotfix workflow |

### Platform Skills

| Command | Platform | Description |
|---------|----------|-------------|
| `/web-perf-audit` | Web | Web performance audit |
| `/seo-audit` | Web | SEO audit |
| `/pwa-checklist` | Web | PWA checklist |
| `/desktop-packaging` | Desktop | Desktop packaging |
| `/app-store-checklist` | Mobile | App Store/Play Store checklist |
| `/mobile-perf-audit` | Mobile | Mobile performance audit |

### Team Skills

| Command | Description |
|---------|-------------|
| `/team-feature` | Coordinate implementation of a complete feature |
| `/team-migration` | Coordinate service/DB migration |
| `/team-frontend` | Coordinate frontend work |
| `/team-backend` | Coordinate backend work |
| `/team-release` | Coordinate release |
| `/team-integration` | Coordinate integrations |
| `/team-security` | Coordinate security work |

---

## 9. Collaboration Protocol

### The Golden Rule: The Human Always Decides

Agents are **consultants**, not autonomous executors. Every interaction follows:

```
Question → Options → Decision → Draft → Approval
```

### Step by Step

**1. Question** (The agent asks to understand):
```
Agent: "What problem are you trying to solve?
        What constraints do you have?
        Do you have reference examples?"
```

**2. Options** (The agent presents 2–3 options):
```
Agent: "Option A: [description] — pros/consequences
        Option B: [description] — pros/consequences
        Option C: [description] — pros/consequences

        My recommendation: Option B because..."
```

**3. Decision** (You decide):
```
You: "Let's go with Option B"
```

**4. Draft** (The agent shows what it will do):
```
Agent: "I will create these files:
        - src/auth/login.ts (JWT authentication)
        - src/auth/auth.guard.ts (route guard)

        May I write these to the files?"
```

**5. Approval** (You authorize):
```
You: "Yes, go ahead"
Agent: [Writes the files]
```

### Agent Rules

- ✅ **MUST** ask before writing any file
- ✅ **MUST** show drafts before requesting approval
- ✅ **MUST** wait for explicit confirmation
- ❌ **MUST NOT** make commits without instruction
- ❌ **MUST NOT** modify files outside its domain
- ❌ **MUST NOT** execute destructive commands

---

## 10. Workflows

### Web Feature Workflow (4 Phases)

**Phase 1: Requirements & Design** (3–5 steps)
```
1. requirements-analyst writes user stories
2. ux-design-lead designs UX flows
3. system-architect reviews API impact
4. product-visionary approves scope
```

**Phase 2: Implementation** (5–8 steps)
```
1. backend-developer implements APIs
2. database-engineer creates migrations
3. web-frontend-dev implements components
4. web-css-designer provides CSS/styling
5. integration-specialist connects external services
6. tech-lead reviews code quality
```

**Phase 3: Testing & QA** (4–6 steps)
```
1. qa-lead creates test plan
2. qa-tester writes automated tests
3. web-perf-specialist audits Core Web Vitals
4. web-a11y-auditor audits accessibility
5. security-lead reviews vulnerabilities
```

**Phase 4: Release** (3–4 steps)
```
1. release-engineer validates CI/CD
2. web-seo-specialist verifies SEO requirements
3. delivery-manager coordinates release
4. product-visionary gives final approval
```

### Other Available Workflows

| Workflow | Steps | Purpose |
|----------|-------|---------|
| **bug-fix** | 8 steps | Resolve bugs with QA → Lead → Dev |
| **sprint-cycle** | 5 steps | Normal sprint cycle |
| **release-pipeline** | 10 steps | Full release pipeline |
| **spike-research** | 7 steps | Quick technical research |
| **desktop-feature** | Similar to web | Desktop features |
| **mobile-feature** | Similar to web | Mobile features |

---

## 11. Automatic Validation Hooks

Hooks run **automatically** on certain events.

### PreToolUse (Before executing actions)

| Hook | Triggered When | What It Validates |
|------|----------------|-------------------|
| `validate-commit.sh` | `git commit` | Complete docs, valid JSON, no secrets |
| `validate-push.sh` | `git push` | Pending changes, existing tests |
| `validate-bundles.sh` | `npm run build` | Bundle size (< 500KB recommended) |
| `validate-api-schema.sh` | API operations | Valid OpenAPI specs |
| `validate-migrations.sh` | DB migrations | Down migrations exist, destructive operations |
| `security-scan.sh` | Code writes | SQL injection, eval/exec, credentials |
| `validate-deployment.sh` | `deploy/release` | Environment variables, CHANGELOG |

### PostToolUse (After executing actions)

| Hook | What It Checks |
|------|----------------|
| `test-coverage.sh` | Tests exist for new code |
| `log-agent.sh` | Records all agent actions |

### Session Events

| Hook | When | Purpose |
|------|------|---------|
| `session-start.sh` | Session start | Context setup, verify project type |
| `session-stop.sh` | Session end | Save state |
| `detect-gaps.sh` | Pre-compact | Missing documents |
| `pre-compact.sh` | Pre-compact | Context cleanup |

### What Happens When a Hook Fails

- **Warning** (Exit 0 with warnings): Shows the warning but allows continuing.
- **Blocked** (Exit 2): BLOCKS the action — you must correct the problem.

---

## 12. Code Rules by Platform

### Universal Rules

**Security (`.claude/rules/universal/security-practices.md`)**
- Input validation on client AND server
- Parameterized queries — NEVER SQL concatenation
- Auth via OAuth 2.0, OIDC, JWT
- Passwords with bcrypt/argon2
- Rate limiting on public APIs
- Security headers: CSP, HSTS, X-Content-Type-Options
- No secrets in code

**Testing (`.claude/rules/universal/testing-standards.md`)**
- Unit tests with ≥ 80% coverage
- Integration tests for all API integrations
- E2E tests for critical flows
- Given/When/Then naming pattern
- Test isolation (no ordering dependencies)

### Per-Platform Rules

**Web (`.claude/rules/web/`)**
- Semantic HTML and ARIA for accessibility
- Core Web Vitals targets
- Mobile-first responsive design
- Bundle splitting per route

**Desktop (`.claude/rules/desktop/`)**
- IPC security with message validation
- Native module signing
- Auto-update with verification
- File system permissions

**Mobile (`.claude/rules/mobile/`)**
- Platform HIG compliance (Apple HIG, Material Design)
- App Store guidelines
- Background execution limits
- Runtime permission requests

---

## 13. Session and Context Management

### Session State

The project maintains state between sessions in:
```
production/session-states/active.md
```

This file contains:
- Selected project type
- Active team
- Completed and pending tasks
- Decisions made
- Relevant context

### When Context Fills Up

If the conversation is very long, the context may fill up. The system will:

1. **Auto-detect** when it approaches the limit.
2. **Run `pre-compact.sh`** to prepare compaction.
3. **Run `detect-gaps.sh`** to identify missing information.
4. **Compact by removing** old discussions while preserving decisions.

### Best Practices for Context

- **Focused sessions**: One task per session when possible.
- **Document decisions**: Each ADR or important decision is saved to files.
- **Reference files**: "You can see the details in `docs/ADR-001.md`".
- **Clean up between sessions**: The `session-stop.sh` hook saves the necessary state.

---

## 14. Troubleshooting

### Problem: "The agent doesn't execute code automatically"

**Solution:** This is by design. Agents are consultants — you must approve each action. If you want them to move faster, say:

> "I approve everything, you may proceed with the full implementation plan"

### Problem: "Hooks are blocking valid actions"

**Solution:** Read the hook's error message. The most common blockers:
- `security-scan.sh`: Detects possible secrets in code.
- `validate-commit.sh`: Invalid JSON or incomplete docs.

### Problem: "Context fills up too fast"

**Solution:**
1. Keep sessions shorter and more focused.
2. Document decisions in ADR files.
3. Use `detect-gaps.sh` to verify everything is documented.
4. Restart the session with `/start` if you need a clean context.

### Problem: "Platform agents are not activating"

**Solution:**
1. Verify `.apps-project-type` — it must contain: web, desktop, mobile, etc.
2. If it does not exist, run `/start` and select a type.
3. Verify the agent file exists in `.claude/agents/[team]/`.

### Problem: "I don't know which agent to use for my task"

**Solution:** Consult this quick guide:
- **Product decisions:** → product-visionary
- **Technical decisions:** → chief-technology-officer
- **Planning:** → delivery-manager
- **Code/quality:** → tech-lead
- **Backend/APIs:** → backend-developer
- **Frontend/UI:** → frontend-developer + web-frontend-dev
- **Database:** → database-engineer
- **Testing:** → qa-lead
- **Security:** → security-lead
- **CI/CD:** → release-engineer

### Problem: "I want to add more agents"

**Solution:**
1. Create the file `.claude/agents/[team]/agent-name.md`.
2. Use YAML frontmatter + markdown body format.
3. Configure tools, model, maxTurns as needed.

---

## 15. Customization and Extension

### Add New Agents

Create a file in `.claude/agents/[team]/name.md`:

```markdown
---
name: agent-name
description: "Clear description of the role and when to use it"
tools: Read, Glob, Grep, Write, Edit, Bash, WebSearch
model: sonnet          # opus, sonnet, or haiku
maxTurns: 20
memory: user           # optional
disallowedTools: Bash  # optional
skills: [skill1, skill2]  # optional
---

You are the [role] for this team. Describe your responsibilities,
workflow, and what you must NOT do...
```

### Add New Skills

Create a directory in `.claude/skills/category/name/SKILL.md`:

```markdown
---
name: skill-name
description: "What this skill does and when to invoke it"
argument-hint: "[optional argument]"
user-invocable: true
allowed-tools: Read, Write, Edit, Bash
---

When this skill is invoked:
1. [Step 1]
2. [Step 2]
3. [Step 3]
```

### Add New Hooks

Create a file in `.claude/hooks/name.sh`:

```bash
#!/bin/bash
# Hook: Description
# Exit 0 = allow, Exit 2 = block

INPUT=$(cat)
# Your validation logic
exit 0
```

Then register it in `.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      { "tool": "Bash", "command": ".claude/hooks/name.sh", "when": "trigger" }
    ]
  }
}
```

### Add New Rules

Create a file in `.claude/rules/[team]/name.md`:

```markdown
---
paths:
  - "src/path/to/files/**"
---

# Rule Title

- Rule 1
- Rule 2
- Rule 3
```

### Add New Workflows

Create a file in `.claude/workflows/name.md`:

```markdown
# Workflow Name

## Phase 1: Name
1. `agent-name` does X
2. `agent-name` does Y

## Phase 2: Name
...
```

---

## 16. Best Practices

### For Maximum Productivity

1. **Use `/start`** at the beginning of each session for a fresh context.
2. **Be specific** in your instructions — "create a REST API with JWT authentication" vs "make an API".
3. **Iterate fast** — don't wait for the perfect solution on the first try.
4. **Document decisions** — require ADRs for important technical decisions.
5. **Test early** — request tests from day 1.

### For Maximum Quality

1. **Review every PR** — even though the agent writes the code, you approve.
2. **Request security audits** before each major release.
3. **Run the hooks** — don't bypass them without valid reason.
4. **Keep the CHANGELOG** up to date.
5. **Honor the quality gates** defined by qa-lead.

### For the Team

1. **Communicate context** — if there are important previous decisions, mention them.
2. **Maintain the vision** — review product pillars periodically.
3. **Plan sprints** — use delivery-manager for realistic planning.
4. **Celebrate hits** — when a sprint is complete, hold a retrospective.

---

## 17. Quick Reference

### Essential Commands

| Action | Command |
|--------|---------|
| Start project | `/start` |
| Create web feature | "Let's follow the web-feature workflow" |
| Review code | `/code-review src/file.ts` |
| Plan sprint | `/sprint-plan` |
| Check security | `/security-audit` |
| Prepare release | `/release-checklist` |

### Model Routing

| Level | Model | Use |
|-------|-------|-----|
| Directors (Tier 1) | Claude Opus | Complex strategic decisions |
| Leads (Tier 2) | Claude Sonnet | Technical decisions, coordination |
| Specialists (Tier 3) | Sonnet/Haiku | Code implementation |

### Key Directories

| Path | Purpose |
|------|---------|
| `.claude/agents/` | Agent definitions |
| `.claude/hooks/` | Automatic validation scripts |
| `.claude/skills/` | Specialized slash commands |
| `.claude/rules/` | Code rules per domain |
| `.claude/workflows/` | Work pipelines |
| `.claude/docs/` | System documentation |
| `src/` | Your application's code |
| `production/` | Session state |

### Support

- **Main documentation:** `CLAUDE.md`
- **Team guide:** `README.md`
- **Internal docs:** `.claude/docs/`

---

*WBL Apps Studios — AI engineering team for web, desktop, and mobile.*
*"Where AI thinks and humans admire"*
