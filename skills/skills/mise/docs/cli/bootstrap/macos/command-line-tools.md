# `mise bootstrap macos command-line-tools`

- **Usage:** `mise bootstrap macos command-line-tools <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Install the Xcode Command Line Tools without the GUI dialog

With `command_line_tools = true` in `[bootstrap.macos]`, `mise bootstrap`
installs the tools before system packages when they are missing. These
commands check or install them on their own, whatever the config says.

The tools count as installed when `xcode-select -p` succeeds and
/Library/Developer/CommandLineTools/usr/bin/git exists. mise installs them
with `softwareupdate`, as root, so it works over SSH where
`xcode-select --install` would open a dialog nobody can click.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap macos command-line-tools apply [-n --dry-run]`](command-line-tools/apply.md)
- [`mise bootstrap macos command-line-tools status [-J --json] [--missing]`](command-line-tools/status.md)

## Related documentation

- [Xcode Command Line Tools](../../../bootstrap/command-line-tools.md).
- [`mise bootstrap macos <SUBCOMMAND>`](../macos.md).
- [Global flags and argument syntax](../../index.md#global-flags).
