# `mise shell-alias set`

- **Usage:** `mise shell-alias set <shell_alias> [COMMAND]`
- **Aliases:** `add`, `create`
- **Effect:** modifies state
- **Source code:** [`src/cli/shell_alias/set.rs`](https://github.com/jdx/mise/blob/main/src/cli/shell_alias/set.rs)

Set a shell alias in the global config

Writes the global config (~/.config/mise/config.toml by default). To share
an alias with a project, add it under `[shell_alias]` in the project's
mise.toml.

## Arguments
- **`<shell_alias>`** — The alias name
- **`[COMMAND]`** — The command to run (or pass ALIAS=COMMAND)

## Flags
- **`-h --help`** — Print help

## Examples

Define ll in every directory

```
mise shell-alias set ll "ls -la"
```

Use the ALIAS=COMMAND form

```
mise shell-alias set gs="git status"
```

## Related documentation

- [Shell aliases](../../shell-aliases.md).
- [`mise shell-alias [--no-header] [SUBCOMMAND]`](../shell-alias.md).
- [Global flags and argument syntax](../index.md#global-flags).
