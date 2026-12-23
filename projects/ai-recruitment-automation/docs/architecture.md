# AI Recruitment Automation — Architecture

## Data flow
Consent-gated candidate webhook → CV size and skill checks → OpenAI evidence summary → JSON validation → PostgreSQL human-review record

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
The flow produces an evidence summary and keyword match, not a hiring decision. Connect an ATS/recruiter queue and define deletion/retention policies.