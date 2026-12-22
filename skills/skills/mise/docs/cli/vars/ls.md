# `mise vars ls`

- **Usage:** `mise vars ls [FLAGS]`
- **Aliases:** `list`
- **Effect:** read-only
- **Source code:** [`src/cli/vars/ls.rs`](https://github.com/jdx/mise/blob/main/src/cli/vars/ls.rs)

List every var, with the file it comes from

Lists the `[vars]` of every config file mise loads here, plus the answers
saved on this machine (source: `$MISE_STATE_DIR/vars.toml`). Values hidden
with `redact` show as `[redacted]`. A `required` var that is still unset only
warns here. `--json` prints an object of names and values, and
`--json-extended` adds each var's source.

## Flags
- **`-J --json`** — Output in JSON format
- **`--json-extended`** — Output in JSON format with sources
- **`--no-header`** — Do not print the table header
- **`-h --help`** — Print help

## Related documentation

- [Config variables](../../configuration/vars.md).
- [`mise vars [FLAGS] [NAME[=VALUE]]… [SUBCOMMAND]`](../vars.md).
- [Global flags and argument syntax](../index.md#global-flags).
