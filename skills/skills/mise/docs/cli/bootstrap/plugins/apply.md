# `mise bootstrap plugins apply`

- **Usage:** `mise bootstrap plugins apply [-n --dry-run]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Install package manager plugins declared in `[bootstrap.plugins]`

It does not ask for confirmation.

## Flags
- **`-n --dry-run`** — Show which plugins would be installed without installing them
- **`-h --help`** — Print help

## Related documentation

- [Package manager plugins](../../../bootstrap/packages/plugins.md).
- [`mise bootstrap plugins <SUBCOMMAND>`](../plugins.md).
- [Global flags and argument syntax](../../index.md#global-flags).
