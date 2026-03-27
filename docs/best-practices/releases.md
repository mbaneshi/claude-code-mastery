# Release Management

## Automated Release Tools

| Tool | Approach | Best for |
|------|----------|----------|
| **release-please** | Conventional commits → Release PR | Monorepos, multi-language |
| **changesets** | Developer-authored changeset files | JS/TS monorepos |
| **semantic-release** | Fully automated from commits | Single packages |
| **cargo-release** | Rust-specific bump + tag + publish | Cargo crates |
| **release-plz** | Automated releases for Cargo workspaces | Rust monorepos |

## release-please Workflow

```yaml
on:
  push:
    branches: [main]

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: googleapis/release-please-action@v4
        with:
          release-type: rust
```

Reads conventional commits, opens Release PR with version bump and changelog. On merge, creates GitHub Release and tag.

## Best Practices

- Tag releases: `v1.2.3`
- Auto-generate changelogs from commits
- Sign releases (GPG or sigstore/cosign)
- Publish artifacts from CI, not developer machines
- Use pre-release channels: `alpha`, `beta`, `rc`
- Never yank published versions unless critical security flaw
