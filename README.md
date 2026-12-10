# Zinc

Zinc is a local-first, transactional agent state machine built on embedded SQLite. It combines durable event and queue persistence, isolated snapshottable execution worlds, and canonical ancestry-range memory with episodic recall behind a [Portable Agents](https://github.com/darkhorseprojects/portable-agents) NDJSON stdio interface.

## Core Design

- **Transactional state**: Every admitted turn, pending queue entry, world snapshot, and cache record is stored in a single local SQLite database (`event`, `pending`, `world`, `cache`)—defaulting to `./private/zinc.db` inside the agent directory.
- **Isolated execution worlds**: Stateful, sandboxed execution environments that can be evaluated, inspected (`world-view`), checkpointed, and reset (`world-reset`) without leaking state to the host.
- **Ancestry-range memory**: Canonical conversation history with range-based summarization and vector episodic recall (`memory`, `memory-summarize`).
- **Transport-agnostic**: Zinc speaks only Portable Agents (`call`, `chunk`, `end`) over stdin/stdout, so any PA-compatible host, CLI, or connector can drive it.

## Installation & Layout

Install Zinc in its own agent directory—`~/.agents/zinc` on Linux, macOS, and WSL, or `%USERPROFILE%\.agents\zinc` on Windows:

```bash
git clone https://github.com/darkhorseprojects/zinc.git ~/.agents/zinc
```

Private instance state stays self-contained inside `./private/` (gitignored):
- **Database**: `./private/zinc.db` (override with `--db <path>`)
- **Model config**: `./private/config.json` (override with `--config <path>`)

## Model Configuration

Configure a model provider in `./private/config.json` or via environment variables (`ZINC_MODEL_URL`, `ZINC_MODEL_API`, `ZINC_MODEL_NAME`, `ZINC_API_KEY`):

```json
{
  "url": "https://api.openai.com/v1/responses",
  "api": "responses",
  "model": "gpt-4.1-mini",
  "key_env": "OPENAI_API_KEY"
}
```

Set `"api": "chat"` for OpenAI-compatible `/v1/chat/completions` endpoints (local or remote).

## Operations

Zinc serves PA `call` frames dispatched by `value.op`:

| Operation | Purpose |
| --- | --- |
| `describe` | Return agent capabilities, schema, and active status |
| `admit` / `submit` | Durably enqueue and run a new turn |
| `resume` | Continue processing pending work |
| `read` | Read recorded events and conversation history |
| `queue` | Inspect pending queue items |
| `models` | Inspect active model configuration |
| `world` / `world/eval` | Evaluate an expression in the isolated world |
| `world-view` | Inspect current world state |
| `world-reset` | Reset the world back to a clean state |
| `inspect` | Inspect internal store and runtime diagnostics |
| `memory` | Query episodic and ancestry-range memory |
| `memory-summarize` | Summarize an ancestry range into canonical memory |
