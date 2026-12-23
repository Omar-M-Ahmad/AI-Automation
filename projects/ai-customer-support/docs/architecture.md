# AI Customer Support System — Architecture

## Data flow
Webhook intake → validation → OpenAI structured triage → output validation → PostgreSQL conversation and human-handoff persistence → response

## Components
- Trigger: webhook or schedule, depending on the use case.
- Validation: required fields, types, size limits and business invariants.
- Integrations: provider API calls are isolated in HTTP Request nodes.
- Persistence: PostgreSQL schema with unique constraints where applicable.
- Failure path: shared Error Trigger workflow records failed executions.

## Trust boundaries
- Treat webhook payloads, uploaded documents and model output as untrusted.
- Verify provider webhook signatures before processing business-critical events.
- Keep secrets in n8n Credentials, not exported workflow JSON.
- Use parameterized SQL values, never string-concatenated SQL.
- Require human review for consequential customer, finance and hiring decisions.

## Operational limitations
The current flow classifies and stores a reply draft and escalation record. It does not retrieve company knowledge, send a customer response, or notify a live agent. Connect approved FAQ/RAG retrieval and a human-agent channel before customer-facing use.