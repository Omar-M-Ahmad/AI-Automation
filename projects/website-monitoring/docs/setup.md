# Setup and acceptance tests

## Import and configure
1. Apply docs/schema.sql to PostgreSQL.
2. Import workflow.json into n8n.
3. Bind a least-privilege Postgres credential to every Postgres node.
5. Configure webhook authentication, rate limits and allowed origins/IPs.
6. Import shared/error-handler.workflow.json, apply shared/error-handler.schema.sql, bind its Postgres credential, publish it, and select it as the error workflow in Settings.
7. Use the test webhook URL for test events; publish only after acceptance tests pass.

## Test input
Schedule-triggered. Seed monitored_sites using docs/seed.sql.

## Negative tests
- 200, 500, timeout, redirect and disabled site.
- Database outage and long-running endpoint.
- Verify measured latency and site ID in each check.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
The workflow records availability and latency history. Incident open/close transitions, deduplicated alerts, recovery messages, TLS expiry checks and content assertions are not wired yet.