<!--
Purpose: Central review policy for diff strategy, severity weighting, and evidence rules.
Update when: Risk thresholds, fallback logic, scope, or evidence requirements change.
-->

# Review Configuration

## Goal

Provide a consistent and configurable review flow for any language without changing code.

## Review Modes

### REVIEW_ONLY

Default mode for code-review-governor.

Allowed:

- analyze changed code
- report findings
- explain risk
- recommend fix approach

Not allowed:

- modifying files
- applying patches
- generating full implementation
- refactoring unrelated code

### SUGGEST_FIX

Only allowed when user explicitly asks for suggested fix.

Allowed:

- small focused example snippets
- pseudo-code
- recommended approach

Still not allowed:

- applying changes directly

### IMPLEMENT

Not allowed for this agent.
Implementation belongs to code-fix-implementer.

## Diff Selection Rules

1. Preferred: review a GitHub PR when PR number is supplied.
2. Fallback: review current feature branch against base branch.
3. Base branch detection order:
   - origin/HEAD
   - main
   - master
4. Exclude generated files unless explicitly requested.

## Input Resolution Rules

1. Use explicit arguments when provided by user.
2. Else use env variables from files defined in .github/review/config/env-mapping.md.
3. Else auto-detect from git and repository contents.

Supported env-controlled inputs include:

- PR number
- Base branch
- Feature branch
- Language
- Upload flag

## Scope Rules

- Prioritize changed files only.
- Pull in nearby files when required to understand behavior.
- Mark findings that are assumptions due to missing context.

## Evidence Rules

- Every finding must quote evidence from changed code, tests, or docs.
- Avoid speculative findings without traceable evidence.

## Risk Weighting

- MUST FIX: correctness, security, data loss, crash, severe regression risk.
- SHOULD FIX: maintainability, reliability, moderate regression risk.
- GOOD TO HAVE: readability, consistency, non-critical improvements.

## Report Requirements

- Use template at .github/review/templates/report-template.md.
- Include clear recommendation for each finding.
- Do not propose direct code patches unless explicitly asked.

## No-Change Enforcement

This workflow is review-only:

- Do not run write operations.
- Do not generate commits.
- Do not apply patches.
