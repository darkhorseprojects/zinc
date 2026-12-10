PRAGMA journal_mode = WAL;
PRAGMA synchronous = FULL;
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS event (
    id       INTEGER PRIMARY KEY,
    previous INTEGER REFERENCES event(id),
    parent   INTEGER REFERENCES event(id),
    branch   INTEGER REFERENCES event(id),
    memory   INTEGER REFERENCES event(id),
    kind     TEXT NOT NULL,
    key      TEXT,
    data     TEXT NOT NULL CHECK(json_valid(data))
) STRICT;

CREATE TABLE IF NOT EXISTS pending (
    id      INTEGER PRIMARY KEY REFERENCES event(id),
    started INTEGER
) STRICT;

CREATE TABLE IF NOT EXISTS world (
    name       TEXT PRIMARY KEY,
    generation INTEGER NOT NULL,
    image      BLOB NOT NULL
) WITHOUT ROWID, STRICT;

CREATE TABLE IF NOT EXISTS cache (
    key   TEXT PRIMARY KEY,
    value BLOB NOT NULL
) WITHOUT ROWID, STRICT;

CREATE INDEX IF NOT EXISTS branch_events ON event(branch, id);
CREATE INDEX IF NOT EXISTS owned_events  ON event(parent, id);

CREATE UNIQUE INDEX IF NOT EXISTS terminal_receipt
    ON event(parent) WHERE kind = 'receipt';

CREATE UNIQUE INDEX IF NOT EXISTS stable_identity
    ON event(kind, key)
    WHERE key IS NOT NULL AND kind IN ('branch', 'evidence', 'inquiry');

CREATE UNIQUE INDEX IF NOT EXISTS attempt_identity
    ON event(parent, kind, key)
    WHERE key IS NOT NULL AND kind IN ('model', 'script', 'effect');
