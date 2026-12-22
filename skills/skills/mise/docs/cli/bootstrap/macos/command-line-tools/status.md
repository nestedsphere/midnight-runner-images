# `mise bootstrap macos command-line-tools status`

- **Usage:** `mise bootstrap macos command-line-tools status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show whether the Xcode Command Line Tools are installed

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if the tools are not installed
- **`-h --help`** — Print help

## Related documentation

- [Xcode Command Line Tools](../../../../bootstrap/command-line-tools.md).
- [`mise bootstrap macos command-line-tools <SUBCOMMAND>`](../command-line-tools.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
