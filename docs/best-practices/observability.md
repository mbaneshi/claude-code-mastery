# Observability

## Three Pillars

### Logging
- Structured (JSON) over free-text
- Correlation IDs in every log line
- Levels: TRACE, DEBUG, INFO, WARN, ERROR
- Libraries: `tracing` (Rust), `pino` (Node.js), `structlog` (Python)

### Metrics
- Types: counters, gauges, histograms
- **RED method** (services): Rate, Errors, Duration
- **USE method** (resources): Utilization, Saturation, Errors
- Expose `/metrics` in Prometheus format

### Tracing (Distributed)
- Track requests across service boundaries
- **OpenTelemetry** — vendor-neutral standard
- Tools: Jaeger, Tempo, Honeycomb

## OpenTelemetry

Converging standard for all three pillars. Instrument with OTel SDKs, export to any backend.

## SLIs, SLOs, SLAs

- **SLI**: Measured indicator (e.g., request latency p99)
- **SLO**: Target (e.g., p99 < 200ms for 99.9% of requests)
- **SLA**: Contract with consequences

## Best Practices

- Alert on symptoms (user impact), not causes
- Dashboards for investigation, alerts for monitoring
- Runbooks for every alert
- Error budgets: if SLO is 99.9%, error budget is 0.1%
