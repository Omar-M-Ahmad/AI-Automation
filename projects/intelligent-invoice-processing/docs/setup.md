# Setup and acceptance tests

## Import and configure
1. Apply docs/schema.sql to PostgreSQL.
2. Import workflow.json into n8n.
3. Bind a least-privilege Postgres credential to every Postgres node.
5. Configure webhook authentication, rate limits and allowed origins/IPs.
6. Import shared/error-handler.workflow.json, apply shared/error-handler.schema.sql, bind its Postgres credential, publish it, and select it as the error workflow in Settings.
7. Use the test webhook URL for test events; publish only after acceptance tests pass.

## Test input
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

## Negative tests
- Missing field, invalid date and negative total.
- Duplicate vendor/invoice number.
- Totals mismatch and approval threshold.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
This flow begins after OCR extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.