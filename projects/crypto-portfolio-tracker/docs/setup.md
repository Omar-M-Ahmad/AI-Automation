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
  "tradeId": "trade-001",
  "symbol": "BTCUSDT",
  "side": "BUY",
  "quantity": 0.01,
  "price": 95000,
  "fee": 0.1
}
```

## Required negative tests
- Duplicate trade ID must not create a second ledger row.
- Invalid symbol, zero quantity, negative fee.
- Binance 429/5xx and ticker timeout.

## Production hardening
- Add provider-specific webhook signature verification.
- Set rate limits, payload-size limits, timeouts and bounded retries.
- Configure the shared error workflow and a separate alert destination.
- Verify execution output and SQL records; redact sensitive payloads from logs.

## Limitations
The current workflow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, quote-asset/fee normalization and alert evaluation are not yet implemented. No private exchange API or order endpoint is used.