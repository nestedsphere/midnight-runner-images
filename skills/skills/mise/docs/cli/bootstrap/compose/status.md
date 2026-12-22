# `mise bootstrap compose status`

- **Usage:** `mise bootstrap compose status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of Docker Compose projects from `[bootstrap.compose]`

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any Compose project differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [Docker Compose projects](../../../bootstrap/compose.md).
- [`mise bootstrap compose <SUBCOMMAND>`](../compose.md).
- [Global flags and argument syntax](../../index.md#global-flags).
