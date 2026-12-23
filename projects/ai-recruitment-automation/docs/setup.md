# Setup and acceptance tests

## Import and configure
1. Apply docs/schema.sql to PostgreSQL.
2. Import workflow.json into n8n.
3. Bind a least-privilege Postgres credential to every Postgres node.
4. Bind an HTTP Header Auth credential to the OpenAI HTTP Request node. Do not paste API keys into node parameters.
5. Configure webhook authentication, rate limits and allowed origins/IPs.
6. Import shared/error-handler.workflow.json, apply shared/error-handler.schema.sql, bind its Postgres credential, publish it, and select it as the error workflow in Settings.
7. Use the test webhook URL for test events; publish only after acceptance tests pass.

## Test input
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

## Negative tests
- Missing consent and oversized CV.
- Prompt injection inside CV text.
- LLM timeout; candidate must remain in human-review flow.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
The flow produces an evidence summary and keyword match, not a hiring decision. Connect an ATS/recruiter queue and define deletion/retention policies.