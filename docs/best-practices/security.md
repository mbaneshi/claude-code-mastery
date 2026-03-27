# Security Practices

## SAST (Static Analysis)

| Tool | Languages | Notes |
|------|-----------|-------|
| Semgrep | 30+ | Pattern-based, custom rules |
| CodeQL | Major languages | Deep semantic, free for OSS |
| cargo-audit | Rust | Security advisories |
| Bandit | Python | Security linter |

## Dependency Scanning

| Tool | Approach |
|------|----------|
| Dependabot | GitHub-native, update PRs |
| Renovate | Highly configurable, automerge |
| Snyk | Vulnerability DB, container scanning |
| Socket.dev | Supply chain attack detection |
| cargo-deny | Advisories + license + duplicates |

## Secret Management

**Detection**: `gitleaks`, `trufflehog`, `detect-secrets`
**Storage**: HashiCorp Vault, AWS Secrets Manager, `sops`

Never commit secrets. Rotate immediately if one is committed.

## Supply Chain Security

- **Sigstore/cosign** — keyless artifact signing
- **SLSA framework** — build provenance
- Pin dependencies by hash
- Use lockfiles always
- **OpenSSF Scorecard** — project health assessment

## SBOM

Formats: SPDX, CycloneDX
Tools: `syft`, `trivy`, `cdxgen`

Increasingly required by regulation (US EO 14028, EU CRA).

## License Compliance

- `cargo-deny` (Rust), `license-checker` (npm), `pip-licenses` (Python)
- Enforce in CI
