# `mise dotfiles exclude`

- **Usage:** `mise dotfiles exclude <GLOB>`
- **Effect:** modifies state
- **Source code:** [`src/cli/dotfiles/exclude.rs`](https://github.com/jdx/mise/blob/main/src/cli/dotfiles/exclude.rs)

Never save paths matching a glob

Adds a glob to `[history] exclude` in the global config. The rule applies to every tracked path. Quote the glob so your shell does not expand it.

Use exclusions for logs, caches, databases, and session state. For files you want to save only on demand, track them with `mise dot track --no-autosave` instead. To limit what one tracked directory saves, edit the `exclude` or `include` list of its `[dotfiles]` entry.

## Arguments
- **`<GLOB>`** — A glob such as `~/.config/hypr/plugins/**`

## Flags
- **`-h --help`** — Print help

## Examples

Never save Codex session logs

```
mise dot exclude '~/.codex/sessions/**'
```

## Related documentation

- [Dotfiles history](../../dotfiles/history.md).
- [`mise dotfiles [--local] <SUBCOMMAND>`](../dotfiles.md).
- [Global flags and argument syntax](../index.md#global-flags).
