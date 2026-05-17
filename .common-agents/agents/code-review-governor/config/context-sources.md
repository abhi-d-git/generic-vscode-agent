<!--
Purpose: Define where the agent should discover product and feature intent for review context.
Update when: Documentation sources move or new context sources become authoritative.
-->

# Context Discovery Sources

Use this file to define where business and feature intent should be discovered.

## Priority Order
1. constitution.md at repository root
2. README.md at repository root
3. docs/ and design notes
4. Issue or PR description when available
5. Inline comments near changed code

## What To Extract
- Intended behavior
- Non-functional requirements
- Constraints and assumptions
- Known edge cases
- Out-of-scope items

## If Context Is Missing
- Continue review with best effort.
- Add a SHOULD FIX note for missing product/feature context.
- Lower confidence for assumptions.
