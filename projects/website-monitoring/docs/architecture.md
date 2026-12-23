# Website Monitoring & Incident Alerting — Architecture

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
Schedule Trigger (5 minutes) → PostgreSQL enabled-site query → HTTP Request probe → latency/status normalization → PostgreSQL check history

## Trust boundaries
- Treat webhook payloads, documents and model output as untrusted.
- Validate required fields and sizes before calling providers.
- Keep API credentials in n8n Credentials, not workflow JSON.
- Use parameterized SQL and least-privilege database users.
- Preserve human approval for financial, employment and customer-impacting decisions.

## Operational dependencies
The workflow records check history and latency. Incident open/close state transitions, deduplicated Telegram/email alerts, recovery messages, TLS expiry checks and content assertions are not yet wired.