# `mise bootstrap repos status`

- **Usage:** `mise bootstrap repos status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of Git repositories from `[bootstrap.repos]`

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any repository differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [Git repositories](../../../bootstrap/repos.md).
- [`mise bootstrap repos <SUBCOMMAND>`](../repos.md).
- [Global flags and argument syntax](../../index.md#global-flags).
