# Repository Configuration

## Branch Rulesets (Recommended over legacy branch protection)

- Apply across branches/tags with pattern matching
- Organization-level rulesets
- Layered: multiple rulesets stack
- Bypass lists for specific roles

### Recommended Rules for `main`

- Require pull request with 1+ review
- Require status checks to pass
- Require linear history (squash merge)
- Restrict file path changes (protect `.github/workflows/`)
- No force pushes

## CODEOWNERS

`.github/CODEOWNERS`:
```
* @org/core-team
/src/frontend/ @org/frontend-team
*.rs @org/rust-team
.github/ @org/devops-team
```

Last matching pattern wins. Use team names over individuals.

## Repository Settings

- **Merge methods**: Enable only squash merge for clean history
- **Auto-delete head branches**: Clean up after merge
- **Auto-merge**: Allow for passing PRs
- **Topics**: Add for discoverability
- **Description**: Short, clear project description

## Community Health Files

| File | Purpose |
|------|---------|
| `README.md` | Project overview |
| `LICENSE` | Open source license |
| `CONTRIBUTING.md` | How to contribute |
| `CODE_OF_CONDUCT.md` | Community standards |
| `SECURITY.md` | Vulnerability reporting |
| `FUNDING.yml` | Sponsor links |
| `SUPPORT.md` | How to get help |

## Dev Containers

`.devcontainer/devcontainer.json`:
```json
{
  "name": "Dev Environment",
  "image": "mcr.microsoft.com/devcontainers/base:ubuntu",
  "features": {
    "ghcr.io/devcontainers/features/rust:1": {},
    "ghcr.io/devcontainers/features/node:1": {}
  },
  "postCreateCommand": "cargo build",
  "customizations": {
    "vscode": {
      "extensions": ["rust-analyzer", "tamasfe.even-better-toml"]
    }
  }
}
```
