# Git & Branching Strategies

## Comparison

| Strategy | Branches | Deploy | Best for |
|----------|----------|--------|----------|
| **Git Flow** | main, develop, feature/*, release/*, hotfix/* | On release | Versioned releases (mobile, SDKs) |
| **GitHub Flow** | main + feature branches | On merge | SaaS, continuous deployment |
| **Trunk-Based** | main only (or very short-lived branches) | On commit | High-maturity teams, elite DORA |
| **GitLab Flow** | main + environment branches | Upstream first | Bridging simplicity and releases |

## GitHub Flow (Recommended for most projects)

1. `main` is always deployable
2. Create feature branch from `main`
3. Open PR, get review
4. Merge (squash) to `main`
5. Deploy immediately

## Trunk-Based Development

For teams targeting elite DORA metrics:
- Everyone commits to `main` directly or via very short-lived branches (< 1 day)
- Requires: strong CI, feature flags, team maturity
- Correlates with highest delivery performance

## Branch Naming

```
feat/ISSUE-123-add-auth
fix/ISSUE-456-null-pointer
chore/update-dependencies
release/v1.2.0
```

## Ship/Show/Ask

Categorize PRs by review needs:
- **Ship**: Merge directly (trivial changes)
- **Show**: Merge, invite async review
- **Ask**: Wait for review before merge
