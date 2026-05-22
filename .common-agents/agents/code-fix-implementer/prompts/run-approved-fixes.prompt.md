---
name: Run Approved Fixes
description: "Implement only user-approved finding IDs from report markdown and generate fix execution summary."
argument-hint: "REPORT=<path> APPROVED=MF-1,SF-2 MODE=apply-only|apply-and-validate"
agent: "Code Fix Implementer"
---
<!--
Purpose: Fast entry point for approved-fix workflow using report file and finding IDs.
Update when: Input argument shape or execution flow changes.
-->

Execute approved fixes only.

Inputs:
- REPORT path
- APPROVED IDs
- MODE

Workflow:
0. Load repo-local `.github/agent-config/**` files first; if absent, use bundled defaults and Language Registry for validation command discovery.
1. Resolve inputs using args, then env variables, then user confirmation.
2. Parse report findings by ID.
3. Implement only approved IDs.
4. Produce summary using fix summary template.

Hard constraints:
- Do not implement non-approved findings.
- Do not broaden scope beyond approved IDs.
