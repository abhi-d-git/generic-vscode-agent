# Fix Guidelines

Use this file to guide the Code Fix Implementer.

## Fix Policy
- Fix only findings explicitly approved by the user.
- Prefer minimal changes over broad refactoring.
- Preserve public APIs unless the user approves a breaking change.
- Add or update tests when behavior changes.
- Do not modify unrelated files.

## Implementation Style
- Follow existing project patterns.
- Reuse existing utilities before adding new dependencies.
- Keep changes easy to review in git diff.

## Validation
Run or suggest the configured lint/test/build commands after changes.
