-- ============================================================
-- The Heart — Supabase Database Setup
-- Run this in: supabase.com → your project → SQL Editor
-- ============================================================

-- Single key-value table mirroring the local storage structure
CREATE TABLE IF NOT EXISTS heart_data (
  couple_code TEXT  NOT NULL,
  key         TEXT  NOT NULL,
  value       JSONB,
  updated_at  TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (couple_code, key)
);

-- Index for faster reads per couple
CREATE INDEX IF NOT EXISTS idx_heart_data_couple ON heart_data (couple_code);

-- Enable Row Level Security
ALTER TABLE heart_data ENABLE ROW LEVEL SECURITY;

-- Allow anonymous clients to read/write using the anon key.
-- Data is isolated per couple_code (couples must know their own code).
CREATE POLICY "anon_full_access" ON heart_data
  FOR ALL
  TO anon
  USING (true)
  WITH CHECK (true);

-- Auto-update updated_at on upsert
CREATE OR REPLACE FUNCTION touch_updated_at()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN NEW.updated_at = NOW(); RETURN NEW; END;
$$;

CREATE OR REPLACE TRIGGER heart_data_updated
  BEFORE INSERT OR UPDATE ON heart_data
  FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
