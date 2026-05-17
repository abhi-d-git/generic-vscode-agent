<!--
Purpose: Define Node.js-specific review expectations for async safety, testing, and reliability.
Update when: Node runtime conventions, framework standards, or test expectations change.
-->

# Node.js Guidelines

## Error and Async Handling
- Avoid empty catch blocks.
- Use structured error objects with stable error codes where applicable.
- Handle rejected promises explicitly.
- Validate async timeout and cancellation behavior.

## Null and Optional Handling
- Check nullable values before property access.
- Guard API payload fields and environment variables.
- Avoid unsafe assumptions on optional chaining results.

## Edge Cases
- Validate behavior for empty arrays, missing fields, and malformed JSON.
- Handle concurrency and race conditions for shared resources.
- Validate retries and idempotency for external calls.

## Testing
- Cover async success and failure paths.
- Mock external services and verify fallback behavior.
- Add regression tests for bug fixes.

## Coverage Expectations
- Prioritize coverage for controllers, services, and data transformation paths.
- Critical error-handling paths should be tested.
