# `mise daemons`

- **Usage:** `mise daemons [--json] [SUBCOMMAND]`
- **Aliases:** `daemon`
- **Effect:** read-only
- **Source code:** [`src/cli/daemons.rs`](https://github.com/jdx/mise/blob/main/src/cli/daemons.rs)

[experimental] Manage project daemons with pitchfork

Declare long-running processes in `[daemons]`, either as commands or as service presets such as `postgres` and `redis`, and mise runs them under pitchfork with the project's tools and environment. Requires `experimental = true`.

With no subcommand, lists the project's daemons like `mise daemons ls`.

See [../daemons.md](../daemons.md)

## Flags
- **`--json`** — Output in JSON format, including ports, URLs, and data directories
- **`-h --help`** — Print help

## Examples

Start the default group, or every project daemon

```
mise daemons start
```

Show the last 50 lines of api's output

```
mise daemons logs api -n 50
```

Stop every registered project daemon

```
mise daemons stop
```

## Subcommands

- [`mise daemons logs [ARGS]…`](daemons/logs.md)
- [`mise daemons ls [--json]`](daemons/ls.md)
- [`mise daemons providers [SUBCOMMAND]`](daemons/providers.md)
- [`mise daemons prune [-n --dry-run]`](daemons/prune.md)
- [`mise daemons register`](daemons/register.md)
- [`mise daemons restart [ARGS]…`](daemons/restart.md)
- [`mise daemons start [ARGS]…`](daemons/start.md)
- [`mise daemons status [ARGS]…`](daemons/status.md)
- [`mise daemons stop [ARGS]…`](daemons/stop.md)
- [`mise daemons tui [ARGS]…`](daemons/tui.md)
- [`mise daemons urls [--json]`](daemons/urls.md)

## Related documentation

- [Daemons](../daemons.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
