---
name: Run Code Review
description: "Run read-only code review on PR or feature branch and generate report with MUST FIX, SHOULD FIX, GOOD TO HAVE."
argument-hint: "PR=<number> BASE=<branch> FEATURE=<branch> UPLOAD=yes|no LANGUAGE=<name> (optional if set in .env.review/.env)"
agent: "Code Review Governor"
---

<!--
Purpose: Provide a fast, standardized way to invoke the review agent with structured inputs.
Update when: Prompt arguments, defaults, or review invocation flow changes.
-->

Run a read-only code review.

## Execution Boundary

This is a review-only prompt.

Do not edit, create, delete, or patch files.
Do not provide full replacement code unless explicitly asked.
Do not switch into implementation mode.

Your output must be review findings only.

## Token Usage Optimization Rules

Use minimal context required for the review.

Default behavior:

- Review only meaningful git diff changes.
- Prefer changed hunks over full files.
- Do not scan the full workspace unless user explicitly asks.
- Load generic guidelines first.
- Load language-specific guidelines only for languages detected in the diff.
- Load repo-specific override files only when relevant.
- Avoid repeating large guideline content in the final response.
- Summarize findings instead of dumping full context.

If the diff is large:

1. Group files by language/module.
2. Review high-risk files first.
3. Mention that review is scoped.
4. Ask user whether to continue deeper review.

## Unit Test Coverage Review

For every meaningful source-code change, evaluate test impact.

Check whether the change:

- adds or changes business logic
- changes validation rules
- modifies error handling
- changes API request/response behavior
- adds conditional branches
- changes data transformation
- changes persistence logic
- changes security or authorization behavior

If test coverage is missing, report it as:

Severity:

- MUST_FIX when behavior changes without tests
- SHOULD_FIX when existing tests need enhancement
- INFO when tests are not required

The finding should include:

- changed behavior
- missing test scenario
- suggested test location
- recommended test type

## No Diff Handling

If git diff contains no meaningful source-code changes after exclusions, stop the review and say:

"No source code changes detected in git diff."

Then ask the user to choose one of:

1. Review a specific file
2. Review a folder
3. Review the full workspace
4. Review configuration/agent changes

Inputs to parse from user argument if present:

- PR number
- Base branch
- Feature branch
- Language
- Upload flag

## Security and Vulnerability Review

During code review, check changed code for:

- hardcoded secrets, tokens, passwords, keys
- unsafe input validation
- SQL/NoSQL injection risks
- command injection risks
- path traversal risks
- insecure file handling
- missing authorization checks
- sensitive data exposure in logs/errors
- insecure HTTP calls
- unsafe deserialization
- weak cryptography
- dependency or package misuse

Report security issues as:

- MUST_FIX for exploitable or high-risk issues
- SHOULD_FIX for risky patterns
- INFO for hardening suggestions

Do not apply fixes directly. Provide risk, impact, and recommended remediation approach.

## Vulnerability Review Rules

Check changed dependency files and security-sensitive code.

For dependency changes:

- Inspect package/version changes.
- If CVE details are present in lock files, scanner output, or user-provided reports, include:
  - CVE ID
  - package name
  - current version
  - required/safe version
  - recommended action
- Do not invent CVE IDs.
- Do not invent safe versions.
- If vulnerability data is unavailable, recommend running the relevant scanner.

For code changes:

- Identify security risks even when no CVE exists.
- Use SEC-\* IDs for code security findings.
- Use VULN-\* IDs for dependency/CVE findings.

Workflow:

1. Resolve inputs with priority: user args, then env variables, then auto-detection.
2. Resolve review mode: PR first, else branch diff.
3. Load repo-local context first from `.github/agent-config/**`; if absent, use backward-compatible `.github/review/**` and `.github/guidelines/**`; then use bundled defaults.
4. Compute the meaningful review diff using git diff/status and ignore installer-created files: `.github/agents/**`, `.github/agent-config/**`, `.vscode/**`, and `.gitignore`, unless the user explicitly asks to review those files.
5. If no meaningful source-code changes are detected, inform the user: "No reviewable source-code changes detected in git diff." Then offer options to review a specific file, folder/module, entire workspace, or config/agent files. Do not create findings when there is no diff.
6. If language is missing, infer language using the bundled Language Registry from changed files and marker files.
7. Perform mandatory checks: exception handling, null safety, edge cases, unit tests, coverage.
8. Produce final markdown report using bundled report template structure. Include Review Result JSON if user asks for machine-readable output or follow-up fixing.
9. If and only if user has explicitly approved upload, post the report to PR comment. Otherwise return markdown report only.

Hard constraints:

- Do not edit code.
- Do not create patches.
- Do not run write operations.
