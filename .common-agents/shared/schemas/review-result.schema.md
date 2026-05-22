<!--
Purpose: Machine-readable review result contract for future automation and MCP integration.
Update when: Review output fields or severity levels change.
-->

# Review Result JSON Contract

In addition to the human-readable markdown report, produce a compact JSON block when the user asks for machine-readable output or when another agent will consume the review.

```json
{
  "schemaVersion": "1.0",
  "agentId": "code-review-governor",
  "reviewMode": "pr | branch-diff | file-scope | unknown",
  "baseBranch": "main",
  "featureBranch": "feature/example",
  "languages": ["typescript"],
  "overallRisk": "high | medium | low",
  "filesReviewed": ["src/example.ts"],
  "findings": [
    {
      "id": "MF-1",
      "severity": "must_fix | should_fix | good_to_have",
      "file": "src/example.ts",
      "line": 42,
      "language": "typescript",
      "category": "security | reliability | maintainability | performance | testing | architecture | style | documentation",
      "issue": "Short issue description",
      "whyItMatters": "Impact explanation",
      "recommendation": "Specific fix guidance",
      "confidence": "high | medium | low",
      "fixable": true
    }
  ],
  "validation": {
    "testsDetected": true,
    "coverageEvidenceFound": false,
    "commandsSuggested": ["npm test"]
  }
}
```

Rules:
- Keep finding IDs stable between markdown and JSON.
- Do not invent line numbers when unknown; omit `line` or use `null`.
- Mark `fixable=false` for broad design concerns that cannot be safely auto-fixed.
