# `mise bootstrap settings`

- **Usage:** `mise bootstrap settings <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

[experimental] Apply `[bootstrap.settings]` through bootstrap settings plugins

A bootstrap settings plugin reads and writes the settings of one program or
desktop, such as a Linux distro's appearance settings. mise compares the
values in `[bootstrap.settings.<plugin>]` with the values the plugin reports
and asks it to write only the ones that differ.
See [../../bootstrap/settings-plugins.md](../../bootstrap/settings-plugins.md)

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap settings apply [-n --dry-run] [PLUGIN]…`](settings/apply.md)
- [`mise bootstrap settings status [--missing] [-J --json] [PLUGIN]…`](settings/status.md)

## Related documentation

- [Bootstrap settings plugins](../../bootstrap/settings-plugins.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
