# AI Recruitment Automation — Architecture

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
Consent-gated candidate webhook → CV bounds + skill evidence checks → OpenAI evidence summary → JSON validation → PostgreSQL human-review record

## Trust boundaries
- Treat webhook payloads, documents and model output as untrusted.
- Validate required fields and sizes before calling providers.
- Keep API credentials in n8n Credentials, not workflow JSON.
- Use parameterized SQL and least-privilege database users.
- Preserve human approval for financial, employment and customer-impacting decisions.

## Operational dependencies
The workflow produces an evidence summary and skill keyword match, not a hiring decision. Connect an ATS/recruiter review queue and define candidate deletion/retention policies.