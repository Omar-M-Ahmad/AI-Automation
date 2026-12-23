# AI Automation Portfolio

A collection of practical business automation systems built with n8n, APIs, AI integration patterns, and PostgreSQL data models.

> Each project includes an importable workflow core and implementation documentation. Provider credentials and production integrations must be configured and tested in the target environment; the repository does not claim that external accounts are pre-connected.

## Projects

| Project | Business problem | Core capabilities |
|---|---|---|
| [Lead Management](projects/lead-management-automation/README.md) | Capture and prioritize incoming leads | n8n Form, routing, Data Table, Telegram |
| [AI Customer Support](projects/ai-customer-support/README.md) | Triage customer messages and escalate urgent cases | Webhook, classification rules, human handoff contract |
| [E-commerce Order Automation](projects/ecommerce-order-automation/README.md) | Normalize orders and prepare fulfillment decisions | Webhook, validation, idempotency contract, inventory schema |
| [Website Monitoring](projects/website-monitoring/README.md) | Detect availability and performance incidents | Webhook check adapter, incident model, alert contract |
| [Intelligent Invoice Processing](projects/intelligent-invoice-processing/README.md) | Reduce manual invoice entry and flag anomalies | OCR handoff contract, validation, duplicate key, review flags |
| [AI Recruitment Automation](projects/ai-recruitment-automation/README.md) | Structure candidate screening for recruiter review | CV text intake, skills matching, human review safeguards |
| [Crypto Portfolio Tracker](projects/crypto-portfolio-tracker/README.md) | Track spot holdings and price alerts | Trade intake, validation, PostgreSQL schema, read-only design |

## Project standards

Every project should contain:

- `workflow.json`: sanitized, importable n8n workflow.
- `README.md`: business problem, solution, requirements, and limitations.
- `docs/architecture.md`: workflow and trust-boundary design.
- `docs/setup.md`: import and test instructions.
- `docs/schema.sql`: PostgreSQL data model where persistence is required.

## Repository structure

```text
AI-Automation/
├── docs/
│   ├── conventions.md
│   └── security.md
└── projects/
    ├── lead-management-automation/
    ├── ai-customer-support/
    ├── ecommerce-order-automation/
    ├── website-monitoring/
    ├── intelligent-invoice-processing/
    ├── ai-recruitment-automation/
    └── crypto-portfolio-tracker/
```

## Security

Never commit credentials, tokens, private webhook URLs, customer records, or exchange trading permissions. Use n8n Credentials, least-privilege database users, webhook signature verification, and documented data retention. See [Security Guidelines](docs/security.md).
