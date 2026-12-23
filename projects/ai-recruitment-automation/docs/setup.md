# Setup and Test

## Webhook contract

- Method: `POST`
- Path: `/ai-recruitment-automation`
- Content-Type: `application/json`

### Sample payload

```json
{
  "candidateId": "candidate-demo-1",
  "roleId": "frontend-engineer",
  "candidateName": "Sample Candidate",
  "cvText": "Frontend engineer with JavaScript, React, TypeScript and accessibility experience.",
  "requiredSkills": [
    "JavaScript",
    "React",
    "TypeScript"
  ]
}
```

## Import and test

1. Import `workflow.json` into n8n.
2. Save the workflow and use its test webhook URL.
3. Send the sample payload with an HTTP client.
4. Confirm the JSON response and inspect the Code node output.
5. Test missing fields, invalid values, and duplicate event handling before production.

## Database

Review `schema.sql` and apply it to a dedicated PostgreSQL database. Add Postgres nodes with credentials stored in n8n Credentials. Use parameterized queries and unique constraints for idempotency.

## Production integrations

Connect a consent-aware application form, secure file storage, PDF text extraction, an LLM for evidence-grounded summaries, PostgreSQL, and an ATS/recruiter review queue. Keep human decision-making and retention controls.

Before production: validate source signatures, add authentication/rate limits, retries and error alerts, define retention policies, and test provider timeouts and database failures.
