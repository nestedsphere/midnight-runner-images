# `mise bootstrap compose apply`

- **Usage:** `mise bootstrap compose apply [-n --dry-run] [-y --yes]`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Apply Docker Compose projects from `[bootstrap.compose]`

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`-h --help`** — Print help

## Related documentation

- [Docker Compose projects](../../../bootstrap/compose.md).
- [`mise bootstrap compose <SUBCOMMAND>`](../compose.md).
- [Global flags and argument syntax](../../index.md#global-flags).
