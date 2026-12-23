# Website Monitoring & Incident Alerting — Architecture

## Data flow
Schedule Trigger every five minutes → PostgreSQL enabled-site query → HTTP Request probe → latency/status normalization → PostgreSQL check history

## Components
- Trigger: webhook or schedule, depending on the use case.
- Validation: required fields, types, size limits and business invariants.
- Integrations: provider API calls are isolated in HTTP Request nodes.
- Persistence: PostgreSQL schema with unique constraints where applicable.
- Failure path: shared Error Trigger workflow records failed executions.

## Trust boundaries
- Treat webhook payloads, uploaded documents and model output as untrusted.
- Verify provider webhook signatures before processing business-critical events.
- Keep secrets in n8n Credentials, not exported workflow JSON.
- Use parameterized SQL values, never string-concatenated SQL.
- Require human review for consequential customer, finance and hiring decisions.

## Operational limitations
The workflow records availability and latency history. Incident open/close transitions, deduplicated alerts, recovery messages, TLS expiry checks and content assertions are not wired yet.