---
name: add-capability
description: Add a new Claude Code capability, GitHub feature, or best practice to the documentation. Use when documenting new features.
---

When adding new content:

1. **Identify the category**: Claude Code capability, GitHub feature, or best practice
2. **Find the right file** in `docs/` — create a new section or file as appropriate
3. **Follow the existing format**:
   - Title and one-line description
   - What it is and why it matters
   - Configuration/setup with working code examples
   - Best practices and gotchas
   - Links to official documentation
4. **Add a working example** in `examples/` if applicable
5. **Update the README** table of contents if adding a new top-level section
6. **Update CHANGELOG.md** under `[Unreleased] > Added`

Use $ARGUMENTS as the capability name/description.
