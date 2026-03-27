# Code Quality

## Linters by Language

| Language | Linter | Formatter |
|----------|--------|-----------|
| Rust | `clippy` | `rustfmt` |
| TypeScript | `eslint`, `biome` | `prettier`, `biome` |
| Python | `ruff` | `ruff format` |
| Go | `golangci-lint` | `gofmt` |
| Swift | `swiftlint` | — |
| Shell | `shellcheck` | — |
| Markdown | `markdownlint` | `prettier` |
| TOML | `taplo` | `taplo fmt` |
| Docker | `hadolint` | — |

## Pre-commit Hooks

| Tool | Ecosystem | Config |
|------|-----------|--------|
| lefthook | Language-agnostic | YAML |
| husky | JavaScript | package.json |
| pre-commit | Python-based | .pre-commit-config.yaml |

### Common Hooks

- Lint staged files only
- Format check
- Commit message validation
- Secret detection (`gitleaks`)
- No-commit-to-main guard

## Code Review Checklist

- Does it solve the stated problem?
- Are there tests?
- Is it readable without comments?
- Are error cases handled?
- Security implications?
- Performance concerns?
- Does it follow project conventions?
