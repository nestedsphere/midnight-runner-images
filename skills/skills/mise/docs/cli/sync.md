# `mise sync`

- **Usage:** `mise sync <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/sync/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/sync/mod.rs)

Use tool versions installed by other version managers

Links node versions from nvm, nodenv, or Homebrew, python versions from pyenv
or uv, and ruby versions from Homebrew into mise, so `mise use` can select
them without reinstalling.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise sync node [FLAGS]`](sync/node.md)
- [`mise sync python [--pyenv] [--uv]`](sync/python.md)
- [`mise sync ruby <--brew>`](sync/ruby.md)

## Related documentation

- [Development tools](../dev-tools/index.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
