# `mise vars`

- **Usage:** `mise vars [FLAGS] [NAME[=VALUE]]… [SUBCOMMAND]`
- **Effect:** modifies state
- **Source code:** [`src/cli/vars/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/vars/mod.rs)

List, set, and ask for config vars

Like `mise set`: with no arguments, lists every var and where it comes from;
`mise vars NAME=VALUE` saves a value on this machine and `mise vars NAME`
prints one. Saved values live in `$MISE_STATE_DIR/vars.toml`, outside every
config file, and sit above a var's `default` but below any value a config
file sets. `mise vars prompt` asks for the `[vars]` that declare a `prompt`;
only it and `mise bootstrap --prompt-vars` ever ask.
See [../configuration/vars.md#prompt](../configuration/vars.md#prompt)

## Arguments
- **`[NAME[=VALUE]]…`** — Values to save (`NAME=VALUE`) or to print (`NAME`)

## Flags
- **`-J --json`** — Output in JSON format
- **`--json-extended`** — Output in JSON format with sources
- **`--no-header`** — Do not print the table header
- **`-h --help`** — Print help

## Examples

Save a value on this machine without asking

```
mise vars git_name="Ada Lovelace"
```

Print the saved value of git_name

```
mise vars git_name
```

List every var and its source

```
mise vars
```

## Subcommands

- [`mise vars ls [FLAGS]`](vars/ls.md)
- [`mise vars prompt [NAME[=VALUE]]…`](vars/prompt.md)
- [`mise vars unset [NAME]…`](vars/unset.md)

## Related documentation

- [Config variables](../configuration/vars.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
