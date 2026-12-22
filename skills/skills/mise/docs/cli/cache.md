# `mise cache`

- **Usage:** `mise cache [SUBCOMMAND]`
- **Effect:** read-only
- **Source code:** [`src/cli/cache/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/cache/mod.rs)

Manage the mise cache

The cache holds data mise can fetch or rebuild again, such as version lists and
release metadata. With no subcommand, prints the cache directory, like
`mise cache path`. See [../cache-behavior.md](../cache-behavior.md).

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise cache clear [--task <TASK>] [TOOL]…`](cache/clear.md)
- [`mise cache path`](cache/path.md)
- [`mise cache prune [-v --verbose] [--dry-run] [TOOL]…`](cache/prune.md)
- [`mise cache task [-J --json] <TASK>`](cache/task.md)

## Related documentation

- [Cache behavior](../cache-behavior.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
