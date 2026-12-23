CREATE TABLE support_conversations (
  id BIGSERIAL PRIMARY KEY,
  conversation_id TEXT NOT NULL,
  customer_id TEXT,
  message TEXT NOT NULL,
  category TEXT NOT NULL,
  priority TEXT NOT NULL CHECK (priority IN ('low','normal','high')),
  requires_human BOOLEAN NOT NULL DEFAULT FALSE,
  status TEXT NOT NULL DEFAULT 'open',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX support_conversations_lookup_idx ON support_conversations (conversation_id, created_at DESC);
