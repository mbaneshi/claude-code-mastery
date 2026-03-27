# DORA Metrics

Four key metrics predicting software delivery performance.

## The Metrics

| Metric | Elite | High | Medium | Low |
|--------|-------|------|--------|-----|
| **Deployment Frequency** | On demand (multiple/day) | Weekly-monthly | Monthly-biannually | Biannually+ |
| **Lead Time for Changes** | < 1 hour | 1 day - 1 week | 1-6 months | 6+ months |
| **Change Failure Rate** | < 5% | 10-15% | 16-30% | 46-60% |
| **Recovery Time** | < 1 hour | < 1 day | 1 day - 1 week | 6+ months |

## How to Improve

1. **Trunk-based development** — short-lived branches, frequent integration
2. **CI/CD automation** — fast feedback, automated deployments
3. **Small batch sizes** — smaller PRs, more frequent releases
4. **Test automation** — comprehensive, fast test suites
5. **Feature flags** — decouple deployment from release
6. **Monitoring and observability** — detect and recover fast

## Measuring Tools

- Sleuth, LinearB, Jellyfish, Faros AI
- Custom dashboards from CI/CD data
- GitHub Actions workflow metrics

## Key Insight

Teams with elite DORA metrics deploy faster **and** have fewer failures.
Speed and stability are not trade-offs — they reinforce each other.
