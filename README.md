# Zinc

Zinc is a durable, transactional agent runtime implementing the [Portable Agents](https://github.com/darkhorseprojects/portable-agents) wire specification over stdio.

## Architecture

- **Transactional SQLite Store (`src/schema.sql`)**: Append-only event log (`identity`, `branch`, `evidence`, `inquiry`, `model`, `script`, `effect`, `receipt`, `summary`) with `pending` queue, WAL mode + `busy_timeout`, compare-and-swap world snapshots, and crash recovery on startup.
- **Persistent Sandboxed Worlds**: Sandboxed execution environments serialized as pure bytes (`view` / `restore`) with compare-and-swap generation guards, native recursive `self` / `self-result` / `self-cancel` / `world-rewind` hooks, and direct binding of host-granted PA `imports`.
- **Single-Schema Policy**: Pure JSON Schema describing invocation configuration (`authority`, `conversation`, `world`, `rounds`, `context-percent`, `publish`, model/thinking overrides, and memory/path controls).
- **Live Streaming & Formatting**: Streams `reasoning` (`>` blockquotes), `tool-call` / `tool-result` / `diagnostic` (fenced code blocks), and `response` (raw Markdown) live as standard `text/markdown` (`disposition: "inline"`) chunks keyed by `item: "<store-id>:<event-id>"`, filtered by `publish`. Includes regular Markdown metadata footer chunks (`-# #<start> → #<result> · <status>`) once per tool call, once per tool result, and once at inquiry completion. Terminal diagnostics on root inquiries settle via `end.error`.
- **Provider Adapter**: Supports OpenAI-compatible Chat Completions and Responses APIs configured via `./private/config.json` or environment variables (`ZINC_MODEL_URL`, `ZINC_MODEL_API`, `ZINC_MODEL_NAME`, `ZINC_API_KEY`).

## CLI Usage

Human-readable output is the default; pass `--json` on any flag or command for machine-readable JSON:

```bash
# Enter the live Portable Agents stdio loop
zinc

# Usage and command list
zinc --help

# Print main invocation configuration schema (pure JSON Schema with --json)
zinc --schema [--json]

# List available one-shot commands
zinc --commands [--json]

# Run one-shot commands (safely shares ./private/zinc.db via SQLite WAL)
zinc models [--json]
zinc world --code "<expr>" [--world default] [--json]
zinc world-view [--world default] [--json]
zinc world-reset [--world default] [--json]
zinc inspect --id 1 [--json]
zinc queue [--json]
zinc memory [--authority default] [--conversation default] [--json]
zinc memory-summarize --text "<summary>" [--mode replace|append] [--json]
zinc resume [--world default] [--json]
```

Common runtime flags: `--db <path>` (default `./private/zinc.db`), `--config <path>` (default `./private/config.json`), `--sql-schema <path>` (default `./src/schema.sql`).
