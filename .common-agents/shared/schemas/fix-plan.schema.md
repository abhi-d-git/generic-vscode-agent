<!--
Purpose: Machine-readable fix plan contract for future automation and MCP integration.
Update when: Fix execution output fields change.
-->

# Fix Plan JSON Contract

When implementing approved review findings, produce a compact JSON block summarizing execution.

```json
{
  "schemaVersion": "1.0",
  "agentId": "code-fix-implementer",
  "approvedFindingIds": ["MF-1"],
  "implemented": [
    {
      "id": "MF-1",
      "filesChanged": ["src/example.ts"],
      "summary": "What changed",
      "validationStatus": "passed | failed | not_run | not_available"
    }
  ],
  "blocked": [
    {
      "id": "SF-2",
      "reason": "Missing file path in review report"
    }
  ],
  "validation": {
    "commandsRun": ["npm test"],
    "result": "passed | failed | not_run"
  }
}
```
