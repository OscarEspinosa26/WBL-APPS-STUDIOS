---
paths:
  - "**"
---

# Universal Testing Standards

## Rules (ALL projects)

1. **Unit Tests**: All business logic has unit tests with ≥ 80% coverage
2. **Integration Tests**: All API integrations have integration tests
3. **E2E Tests**: Critical user flows have end-to-end tests
4. **Test Naming**: Tests named with Given/When/Then pattern
5. **No Flaky Tests**: Flaky tests must be investigated and fixed, not deleted
6. **Test Isolation**: Each test runs independently, no test ordering dependency
7. **Mock Strategy**: Mock external services, don't mock your own code
8. **Test Data**: Use fixtures or factories, never real production data