# `mise bootstrap macos launchd-daemons`

- **Usage:** `mise bootstrap macos launchd-daemons <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage macOS LaunchDaemons from `[bootstrap.macos.launchd.daemons]`

Writes each daemon to /Library/LaunchDaemons/dev.mise.&lt;name>.plist, owned
by root:wheel with mode 0644, and loads it into the system domain, so it
runs at boot without anyone logged in. Writing the plist and running
`launchctl` need root, so mise asks for sudo, but only when a daemon has to
change. A loaded daemon whose plist matches is left alone.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap macos launchd-daemons apply [FLAGS]`](launchd-daemons/apply.md)
- [`mise bootstrap macos launchd-daemons status [-J --json] [--missing]`](launchd-daemons/status.md)

## Related documentation

- [macOS defaults](../../../bootstrap/macos-defaults.md).
- [`mise bootstrap macos <SUBCOMMAND>`](../macos.md).
- [Global flags and argument syntax](../../index.md#global-flags).
