# `mise bootstrap ssh status`

- **Usage:** `mise bootstrap ssh status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of the configured authorized keys and ~/.ssh/config Host entries

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any entry differs from the config (all are still listed)
- **`-h --help`** — Print help

## Related documentation

- [Bootstrap workflow](../../../bootstrap.md).
- [`mise bootstrap ssh <SUBCOMMAND>`](../ssh.md).
- [Global flags and argument syntax](../../index.md#global-flags).
