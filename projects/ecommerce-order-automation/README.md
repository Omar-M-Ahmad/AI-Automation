# E-commerce Order Automation

## Business problem
Stores need reliable order intake and inventory reservation without duplicate fulfillment or overselling.

## Implemented n8n workflow
Trusted paid-order webhook → payload validation → PostgreSQL reserve_order transaction → response

## Data model
PostgreSQL objects: inventory, orders, reserve_order(). Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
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

## Limitations
Payment status is required but not verified by the workflow. Only invoke this endpoint from a trusted payment/store webhook after signature verification or server-to-server verification. Shipping labels, fulfillment updates and customer notifications are not connected.

## Safety
The SQL function locks relevant stock rows, checks all requested quantities before decrementing, and uses unique idempotency keys. Seed inventory before testing.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.