# `mise bootstrap secrets`

- **Usage:** `mise bootstrap secrets <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Inspect bootstrap secret inputs without revealing their values

Secret inputs are values declared in `[bootstrap.secrets]` that file and
dotfile templates read with `secret()`. mise reads them from environment
variables, or prompts for missing ones with `--prompt-secrets`.

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap secrets status [-J --json] [--missing]`](secrets/status.md)

## Related documentation

- [Secret inputs](../../bootstrap/secrets.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
