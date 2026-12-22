# `mise bootstrap linux systemd-units apply`

- **Usage:** `mise bootstrap linux systemd-units apply [FLAGS]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Install and start the configured systemd user units

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`--force-restart`** — Skip `restart_when` checks: restart services that need it without waiting
- **`-h --help`** — Print help

## Related documentation

- [systemd user units](../../../../bootstrap/systemd.md).
- [`mise bootstrap linux systemd-units <SUBCOMMAND>`](../systemd-units.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
