# AI Automation Portfolio

Business-focused automation systems built with n8n, REST APIs, AI model integrations and PostgreSQL.

> These projects include importable workflow definitions, SQL schemas and operational documentation. Credentials and provider accounts are intentionally not committed. Each workflow must be configured and acceptance-tested in the target n8n instance before production.

| Project | Workflow focus | Status of current implementation |
|---|---|---|
| [Lead Management](projects/lead-management-automation/README.md) | Capture, route and prioritize leads | Existing project |
| [AI Customer Support](projects/ai-customer-support/README.md) | AI triage, confidence checks, conversation + handoff persistence | Integrated workflow template |
| [E-commerce Orders](projects/ecommerce-order-automation/README.md) | Idempotent order intake and atomic stock reservation | Integrated workflow template; trusted payment source required |
| [Website Monitoring](projects/website-monitoring/README.md) | Scheduled HTTP probes, latency and history persistence | Integrated scheduled monitor; incident notifications pending |
| [Invoice Processing](projects/intelligent-invoice-processing/README.md) | OCR result validation, duplicate detection and finance review | Integrated post-OCR workflow; OCR intake adapter pending |
| [AI Recruitment](projects/ai-recruitment-automation/README.md) | Consent-gated CV evidence summary and human review | Integrated workflow template |
| [Crypto Portfolio](projects/crypto-portfolio-tracker/README.md) | Read-only trade ledger and public market snapshots | Integrated tracker core; P&L accounting and alerts pending |

## Shared operations
- [Production implementation guide](docs/production-implementation.md)
- [Credential and secret management](docs/credentials-and-secrets.md)
- [Shared Error Trigger workflow](shared/error-handler.workflow.json)
- [Shared error log schema](shared/error-handler.schema.sql)

## Repository conventions
Each project has workflow.json, README.md, docs/architecture.md, docs/setup.md and docs/schema.sql. Some projects also include seed SQL and test payloads.

## Security
Never commit credentials, tokens, private webhook URLs, personal customer data, CVs or invoice documents. Use n8n Credentials, least-privilege database roles, webhook authentication and documented data retention.