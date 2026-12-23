# Crypto Portfolio Tracker & Alert System — Architecture

## Data flow
Manual trade webhook → validation → idempotent PostgreSQL ledger insert → Binance public ticker → persisted market snapshot → response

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
The current flow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, fee/quote-asset normalization and alert evaluation are not implemented. No private exchange API or order endpoint is used.