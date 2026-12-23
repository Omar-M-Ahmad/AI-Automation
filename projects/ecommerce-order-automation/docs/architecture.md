# E-commerce Order Automation — Architecture

## Data flow
Trusted paid-order webhook → payload validation → PostgreSQL reserve_order transaction → response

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
Payment status is required but not verified by the workflow. Only invoke this endpoint from a trusted payment/store webhook after signature verification or server-to-server verification. Shipping labels, fulfillment updates and customer notifications are not connected.