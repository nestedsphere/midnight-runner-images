# `mise dotfiles history describe`

- **Usage:** `mise dotfiles history describe <REF> <TEXT>`
- **Effect:** modifies state
- **Source code:** [`src/cli/dotfiles/history/describe.rs`](https://github.com/jdx/mise/blob/main/src/cli/dotfiles/history/describe.rs)

Set the description of a checkpoint

## Arguments
- **`<REF>`** — Numeric checkpoint ID, `latest`, `latest~N`, or `commit:<sha>`
- **`<TEXT>`** — The new description

## Flags
- **`-h --help`** — Print help

## Examples

Describe the newest checkpoint

```
mise dot history describe latest "before the theme change"
```

## Related documentation

- [Dotfiles history](../../../dotfiles/history.md).
- [`mise dotfiles history [FLAGS] [SUBCOMMAND]`](../history.md).
- [Global flags and argument syntax](../../index.md#global-flags).
