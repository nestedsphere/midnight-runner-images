# `mise config ls`

- **Usage:** `mise config ls [FLAGS]`
- **Aliases:** `list`
- **Effect:** read-only
- **Source code:** [`src/cli/config/ls.rs`](https://github.com/jdx/mise/blob/main/src/cli/config/ls.rs)

List config files currently in use, from lowest to highest precedence

Later files override earlier ones. Global override files
(`config.override.toml`) rank above all project config and are labeled
`override`.

## Flags
- **`--truncate`** — Truncate long terminal output to fit the available width

  **Default:** `true`
- **`-J --json`** — Output in JSON format
- **`--no-header`** — Do not print the table header
- **`--tracked-configs`** — List every config file mise has loaded, in any project

  mise remembers the config files it loads so `mise prune` keeps the versions
  they use.
- **`-h --help`** — Print help

## Examples

List the loaded config files and the tools each one requests

```
mise config ls
Path                        Tools
~/.config/mise/config.toml  node, python
~/work/api/mise.toml        node, terraform
```

## Related documentation

- [Configuration](../../configuration.md).
- [`mise config [FLAGS] [SUBCOMMAND]`](../config.md).
- [Global flags and argument syntax](../index.md#global-flags).
