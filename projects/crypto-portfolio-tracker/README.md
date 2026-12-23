# Crypto Portfolio Tracker & Alert System

## Business problem
Spot traders need an auditable trade ledger and current market snapshots without granting automation permission to trade.

## Implemented workflow
\`\`\`text
Manual trade webhook → Validate trade → Idempotent PostgreSQL ledger insert → Binance public ticker → Persist price snapshot → API response
\`\`\`

## Data model
PostgreSQL objects: spot_trades, portfolio_price_snapshots, price_alerts. See [schema.sql](docs/schema.sql).

## Quick start
1. Apply docs/schema.sql to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Select your PostgreSQL credential on each Postgres node.
5. Configure Webhook Header Auth/JWT before exposing the production URL.
6. Follow [setup and test](docs/setup.md), run the negative tests, then publish.

## Example request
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

## Limitations and safety
The current workflow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, quote-asset/fee normalization and alert evaluation are not yet implemented. No private exchange API or order endpoint is used.

Read-only public market data only. Never add trade or withdrawal permissions to this portfolio tracker.

## Operations
Use the shared Error Trigger workflow, configure bounded retries, monitor execution failures, and never commit credentials or customer data.