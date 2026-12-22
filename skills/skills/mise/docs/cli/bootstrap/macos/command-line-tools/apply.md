# `mise bootstrap macos command-line-tools apply`

- **Usage:** `mise bootstrap macos command-line-tools apply [-n --dry-run]`
- **Effect:** modifies state
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Install the Xcode Command Line Tools if they are missing

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-h --help`** — Print help

## Examples

Say whether the tools would be installed

```
mise bootstrap macos command-line-tools apply --dry-run
```

```
mise bootstrap macos command-line-tools apply
```

## Related documentation

- [Xcode Command Line Tools](../../../../bootstrap/command-line-tools.md).
- [`mise bootstrap macos command-line-tools <SUBCOMMAND>`](../command-line-tools.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
