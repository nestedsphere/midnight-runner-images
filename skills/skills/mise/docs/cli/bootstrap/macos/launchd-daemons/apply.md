# `mise bootstrap macos launchd-daemons apply`

- **Usage:** `mise bootstrap macos launchd-daemons apply [FLAGS]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Install and load LaunchDaemons from `[bootstrap.macos.launchd.daemons]`

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`--force-restart`** — Skip `restart_when` checks: restart services that need it without waiting
- **`-h --help`** — Print help

## Related documentation

- [macOS defaults](../../../../bootstrap/macos-defaults.md).
- [`mise bootstrap macos launchd-daemons <SUBCOMMAND>`](../launchd-daemons.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
