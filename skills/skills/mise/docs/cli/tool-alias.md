# `mise tool-alias`

- **Usage:** `mise tool-alias [-p --tool <TOOL>] [--no-header] [SUBCOMMAND]`
- **Aliases:** `alias`, `aliases`
- **Effect:** read-only
- **Source code:** [`src/cli/tool_alias/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/tool_alias/mod.rs)

Manage tool backend and version aliases

A backend alias makes a tool name install from another backend:
`[tool_alias] ripgrep = "aqua:BurntSushi/ripgrep"`. A version alias names a
version request: `[tool_alias.node.versions] project = "20"` lets you write
`node@project`.

With no subcommand, lists version aliases (same as `mise tool-alias ls`; the
flags below are passed to it). See [../dev-tools/aliases.md](../dev-tools/aliases.md)

## Flags
- **`-p --tool <TOOL>`** — Filter aliases by tool
- **`--no-header`** — Do not print the table header
- **`-h --help`** — Print help

## Subcommands

- [`mise tool-alias get <TOOL> <ALIAS>`](tool-alias/get.md)
- [`mise tool-alias ls [--no-header] [TOOL]`](tool-alias/ls.md)
- [`mise tool-alias set <ARGS>…`](tool-alias/set.md)
- [`mise tool-alias unset <TOOL> [ALIAS]`](tool-alias/unset.md)

## Related documentation

- [Tool version aliases](../dev-tools/aliases.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
