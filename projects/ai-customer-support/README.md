# AI Customer Support System

## Business problem
Support queues mix repetitive questions, billing issues and urgent incidents. Manual triage delays responses and misses escalation signals.

## Implemented n8n workflow
Webhook intake → validation → OpenAI structured triage → output validation → PostgreSQL conversation and human-handoff persistence → response

## Data model
PostgreSQL objects: support_conversations, support_handoffs. Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
4. Create an HTTP Header Auth credential for your OpenAI-compatible provider (Authorization: Bearer API_KEY) and bind it to the HTTP Request node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
{
  "conversationId": "demo-101",
  "customerId": "customer-42",
  "message": "Our account was hacked and we cannot log in. Please help urgently."
}

## Limitations
The current flow classifies and stores a reply draft and escalation record. It does not retrieve company knowledge, send a customer response, or notify a live agent. Connect approved FAQ/RAG retrieval and a human-agent channel before customer-facing use.

## Safety
Low-confidence results and complaints are marked for human review. Never let the model invent refunds, policy or account status.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.