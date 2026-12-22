# `mise bootstrap user`

- **Usage:** `mise bootstrap user <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage your login shell from `[bootstrap.user]`

Run it as the user whose shell should change. The new shell applies to
future logins, not to the shell running this command.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap user apply [-n --dry-run] [-y --yes]`](user/apply.md)
- [`mise bootstrap user status [-J --json] [--missing]`](user/status.md)

## Related documentation

- [Login shell](../../bootstrap/shell.md#set-your-login-shell).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
