---
name: launch-checklist
description: "Generates a comprehensive pre-launch validation checklist covering build health, security, content completeness, and launch readiness."
argument-hint: "[platform: web|desktop|mobile|all]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write
---

When this skill is invoked:

> **Explicit invocation only**: Run only when user explicitly requests `/launch-checklist`

1. **Read argument** for target platform. Default to `all`.

2. **Scan codebase health**:
   - Count `TODO`, `FIXME`, `HACK` comments and their locations
   - Identify known bugs by severity

3. **Generate launch checklist**:

```markdown
# Launch Checklist: [App Name]
Target Launch: [Date or DRY RUN]

### Build Health
- [ ] Clean build on all target platforms
- [ ] No compiler warnings
- [ ] All assets/resources loading correctly
- [ ] Version number set correctly
- [ ] Build is reproducible

### Security
- [ ] No exposed API keys or credentials in source
- [ ] Input validation on all user inputs
- [ ] HTTPS/TLS for all network communication
- [ ] Authentication/authorization working correctly
- [ ] Privacy policy linked

### Content Complete
- [ ] All placeholder UI replaced with final
- [ ] All user-facing text proofread
- [ ] All text localization-ready
- [ ] Onboarding/tutorial complete
- [ ] Error messages user-friendly

### Quality Gates
- [ ] Zero S1 (Critical) bugs
- [ ] No memory leaks
- [ ] Performance within budget (response time, load time)
- [ ] Accessibility audit passes
- [ ] Cross-browser/cross-device tested

### Platform: Web (if applicable)
- [ ] Core Web Vitals passed
- [ ] PWA manifest correct (if applicable)
- [ ] SEO meta tags present
- [ ] Responsive design on breakpoints
- [ ] Browser compatibility tested

### Platform: Desktop (if applicable)
- [ ] Installers created for all platforms
- [ ] Auto-update configured
- [ ] File associations correct
- [ ] System tray/menu bar functional

### Platform: Mobile (if applicable)
- [ ] App store guidelines verified
- [ ] Touch controls tested on multiple sizes
- [ ] Battery usage acceptable
- [ ] Push notifications working
- [ ] In-app purchase flow tested

### Launch Readiness
- [ ] Analytics configured and receiving data
- [ ] Crash reporting configured
- [ ] Support team briefed
- [ ] Rollback plan documented

### Go / No-Go: [READY / NOT READY]
```

4. **Save to** `production/releases/launch-checklist-[version].md`