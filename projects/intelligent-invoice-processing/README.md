# Intelligent Invoice Processing

## Business problem
Finance teams spend time entering invoice fields and identifying duplicates or mismatched totals.

## Implemented n8n workflow
OCR-result webhook → required-field and amount validation → duplicate-safe PostgreSQL upsert → finance-review response

## Data model
PostgreSQL objects: invoices. Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
{
  "vendor": "Northwind Supplies",
  "invoiceNumber": "INV-1001",
  "invoiceDate": "2026-12-01",
  "currency": "USD",
  "subtotal": 120,
  "tax": 12,
  "total": 132,
  "approvalThreshold": 5000,
  "sourceDocumentRef": "storage://invoices/demo.pdf"
}

## Limitations
This flow begins after OCR extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.

## Safety
All invoices remain subject to finance review. Store source documents in access-controlled storage and apply retention rules.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.