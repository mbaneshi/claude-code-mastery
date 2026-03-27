# Testing Strategies

## Testing Pyramid

```
    ┌──────┐
    │ E2E  │  Few, slow, high confidence
    ├──────┤
    │ Int. │  Moderate count, real services
    ├──────┤
    │ Unit │  Many, fast, isolated
    └──────┘
```

## Testing Types

| Type | Tools | When |
|------|-------|------|
| Unit | `cargo test`, `vitest`, `pytest` | Every function/module |
| Integration | `testcontainers`, real HTTP | Component boundaries |
| E2E | Playwright, Cypress | Critical user flows |
| Property-based | `proptest`, `fast-check`, `hypothesis` | Parsers, serialization |
| Mutation | `cargo-mutants`, `stryker` | Measure test quality |
| Snapshot | `insta`, vitest built-in | UI, output regression |
| Fuzz | `cargo-fuzz`, AFL | Security, crash discovery |

## Coverage

- Target 80%+ as guideline, not hard rule
- Branch coverage > line coverage
- Coverage gates in CI prevent regression
- Tools: `llvm-cov`, `tarpaulin` (Rust), `c8` (JS), `coverage.py`

## Best Practices

- Tests must be deterministic, independent, fast
- Arrange-Act-Assert pattern
- Descriptive names describing scenario, not function
- Prefer real dependencies over mocks where feasible
- Use test fixtures/factories, not copy-pasted setup
