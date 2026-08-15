---
name: changelog
description: "Auto-generates a changelog from commits, sprint data, and docs. Produces both internal and user-facing versions."
argument-hint: "[version|sprint-number]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write
---

When this skill is invoked:

1. **Read git log** or specified version/sprint to identify changes.

2. **For each change**: identify type, module affected, user impact.

3. **Categorize every change**:
   - **New Features**: Entirely new functionality or features
   - **Improvements**: UX improvements, performance gains, enhancements
   - **Bug Fixes**: Corrections to broken behavior
   - **Security**: Patches, vulnerability fixes
   - **Deprecations**: Features being removed or deprecated
   - **Known Issues**: Issues not yet resolved

4. **Generate INTERNAL changelog**:

```markdown
# Changelog — [Version]
Date: [Date]
Changes since: [Previous version]

## New Features
- **[Feature]**: [Technical description] — [Module/file] — [Ticket/commit ref]

## Improvements  
- **[Improvement]**: [Technical description] — [Module/file]

## Bug Fixes
- **#[Bug ID]**: [Description of fix] — [Module/file]

## Security
- **[Fix]**: [Description] — [Vulnerability ref]

## Known Issues  
- **[Issue]**: [Description] — [Tracking ticket]
```

5. **Generate USER-FACING changelog** (friendly, non-technical):

```markdown
# [Version] Release Notes

## ¡Novedades!
- **[Feature]**: [What users can now do and why it matters]

## Mejoraste
- **[Improvement]**: [User experience change]

## Correcciones
- Fixed an issue where [what user experienced] — everything works as expected now

## Seguridad
- [User-appropriate security note, if relevant]
```

6. **Output both changelogs** — internal for tracking, user-facing for release notes or communication.

7. **Save to** `CHANGELOG.md` (internal) and `releases/release-[version].md` (user-facing).