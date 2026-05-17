<!--
Purpose: Operator and maintenance guide for running and evolving this review system.
Update when: Any file path, run command, policy, or workflow behavior changes.
-->

# Code Review Governor

This agent performs read-only code reviews and generates a structured report.

## What It Does
- Reviews pull request changes or feature branch diffs.
- Discovers context from repository documentation.
- Applies generic and language-specific coding guidelines.
- Produces a report with mandatory severity buckets:
  - MUST FIX
  - SHOULD FIX
  - GOOD TO HAVE
- Can post the report to a GitHub PR only after explicit user approval.

## Safety Rules
- The agent is configured for review only.
- It must not make source code changes.
- It must not create commits or patches.

## Files and Configuration
- Agent definition: .common-agents/agents/code-review-governor/agent/code-review-governor.agent.md
- Run prompt: .common-agents/agents/code-review-governor/prompts/run-code-review.prompt.md
- Review config: .common-agents/agents/code-review-governor/config/review-config.md
- Env mapping: .common-agents/agents/code-review-governor/config/env-mapping.md
- Context sources: .common-agents/agents/code-review-governor/config/context-sources.md
- Checklist: .common-agents/agents/code-review-governor/config/checklist.md
- Report template: .common-agents/agents/code-review-governor/templates/report-template.md
- Upload policy: .common-agents/agents/code-review-governor/config/upload-to-pr.md
- Generic guidelines: .common-agents/agents/code-review-governor/guidelines/guidelines.md
- Node.js guidelines: .common-agents/agents/code-review-governor/guidelines/nodejs/guidelines.md
- Python guidelines: .common-agents/agents/code-review-governor/guidelines/python/guidelines.md

## File Purpose and Change Guide

Use this section to decide which markdown file to update and when.

### .common-agents/agents/code-review-governor/agent/code-review-governor.agent.md
- Purpose: Defines the agent behavior, guardrails, input resolution, and output contract.
- Change this when: You want to change the review workflow steps, strictness, tool usage boundaries, or branch/PR resolution logic.

### .common-agents/agents/code-review-governor/prompts/run-code-review.prompt.md
- Purpose: Defines how users invoke the review quickly from chat with structured arguments.
- Change this when: You want to change prompt arguments, default instructions, or invocation guidance.

### .common-agents/agents/code-review-governor/config/review-config.md
- Purpose: Central policy for diff strategy, risk weighting, and evidence rules.
- Change this when: You want to tune severity thresholds, scope rules, or fallback behavior.

### .common-agents/agents/code-review-governor/config/env-mapping.md
- Purpose: Maps env variables and input precedence rules.
- Change this when: You add new environment variables, rename variables, or change precedence.

### .common-agents/agents/code-review-governor/config/context-sources.md
- Purpose: Defines where the agent should pull feature or bug intent from.
- Change this when: Your team changes docs location (for example ADRs, product docs, design docs).

### .common-agents/agents/code-review-governor/config/checklist.md
- Purpose: Cross-language review checklist used for minimum quality checks.
- Change this when: You want to add or remove mandatory checks (security, performance, reliability, test standards).

### .common-agents/agents/code-review-governor/templates/report-template.md
- Purpose: Enforces final report shape and required sections.
- Change this when: You want a different report format, metadata fields, or severity section structure.

### .common-agents/agents/code-review-governor/config/upload-to-pr.md
- Purpose: Controls how and when review output can be posted to GitHub PR.
- Change this when: You change approval flow, posting command, or CI/GitHub policy.

### .common-agents/agents/code-review-governor/guidelines/guidelines.md
- Purpose: Generic coding review rules that apply across languages.
- Change this when: You update org-wide coding expectations.

### .common-agents/agents/code-review-governor/guidelines/nodejs/guidelines.md
- Purpose: Node.js-specific review rules.
- Change this when: Node runtime, framework conventions, or testing practices evolve.

### .common-agents/agents/code-review-governor/guidelines/python/guidelines.md
- Purpose: Python-specific review rules.
- Change this when: Python lint/type/testing standards change, or framework conventions evolve.

### .common-agents/agents/code-review-governor/docs/README.md
- Purpose: Operator guide for running and maintaining this review system.
- Change this when: Any workflow, config path, or run command changes.

## How To Run

## Install Options (Single-File Mode)

To avoid many files in a workspace, use the installer to create one bundled agent file.

Installer script:
- .vscode/scripts/install-common-agent.ps1

