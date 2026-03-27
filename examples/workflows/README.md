# Workflow Examples

Reusable GitHub Actions workflow patterns.

## Available Examples

| File | Purpose |
|------|---------|
| `rust-ci.yml` | Rust CI with clippy, test, build |
| `claude-pr-review.yml` | Claude Code PR review automation |

## Rust CI

See `rust-ci.yml` for a production-ready Rust CI pipeline with:
- Formatting check (`cargo fmt`)
- Linting (`cargo clippy`)
- Testing (`cargo test`)
- Build matrix (stable + nightly)
- Dependency caching
