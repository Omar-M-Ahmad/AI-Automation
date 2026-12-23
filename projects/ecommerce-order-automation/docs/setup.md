# Setup and Test

## Import

Import `../workflow.json` (or this project's `workflow.json`) into n8n. The workflow is inactive by default. Activate only after testing with the test webhook URL.

## Webhook

- Method: `POST`
- Path: `/ecommerce-order-automation`
- Content-Type: `application/json`

### Sample payload

```json
{
  "orderId": "ORDER-DEMO-1001",
  "idempotencyKey": "ORDER-DEMO-1001",
  "paymentStatus": "paid",
  "items": [
    {
      "sku": "SKU-RED-01",
      "quantity": 2
    }
  ],
  "total": 49.98,
  "currency": "USD"
}
```

## Expected behavior

The workflow returns a JSON result containing validation status and the project's core business decision. Invalid required fields return an execution error; production APIs should translate validation failures into consistent 4xx responses using an explicit error branch.

## Database

Review and apply `schema.sql` to a dedicated PostgreSQL database. Add Postgres nodes with credentials selected from n8n Credentials. Use parameterized query values and transactions for multi-row state changes.

## Production integration checklist

Connect Shopify/WooCommerce (or another store) order webhooks, PostgreSQL inventory, payment verification, and shipping/notification APIs. Reserve stock in a database transaction; do not trust client-supplied payment status in production.

- Verify provider signatures and replay protection.
- Add idempotency constraints and deduplication.
- Add retry/backoff, timeout, and rate-limit handling.
- Add an Error Trigger workflow and operator alert.
- Test success, malformed payload, duplicate event, provider timeout, and database failure paths.
- Remove demo data and rotate any credentials exposed during development.
