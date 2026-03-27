# Rules & Instructions

Persistent instructions that shape Claude Code's behavior across sessions.

## CLAUDE.md Files

The primary way to provide project instructions. Loaded at session start.

### Locations

| Location | Scope | Shared? |
|----------|-------|---------|
| `./CLAUDE.md` | Current project | Yes (git) |
| `./.claude/CLAUDE.md` | Current project | Yes (git) |
| `~/.claude/CLAUDE.md` | All your projects | No |
| Managed policy | Organization-wide | Yes (IT) |

### Writing Tips

- Target 200 lines or less (longer files reduce adherence)
- Use markdown headers and bullets
- Be specific: "Use 2-space indentation" not "Format code properly"
- Review periodically for conflicts

### Importing Files

```markdown
See @README for project overview.
@docs/git-instructions.md
@~/.claude/my-preferences.md
```

Max 5 hops of recursive imports.

## .claude/rules/ Directory

Organize instructions by topic:

```
.claude/rules/
├── code-style.md
├── testing.md
├── security.md
└── api/
    ├── design.md
    └── conventions.md
```

### Path-specific Rules

Rules with `paths` frontmatter load only when Claude works with matching files:

```markdown
---
paths:
  - "src/api/**/*.ts"
  - "tests/**/*.test.ts"
---

# API Development Rules
- Include input validation
- Use standard error response format
```

This saves context by loading rules only when relevant.

### Symlinks

Share rules across projects:

```bash
ln -s ~/shared-claude-rules .claude/rules/shared
```

## Best Practices

- Keep CLAUDE.md focused on high-level project conventions
- Use rules/ for domain-specific details
- Use path-based rules to reduce context usage
- Test rules by asking Claude about conventions — it should reflect your rules
