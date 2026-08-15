---
paths:
  - "**"
---

# Universal Security Practices

## Rules (ALL projects)

1. **Input Validation**: All inputs validated on both client AND server
2. **SQL Injection Prevention**: Parameterized queries ONLY — no string concatenation
3. **Authentication**: OAuth 2.0, OIDC, JWT with proper key rotation
4. **Password Storage**: bcrypt or argon2id with salt
5. **Rate Limiting**: All public API endpoints rate-limited
6. **Security Headers**: CSP, HSTS, X-Content-Type-Options, X-Frame-Options
7. **Secrets Management**: Never store secrets in code; use environment variables or vault
8. **Dependency Security**: Audit dependencies regularly, pin versions
9. **CORS**: Whitelist specific origins, never use *
10. **File Uploads**: Validate type, size, scan for malware
11. **SSRF Prevention**: Validate URLs, use allowlists for internal services
12. **Logging**: No sensitive data in logs (passwords, tokens, PII)