# Zinc (Pure Elu)

Transactional agent state machine over native in-process SQLite (`elu-sqlite`: `event`, `pending`, `world`, `cache`) with sandboxed Elu worlds (`spawn`/`step`/`view`/`restore` via `ELUG` v1), canonical ancestry-range memory with SIMD duplex episodic recall, and Portable Agents NDJSON stdio transport.

## Run

Clone the dependencies alongside `zinc/` and use `git checkout --detach <commit>` in each dependency:

| Repository | Commit |
| --- | --- |
| [elu](https://github.com/darkhorseprojects/elu) | `6604461fd6e7021e3434135ac6cea89c469ae127` |
| [elu-sqlite](https://github.com/darkhorseprojects/elu-sqlite) | `0b2e54e784f9c78e701cc9d370dabdd15a01f1d9` |
| [portable-agents](https://github.com/darkhorseprojects/portable-agents) | `7ba9b4ca978bac75bd43bb363739991e9f643a55` |

Build Elu and the SQLite extension using their respective READMEs, then run this from `zinc/` on Linux:

```bash
../elu/zig-out/bin/elu --ext ../elu-sqlite/zig-out/lib/libelu_sqlite.so src/main.elu --db ./zinc.db
```
