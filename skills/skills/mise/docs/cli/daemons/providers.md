# `mise daemons providers`

- **Usage:** `mise daemons providers [SUBCOMMAND]`
- **Effect:** read-only
- **Source code:** [`src/daemons/provider_commands.rs`](https://github.com/jdx/mise/blob/main/src/daemons/provider_commands.rs)

[experimental] Manage shared servers from global `[daemon_providers]`

A shared server is one PostgreSQL, CockroachDB, or NATS server declared in your global config, with a separate database or account for each checkout that uses it. Not supported on Windows. See [../../daemons/sharing.md#shared-server-providers](../../daemons/sharing.md#shared-server-providers)

## Flags
- **`-h --help`** — Print help

## Examples

List shared servers

```
mise daemons providers ls
```

Start the shared server named local-postgres

```
mise daemons providers start local-postgres
```

## Subcommands

- [`mise daemons providers ls [--json]`](providers/ls.md)
- [`mise daemons providers restart [NAMES]…`](providers/restart.md)
- [`mise daemons providers start [NAMES]…`](providers/start.md)
- [`mise daemons providers stop [NAMES]…`](providers/stop.md)

## Related documentation

- [Share daemons across projects](../../daemons/sharing.md).
- [`mise daemons [--json] [SUBCOMMAND]`](../daemons.md).
- [Global flags and argument syntax](../index.md#global-flags).
