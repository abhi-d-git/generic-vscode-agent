# Security Guidelines

## Review Focus
- Authentication and authorization checks.
- Input validation and output encoding.
- Secret/token/password leakage.
- Unsafe logging of sensitive data.
- SQL/NoSQL injection risks.
- Dependency or command execution risks.

## Rules
- Do not log secrets, tokens, passwords, cookies, or API keys.
- Protected APIs must validate user identity and authorization.
- External inputs must be validated before use.
