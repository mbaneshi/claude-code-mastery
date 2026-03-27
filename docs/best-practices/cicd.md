# CI/CD Best Practices

## Pipeline Stages

1. Checkout & cache restore
2. Install dependencies
3. Lint & format check (fail fast)
4. Type check
5. Unit tests (parallel)
6. Build
7. Integration tests
8. Security scans
9. Deploy
10. Smoke tests
11. Notify on failure

## Deployment Strategies

| Strategy | How | Rollback | Cost |
|----------|-----|----------|------|
| Blue-Green | Two environments, switch traffic | Instant | 2x infra |
| Canary | Route 1-5% to new version | Fast | Minimal |
| Rolling | Replace instances one by one | Slower | None |
| Feature Flags | Decouple deploy from release | Instant | Flag management |

## Feature Flags

- **LaunchDarkly** (commercial), **Unleash** / **Flagsmith** / **Flipt** (open source)
- Clean up stale flags, limit lifetime
- Enable trunk-based development and A/B testing

## CI Best Practices

- Keep pipelines under 10 minutes (aim for 5)
- Cache aggressively
- Run independent jobs in parallel
- Fail fast: cheapest checks first
- Pin action versions by SHA
- Use matrix builds for cross-platform
- Define environments with protection rules
