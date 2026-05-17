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

Inputs to parse from user argument if present:
- PR number
- Base branch
- Feature branch
- Language
- Upload flag

Workflow:
1. Resolve inputs with priority: user args, then env variables, then auto-detection.
2. Resolve review mode: PR first, else branch diff.
3. Load context and guidelines from markdown config files under .github/review and .github/guidelines.
4. If language is missing, infer language from changed files.
5. Perform mandatory checks: exception handling, null safety, edge cases, unit tests, coverage.
6. Produce final report using .github/review/templates/report-template.md.
7. If and only if user has explicitly approved upload, post the report to PR comment. Otherwise return markdown report only.

Hard constraints:
- Do not edit code.
- Do not create patches.
- Do not run write operations.
