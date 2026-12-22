# `mise bootstrap user apply`

- **Usage:** `mise bootstrap user apply [-n --dry-run] [-y --yes]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Set your login shell from `[bootstrap.user]`

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`-h --help`** — Print help

## Related documentation

- [Login shell](../../../bootstrap/shell.md#set-your-login-shell).
- [`mise bootstrap user <SUBCOMMAND>`](../user.md).
- [Global flags and argument syntax](../../index.md#global-flags).
