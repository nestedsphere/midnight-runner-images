# `mise bootstrap user status`

- **Usage:** `mise bootstrap user status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show whether your login shell matches `[bootstrap.user]`

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if your login shell differs from the config
- **`-h --help`** — Print help

## Related documentation

- [Login shell](../../../bootstrap/shell.md#set-your-login-shell).
- [`mise bootstrap user <SUBCOMMAND>`](../user.md).
- [Global flags and argument syntax](../../index.md#global-flags).
