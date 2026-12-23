# E-commerce Order Automation

## Business problem
Stores need reliable order intake and inventory reservation without duplicate fulfillment or overselling.

## Implemented workflow
\`\`\`text
Trusted paid-order webhook → Validate payload → PostgreSQL reserve_order() transaction → API response
\`\`\`

## Data model
PostgreSQL objects: inventory, orders, reserve_order(). See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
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

## Limitations and safety
Payment status is validated as a required field but not verified by the workflow itself. Only invoke this endpoint from a trusted payment/store webhook after signature verification or server-to-server payment verification. Shipping labels, fulfillment provider updates and customer notifications are not connected.

The SQL function locks inventory rows, checks stock and reserves quantities atomically. Seed inventory before testing.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.