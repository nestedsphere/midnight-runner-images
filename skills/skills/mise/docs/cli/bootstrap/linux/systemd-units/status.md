# `mise bootstrap linux systemd-units status`

- **Usage:** `mise bootstrap linux systemd-units status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of the configured systemd user units

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any unit differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [systemd user units](../../../../bootstrap/systemd.md).
- [`mise bootstrap linux systemd-units <SUBCOMMAND>`](../systemd-units.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
