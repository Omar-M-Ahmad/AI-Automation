# Architecture

## Executable core

```mermaid
flowchart LR
 A[Source application] --> B[Webhook Trigger]
 B --> C[Validate and process]
 C --> D[Respond to Webhook]
```

## Production topology

```mermaid
flowchart LR
 A[Source / provider API] --> B[n8n Trigger]
 B --> C[Validation + idempotency]
 C --> D[Business rules / AI adapter]
 D --> E[(PostgreSQL)]
 D --> F[Human review / alerts]
 C --> G[Error workflow + retries]
```

## Trust boundaries

Treat payloads and extracted content as untrusted. Validate shape and size, restrict credentials, encrypt transport, and log business identifiers rather than secrets. Apply retention and deletion controls appropriate to the data.

Use public market-data endpoints (e.g. exchange ticker API), PostgreSQL, and Telegram alerts. Keep exchange API keys read-only if later importing account data. This project must never place orders or request withdrawal permissions.
