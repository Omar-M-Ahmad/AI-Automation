# AI Recruitment Automation

> Functional core workflow: webhook intake, validation, and deterministic screening/normalization. Provider-specific integrations are intentionally left as documented configuration steps.

## Problem

Recruiters spend time manually extracting CV details and comparing candidates against role requirements.

## Solution

A candidate intake and structured screening pipeline that separates objective eligibility checks from AI-assisted summaries.

- Webhook contract for parsed CV text
- Required field and consent checks
- Transparent rule-based qualification signals
- Structured candidate summary handoff for LLM evaluation
- Human review required; no automatic rejection

## Workflow

`Webhook → Validate and process → Respond to Webhook`

The imported workflow is executable as a provider-neutral core. It accepts JSON via POST, applies the included business rules, and returns a structured result.

## Requirements

- n8n 1.x with Webhook, Code, and Respond to Webhook nodes.
- PostgreSQL recommended; schema is in `docs/schema.sql`.
- Provider credentials and integrations listed below.

## Integrations

Connect a consent-aware application form, secure file storage, PDF text extraction, an LLM for evidence-grounded summaries, PostgreSQL, and an ATS/recruiter review queue. Keep human decision-making and retention controls.

## Quick start

1. Import `workflow.json` into n8n.
2. Save and copy the generated test webhook URL.
3. POST the sample JSON in `docs/setup.md`.
4. Verify the response and execution data before activating the production URL.
5. Add provider nodes, credentials, persistence, retries, and alerts following the architecture guide.

## Reliability and security

Validate webhook signatures where supported; use HTTPS; set payload size limits; implement idempotency; use parameterized SQL and least-privilege credentials; configure bounded retries and an Error Trigger workflow. Keep secrets out of exports.

## Important limitation

The starter workflow does not claim to have connected an LLM, database, ATS, exchange account, or notification provider. Those integrations require credentials and environment-specific configuration. Consequential recruitment decisions require human review. Crypto tracking is read-only and must never place orders.
