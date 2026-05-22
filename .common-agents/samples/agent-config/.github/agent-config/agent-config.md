# Agent Configuration

Purpose: repository-specific configuration for Copilot custom agents.

## Project Summary
- Project name: `<your-project-name>`
- Project type: `service | library | monorepo | ui | api | batch | cli | unknown`
- Business/domain context: `<short description>`
- Primary owners: `<team or people>`

## Review Scope Defaults
- Default base branch: `main`
- Review mode: `git-diff-first`
- Ignore installer/generated files:
  - `.github/agents/**`
  - `.github/agent-config/**`
  - `.vscode/**`
  - `.gitignore`

## Engineering Priorities
Rank the top focus areas for this repo.

1. Correctness
2. Security
3. Maintainability
4. Test coverage
5. Performance

## Validation Commands
Update these to match your repository.

```bash
# lint
<example: npm run lint>

# test
<example: npm test>

# build
<example: npm run build>
```

## Notes for Agent
- Prefer minimal diffs.
- Follow existing patterns before introducing new abstractions.
- Do not review installer-created agent files unless user explicitly asks.
