<!--
Purpose: Operator and maintenance guide for the approved-fix execution agent.
Update when: Approval flow, input format, execution policy, or validation behavior changes.
-->

# Code Fix Implementer

This agent applies only user-approved finding IDs from a review report markdown file.

## What It Does
- Parses findings from report markdown (for example MF-1, SF-2, GH-1).
- Accepts explicit approved IDs from user.
- Implements only approved items.
- Produces a fix execution summary with implemented and skipped IDs.

## Safety Rules
- Never implement non-approved findings.
- Never broaden scope to unrelated refactors.
- If finding details are missing or ambiguous, mark blocked and ask for clarification.

## Files and Configuration
- Agent definition: .common-agents/agents/code-fix-implementer/agent/code-fix-implementer.agent.md
- Run prompt: .common-agents/agents/code-fix-implementer/prompts/run-approved-fixes.prompt.md
- Fix config: .common-agents/agents/code-fix-implementer/config/fix-config.md
- Approval policy: .common-agents/agents/code-fix-implementer/config/approval-policy.md
- Env mapping: .common-agents/agents/code-fix-implementer/config/env-mapping.md
- Summary template: .common-agents/agents/code-fix-implementer/templates/fix-summary-template.md
- Guidelines (generic): .common-agents/agents/code-fix-implementer/guidelines/guidelines.md
- Guidelines (Node.js): .common-agents/agents/code-fix-implementer/guidelines/nodejs/guidelines.md
- Guidelines (Python): .common-agents/agents/code-fix-implementer/guidelines/python/guidelines.md

## Install
List agents:

`pwsh .vscode/scripts/install-common-agent.ps1 -ListAgents`

Install fix agent to current workspace:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-fix-implementer -Scope workspace -AddGitIgnore`

Install to specific workspace:

`pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-fix-implementer -Scope workspace -WorkspacePath C:/repos/service2 -AddGitIgnore`

## How To Run

### Option 1: Prompt
- Use prompt `Run Approved Fixes`.
- Example args:

`REPORT=report.md APPROVED=MF-1,SF-2 MODE=apply-and-validate`

### Option 2: Agent Directly
- Switch to agent `Code Fix Implementer`.
- Ask:

`Apply approved findings MF-1,SF-2 from report.md and validate changes`

## Environment Variables
Supported via `.env.fix` then `.env`:
- REPORT_FILE_PATH
- APPROVED_FINDING_IDS
- FIX_EXECUTION_MODE

Template file:
- .env.fix.example

## Output
Summary format is controlled by:
- .common-agents/agents/code-fix-implementer/templates/fix-summary-template.md

Summary includes:
- Approved IDs received
- Implemented IDs
- Skipped/blocked IDs and reasons
- Validation run and results

## Maintenance Guide
- Change approval behavior: config/approval-policy.md
- Change execution strategy: config/fix-config.md
- Change env variables: config/env-mapping.md
- Change output format: templates/fix-summary-template.md
- Change invocation text: prompts/run-approved-fixes.prompt.md
