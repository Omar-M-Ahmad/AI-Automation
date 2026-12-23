# Setup and verification

## Import
1. Import workflow.json into n8n.
2. Apply docs/schema.sql to a dedicated PostgreSQL database.
3. Bind the Postgres credential to every Postgres node.
4. Bind an HTTP Header Auth credential to the OpenAI HTTP Request node. Use the provider's Authorization Bearer header.
5. Configure Webhook authentication and allowlists. The exported workflows are inactive.
6. Use the test webhook URL for tests; publish only after successful acceptance tests.

## Test payload
```json
{
  "candidateId": "cand-001",
  "roleId": "frontend-engineer",
  "candidateName": "Demo Candidate",
  "consent": true,
  "cvText": "Frontend developer with JavaScript, React and TypeScript experience.",
  "requiredSkills": [
    "JavaScript",
    "React",
    "TypeScript"
  ]
}
```

## Required negative tests
- Missing consent must be rejected.
- CV over 30,000 characters must be rejected.
- Prompt injection in CV text; model must not infer protected traits or reject.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
The workflow produces an evidence summary and skill keyword match, not a hiring decision. Connect an ATS/recruiter review queue and define candidate deletion/retention policies.