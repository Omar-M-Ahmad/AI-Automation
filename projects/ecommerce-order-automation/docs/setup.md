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
  "orderId": "ORD-1001",
  "idempotencyKey": "ORD-1001",
  "paymentStatus": "paid",
  "customer": {
    "email": "demo@example.com"
  },
  "items": [
    {
      "sku": "SKU-001",
      "quantity": 2
    }
  ],
  "total": 49.98,
  "currency": "USD"
}

## Negative tests
- Duplicate idempotency key must not reserve twice.
- Missing SKU or insufficient stock must create backorder without partial stock decrement.
- Spoofed payment status must be blocked at the trusted source boundary.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
Payment status is required but not verified by the workflow. Only invoke this endpoint from a trusted payment/store webhook after signature verification or server-to-server verification. Shipping labels, fulfillment updates and customer notifications are not connected.