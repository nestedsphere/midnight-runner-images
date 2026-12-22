# `mise bootstrap mise-shell-activate apply`

- **Usage:** `mise bootstrap mise-shell-activate apply [-n --dry-run] [-y --yes]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Write mise activation into the configured shell startup files

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`-h --help`** — Print help

## Related documentation

- [Shell activation and login shell](../../../bootstrap/shell.md).
- [`mise bootstrap mise-shell-activate <SUBCOMMAND>`](../mise-shell-activate.md).
- [Global flags and argument syntax](../../index.md#global-flags).
