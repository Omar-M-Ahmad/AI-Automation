# Crypto Portfolio Tracker & Alert System — Architecture

## Data flow
\`\`\`mermaid
flowchart LR
 A[Source event] --> B[n8n trigger]
 B --> C[Validation and normalization]
 C --> D[Business logic / provider API]
 D --> E[(PostgreSQL)]
 E --> F[Result / human review]
 C --> X[Error workflow]
 D --> X
 E --> X
\`\`\`

## Implementation
Manual trade webhook → Validate trade → Idempotent PostgreSQL ledger insert → Binance public ticker → Persist price snapshot → API response

## Trust boundaries
- Treat webhook payloads, documents and model output as untrusted.
- Validate required fields and sizes before calling providers.
- Keep API credentials in n8n Credentials, not workflow JSON.
- Use parameterized SQL and least-privilege database users.
- Preserve human approval for financial, employment and customer-impacting decisions.

## Operational dependencies
The current workflow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, quote-asset/fee normalization and alert evaluation are not yet implemented. No private exchange API or order endpoint is used.