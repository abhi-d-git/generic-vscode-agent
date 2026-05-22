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
