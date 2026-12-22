# `mise bootstrap ssh apply`

- **Usage:** `mise bootstrap ssh apply [FLAGS]`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Write the configured authorized keys and ~/.ssh/config Host entries

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`--force`** — Apply an exact authorized_keys entry even when it could lock you out
- **`-h --help`** — Print help

## Related documentation

- [Bootstrap workflow](../../../bootstrap.md).
- [`mise bootstrap ssh <SUBCOMMAND>`](../ssh.md).
- [Global flags and argument syntax](../../index.md#global-flags).
