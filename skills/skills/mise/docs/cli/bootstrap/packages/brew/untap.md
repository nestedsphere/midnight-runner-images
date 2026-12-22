# `mise bootstrap packages brew untap`

- **Usage:** `mise bootstrap packages brew untap [FLAGS] <TAPS>…`
- **Aliases:** `remove`, `rm`
- **Effect:** modifies state
- **Source code:** [`src/cli/system/brew/untap.rs`](https://github.com/jdx/mise/blob/main/src/cli/system/brew/untap.rs)

Remove Homebrew tap URLs from `[bootstrap.brew.taps]`

## Arguments
- **`<TAPS>…`** — Tap names, e.g. `owner/repo`

## Flags
- **`-l --local`** — Write to the local config instead of the global config
- **`-n --dry-run`** — Show the config change without writing it
- **`-p --path <PATH>`** — Write to this config file or directory

  **Aliases:** `--file`
- **`-h --help`** — Print help

## Examples

Remove a tap entry from the global config

```
mise bootstrap packages brew untap acme/tools
```

## Related documentation

- [Homebrew formulae and taps](../../../../bootstrap/packages/brew.md#third-party-taps).
- [`mise bootstrap packages brew <SUBCOMMAND>`](../brew.md).
- [Global flags and argument syntax](../../../index.md#global-flags).
