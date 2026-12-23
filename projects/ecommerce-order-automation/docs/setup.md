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
```

## Required negative tests
- Duplicate idempotency key must not reserve stock twice.
- Insufficient or unknown SKU must return backorder without partial stock decrement.
- Untrusted paymentStatus must never be accepted from a public caller.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
Payment status is validated as a required field but not verified by the workflow itself. Only invoke this endpoint from a trusted payment/store webhook after signature verification or server-to-server payment verification. Shipping labels, fulfillment provider updates and customer notifications are not connected.