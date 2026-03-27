# GitHub Actions & CI/CD

## Workflow Basics

YAML files in `.github/workflows/` triggered by events.

```yaml
name: CI
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: cargo test
```

## Key Features

### Matrix Builds

```yaml
strategy:
  matrix:
    os: [ubuntu-latest, macos-latest]
    rust: [stable, nightly]
  fail-fast: false
```

### Caching

```yaml
- uses: actions/cache@v4
  with:
    path: |
      ~/.cargo/registry
      target/
    key: ${{ runner.os }}-cargo-${{ hashFiles('**/Cargo.lock') }}
```

### Environments

Configure staging/production with protection rules:
- Required reviewers (manual approval)
- Wait timers (delay deployment)
- Branch restrictions

### Reusable Workflows

```yaml
jobs:
  deploy:
    uses: org/shared-workflows/.github/workflows/deploy.yml@main
    with:
      environment: production
    secrets: inherit
```

### Concurrency

```yaml
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true
```

## Best Practices

- Pin actions to commit SHAs, not tags
- Use concurrency groups to cancel redundant runs
- Cache dependencies aggressively
- Fail fast: cheapest checks first (lint, then test, then build)
- Use matrix builds for cross-platform/version testing
- Define environments with protection rules for deployments
