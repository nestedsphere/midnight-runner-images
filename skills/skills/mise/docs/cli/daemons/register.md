# `mise daemons register`

- **Usage:** `mise daemons register`
- **Effect:** modifies state
- **Source code:** [`src/cli/daemons.rs`](https://github.com/jdx/mise/blob/main/src/cli/daemons.rs)

[experimental] Register project daemons for on-demand startup

Installs missing tools, validates daemon definitions and dependencies, and registers the generated configuration with pitchfork without starting anything. Covers every project daemon, including imported dependencies and daemons outside the `default` group. Daemons that are already running keep running.

A running pitchfork supervisor with its proxy enabled can then start a registered HTTP daemon when a request reaches its hostname. See [../../daemons/worktrees.md#register-for-on-demand-startup](../../daemons/worktrees.md#register-for-on-demand-startup)

## Flags
- **`-h --help`** — Print help

## Examples

Register every project daemon

```
mise daemons register
```

## Related documentation

- [Daemons](../../daemons.md).
- [`mise daemons [--json] [SUBCOMMAND]`](../daemons.md).
- [Global flags and argument syntax](../index.md#global-flags).
