---
name: code-review
description: "Performs a systematic code review checking architecture, standards, security, and quality. Produces actionable feedback with severity ratings."
argument-hint: "[file-path|directory|pull-request-number]"
user-invocable: true
allowed-tools: Read, Glob, Grep
---

When this skill is invoked:

1. **Read the target files or directory** and understand the scope of changes.

2. **Check against standards** — Read `.claude/docs/coding-standards.md` and apply.

3. **Review checklist**:

### Architecture
- [ ] Proper layer separation (no UI owning business logic)
- [ ] Dependencies flow inward (outer layers depend on inner)
- [ ] No circular dependencies
- [ ] Interfaces used for cross-module communication

### Code Quality
- [ ] Methods/functions under 40 lines (excluding data declarations)
- [ ] Clear naming (intent-revealing names)
- [ ] No duplicated code (DRY principle)
- [ ] Error handling present (not silent failures)
- [ ] Comments explain WHY, not WHAT

### Security
- [ ] No hardcoded secrets/credentials
- [ ] Input validation on all external inputs
- [ ] SQL injection protected (parameterized queries)
- [ ] XSS protected (output encoding)
- [ ] Proper authentication/authorization checks

### Testing
- [ ] Unit tests for business logic
- [ ] Integration tests for external dependencies
- [ ] Edge cases covered

### Performance
- [ ] No synchronous blocking on main thread
- [ ] Database queries efficient (indexed, limited)
- [ ] No memory leaks (resources disposed)

4. **Categorize findings** by severity:
- **Critical**: Security vulnerability, data loss risk, crash potential
- **Warning**: Architecture violation, maintainability risk, performance issue
- **Info**: Style inconsistency, minor improvement suggestion

5. **Generate review report**:

```markdown
## Code Review: [file/directory]

### Summary
[Overall assessment — 1-2 sentences]

### Critical Issues
- **[Issue]**: [Location] — [Description and fix recommendation]

### Warnings
- **[Issue]**: [Location] — [Description and fix recommendation]

### Info
- **[Item]**: [Location] — [Suggestion]

### Positive Notes
- **[Good thing]**: [Location] — [What was done well]
```

6. **Present findings** to the user with clear recommendations for next steps.