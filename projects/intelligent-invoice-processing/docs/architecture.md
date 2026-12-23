# Intelligent Invoice Processing — Architecture

## Data flow
OCR-result webhook → required-field and amount validation → duplicate-safe PostgreSQL upsert → finance-review response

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
This flow begins after OCR extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.