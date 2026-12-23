# Website Monitoring & Incident Alerting

## Business problem
Website owners need to detect downtime and slow responses before customers report them.

## Implemented n8n workflow
Schedule Trigger every five minutes → PostgreSQL enabled-site query → HTTP Request probe → latency/status normalization → PostgreSQL check history

## Data model
PostgreSQL objects: monitored_sites, monitor_checks, monitor_incidents. Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
Schedule-triggered. Seed monitored_sites using docs/seed.sql.

## Limitations
The workflow records availability and latency history. Incident open/close transitions, deduplicated alerts, recovery messages, TLS expiry checks and content assertions are not wired yet.

## Safety
Use only authorized target URLs. Add alert deduplication and a separate error channel before critical use.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.