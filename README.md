# AI Automation Portfolio

Business-focused automation systems built with n8n, REST APIs, AI model integrations and PostgreSQL.

These repositories include importable workflow definitions, database schemas and operational documentation. Credentials are intentionally excluded. Each workflow must be configured and acceptance-tested in the target n8n instance before production.

| Project | Implemented workflow | Remaining production adapters |
|---|---|---|
| Lead Management | Lead capture, routing, Data Table and Telegram | Existing project; validate deployment credentials |
| AI Customer Support | AI triage, confidence checks, conversation and handoff persistence | Knowledge retrieval and live agent notification |
| E-commerce Orders | Idempotent intake and atomic stock reservation | Trusted payment verification, shipping and customer notifications |
| Website Monitoring | Scheduled HTTP probes, latency and check history | Incident state transitions and deduplicated alerts |
| Invoice Processing | OCR-result validation, duplicate detection and finance review | Email/Drive intake and OCR provider |
| AI Recruitment | Consent-gated evidence summary and human-review persistence | ATS/recruiter review queue |
| Crypto Portfolio | Read-only trade ledger and public market snapshots | P&L accounting and threshold alerts |

## Quality gates
- GitHub Actions validates workflow JSON structure, node IDs/names, and connection targets.
- GitHub Actions applies all PostgreSQL schemas to PostgreSQL 16 and runs reservation/idempotency smoke tests.

## Shared operations
- docs/production-implementation.md
- docs/credentials-and-secrets.md
- shared/error-handler.workflow.json
- shared/error-handler.schema.sql

## Security
Never commit credentials, private webhook URLs, customer records, CVs or invoice documents. Use n8n Credentials, least-privilege database roles, webhook authentication and documented retention policies.