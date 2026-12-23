# Crypto Portfolio Tracker & Alert System

> Functional core workflow: webhook intake, validation, and deterministic screening/normalization. Provider-specific integrations are intentionally left as documented configuration steps.

## Problem

Spot traders often track average entry, current value, and price alerts across spreadsheets and exchange screens.

## Solution

A read-only trade-intake core for a spot portfolio tracker. It validates and normalizes manually entered BUY/SELL events; market-price retrieval, holdings/P&L calculation, and alert evaluation are documented follow-on integrations, not yet implemented in this workflow export.

- Manual trade-event intake; no trading permissions
- Trade validation and normalized trade-event output
- Market-price API adapter contract
- Configurable threshold alerts
- Portfolio snapshots and audit trail

## Workflow

`Webhook → Validate and process → Respond to Webhook`

The imported workflow is executable as a provider-neutral core. It accepts JSON via POST, applies the included business rules, and returns a structured result.

## Requirements

- n8n 1.x with Webhook, Code, and Respond to Webhook nodes.
- PostgreSQL recommended; schema is in `docs/schema.sql`.
- Provider credentials and integrations listed below.

## Integrations

Add public market-data HTTP requests (e.g. exchange ticker API), PostgreSQL queries for weighted holdings and realized/unrealized P&L, and Telegram threshold alerts. Keep exchange API keys read-only if later importing account data. This project must never place orders or request withdrawal permissions.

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
