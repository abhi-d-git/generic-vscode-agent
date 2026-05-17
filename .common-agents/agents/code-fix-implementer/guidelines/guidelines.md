<!--
Purpose: Define organization-wide coding review expectations shared across all languages.
Update when: Global engineering standards or quality expectations are revised.
-->

# Generic Coding Guidelines

Apply to all languages unless a language-specific rule overrides this.

## Error Handling
- Fail with clear and actionable errors.
- Avoid swallowing exceptions silently.
- Add context to propagated errors.

## Input and Null Safety
- Validate external input early.
- Guard against null or missing values at boundaries.
- Prefer explicit handling over implicit assumptions.

## Edge Cases
- Cover empty input, invalid input, large input, and boundary values.
- Verify behavior under timeout and dependency failure conditions.

## Testing
- New behavior should have unit tests.
- Bug fixes should include regression tests.
- Critical logic should include negative path testing.

## Coverage
- Use changed-lines and critical-path perspective.
- Low coverage on high-risk paths should be treated as SHOULD FIX or MUST FIX based on impact.

## Maintainability
- Keep functions focused and cohesive.
- Favor readability over cleverness.
- Use logging that helps troubleshooting without exposing sensitive data.
