# Review Guidelines

Use this file to define repository-specific review expectations.

## MUST FIX
- Code that can cause runtime failure, data loss, security exposure, or broken builds.
- Missing authorization/authentication checks for protected operations.
- Incorrect error handling for external calls, database writes, or async workflows.
- Tests missing for changed business logic or bug fixes.

## SHOULD FIX
- Duplicated logic where existing utilities or patterns are available.
- Inconsistent logging, telemetry, or correlation-id propagation.
- Complex methods that should be split for readability.
- Missing boundary/negative test cases.

## GOOD TO HAVE
- Naming, comments, small refactors, and documentation improvements.

## Repository-Specific Rules
Add your project rules here, for example:

- Controllers must not directly access database/repository classes.
- Service layer must own business validations.
- All external API calls must have timeout and retry policy.
- Logs must not contain secrets, tokens, passwords, or PII.
