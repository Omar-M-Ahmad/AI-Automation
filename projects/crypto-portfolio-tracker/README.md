# Crypto Portfolio Tracker & Alert System

## Business problem
Spot traders need an auditable trade ledger and current market snapshots without granting automation permission to trade.

## Implemented n8n workflow
Manual trade webhook → validation → idempotent PostgreSQL ledger insert → Binance public ticker → persisted market snapshot → response

## Data model
PostgreSQL objects: spot_trades, portfolio_price_snapshots, price_alerts. Apply docs/schema.sql before importing/running.

## Quick start
1. Apply the SQL schema to a dedicated PostgreSQL database.
2. Import workflow.json into n8n.
3. Bind the Postgres credential to every Postgres node.
5. Configure Webhook Header Auth or JWT before exposing the production URL.
6. Follow docs/setup.md, run positive and negative tests, then publish.

## Example input
{
  "tradeId": "trade-001",
  "symbol": "BTCUSDT",
  "side": "BUY",
  "quantity": 0.01,
  "price": 95000,
  "fee": 0.1
}

## Limitations
The current flow stores manual trade events and ticker snapshots. Weighted average cost, realized/unrealized P&L, fee/quote-asset normalization and alert evaluation are not implemented. No private exchange API or order endpoint is used.

## Safety
Read-only public market data only. Never add trade or withdrawal permissions.

## Operations
Use the shared Error Trigger workflow, bounded retries, parameterized SQL, least-privilege credentials and execution monitoring. Never commit secrets or personal records.