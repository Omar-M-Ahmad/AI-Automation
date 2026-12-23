# Architecture

## Current executable core

```mermaid
flowchart LR
  A[External event / API client] --> B[Webhook Trigger]
  B --> C[Validate and process]
  C --> D[Respond to Webhook]
```

The imported workflow deliberately implements a provider-neutral core. It validates the inbound contract and performs deterministic business logic without embedding account-specific credentials.

## Planned production topology

```mermaid
flowchart LR
  A[Source integration] --> B[n8n Webhook / Schedule]
  B --> C[Validation and idempotency]
  C --> D[Business rules / AI adapter]
  D --> E[(PostgreSQL)]
  D --> F[Human review / Notifications]
  C --> G[Error workflow + retry policy]
```

## Data and trust boundaries

- Treat all webhook payloads and extracted document text as untrusted input.
- Validate shape, size, and allowed values before processing.
- Keep API credentials in n8n Credentials; never return them in webhook responses.
- Persist only fields needed for the business purpose and define retention/deletion rules.
- Use human approval for consequential decisions.

## Integrations

Connect email/Drive intake, a PDF storage node, an OCR/document AI provider, PostgreSQL, and a finance approval channel. OCR output is the webhook contract for this starter workflow.
