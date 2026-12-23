# Setup and verification

## Import
1. Import workflow.json into n8n.
2. Apply docs/schema.sql to a dedicated PostgreSQL database.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook authentication and allowlists. The exported workflows are inactive.
6. Use the test webhook URL for tests; publish only after successful acceptance tests.

## Test payload
Apply docs/seed.sql, then activate the workflow and inspect each five-minute scheduled run.

## Required negative tests
- 200, 500, timeout, redirect and no enabled target.
- PostgreSQL outage and long-running target.
- Verify measured latency and site identity are correct.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
The workflow records check history and latency. Incident open/close state transitions, deduplicated Telegram/email alerts, recovery messages, TLS expiry checks and content assertions are not yet wired.