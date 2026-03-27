---
name: adr-create
description: Create a new Architecture Decision Record. Use when making or documenting architectural decisions.
allowed-tools: Read, Write, Glob, Bash
---

Create a new ADR in `docs/adr/` following this process:

1. Find the next ADR number by listing existing files in `docs/adr/`
2. Create a new file: `docs/adr/NNNN-<slug>.md`
3. Use this template:

```markdown
# ADR-NNNN: $ARGUMENTS

## Status
Proposed

## Context
[Describe the forces at play, including technical, political, social, and project local]

## Decision
[Describe the response to these forces]

## Consequences
[Describe the resulting context, after applying the decision]
```

4. Fill in the Context, Decision, and Consequences based on the user's description
5. Keep it concise — one page maximum
