# `mise backends`

- **Usage:** `mise backends [SUBCOMMAND]`
- **Aliases:** `b`, `backend`, `backend-list`
- **Effect:** read-only
- **Source code:** [`src/cli/backends/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/backends/mod.rs)

Manage backends

A backend is where mise installs a tool from: a package registry such as npm or
cargo, a release host such as GitHub, or a plugin. Each tool uses one, either
written as a prefix (`npm:prettier`) or chosen by the registry. With no
subcommand, lists the built-in backends. See
[../dev-tools/backends/index.md](../dev-tools/backends/index.md).

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise backends ls`](backends/ls.md)
- [`mise backends switch [-n --dry-run] [-g --global] [TOOL@VERSION]…`](backends/switch.md)

Deprecation:

The `mise b` alias is deprecated and will be removed in mise 2027.4.0; use
`mise backends`.

## Related documentation

- [Choosing backends](../dev-tools/backends/index.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
