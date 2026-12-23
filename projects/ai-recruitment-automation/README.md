# AI Recruitment Automation

## Business problem
Recruiters need consistent extraction and evidence summaries without opaque or discriminatory automated rejection.

## Implemented workflow
\`\`\`text
Consent-gated candidate webhook → CV bounds + skill evidence checks → OpenAI evidence summary → JSON validation → PostgreSQL human-review record
\`\`\`

## Data model
PostgreSQL objects: candidates. See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
4. Create an HTTP Header Auth credential for your OpenAI-compatible provider (Authorization: Bearer API_KEY) and select it on the HTTP Request node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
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

## Limitations and safety
The workflow produces an evidence summary and skill keyword match, not a hiring decision. Connect an ATS/recruiter review queue and define candidate deletion/retention policies.

Explicit consent is required. The prompt forbids protected-trait inference and automated rejection. Human review is mandatory.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.