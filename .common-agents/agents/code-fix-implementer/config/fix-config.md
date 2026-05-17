<!--
Purpose: Define fix execution policy for approved findings from review reports.
Update when: Approval flow, execution defaults, or validation expectations change.
-->

# Fix Execution Configuration

## Goal
Implement only user-approved findings from report markdown with minimal, traceable edits.

## Input Resolution Priority
1. Prompt or chat arguments
2. Environment variables from .env.fix, then .env
3. User follow-up prompt

## Supported Inputs
- REPORT_FILE_PATH
- APPROVED_FINDING_IDS
- FIX_EXECUTION_MODE (apply-only | apply-and-validate)

## Default Behavior
- Default mode: apply-and-validate
- If validation tooling is unavailable, continue with apply-only and report limitation.

## Scope Rules
- Edit only files tied to approved findings.
- Keep edits narrowly scoped to recommendation intent.
- Do not fix additional findings unless user approves them explicitly.
