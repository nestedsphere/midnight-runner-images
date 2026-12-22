# `mise bootstrap firewall status`

- **Usage:** `mise bootstrap firewall status [-J --json] [--missing]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of the firewall from `[bootstrap.linux.firewall]` or `[bootstrap.macos.firewall]`

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if the firewall differs from the config
- **`-h --help`** — Print help

## Related documentation

- [Host firewall](../../../bootstrap/firewall.md).
- [`mise bootstrap firewall <SUBCOMMAND>`](../firewall.md).
- [Global flags and argument syntax](../../index.md#global-flags).
