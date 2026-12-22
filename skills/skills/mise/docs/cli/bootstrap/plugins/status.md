# `mise bootstrap plugins status`

- **Usage:** `mise bootstrap plugins status [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show whether declared package manager plugins are installed

## Flags
- **`--missing`** — Exit with status 1 if a declared plugin is not installed
- **`-h --help`** — Print help

## Related documentation

- [Package manager plugins](../../../bootstrap/packages/plugins.md).
- [`mise bootstrap plugins <SUBCOMMAND>`](../plugins.md).
- [Global flags and argument syntax](../../index.md#global-flags).
