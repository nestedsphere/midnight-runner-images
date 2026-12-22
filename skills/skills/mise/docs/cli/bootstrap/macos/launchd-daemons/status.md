# `mise bootstrap macos launchd-daemons status`

- **Usage:** `mise bootstrap macos launchd-daemons status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of the configured LaunchDaemons

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any LaunchDaemon differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [macOS defaults](../../../../bootstrap/macos-defaults.md).
- [`mise bootstrap macos launchd-daemons <SUBCOMMAND>`](../launchd-daemons.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
