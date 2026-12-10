# Zinc (Pure Elu)

Transactional agent state machine over native in-process SQLite (`elu-sqlite`: `event`, `pending`, `world`, `cache`) with sandboxed Elu worlds (`spawn`/`step`/`view`/`restore` via `ELUG` v1), canonical ancestry-range memory with SIMD duplex episodic recall, and Portable Agents NDJSON stdio transport.

## Run

Dependencies (`:sqlite` and `:pa`) are pinned by git commit hash in `pkg.elu` and fetched/built automatically by Elu (no manual sibling checkouts or `--ext` flags required):

```bash
elu fetch
elu run --db ./zinc.db
```

For local development against uncommitted sibling checkouts, point `:sqlite` / `:pa` to `:path "../elu-sqlite"` / `:path "../portable-agents"` in `pkg.elu` (or via `elu add sqlite ../elu-sqlite`).
