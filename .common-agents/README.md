<!--
Purpose: Document shared agent catalog structure for team-maintained custom agents.
Update when: Catalog layout, manifest format, or install workflow changes.
-->

# Common Agents Catalog

This folder is the shared source-of-truth for team-managed custom agents.

## Why This Exists
- Centralize agent logic, policies, and templates in one repository.
- Allow each service repository to install only generated local runtime files.
- Keep team updates reusable across many workspaces.

## Layout
- manifests/: one manifest per installable agent
- agents/<agent-id>/: agent-owned assets

Each agent folder should contain its own:
- agent/ (entry .agent.md)
- config/ (governance and policy markdown files)
- templates/ (report or summary templates)
- prompts/ (optional prompt entry points)
- guidelines/ (generic and language-specific guidance)
- docs/ (optional README)

Shared cross-agent assets live under:
- shared/languages/ (language detection and command discovery registry)
- shared/repo-contract/ (repository-local override contract)
- shared/schemas/ (machine-readable output contracts for future automation/MCP integration)

## Available Agents
- code-review-governor
- code-fix-implementer

## Generic Repository Override Model

Teams can customize behavior per repository without changing the common catalog by adding files under `.github/agent-config/` in the service repo. Recommended files:

```text
.github/agent-config/
  agent-config.md
  agent-config.json
  languages.md
  review-guidelines.md
  fix-guidelines.md
  architecture.md
  testing.md
  security.md
```

Installed agents use this precedence:
1. User instruction in the current chat
2. Repository-local `.github/agent-config/**` files
3. Backward-compatible `.github/review/**` and `.github/guidelines/**` files
4. Bundled defaults from `.common-agents/**`

This makes the same agent usable across TypeScript, Python, Java, C#, Go, Rust, Ruby, PHP, Kotlin, and mixed-language repositories.

## Agent Documentation
- Code Review Governor: .common-agents/agents/code-review-governor/docs/README.md
- Code Fix Implementer: .common-agents/agents/code-fix-implementer/docs/README.md

## Install Flow
The installer reads manifests and bundles latest markdown files referenced in:
- entryAgentFile
- mergeFiles

This allows users to install an agent into any workspace while team updates remain centralized in this catalog.

## Installer

Run from the root of this common-agents repo:

```
pwsh .vscode/scripts/install-common-agent.ps1 [options]
```

All arguments must be **named** (e.g., `-AgentId code-review-governor`). Positional arguments are not supported and will be silently ignored, causing the installer to fall back to defaults.

> **Tip:** Always quote paths that contain spaces: `-WorkspacePath "C:\path with spaces\repo"`

| Parameter             | Description                                               |
|-----------------------|-----------------------------------------------------------|
| -ListAgents           | List all available agents in the catalog                  |
| -AgentId              | ID of the agent to install                                |
| -Scope                | workspace or user                                         |
| -WorkspacePath        | Path to target workspace (default: current folder)        |
| -AddGitIgnore         | Add local agent files to .gitignore in target workspace   |
| -RemoveLegacyReviewFiles | Remove legacy .github source files from target workspace |

---

## Scenario 1: Install into Your Current Workspace

Use this when you are working inside the service repo and want the agent available there.

Step 1: Open a terminal in your service repo root, or pass its path via `-WorkspacePath`.

Step 2: List available agents:

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 -ListAgents
```

Step 3: Install the agent you need:

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope workspace -AddGitIgnore
```

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-fix-implementer -Scope workspace -AddGitIgnore
```

Result:
- `.github/agents/code-review-governor.local.agent.md` created in current workspace.
- `.gitignore` updated so local agent files are never committed.

---

## Scenario 2: Install into Another Service Repo

Use this when you want to push the agent into a different repo without switching directories.

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 `
  -AgentId code-review-governor `
  -Scope workspace `
  -WorkspacePath "C:/repos/service1" `
  -AddGitIgnore
```

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 `
  -AgentId code-fix-implementer `
  -Scope workspace `
  -WorkspacePath "C:/repos/service2" `
  -AddGitIgnore
```

Tip: If the path contains spaces, wrap it in quotes.

Result:
- Agent bundled from latest `.common-agents` source and written to the target repo.
- `.gitignore` in the target repo is updated.

---

## Scenario 3: Reinstall All Agents After Team Updates

Use this when the team has updated guidelines, config, or templates in this repo and you want every service repo to pick up the latest.

For each service repo, reinstall any agents that were previously installed:

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 `
  -AgentId code-review-governor `
  -Scope workspace `
  -WorkspacePath "C:/repos/service1" `
  -AddGitIgnore
```

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 `
  -AgentId code-fix-implementer `
  -Scope workspace `
  -WorkspacePath "C:/repos/service1" `
  -AddGitIgnore
```

Reinstall reads the latest source from `.common-agents` every time, so there is no additional step to pull changes.

---

## Scenario 4: Install for User Profile (Available Across All Workspaces)

Use this for personal use so the agent is available in every VS Code workspace without per-repo installation.

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope user
```

```powershell
pwsh .vscode/scripts/install-common-agent.ps1 -AgentId code-fix-implementer -Scope user
```

Note: User-scope install does not update any workspace `.gitignore`. The agent is stored in your VS Code user profile.

---

## Runtime vs Source
- Source of truth: `.common-agents/**`
- Installed runtime artifacts in target repo: `.github/agents/*.local.agent.md`

Only runtime local agent files should exist in a target workspace under `.github/agents`.

## Repository override samples

Sample repository-local override files are available at:

```text
.common-agents/samples/agent-config/.github/agent-config/
```

Install them into a target repository with:

```powershell
.vscode/scripts/install-common-agent.ps1 -AgentId code-review-governor -Scope workspace -AddGitIgnore -InstallSampleAgentConfig
```

The normal workspace install still creates a single bundled Copilot agent file under `.github/agents/`. The `.github/agent-config/**` files are optional repo-local overrides and are installed only when `-InstallSampleAgentConfig` is used or when a team creates them manually.
