# Setup and acceptance tests

## Import and configure
1. Apply docs/schema.sql to PostgreSQL.
2. Import workflow.json into n8n.
3. Bind a least-privilege Postgres credential to every Postgres node.
4. Bind an HTTP Header Auth credential to the OpenAI HTTP Request node. Do not paste API keys into node parameters.
5. Configure webhook authentication, rate limits and allowed origins/IPs.
6. Import shared/error-handler.workflow.json, apply shared/error-handler.schema.sql, bind its Postgres credential, publish it, and select it as the error workflow in Settings.
7. Use the test webhook URL for test events; publish only after acceptance tests pass.

## Test input
{
  "conversationId": "demo-101",
  "customerId": "customer-42",
  "message": "Our account was hacked and we cannot log in. Please help urgently."
}

## Negative tests
- Empty and oversized message.
- OpenAI timeout and malformed JSON.
- Complaint and low-confidence response must require human review.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
The current flow classifies and stores a reply draft and escalation record. It does not retrieve company knowledge, send a customer response, or notify a live agent. Connect approved FAQ/RAG retrieval and a human-agent channel before customer-facing use.