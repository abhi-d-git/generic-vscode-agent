# Repo Override Contract

The installed agent should first look for repo-local overrides under:

.github/agent-config/

Supported files:

- agent-config.json
- agent-config.md
- review-guidelines.md
- fix-guidelines.md
- architecture.md
- testing.md
- security.md
- languages.md

If these files are not present, the agent must use bundled defaults.

Installer-generated files must be ignored during normal source-code review:

- .github/agents/\*\*
- .github/agent-config/\*\*
- .vscode/\*\*
- .gitignore
