# Conventional Commits & Semantic Versioning

## Conventional Commits

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

### Types

| Type | Description | Semver |
|------|-------------|--------|
| `feat:` | New feature | MINOR |
| `fix:` | Bug fix | PATCH |
| `docs:` | Documentation | — |
| `style:` | Formatting | — |
| `refactor:` | Neither fix nor feature | — |
| `perf:` | Performance | PATCH |
| `test:` | Tests | — |
| `build:` | Build system | — |
| `ci:` | CI config | — |
| `chore:` | Maintenance | — |

Breaking changes: `feat!:` or `BREAKING CHANGE:` footer → MAJOR

### Best Practices

- Imperative mood: "Add feature" not "Added feature"
- Subject line <= 72 characters
- Body explains *why*, not *what*
- Reference issues: `Closes #123`

## Semantic Versioning

**MAJOR.MINOR.PATCH** (e.g., 2.4.1)

- MAJOR: incompatible API changes
- MINOR: backwards-compatible new functionality
- PATCH: backwards-compatible bug fixes
- Pre-release: `1.0.0-alpha.1`, `1.0.0-rc.1`

## Tooling

- **commitlint** — lint commit messages
- **commitizen** — interactive commit prompt
- **lefthook** / **husky** — enforce via git hooks
