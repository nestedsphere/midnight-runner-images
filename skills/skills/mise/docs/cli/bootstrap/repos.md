# `mise bootstrap repos`

- **Usage:** `mise bootstrap repos <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage Git repositories from `[bootstrap.repos]`

A repository with uncommitted changes, a different origin, or something
other than a Git checkout at its path stops `apply` and `update` before
anything changes. Pass `--skip-dirty` to skip repositories with uncommitted
changes and continue with the rest.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap repos apply [FLAGS]`](repos/apply.md)
- [`mise bootstrap repos exec [-c --continue-on-error] [-n --dry-run] [PATH]… <-- COMMAND>…`](repos/exec.md)
- [`mise bootstrap repos status [-J --json] [--missing]`](repos/status.md)
- [`mise bootstrap repos update [FLAGS] [PATH]…`](repos/update.md)

## Related documentation

- [Git repositories](../../bootstrap/repos.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
