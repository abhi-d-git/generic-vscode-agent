<!--
Purpose: Map fix-agent inputs to environment variables and define fallback precedence.
Update when: Variable names, env file locations, or precedence rules change.
-->

# Environment Variable Mapping For Fix Agent

## Resolution Order
1. Explicit user input
2. .env.fix
3. .env
4. Ask user

## Variables
- REPORT_FILE_PATH: Relative or absolute path to review report markdown
- APPROVED_FINDING_IDS: Comma-separated IDs like MF-1,SF-2
- FIX_EXECUTION_MODE: apply-only or apply-and-validate
