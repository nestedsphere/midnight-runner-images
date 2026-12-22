# `mise bootstrap accounts`

- **Usage:** `mise bootstrap accounts <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage Linux and macOS users and groups

Creates, updates, or removes the local accounts declared in
`[bootstrap.users]` and `[bootstrap.groups]` on Linux and macOS. Run `status` or
`apply --dry-run` before changing user IDs, group memberships, or account
state.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap accounts apply [-n --dry-run] [-y --yes]`](accounts/apply.md)
- [`mise bootstrap accounts status [-J --json] [--missing]`](accounts/status.md)

## Related documentation

- [Linux users and groups](../../bootstrap/accounts.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
