<!--
Purpose: Enforce the required final review report structure and severity sections.
Update when: Reporting format, mandatory metadata, or finding fields change.
-->

# Code Review Report

## Review Mode

Mode: REVIEW_ONLY

No files were modified by this review.

## Review Metadata

- Review mode: PR or Branch Diff
- PR number:
- Base branch:
- Feature branch:
- Commit range:
- Reviewer agent: Code Review Governor
- Context sources used:
- Guidelines used:

## Summary

- Overall risk: High | Medium | Low
- Files reviewed:
- Key concerns:

## MUST FIX

### Finding MF-1

- File:
- Issue:
- Why it matters:
- Recommendation:
- Confidence: High | Medium | Low

## SHOULD FIX

### Finding SF-1

- File:
- Issue:
- Why it matters:
- Recommendation:
- Confidence: High | Medium | Low

## GOOD TO HAVE

### Finding GH-1

- File:
- Issue:
- Why it matters:
- Recommendation:
- Confidence: High | Medium | Low

## Test and Coverage Review

- Unit tests present: Yes | No | Partial
- Coverage evidence source:
- Coverage assessment:
- Gaps:

## Unit Test Coverage Review

| Severity | Source File | Missing Test Scenario |
| -------- | ----------- | --------------------- |

## Security & Vulnerability Findings

### Code Security Findings

| ID    | Severity | File    | Issue                       | Risk                     | Recommended Remediation                                |
| ----- | -------- | ------- | --------------------------- | ------------------------ | ------------------------------------------------------ |
| SEC-1 | MUST_FIX | src/... | Missing authorization check | Unauthorized access risk | Add authorization validation before processing request |

### Dependency / CVE Findings

| ID     | Severity | Package      | Current Version | Required/Safe Version | CVE ID        | Risk                                   | Recommended Action                          |
| ------ | -------- | ------------ | --------------- | --------------------- | ------------- | -------------------------------------- | ------------------------------------------- |
| VULN-1 | MUST_FIX | package-name | 1.0.0           | 1.0.5+                | CVE-XXXX-YYYY | Known vulnerability in current version | Upgrade dependency and run regression tests |

### IMPORTANT NOTE

Only report CVE ID, current version, and required/safe version when this information is available from dependency files, lock files, scanner output, or user-provided vulnerability reports.

Do not invent CVE IDs or safe versions.

If exact CVE details are not available, report it as a potential dependency risk and recommend running the appropriate scanner.

If no findings exist, write: No security findings identified.

## Checklist Coverage

- Exception handling:
- Null or optional handling:
- Edge cases:
- Unit tests:
- Coverage quality:

## Publish Recommendation

- Ready to post to PR: Yes | No
- If no, blockers:
