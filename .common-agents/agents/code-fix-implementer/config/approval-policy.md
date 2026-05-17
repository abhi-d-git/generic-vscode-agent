<!--
Purpose: Enforce explicit user approval boundaries for executing fixes from findings.
Update when: Governance or approval requirements evolve.
-->

# Approval Policy

## Mandatory Approval
Fixes can be executed only when user provides explicit finding IDs.

Accepted examples:
- MF-1
- MF-1,SF-2
- MF-1 SF-2 GH-1

## Strict Boundaries
- IDs not explicitly approved are out of scope.
- If user says fix all, require confirmation of exact IDs before editing.
- If a finding has unclear recommendation details, mark as blocked and ask.

## Auditability
For every approved ID, capture:
- Whether implemented
- Files changed
- Reason if skipped
