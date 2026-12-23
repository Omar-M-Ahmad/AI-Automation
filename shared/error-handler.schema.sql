CREATE TABLE IF NOT EXISTS automation_errors(id BIGSERIAL PRIMARY KEY,workflow_name TEXT NOT NULL,execution_id TEXT,failed_node TEXT,error_message TEXT NOT NULL,occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),created_at TIMESTAMPTZ NOT NULL DEFAULT NOW());
CREATE INDEX IF NOT EXISTS automation_errors_created_idx ON automation_errors(created_at DESC);
