# `mise bootstrap firewall`

- **Usage:** `mise bootstrap firewall <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage the host firewall from `[bootstrap.linux.firewall]` or `[bootstrap.macos.firewall]`

On Linux it works with nftables, firewalld, or UFW, and keeps mise's rules
separate from other host rules. On macOS it drives the Application Firewall
with `socketfilterfw`. Over SSH, mise refuses a policy that would block the
current connection unless the config sets `allow_lockout = true`. Check
`apply --dry-run` before applying a policy to a remote machine.

## Flags
- **`-h --help`** — Print help

## Examples

Show the firewall's state

```
mise bootstrap firewall status
```

Show the policy and rules that would change

```
mise bootstrap firewall apply --dry-run
```

## Subcommands

- [`mise bootstrap firewall apply [-n --dry-run] [-y --yes]`](firewall/apply.md)
- [`mise bootstrap firewall status [-J --json] [--missing]`](firewall/status.md)

## Related documentation

- [Host firewall](../../bootstrap/firewall.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
