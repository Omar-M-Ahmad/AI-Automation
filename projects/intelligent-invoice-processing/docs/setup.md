# Setup and verification

## Import
1. Import workflow.json into n8n.
2. Apply docs/schema.sql to a dedicated PostgreSQL database.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook authentication and allowlists. The exported workflows are inactive.
6. Use the test webhook URL for tests; publish only after successful acceptance tests.

## Test payload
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

## Required negative tests
- Missing required field, invalid date, negative amount.
- Duplicate vendor/invoice number.
- Subtotal + tax mismatch and approval threshold.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
This workflow begins after OCR and extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.