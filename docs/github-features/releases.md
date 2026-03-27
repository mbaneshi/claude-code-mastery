# Releases

## Auto-Generated Release Notes

`.github/release.yml`:
```yaml
changelog:
  categories:
    - title: "Features"
      labels: [enhancement, feature]
    - title: "Bug Fixes"
      labels: [bug, fix]
    - title: "Breaking Changes"
      labels: [breaking-change]
  exclude:
    labels: [ignore-for-release]
    authors: [dependabot]
```

## Automation

Create releases from CI on tag push:

```yaml
on:
  push:
    tags: ['v*']

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: cargo build --release
      - uses: softprops/action-gh-release@v2
        with:
          generate_release_notes: true
          files: target/release/my-binary
```

## Best Practices

- Tag releases: `v1.2.3`
- Use `.github/release.yml` for changelog categories
- Attach compiled binaries as assets
- Use pre-release channels: `alpha`, `beta`, `rc`
- Publish from CI, not developer machines
