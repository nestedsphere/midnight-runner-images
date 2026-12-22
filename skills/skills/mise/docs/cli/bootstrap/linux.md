# `mise bootstrap linux`

- **Usage:** `mise bootstrap linux <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage systemd user units from `[bootstrap.linux.systemd.units]`

The host firewall in `[bootstrap.linux.firewall]` is managed by
`mise bootstrap firewall`.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap linux systemd-units <SUBCOMMAND>`](linux/systemd-units.md)

## Related documentation

- [systemd user units](../../bootstrap/systemd.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
