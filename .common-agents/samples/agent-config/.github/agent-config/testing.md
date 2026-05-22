# Testing Guidelines

## Required Tests
- Unit tests for changed business rules.
- Negative tests for validation/error paths.
- Integration tests for API/database behavior where applicable.

## Test Quality
- Tests should be deterministic.
- Avoid real external network calls in unit tests.
- Mock only boundaries, not the code under test.

## Coverage Expectations
Define repository expectations here, for example:

- New/changed business logic should have meaningful test coverage.
- Bug fixes should include regression tests.
