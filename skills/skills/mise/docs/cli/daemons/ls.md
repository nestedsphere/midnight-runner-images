# `mise daemons ls`

- **Usage:** `mise daemons ls [--json]`
- **Aliases:** `list`
- **Effect:** read-only
- **Source code:** [`src/cli/daemons.rs`](https://github.com/jdx/mise/blob/main/src/cli/daemons.rs)

[experimental] List project daemons

Shows each daemon's ID, status, and source without starting a supervisor or registering configuration.

## Flags
- **`--json`** — Output in JSON format, including ports, URLs, and data directories
- **`-h --help`** — Print help

## Examples

Include ports, URLs, and data directories

```
mise daemons ls --json
```

## Related documentation

- [Daemons](../../daemons.md).
- [`mise daemons [--json] [SUBCOMMAND]`](../daemons.md).
- [Global flags and argument syntax](../index.md#global-flags).
