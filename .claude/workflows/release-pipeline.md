# Release Pipeline Workflow

## Objective
Ship a high-quality release following all validation gates.

---

## Phase 1: Preparation
1. `release-engineer` runs `/release-checklist`
2. `content-writer` drafts release notes
3. `devops-engineer` prepares deployment configuration
4. `delivery-manager` sets release window and rollback plan

---

## Phase 2: QA Validation
1. `qa-lead` runs full regression test suite
2. `security-lead` runs security audit
3. `tech-lead` reviews code quality metrics
4. `[platform-qa]` validates platform-specific requirements

---

## Phase 3: Build & Deploy
1. `release-engineer` builds release candidate
2. `devops-engineer` deploys to staging
3. Smoke tests executed
4. If green: deploy to production
5. Monitoring dashboard created for post-release

---

## Phase 4: Post-Release
1. `[app-store-specialist]` submits to app stores (if mobile)
2. `content-writer` publishes release notes
3. Monitor error rates for 24 hours
4. If issues: `delivery-manager` executes rollback plan
5. `/retrospective` scheduled after 48 hours

---

## Quality Gates
- [ ] All tests passing (unit + integration + e2e)
- [ ] Test coverage above minimum threshold
- [ ] No critical or high security vulnerabilities
- [ ] Performance budgets met
- [ ] Release notes reviewed and approved
- [ ] Rollback plan documented
- [ ] Stakeholder sign-off received