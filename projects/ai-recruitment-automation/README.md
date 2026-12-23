# AI Recruitment Automation

## Business problem
Recruiters need consistent CV extraction and evidence summaries without opaque or discriminatory automated rejection.

## Implemented n8n workflow
Consent-gated candidate webhook → CV size and skill checks → OpenAI evidence summary → JSON validation → PostgreSQL human-review record

## Data model
PostgreSQL objects: candidates. Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
4. Create an HTTP Header Auth credential for your OpenAI-compatible provider (Authorization: Bearer API_KEY) and bind it to the HTTP Request node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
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

## Limitations
The flow produces an evidence summary and keyword match, not a hiring decision. Connect an ATS/recruiter queue and define deletion/retention policies.

## Safety
Explicit consent is required. The AI prompt forbids protected-trait inference and automated rejection. Human review is mandatory.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.