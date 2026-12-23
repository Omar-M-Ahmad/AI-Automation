# AI Customer Support System

## Business problem
Support queues contain repetitive questions, mixed intents and urgent incidents that need fast triage.

## Implemented workflow
\`\`\`text
Webhook → Validate request → OpenAI classification → Validate model JSON → PostgreSQL conversation + human-handoff persistence → API response
\`\`\`

## Data model
PostgreSQL objects: support_conversations, support_handoffs. See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
4. Create an HTTP Header Auth credential for your OpenAI-compatible provider (Authorization: Bearer API_KEY) and select it on the HTTP Request node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
```json
{
  "conversationId": "demo-101",
  "customerId": "customer-42",
  "message": "Our account was hacked and we cannot log in. Please help urgently."
}
```

## Limitations and safety
The current workflow classifies and stores a draft and escalation record. It does not send the draft to the customer, retrieve company knowledge, or notify a live agent. Add approved RAG/FAQ retrieval and a human-agent channel before customer-facing production use.

Low-confidence results and complaints are marked for human review. Never let the model invent refunds, policy, account status or legal advice.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.