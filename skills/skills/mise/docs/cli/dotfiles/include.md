# `mise dotfiles include`

- **Usage:** `mise dotfiles include <GLOB>`
- **Effect:** modifies state
- **Source code:** [`src/cli/dotfiles/exclude.rs`](https://github.com/jdx/mise/blob/main/src/cli/dotfiles/exclude.rs)

Stop excluding paths matching a glob

Removes a glob that `mise dot exclude` added to `[history] exclude` in the global config. Pass the pattern exactly as you excluded it. Other matching exclusion rules still apply. This command does not edit a tracked directory's `include` list; change that list in its `[dotfiles]` entry.

## Arguments
- **`<GLOB>`** — The glob as written by `mise dot exclude`

## Flags
- **`-h --help`** — Print help

## Examples

Save Codex session logs again

```
mise dot include '~/.codex/sessions/**'
```

## Related documentation

- [Dotfiles history](../../dotfiles/history.md).
- [`mise dotfiles [--local] <SUBCOMMAND>`](../dotfiles.md).
- [Global flags and argument syntax](../index.md#global-flags).
