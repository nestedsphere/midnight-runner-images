# `mise bootstrap firewall apply`

- **Usage:** `mise bootstrap firewall apply [-n --dry-run] [-y --yes]`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Apply the firewall from `[bootstrap.linux.firewall]` or `[bootstrap.macos.firewall]`

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`-h --help`** — Print help

## Related documentation

- [Host firewall](../../../bootstrap/firewall.md).
- [`mise bootstrap firewall <SUBCOMMAND>`](../firewall.md).
- [Global flags and argument syntax](../../index.md#global-flags).
