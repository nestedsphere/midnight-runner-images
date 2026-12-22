# `mise bootstrap packages`

- **Usage:** `mise bootstrap packages <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage packages from `[bootstrap.packages]`

Declare packages as `"manager:package" = "version"`. `apply` installs what
is missing and removes what is declared absent, `use` adds an entry and
installs it, and `upgrade` updates configured packages that are installed.
`prune` uninstalls Homebrew formulae, casks, or package plugin packages that
no config declares. `import` records installed Homebrew formulae, and
`status` shows what differs from the config. See
[../../bootstrap/packages/index.md](../../bootstrap/packages/index.md) for each package manager.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap packages apply [FLAGS] [PACKAGE]…`](packages/apply.md)
- [`mise bootstrap packages brew <SUBCOMMAND>`](packages/brew.md)
- [`mise bootstrap packages export <--format <FORMAT>>`](packages/export.md)
- [`mise bootstrap packages import [FLAGS]`](packages/import.md)
- [`mise bootstrap packages prune [FLAGS]`](packages/prune.md)
- [`mise bootstrap packages status [-J --json] [--missing]`](packages/status.md)
- [`mise bootstrap packages upgrade [FLAGS] [PACKAGE]…`](packages/upgrade.md)
- [`mise bootstrap packages use [FLAGS] <PACKAGE>…`](packages/use.md)
- [`mise bootstrap packages where <PACKAGE>`](packages/where.md)

## Related documentation

- [Bootstrap packages](../../bootstrap/packages/index.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
