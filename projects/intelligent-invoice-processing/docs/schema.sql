CREATE TABLE invoices (
  id BIGSERIAL PRIMARY KEY,
  vendor TEXT NOT NULL,
  invoice_number TEXT NOT NULL,
  invoice_date DATE NOT NULL,
  currency CHAR(3) NOT NULL,
  subtotal NUMERIC(14,2),
  tax NUMERIC(14,2),
  total NUMERIC(14,2) NOT NULL CHECK (total >= 0),
  duplicate_key TEXT NOT NULL UNIQUE,
  status TEXT NOT NULL DEFAULT 'pending_review',
  flags JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
