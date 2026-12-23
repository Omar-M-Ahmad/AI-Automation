# AI Customer Support System — Architecture

## Data flow
\`\`\`mermaid
flowchart LR
 A[Source event] --> B[n8n trigger]
 B --> C[Validation and normalization]
 C --> D[Business logic / provider API]
 D --> E[(PostgreSQL)]
 E --> F[Result / human review]
 C --> X[Error workflow]
 D --> X
 E --> X
\`\`\`

## Implementation
Webhook → Validate request → OpenAI classification → Validate model JSON → PostgreSQL conversation + human-handoff persistence → API response

## Trust boundaries
- Treat webhook payloads, documents and model output as untrusted.
- Validate required fields and sizes before calling providers.
- Keep API credentials in n8n Credentials, not workflow JSON.
- Use parameterized SQL and least-privilege database users.
- Preserve human approval for financial, employment and customer-impacting decisions.

## Operational dependencies
The current workflow classifies and stores a draft and escalation record. It does not send the draft to the customer, retrieve company knowledge, or notify a live agent. Add approved RAG/FAQ retrieval and a human-agent channel before customer-facing production use.