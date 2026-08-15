# Bug Fix Workflow

## Objective
Fix a bug with full QA validation and code review.

---

## Phase 1: Investigation
1. `qa-lead` reproduces the bug with minimal steps
2. `qa-lead` creates bug report with severity, environment, screenshots
3. `tech-lead` assigns priority and owner
4. `security-lead` evaluates if bug is security-related

---

## Phase 2: Fix
1. `tech-lead` reviews root cause analysis
2. `[domain-dev]` (appropriate developer based on domain) implements fix
3. Developer writes regression test to prevent reoccurrence
4. Developer self-reviews the fix (no self-approval)

---

## Phase 3: Validation
1. `qa-lead` verifies fix resolves the bug
2. `qa-lead` runs regression test suite
3. `tech-lead` performs code review
4. `security-lead` reviews if bug was security-related

---

## Phase 4: Deployment
1. Fix merged via PR
2. `release-engineer` deploys to staging
3. `delivery-manager` decides if hotfix release is needed