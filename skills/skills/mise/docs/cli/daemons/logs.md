# `mise daemons logs`

- **Usage:** `mise daemons logs [ARGS]…`
- **Source code:** [`src/cli/daemons.rs`](https://github.com/jdx/mise/blob/main/src/cli/daemons.rs)

[experimental] Show the output of project daemons

Requires a running pitchfork supervisor. With no names, shows every daemon the project has registered. Flags such as `-n`, `--since`, and `--grep` pass through to `pitchfork logs`.

## Arguments
- **`[ARGS]…`** — Daemon names (short, such as `api`, or qualified, such as `shop/api`), `--group NAME`, and flags passed to pitchfork

## Flags
- **`-h --help`** — Print help

## Examples

Show the last 50 lines of api's output

```
mise daemons logs api -n 50
```

Show the last five minutes of output

```
mise daemons logs --since 5min
```

## Related documentation

- [Daemons](../../daemons.md).
- [`mise daemons [--json] [SUBCOMMAND]`](../daemons.md).
- [Global flags and argument syntax](../index.md#global-flags).
