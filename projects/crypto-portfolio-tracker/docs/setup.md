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
  "tradeId": "trade-001",
  "symbol": "BTCUSDT",
  "side": "BUY",
  "quantity": 0.01,
  "price": 95000,
  "fee": 0.1
}

## Negative tests
- Duplicate trade ID, invalid symbol, zero quantity and negative fee.
- Binance 429/5xx and timeout.
- Verify duplicate ledger event does not create a second trade row.

## Production readiness
- Verify every credential and node execution in your own n8n instance.
- Add webhook signature verification and external rate limiting.
- Use bounded retries only for idempotent operations.
- Confirm error workflow execution and alert routing.
- Redact CVs, invoice documents, customer content and tokens from logs.

## Known limitations
The current flow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, fee/quote-asset normalization and alert evaluation are not implemented. No private exchange API or order endpoint is used.