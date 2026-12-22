# `mise bootstrap repos apply`

- **Usage:** `mise bootstrap repos apply [FLAGS]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Clone missing Git repositories and check out configured refs

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`--skip-dirty`** — Skip repositories with local changes instead of failing
- **`-h --help`** — Print help

## Related documentation

- [Git repositories](../../../bootstrap/repos.md).
- [`mise bootstrap repos <SUBCOMMAND>`](../repos.md).
- [Global flags and argument syntax](../../index.md#global-flags).