Agent catalog location:
- .common-agents/manifests/*.json

List available agents from catalog:

`pwsh .vscode/scripts/install-common-agent.ps1 -ListAgents`

Catalog now includes:
- code-review-governor
- code-fix-implementer

### Install for Current Workspace
Run this from workspace root:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope workspace -AddGitIgnore`

Install fix executor agent:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-fix-implementer -Scope workspace -AddGitIgnore`

Result:
- Creates one file: `.github/agents/code-review-governor.local.agent.md`
- Updates `.gitignore` to prevent local review assets from being committed.

Optional cleanup to remove previous multi-file setup:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope workspace -AddGitIgnore -RemoveLegacyReviewFiles`

Install to a different target workspace (for example a service repo):

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope workspace -WorkspacePath C:/repos/service1 -AddGitIgnore`

### Install for User Profile (Reusable Across Workspaces)
Run:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope user`

Result:
- Installs the same single-file agent in user prompts location.
- Agent becomes available across workspaces for that VS Code user profile.

Note:
- User-scope install does not require workspace files.
- Workspace `.gitignore` update is only relevant for workspace-scope install.

## Team Workflow with Common-Agents Repo

Recommended model:
1. Keep source agent markdown files and manifests in a dedicated `common-agents` repository.
2. Team updates guidelines and review config in that repository.
3. Users install or reinstall selected agent into each service workspace using `-WorkspacePath`.
4. Installer bundles latest markdown content into a single local agent file for that workspace.

Benefit:
- One central source of truth for team-maintained agent behavior.
- Minimal footprint in each service repository.

## Approved Fix Workflow

Use this after review report generation:
1. Prepare report markdown with finding IDs such as MF-1, SF-2.
2. Approve exact IDs to implement.
3. Run Code Fix Implementer with report path and approved list.
4. Agent applies only approved IDs and outputs fix execution summary.

Prompt file:
- .common-agents/agents/code-fix-implementer/prompts/run-approved-fixes.prompt.md

Env template:
- .env.fix.example

### Option 1: Use the Prompt (Recommended)
1. Open Copilot Chat in VS Code.
2. Type `/` and select `Run Code Review`.
3. Provide arguments in this format:

`PR=<number> BASE=<branch> FEATURE=<branch> UPLOAD=yes|no LANGUAGE=<name>`

Examples:
- `PR=145 UPLOAD=no`
- `BASE=main FEATURE=feature/payment-retry LANGUAGE=nodejs UPLOAD=no`

You can omit any of these if they are defined in `.env.review` or `.env`.

### Option 2: Use the Agent Directly
1. In Copilot Chat, switch agent to `Code Review Governor`.
2. Ask for review with one of these messages:
- `Review PR 145 and generate report`
- `Review changes between main and feature/payment-retry`
- `Review current feature branch against base and generate report`

## How Mode Selection Works
- If PR number is provided, the agent attempts PR-based review first.
- If PR details are unavailable, it falls back to branch-diff review.
- If PR number is not provided, it auto-detects current branch and base branch.

## Environment Variables
The agent can read defaults from `.env.review` first, then `.env`.

Supported variables:
- REVIEW_PR_NUMBER
- REVIEW_BASE_BRANCH
- REVIEW_FEATURE_BRANCH
- REVIEW_LANGUAGE
- REVIEW_UPLOAD

Resolution priority:
1. Explicit prompt or chat arguments
2. Env variables from `.env.review` or `.env`
3. Auto-detection

Starter file:
- Copy `.env.review.example` to `.env.review` and update values.

## Context Discovery
The agent looks for intent and requirements in this order:
1. .common-agents/agents/code-review-governor/config/review-config.md
2. constitution.md
3. README.md and docs/**
4. .common-agents/agents/code-review-governor/config/context-sources.md

If context is missing, the review continues and records reduced confidence or risks.

## Report Output
The report structure is controlled by:
- .common-agents/agents/code-review-governor/templates/report-template.md

Each finding should include:
- File path
- Why it matters
- Recommendation
- Confidence (High, Medium, Low)

## Posting Report to GitHub PR
Posting is approval-gated.

Flow:
1. Run review with `UPLOAD=no`.
2. Inspect report.
3. Approve posting explicitly.
4. Re-run with `UPLOAD=yes` or ask the agent to publish the last report.

If GitHub CLI is unavailable, the agent returns copy-ready markdown for manual posting.

## Customization Guide
You can change behavior without touching agent logic:
- Severity/risk thresholds: .common-agents/agents/code-review-governor/config/review-config.md
- Checklist coverage: .common-agents/agents/code-review-governor/config/checklist.md
- Context sources: .common-agents/agents/code-review-governor/config/context-sources.md
- Report format and sections: .common-agents/agents/code-review-governor/templates/report-template.md
- Upload policy and commands: .common-agents/agents/code-review-governor/config/upload-to-pr.md
- Language rules: .common-agents/agents/code-review-governor/guidelines/<language>/guidelines.md

## Troubleshooting
- Prompt not visible: ensure file exists at .github/prompts/run-code-review.prompt.md and reload VS Code window.
- Agent not visible: install the local runtime file and reload VS Code window.
- No PR data found: provide `BASE` and `FEATURE` explicitly.
- Upload failed: verify GitHub CLI auth (`gh auth status`) and PR permissions.
