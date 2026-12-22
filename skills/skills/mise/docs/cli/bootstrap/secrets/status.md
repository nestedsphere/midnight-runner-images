# `mise bootstrap secrets status`

- **Usage:** `mise bootstrap secrets status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show whether declared bootstrap secret inputs are available

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if a declared secret input is unset, empty, or not valid Unicode
- **`-h --help`** — Print help

## Related documentation

- [Secret inputs](../../../bootstrap/secrets.md).
- [`mise bootstrap secrets <SUBCOMMAND>`](../secrets.md).
- [Global flags and argument syntax](../../index.md#global-flags).
