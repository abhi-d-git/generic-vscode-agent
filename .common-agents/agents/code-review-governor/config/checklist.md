<!--
Purpose: Cross-language minimum review checklist for correctness, testing, and reliability.
Update when: Team quality gates or mandatory checks are added, removed, or re-prioritized.
-->

# Review Checklist

Use this checklist across all languages.

## Correctness
- Is error and exception handling complete and meaningful?
- Are null, undefined, empty, and optional values safely handled?
- Are edge cases covered (boundaries, empty input, invalid input, large input)?
- Is behavior backward compatible where expected?

## Testing
- Are unit tests included for changed behavior?
- Do tests cover happy path and failure path?
- Is coverage acceptable for touched critical paths?
- Are flaky tests or brittle assertions introduced?

## Reliability and Security
- Is retry, timeout, and fallback behavior reasonable?
- Are secrets or credentials handled safely?
- Are user inputs validated and sanitized?

## Maintainability
- Is logic readable and decomposed appropriately?
- Are naming and module boundaries clear?
- Are logs useful and non-sensitive?

## Documentation
- Is behavior documented if externally visible?
- Are migration notes needed for breaking changes?
