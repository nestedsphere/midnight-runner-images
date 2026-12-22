# `mise bootstrap services status`

- **Usage:** `mise bootstrap services status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of services from `[bootstrap.services]`

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any service differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [Services](../../../bootstrap/services.md).
- [`mise bootstrap services <SUBCOMMAND>`](../services.md).
- [Global flags and argument syntax](../../index.md#global-flags).
