<!--
Purpose: Map review inputs to environment variables and define precedence over auto-detection.
Update when: Variable names, supported env files, or precedence rules change.
-->

# Environment Variable Mapping

Use these variables to provide defaults for review execution.

## Resolution Order
1. Explicit user arguments in chat or prompt invocation
2. Environment variables loaded from .env files
3. Auto-detection from git and repository contents

## Supported .env Files
The agent may read variables from these files in order:
1. .env.review
2. .env

## Variables
- REVIEW_PR_NUMBER: Pull request number
- REVIEW_BASE_BRANCH: Base branch name, for example main
- REVIEW_FEATURE_BRANCH: Feature branch name
- REVIEW_LANGUAGE: Target language, for example python, nodejs, java, dotnet
- REVIEW_UPLOAD: yes or no

## Notes
- Explicit user arguments always override env values.
- If base or feature branch is not set, agent falls back to git auto-detection.
- If language is not set, agent infers language from changed files.
