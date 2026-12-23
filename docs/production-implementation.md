# Production implementation and operations

## What is included

The six project exports now use real n8n integration nodes: HTTP Request, Postgres, Schedule Trigger, and OpenAI-compatible Chat Completions where relevant. SQL migrations, seed data, and deployment guidance are included. The workflows are inactive and credential-free by design.

## Required setup

1. Apply the SQL file in each project's docs folder to a dedicated PostgreSQL database.
2. Apply shared/error-handler.schema.sql, import shared/error-handler.workflow.json, bind its Postgres credential, and publish it. This handler durably logs failures; connect an email/Telegram/Slack node after the database write for paging.
3. Import the project workflow and select your Postgres credential on every Postgres node.
4. For OpenAI nodes, create an HTTP Header Auth credential with Authorization: Bearer YOUR_API_KEY, then select it on the HTTP Request node.
5. Protect each public Webhook with Header Auth or JWT. Do not expose unauthenticated production URLs.
6. Run sample tests, inspect executions, then publish/activate.

## Project-specific requirements

### AI Customer Support

POST /support/inbound. The flow validates message size, calls OpenAI for constrained JSON triage, validates the model output, and persists the conversation. Low confidence and complaints set requiresHuman. This first release records escalation state; connect your actual agent queue/Telegram/CRM and approved knowledge base before sending automatic customer replies. Never let the model invent refunds or company policy.

### E-commerce

POST /orders/paid. The flow checks payload structure and calls a PostgreSQL function for idempotent order insertion and stock reservation. Seed inventory first. Critical: the current starter checks a paymentStatus field but does not verify payment itself. Only call this endpoint from a trusted, signature-verified store/payment webhook or add server-to-server payment verification before production. Shipping and customer notifications are not yet connected.

### Website Monitoring

A Schedule Trigger runs every five minutes, selects enabled sites, performs HTTP probes, normalizes the result, and persists checks. Seed monitored_sites using docs/seed.sql. The flow processes each monitored site independently, applies its configured timeout, and records failed probes as well as successful checks. Incident open/close transitions, alert deduplication and recovery notifications remain necessary before critical uptime use.

### Invoice Processing

POST /invoices/extracted accepts normalized OCR fields. It validates required fields, totals, duplicate key and approval flags, then persists the invoice. Duplicate delivery returns a duplicate status without overwriting the original invoice's review/approval state. Email/Drive intake and PDF OCR are upstream adapters and are not included in this workflow. Human finance approval is mandatory; do not auto-pay invoices based on model output.

### Recruitment

POST /recruitment/candidates requires consent, bounds CV size, creates an evidence-grounded AI summary, and persists a human-review record. Duplicate candidate delivery does not reset an existing review status. CV text is treated as untrusted input for the model. It deliberately does not rank or reject candidates. Restrict CV access and apply retention/deletion policies.

### Crypto Portfolio Tracker

POST /portfolio/trades writes a unique trade event, fetches Binance's public ticker, and stores a market snapshot. A duplicate trade ID does not create a second ledger row. It does not access private exchange endpoints or place orders. This is not yet a complete accounting engine: weighted average cost, realized/unrealized P&L, fee/quote-asset normalization, and alert evaluation must be added and tested before presenting portfolio P&L as authoritative.

## Reliability and security

- Use Postgres placeholders $1, $2, ... with options.queryReplacement. Never concatenate user input into SQL.
- Add webhook signature verification, authentication, rate limits, payload-size limits, and HTTPS.
- Use bounded retries only for idempotent operations. Handle 429/5xx and timeouts explicitly.
- Configure each workflow's Error Workflow setting to the shared Error Trigger workflow.
- Do not log API keys, full CVs, invoice files, or unnecessary customer data.
- Use least-privilege database users and unique constraints for idempotency.
- Webhook response codes must distinguish validation errors (4xx) from dependency failures (5xx).

## Acceptance checklist

| Project | Required tests |
|---|---|
| Support | regular request, security escalation, empty message, invalid AI JSON, provider timeout |
| E-commerce | successful reservation, duplicate key, insufficient stock, invalid quantity, spoofed payment status |
| Monitoring | 200, 500, timeout, redirect, disabled target, database outage |
| Invoice | valid invoice, missing field, duplicate, negative total, totals mismatch |
| Recruitment | valid consent, missing consent, oversized CV, prompt injection, LLM outage |
| Crypto | valid trade, duplicate ID, invalid symbol, Binance 429/5xx, precision/fee edge cases |

## Official references

- https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.webhook/
- https://docs.n8n.io/integrations/builtin/core-nodes/n8n-nodes-base.httpRequest/
- https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.postgres/
- https://docs.n8n.io/flow-logic/error-handling/