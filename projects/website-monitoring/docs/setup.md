# Setup and Test

## Import

Import `../workflow.json` (or this project's `workflow.json`) into n8n. The workflow is inactive by default. Activate only after testing with the test webhook URL.

## Webhook

- Method: `POST`
- Path: `/website-monitoring`
- Content-Type: `application/json`

### Sample payload

```json
{
  "monitorId": "homepage",
  "url": "https://example.com",
  "statusCode": 200,
  "latencyMs": 184,
  "expectedStatus": [
    200
  ],
  "thresholdMs": 3000
}
```

## Expected behavior

The workflow returns a JSON result containing validation status and the project's core business decision. Invalid required fields return an execution error; production APIs should translate validation failures into consistent 4xx responses using an explicit error branch.

## Database

Review and apply `schema.sql` to a dedicated PostgreSQL database. Add Postgres nodes with credentials selected from n8n Credentials. Use parameterized query values and transactions for multi-row state changes.

## Production integration checklist

Configure monitor targets, Schedule Trigger, HTTP Request checks, PostgreSQL persistence, and Telegram/email alerts. Add retry/backoff and alert deduplication before production use.

- Verify provider signatures and replay protection.
- Add idempotency constraints and deduplication.
- Add retry/backoff, timeout, and rate-limit handling.
- Add an Error Trigger workflow and operator alert.
- Test success, malformed payload, duplicate event, provider timeout, and database failure paths.
- Remove demo data and rotate any credentials exposed during development.
