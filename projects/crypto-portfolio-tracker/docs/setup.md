# Setup and Test

## Webhook contract

- Method: `POST`
- Path: `/crypto-portfolio-tracker`
- Content-Type: `application/json`

### Sample payload

```json
{
  "tradeId": "trade-demo-1",
  "symbol": "BTCUSDT",
  "side": "BUY",
  "quantity": 0.01,
  "price": 95000,
  "fee": 0.1
}
```

## Import and test

1. Import `workflow.json` into n8n.
2. Save the workflow and use its test webhook URL.
3. Send the sample payload with an HTTP client.
4. Confirm the JSON response and inspect the Code node output.
5. Test missing fields, invalid values, and duplicate event handling before production.

## Database

Review `schema.sql` and apply it to a dedicated PostgreSQL database. Add Postgres nodes with credentials stored in n8n Credentials. Use parameterized queries and unique constraints for idempotency.

## Production integrations

Use public market-data endpoints (e.g. exchange ticker API), PostgreSQL, and Telegram alerts. Keep exchange API keys read-only if later importing account data. This project must never place orders or request withdrawal permissions.

Before production: validate source signatures, add authentication/rate limits, retries and error alerts, define retention policies, and test provider timeouts and database failures.
