# `mise shell-alias`

- **Usage:** `mise shell-alias [--no-header] [SUBCOMMAND]`
- **Effect:** read-only
- **Source code:** [`src/cli/shell_alias/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/shell_alias/mod.rs)

Manage shell aliases

Shell aliases are defined under `[shell_alias]` in mise.toml. In a shell
where mise is activated, mise sets them when you enter the directory and
removes them when you leave. With no subcommand, lists them (same as
`mise shell-alias ls`). See [../shell-aliases.md](../shell-aliases.md)

## Flags
- **`--no-header`** — Do not print the table header
- **`-h --help`** — Print help

## Subcommands

- [`mise shell-alias get <shell_alias>`](shell-alias/get.md)
- [`mise shell-alias ls [--no-header]`](shell-alias/ls.md)
- [`mise shell-alias set <shell_alias> [COMMAND]`](shell-alias/set.md)
- [`mise shell-alias unset <shell_alias>`](shell-alias/unset.md)

## Related documentation

- [Shell aliases](../shell-aliases.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
