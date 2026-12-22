# `mise secrets`

- **Usage:** `mise secrets [-J --json] [--no-header] [SUBCOMMAND]`
- **Effect:** read-only
- **Source code:** [`src/cli/secrets/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/secrets/mod.rs)

[experimental] Inspect the project's secrets source

With no subcommand, lists secret names (same as `mise secrets ls`; the flags
below are passed to it). See [../environments/secrets/fnox.md](../environments/secrets/fnox.md)

## Flags
- **`-J --json`** — Output in JSON format
- **`--no-header`** — Do not print the table header
- **`-h --help`** — Print help

## Subcommands

- [`mise secrets ls [-J --json] [--no-header]`](secrets/ls.md)

## Related documentation

- [fnox secrets](../environments/secrets/fnox.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
