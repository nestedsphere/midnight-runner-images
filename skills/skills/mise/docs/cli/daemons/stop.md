# `mise daemons stop`

- **Usage:** `mise daemons stop [ARGS]…`
- **Source code:** [`src/cli/daemons.rs`](https://github.com/jdx/mise/blob/main/src/cli/daemons.rs)

[experimental] Stop project daemons

With no names, stops every daemon the project has registered, including daemons a removed group started. Data is kept. Select daemons as `mise daemons start` does: by name, with `--group NAME`, or with `--all`. Other flags pass through to `pitchfork stop`.

## Arguments
- **`[ARGS]…`** — Daemon names (short, such as `api`, or qualified, such as `shop/api`), `--group NAME`, and flags passed to pitchfork

## Flags
- **`-h --help`** — Print help

## Examples

Stop one daemon

```
mise daemons stop postgres
```

## Related documentation

- [Daemons](../../daemons.md).
- [`mise daemons [--json] [SUBCOMMAND]`](../daemons.md).
- [Global flags and argument syntax](../index.md#global-flags).
