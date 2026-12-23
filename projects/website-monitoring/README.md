# Website Monitoring & Incident Alerting

> Starter implementation: the included n8n workflow provides a working webhook intake, validation, and core decision logic. External providers and persistence are documented integration steps, not falsely represented as pre-connected services.

## Problem

A site can become unavailable without its owner noticing quickly.

## What it does

A provider-neutral intake adapter for normalized website check results. It evaluates status and latency data supplied by a monitor runner; scheduling and outbound HTTP probes are integration steps, not included in this starter export.

- Normalized check-result webhook contract
- Availability and latency evaluation from submitted check results
- Latency and availability result normalization
- Incident open/recovery state model
- Alert payload ready for Telegram/email

## Workflow

`Receive event → Validate and process → Return result`

The webhook accepts JSON via POST. The Code node performs deterministic validation and business rules and responds with structured JSON. This makes the core behavior testable before credentials or third-party accounts are configured.

## Requirements

- n8n 1.x with Webhook, Code, and Respond to Webhook nodes.
- PostgreSQL (recommended) for durable state; see `docs/schema.sql`.
- Provider accounts and credentials listed in the integration guide below.

## Integrations to configure

Add a Schedule Trigger, HTTP Request nodes for each configured target, PostgreSQL persistence, and Telegram/email alerts. The current workflow only evaluates submitted check results. Add retry/backoff and alert deduplication before production use.

## Install and test

1. Import `workflow.json` into n8n.
2. Save the workflow and copy the generated production webhook URL.
3. Activate the workflow; use the test URL while building.
4. Send a JSON POST matching the documented contract in `docs/setup.md`.
5. Verify the response and execution data. Configure database/API nodes only after adding credentials in n8n.

## Data model

See [PostgreSQL schema](docs/schema.sql). Apply it to a dedicated database and use parameterized queries; never concatenate untrusted input into SQL.

## Reliability and security

- Add idempotency/unique constraints before connecting live event sources.
- Configure retries with bounded backoff for transient provider failures.
- Route exhausted failures to an error workflow and alert an operator.
- Keep secrets in n8n Credentials or environment variables, never in exported JSON.
- Validate webhook signatures where the source provider supports them; use HTTPS and restrict webhook exposure.
- Apply least-privilege database and API permissions.

## Limitations

This repository export is a functional core workflow, not a fully provisioned production deployment. Provider credentials, database nodes, AI prompts/models, alert channels, and provider-specific webhook verification must be configured and tested in your environment.
