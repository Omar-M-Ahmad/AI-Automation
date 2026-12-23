# Intelligent Invoice Processing

## Business problem
Finance teams spend time entering invoice fields and identifying duplicates or mismatched totals.

## Implemented workflow
\`\`\`text
OCR-result webhook → Required-field and amount validation → Duplicate-safe PostgreSQL upsert → Finance review response
\`\`\`

## Data model
PostgreSQL objects: invoices. See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
```json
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
```

## Limitations and safety
This workflow begins after OCR and extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.

All records remain subject to finance review. Keep source documents in access-controlled storage and apply retention rules.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.