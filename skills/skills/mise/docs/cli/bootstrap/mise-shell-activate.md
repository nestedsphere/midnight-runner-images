# `mise bootstrap mise-shell-activate`

- **Usage:** `mise bootstrap mise-shell-activate <SUBCOMMAND>`
- **Aliases:** `shell`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage mise shell activation from `[bootstrap.mise_shell_activate]`

Writes a managed activation block into each configured shell startup file.
It does not activate mise in the shell you run it from; open a new shell
afterward.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap mise-shell-activate apply [-n --dry-run] [-y --yes]`](mise-shell-activate/apply.md)
- [`mise bootstrap mise-shell-activate status [-J --json] [--missing]`](mise-shell-activate/status.md)

## Related documentation

- [Shell activation and login shell](../../bootstrap/shell.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
