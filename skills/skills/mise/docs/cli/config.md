# `mise config`

- **Usage:** `mise config [FLAGS] [SUBCOMMAND]`
- **Aliases:** `cfg`, `toml`
- **Effect:** read-only
- **Source code:** [`src/cli/config/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/config/mod.rs)

Manage config files

With no subcommand, lists the config files mise loads, from lowest to highest precedence, like `mise config ls`; the flags below apply to that listing.

## Flags
- **`--truncate`** — Truncate long terminal output to fit the available width

  **Default:** `true`
- **`-J --json`** — Output in JSON format
- **`--no-header`** — Do not print the table header
- **`--tracked-configs`** — List every config file mise has loaded, in any project

  mise remembers the config files it loads so `mise prune` keeps the versions
  they use.
- **`-h --help`** — Print help

## Subcommands

- [`mise config explain [FLAGS] [KEY]`](config/explain.md)
- [`mise config get [FLAGS] [KEY]`](config/get.md)
- [`mise config ls [FLAGS]`](config/ls.md)
- [`mise config set [FLAGS] <KEY> [VALUE]`](config/set.md)

## Related documentation

- [Configuration](../configuration.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
