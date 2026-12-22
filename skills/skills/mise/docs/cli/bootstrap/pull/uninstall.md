# `mise bootstrap pull uninstall`

- **Usage:** `mise bootstrap pull uninstall [--dir <DIR>] [--purge]`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Stop and remove the pull service

Unloads and deletes the LaunchDaemon or the systemd units. The pull
directory stays unless `--purge` is given. What the bootstrap applied
stays on the host either way.

## Flags
- **`--dir <DIR>`** — Directory pull mode uses (see `install --dir`)
- **`--purge`** — Also delete the pull directory: the pin, state, log and checkout
- **`-h --help`** — Print help

## Related documentation

- [Pull mode](../../../bootstrap/pull.md).
- [`mise bootstrap pull <SUBCOMMAND>`](../pull.md).
- [Global flags and argument syntax](../../index.md#global-flags).
