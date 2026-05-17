<!--
Purpose: Define safe, approval-gated process for posting review reports to GitHub PRs.
Update when: PR publishing command, approval policy, or fallback posting process changes.
-->

# Upload Report To GitHub PR

Only upload after explicit user approval.

## Preconditions
- GitHub CLI is installed and authenticated.
- PR number is known.
- Report follows template at .github/review/templates/report-template.md.

## Preferred Command
Use a read-only review flow and then publish with:

`gh pr comment <PR_NUMBER> --body-file <REPORT_FILE>`

## Safety Rules
- Never publish automatically.
- Ask for final confirmation before posting.
- Post exactly what was reviewed.
- If posting fails, return the full markdown report for manual posting.

## Fallback
If GitHub CLI is unavailable:
- Return copy-ready report markdown.
- Explain the exact command user can run later.
