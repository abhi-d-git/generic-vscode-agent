<!--
Purpose: Define Python-specific review expectations for exception quality, None safety, and tests.
Update when: Python tooling standards, framework conventions, or testing strategy evolves.
-->

# Python Guidelines

## Exception Handling
- Catch specific exceptions instead of broad Exception when possible.
- Preserve traceback context when re-raising.
- Do not suppress exceptions without logging and rationale.

## None and Type Safety
- Check for None before attribute access and arithmetic operations.
- Use explicit guards for optional dict keys and list indexes.
- Prefer clear contracts at function boundaries.

## Edge Cases
- Validate behavior for empty collections and invalid argument types.
- Check boundary values and numeric overflow-sensitive logic.
- Handle file, network, and dependency failure cases explicitly.

## Testing
- Add unit tests for happy path and failure path.
- Add regression tests for fixed defects.
- Use fixtures and parametrization for edge-case coverage.

## Coverage Expectations
- Prioritize business-critical modules and exception paths.
- If coverage is missing for changed critical logic, flag as SHOULD FIX or MUST FIX based on risk.
