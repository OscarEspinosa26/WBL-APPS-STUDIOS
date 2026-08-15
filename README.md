# WBL Apps Studios

> A coordinated team of 56+ AI agents that ships professional-grade **web, desktop, and mobile** applications.

WBL Apps Studios is a Claude Code multi-agent orchestrator. It adapts the structure of *Claude Code Game Studios* (an AI team for game development) into a multi-platform application development team. Each agent has a specific domain, enforces separation of concerns, and brings senior-level engineering quality.

## ✨ Features

- **56+ specialized agents** organized in a 3-tier hierarchy (Directors → Leads → Specialists).
- **5 platform teams** — universal, web, desktop, mobile, support.
- **25+ slash command skills** — architecture, reviews, release, platform-specific, team coordination.
- **14 automated validation hooks** — security, commit/push, bundles, migrations, deployments, sessions.
- **Code rules per platform** — universal, web, desktop, mobile.
- **Workflows** — web-feature, desktop-feature, mobile-feature, bug-fix, sprint-cycle, release-pipeline, spike-research.
- **Checkpoint and recovery** — `/rewind` system that survives crashes and context compactions.

## 🚀 Quick Start

```bash
git clone https://github.com/OscarEspinosa26/WBL-APPS-STUDIOS.git
cd WBL-APPS-STUDIOS
claude
# Inside the Claude Code session:
/start
```

The `/start` skill runs an interactive wizard that lets you pick the project type (web, desktop, mobile, fullstack, cross-platform) and activates the right team.

## 📚 Documentation

- **[USAGE-GUIDE.md](docs/USAGE-GUIDE.md)** — Complete usage guide: installation, agents, workflows, hooks, troubleshooting, customization.
- **[WBL-QUICKSTART.md](docs/WBL-QUICKSTART.md)** — Fast-track guide to start building in minutes.
- **[CLAUDE.md](CLAUDE.md)** — System configuration (loaded automatically by Claude Code).

## 🏗️ Repository Structure

```
WBL-APPS-STUDIOS/
├── CLAUDE.md                    # Main configuration
├── README.md                    # This file
├── .gitignore
└── .claude/
    ├── agents/                  # 56+ agent definitions
    │   ├── universal/           # Applies to all projects
    │   ├── web-team/            # Web projects
    │   ├── desktop-team/        # Desktop projects
    │   ├── mobile-team/         # Mobile projects
    │   └── support/             # Docs, QA, research
    ├── skills/                  # Slash commands (25+)
    ├── hooks/                   # Validation scripts (14)
    ├── rules/                   # Code rules (universal/web/desktop/mobile)
    ├── workflows/               # End-to-end pipelines (7)
    └── docs/                    # User-facing documentation
```

## 🎯 Supported Platforms

| Platform | Languages | Frameworks |
|----------|-----------|------------|
| Web | JavaScript, TypeScript, HTML/CSS, Python | React, Vue, Angular, Next.js, Node.js, FastAPI, Django |
| Desktop | JS/TS, C#, C++, Rust, Python, Go | Electron, Tauri, .NET MAUI, Qt, GTK, JavaFX |
| Mobile | Swift, Kotlin, Dart, TS, C++ | SwiftUI, Jetpack Compose, Flutter, React Native, .NET MAUI |
| Backend | Python, Go, Rust, Java, C#, Node.js | FastAPI, Spring Boot, Actix, ASP.NET Core, Express |

## 🤝 Philosophy

1. **Human decides always.** Every task follows *Question → Options → Decision → Draft → Approval*.
2. **Quality over speed.** SOLID, Clean Architecture, OWASP, comprehensive testing.
3. **Transparency.** Agents explain reasoning, trade-offs, alternatives.
4. **Impact over perfection.** Working MVP first, iterate after.
5. **Dignified AI collaboration.** Genuine partnership, not blind obedience.

## � Credits & Provenance

This orchestrator is a **conversion of [Claude Code Game Studios](https://github.com/OscarEspinosa26/PROYECTO-AGENTES-GAMESSTUDIO)**, originally designed for video game development (Unity/Unreal/Godot). WBL Apps Studios keeps the same multi-agent skeleton and re-targets it at web, desktop, and mobile application development.

## 📄 License

MIT License — see the project repository for details.

---

*"Where AI thinks and humans admire."*
