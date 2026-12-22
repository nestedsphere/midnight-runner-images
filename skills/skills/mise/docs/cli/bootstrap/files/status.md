# `mise bootstrap files status`

- **Usage:** `mise bootstrap files status [FLAGS]`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Show the state of the configured system files and directories

## Flags
- **`-J --json`** — Output in JSON format
- **`--missing`** — Exit with status 1 if any file or directory differs from the config (all are still listed)
- **`--prompt-secrets`** — Prompt securely for missing bootstrap secret inputs
- **`-h --help`** — Print help

## Related documentation

- [System files and directories](../../../bootstrap/files.md).
- [`mise bootstrap files <SUBCOMMAND>`](../files.md).
- [Global flags and argument syntax](../../index.md#global-flags).
