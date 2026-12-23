CREATE TABLE monitor_checks (
  id BIGSERIAL PRIMARY KEY,
  monitor_id TEXT NOT NULL,
  url TEXT NOT NULL,
  checked_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  status_code INTEGER,
  latency_ms INTEGER,
  is_up BOOLEAN NOT NULL,
  error TEXT
);
CREATE INDEX monitor_checks_recent_idx ON monitor_checks (monitor_id, checked_at DESC);
CREATE TABLE monitor_incidents (
  id BIGSERIAL PRIMARY KEY,
  monitor_id TEXT NOT NULL,
  opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  recovered_at TIMESTAMPTZ,
  last_error TEXT
);
