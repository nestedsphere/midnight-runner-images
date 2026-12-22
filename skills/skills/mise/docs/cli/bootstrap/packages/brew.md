# `mise bootstrap packages brew`

- **Usage:** `mise bootstrap packages brew <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/system/brew/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/system/brew/mod.rs)

Manage Homebrew tap URLs in `[bootstrap.brew.taps]`

mise finds a third-party tap such as `acme/tools` at
`https://github.com/acme/homebrew-tools` without an entry. Add one only
when the tap's repository lives at a different GitHub URL; only GitHub taps
are supported. These commands edit config; they do not run Homebrew.

Not available on Windows.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap packages brew tap [FLAGS] <TAP> [URL]`](brew/tap.md)
- [`mise bootstrap packages brew untap [FLAGS] <TAPS>…`](brew/untap.md)

## Related documentation

- [Homebrew formulae and taps](../../../bootstrap/packages/brew.md#third-party-taps).
- [`mise bootstrap packages <SUBCOMMAND>`](../packages.md).
- [Global flags and argument syntax](../../index.md#global-flags).
