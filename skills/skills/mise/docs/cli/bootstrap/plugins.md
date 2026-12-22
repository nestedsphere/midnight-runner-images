# `mise bootstrap plugins`

- **Usage:** `mise bootstrap plugins <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage package manager plugins declared in `[bootstrap.plugins]`

A package plugin adds a package manager, such as one for VS Code extensions,
that `[bootstrap.packages]` entries can use. `mise bootstrap` installs
plugins before packages; when you run the narrower commands, run
`plugins apply` before `packages apply`. Installing a plugin does not
install its packages.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap plugins apply [-n --dry-run]`](plugins/apply.md)
- [`mise bootstrap plugins status [--missing]`](plugins/status.md)

## Related documentation

- [Package manager plugins](../../bootstrap/packages/plugins.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
