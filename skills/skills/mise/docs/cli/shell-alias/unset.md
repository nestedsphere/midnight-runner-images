# `mise shell-alias unset`

- **Usage:** `mise shell-alias unset <shell_alias>`
- **Aliases:** `rm`, `remove`, `delete`, `del`
- **Effect:** modifies state
- **Source code:** [`src/cli/shell_alias/unset.rs`](https://github.com/jdx/mise/blob/main/src/cli/shell_alias/unset.rs)

Remove a shell alias from the global config

Edits the global config (~/.config/mise/config.toml by default). An alias
defined in a project's mise.toml has to be removed there.

## Arguments
- **`<shell_alias>`** — The alias to remove

## Flags
- **`-h --help`** — Print help

## Examples

Remove ll from the global config

```
mise shell-alias unset ll
```

## Related documentation

- [Shell aliases](../../shell-aliases.md).
- [`mise shell-alias [--no-header] [SUBCOMMAND]`](../shell-alias.md).
- [Global flags and argument syntax](../index.md#global-flags).
