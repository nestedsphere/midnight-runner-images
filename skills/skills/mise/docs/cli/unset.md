# `mise unset`

- **Usage:** `mise unset [FLAGS] [ENV_KEY]…`
- **Effect:** modifies state
- **Source code:** [`src/cli/unset.rs`](https://github.com/jdx/mise/blob/main/src/cli/unset.rs)

Remove environment variables from mise.toml

Edits the same file `mise set` writes: the lowest-precedence TOML file in the
nearest config directory, or the global config when run in your home
directory. Use `--global` or `--file` to pick another file.

## Arguments
- **`[ENV_KEY]…`** — Environment variables to remove, such as NODE_ENV

## Flags
- **`-f --file <FILE>`** — The TOML file to edit instead of the default target

  Can be a file or a directory. For a directory, mise uses the config file in it, or one named by MISE_DEFAULT_CONFIG_FILENAME (default `mise.toml`): [../configuration/settings.md#default_config_filename](../configuration/settings.md#default_config_filename) To move the global config file, set MISE_GLOBAL_CONFIG_FILE: [../configuration/settings.md#global_config_file](../configuration/settings.md#global_config_file)

  **Aliases:** `--path`
- **`-g --global`** — Use the global config file
- **`--override`** — Use the global override file, `config.override.toml`

  See [../configuration.md#override-file](../configuration.md#override-file)
- **`-h --help`** — Print help

## Examples

Remove NODE_ENV from the project config

```
mise unset NODE_ENV
```

Remove NODE_ENV from the global config

```
mise unset -g NODE_ENV
```

## Related documentation

- [Environment variables](../environments/index.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
