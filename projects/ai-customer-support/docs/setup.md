# Setup and verification

## Import
1. Import workflow.json into n8n.
2. Apply docs/schema.sql to a dedicated PostgreSQL database.
3. Bind the Postgres credential to every Postgres node.
4. Bind an HTTP Header Auth credential to the OpenAI HTTP Request node. Use the provider's Authorization Bearer header.
5. Configure Webhook authentication and allowlists. The exported workflows are inactive.
6. Use the test webhook URL for tests; publish only after successful acceptance tests.

## Test payload
```json
{
  "conversationId": "demo-101",
  "customerId": "customer-42",
  "message": "Our account was hacked and we cannot log in. Please help urgently."
}
```

## Required negative tests
- Empty/oversized message.
- OpenAI timeout or malformed JSON.
- Complaint and low-confidence classification must set requiresHuman.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
The current workflow classifies and stores a draft and escalation record. It does not send the draft to the customer, retrieve company knowledge, or notify a live agent. Add approved RAG/FAQ retrieval and a human-agent channel before customer-facing production use.