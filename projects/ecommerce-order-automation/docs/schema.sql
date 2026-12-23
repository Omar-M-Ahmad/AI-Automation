CREATE TABLE inventory (
  sku TEXT PRIMARY KEY,
  available_quantity INTEGER NOT NULL CHECK (available_quantity >= 0),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE orders (
  id BIGSERIAL PRIMARY KEY,
  external_order_id TEXT NOT NULL UNIQUE,
  idempotency_key TEXT NOT NULL UNIQUE,
  customer JSONB NOT NULL DEFAULT '{}'::jsonb,
  items JSONB NOT NULL,
  total NUMERIC(14,2) NOT NULL,
  currency CHAR(3) NOT NULL,
  status TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
