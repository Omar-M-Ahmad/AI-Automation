# Website Monitoring & Incident Alerting

## Business problem
Owners need to detect site downtime and slow responses before customers report them.

## Implemented workflow
\`\`\`text
Schedule Trigger (5 minutes) → PostgreSQL enabled-site query → HTTP Request probe → latency/status normalization → PostgreSQL check history
\`\`\`

## Data model
PostgreSQL objects: monitored_sites, monitor_checks, monitor_incidents. See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
This workflow is schedule-triggered. Add enabled targets to monitored_sites; see docs/seed.sql.

## Limitations and safety
The workflow records check history and latency. Incident open/close state transitions, deduplicated Telegram/email alerts, recovery messages, TLS expiry checks and content assertions are not yet wired.

Use only authorized target URLs. Add alert deduplication and a separate error channel before treating it as critical monitoring.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.