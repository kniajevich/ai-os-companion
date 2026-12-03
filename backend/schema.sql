-- D1 SQLite Schema for AI OS Companion (v18)

CREATE TABLE IF NOT EXISTS pet_profile (
  profile_id TEXT PRIMARY KEY,
  name TEXT NOT NULL DEFAULT 'Спарки',
  stage TEXT NOT NULL DEFAULT 'egg',
  xp INTEGER NOT NULL DEFAULT 0,
  mood TEXT NOT NULL DEFAULT 'normal',
  skin TEXT NOT NULL DEFAULT 'robot',
  ui_theme TEXT NOT NULL DEFAULT 'cyber',
  traits_json TEXT NOT NULL DEFAULT '{}',
  state_rev INTEGER NOT NULL DEFAULT 1,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS memory_facts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  profile_id TEXT NOT NULL DEFAULT 'default',
  category TEXT NOT NULL DEFAULT 'user',
  fact_text TEXT NOT NULL,
  weight INTEGER NOT NULL DEFAULT 5,
  created_at INTEGER NOT NULL DEFAULT (unixepoch()),
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_facts_lookup ON memory_facts(profile_id, weight DESC, updated_at DESC);

CREATE TABLE IF NOT EXISTS installed_skills (
  id TEXT PRIMARY KEY,
  profile_id TEXT NOT NULL DEFAULT 'default',
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  repo TEXT NOT NULL DEFAULT '',
  path TEXT NOT NULL DEFAULT '',
  code TEXT NOT NULL,
  sample_input TEXT NOT NULL DEFAULT '{}',
  enabled INTEGER NOT NULL DEFAULT 1,
  test_status TEXT NOT NULL DEFAULT 'passed',
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_skills_lookup ON installed_skills(profile_id, enabled, created_at DESC);

CREATE TABLE IF NOT EXISTS episode_summaries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  profile_id TEXT NOT NULL DEFAULT 'default',
  day_key TEXT NOT NULL,
  summary_text TEXT NOT NULL,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_summaries_lookup ON episode_summaries(profile_id, id DESC);

CREATE TABLE IF NOT EXISTS chat_messages (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  profile_id TEXT NOT NULL DEFAULT 'default',
  role TEXT NOT NULL,
  provider TEXT NOT NULL DEFAULT 'system',
  model TEXT NOT NULL DEFAULT 'none',
  mood TEXT NOT NULL DEFAULT 'normal',
  content TEXT NOT NULL,
  summarized INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_chat_recent ON chat_messages(profile_id, summarized, id DESC);

CREATE TABLE IF NOT EXISTS lessons_learned (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  profile_id TEXT NOT NULL DEFAULT 'default',
  mistake_note TEXT NOT NULL,
  rule_text TEXT NOT NULL,
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_lessons_lookup ON lessons_learned(profile_id, id DESC);

CREATE TABLE IF NOT EXISTS model_catalog (
  provider TEXT PRIMARY KEY,
  fast_model TEXT NOT NULL,
  smart_model TEXT NOT NULL,
  extra_model TEXT NOT NULL DEFAULT '',
  reason TEXT NOT NULL DEFAULT '',
  models_json TEXT NOT NULL DEFAULT '[]',
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS vault_config (
  cfg_key TEXT PRIMARY KEY,
  cfg_val TEXT NOT NULL,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS mesh_devices (
  id TEXT PRIMARY KEY,
  profile_id TEXT NOT NULL DEFAULT 'default',
  name TEXT NOT NULL,
  kind TEXT NOT NULL,
  pet_skin TEXT NOT NULL,
  addr TEXT NOT NULL DEFAULT '',
  is_leader INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE IF NOT EXISTS memory_episodes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  profile_id TEXT NOT NULL DEFAULT 'default',
  category TEXT NOT NULL DEFAULT 'dialogue',
  summary TEXT NOT NULL,
  tags TEXT NOT NULL DEFAULT '[]',
  weight INTEGER NOT NULL DEFAULT 5,
  source_context TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL DEFAULT (unixepoch())
);
CREATE INDEX IF NOT EXISTS idx_episodes_lookup ON memory_episodes(profile_id, weight DESC, created_at DESC);

CREATE TABLE IF NOT EXISTS neuron_ledger (
  day_key TEXT PRIMARY KEY,
  consumed_neurons REAL NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

INSERT OR IGNORE INTO pet_profile (profile_id, name, stage, xp, mood, skin, ui_theme)
VALUES ('default', 'Спарки', 'egg', 0, 'normal', 'robot', 'cyber');
