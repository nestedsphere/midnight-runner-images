# `mise shell-alias get`

- **Usage:** `mise shell-alias get <shell_alias>`
- **Effect:** read-only
- **Source code:** [`src/cli/shell_alias/get.rs`](https://github.com/jdx/mise/blob/main/src/cli/shell_alias/get.rs)

Show the command for a shell alias

## Arguments
- **`<shell_alias>`** — The alias to show

## Flags
- **`-h --help`** — Print help

## Examples

Print the command that ll runs

```
mise shell-alias get ll
ls -la
```

## Related documentation

- [Shell aliases](../../shell-aliases.md).
- [`mise shell-alias [--no-header] [SUBCOMMAND]`](../shell-alias.md).
- [Global flags and argument syntax](../index.md#global-flags).
