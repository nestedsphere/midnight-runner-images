# `mise bootstrap macos`

- **Usage:** `mise bootstrap macos <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage macOS preferences, LaunchAgents, LaunchDaemons, and the Xcode Command Line Tools

Preferences come from `[bootstrap.settings.macos]`, LaunchAgents and
LaunchDaemons from `[bootstrap.macos.launchd]`, and the Command Line Tools
from `[bootstrap.macos] command_line_tools`.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap macos command-line-tools <SUBCOMMAND>`](macos/command-line-tools.md)
- [`mise bootstrap macos defaults <SUBCOMMAND>`](macos/defaults.md)
- [`mise bootstrap macos launchd-agents <SUBCOMMAND>`](macos/launchd-agents.md)
- [`mise bootstrap macos launchd-daemons <SUBCOMMAND>`](macos/launchd-daemons.md)

## Related documentation

- [macOS defaults](../../bootstrap/macos-defaults.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
