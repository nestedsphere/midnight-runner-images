# `mise sync node`

- **Usage:** `mise sync node [FLAGS]`
- **Effect:** modifies state
- **Source code:** [`src/cli/sync/node.rs`](https://github.com/jdx/mise/blob/main/src/cli/sync/node.rs)

Symlink node versions installed by nvm, nodenv, or Homebrew into mise

Use this to make versions installed by another version manager available to
mise. It does not overwrite managed installs, runtime aliases, or links from
other providers. Pass one or more of --brew, --nodenv, and --nvm.

## Flags
- **`--brew`** — Get tool versions from Homebrew
- **`--nodenv`** — Get tool versions from nodenv
- **`--nvm`** — Get tool versions from nvm
- **`-h --help`** — Print help

## Examples

Use the node that Homebrew installed

```
brew install node@24
mise sync node --brew
mise use -g node@24
```

## Related documentation

- [Node.js](../../lang/node.md#migrating-from-nvm-nodenv-or-homebrew).
- [`mise sync <SUBCOMMAND>`](../sync.md).
- [Global flags and argument syntax](../index.md#global-flags).
