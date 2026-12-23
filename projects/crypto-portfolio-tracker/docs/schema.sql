CREATE TABLE spot_trades (
  id BIGSERIAL PRIMARY KEY,
  external_trade_id TEXT NOT NULL UNIQUE,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL CHECK (side IN ('BUY','SELL')),
  quantity NUMERIC(28,12) NOT NULL CHECK (quantity > 0),
  price NUMERIC(28,12) NOT NULL CHECK (price > 0),
  fee NUMERIC(28,12) NOT NULL DEFAULT 0,
  executed_at TIMESTAMPTZ NOT NULL
);
CREATE INDEX spot_trades_symbol_time_idx ON spot_trades (symbol, executed_at);
CREATE TABLE price_alerts (
  id BIGSERIAL PRIMARY KEY,
  symbol TEXT NOT NULL,
  condition TEXT NOT NULL CHECK (condition IN ('above','below')),
  target_price NUMERIC(28,12) NOT NULL CHECK (target_price > 0),
  enabled BOOLEAN NOT NULL DEFAULT TRUE
);
