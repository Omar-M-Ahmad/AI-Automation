# Setup and Test

## Import

Import `../workflow.json` (or this project's `workflow.json`) into n8n. The workflow is inactive by default. Activate only after testing with the test webhook URL.

## Webhook

- Method: `POST`
- Path: `/ai-customer-support`
- Content-Type: `application/json`

### Sample payload

```json
{
  "conversationId": "demo-001",
  "customerId": "customer-42",
  "message": "I cannot access my account; please help."
}
```

## Expected behavior

The workflow returns a JSON result containing validation status and the project's core business decision. Invalid required fields return an execution error; production APIs should translate validation failures into consistent 4xx responses using an explicit error branch.

## Database

Review and apply `schema.sql` to a dedicated PostgreSQL database. Add Postgres nodes with credentials selected from n8n Credentials. Use parameterized query values and transactions for multi-row state changes.

## Production integration checklist

Connect a chat/web form webhook, an approved knowledge base retrieval API, an LLM provider with JSON-schema output, PostgreSQL, and a human-agent channel (Telegram/Slack/email).

- Verify provider signatures and replay protection.
- Add idempotency constraints and deduplication.
- Add retry/backoff, timeout, and rate-limit handling.
- Add an Error Trigger workflow and operator alert.
- Test success, malformed payload, duplicate event, provider timeout, and database failure paths.
- Remove demo data and rotate any credentials exposed during development.
