CREATE TABLE candidates (
  id BIGSERIAL PRIMARY KEY,
  external_candidate_id TEXT NOT NULL UNIQUE,
  role_id TEXT NOT NULL,
  candidate_name TEXT,
  cv_text TEXT NOT NULL,
  matched_skills JSONB NOT NULL DEFAULT '[]'::jsonb,
  missing_skills JSONB NOT NULL DEFAULT '[]'::jsonb,
  skill_match_percent INTEGER,
  status TEXT NOT NULL DEFAULT 'human_review_required',
  consent_recorded BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
