# `mise implode`

- **Usage:** `mise implode [-n --dry-run] [--config]`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/implode.rs`](https://github.com/jdx/mise/blob/main/src/cli/implode.rs)

Remove the mise CLI and all related data

Deletes the mise executable and the data (including installed tools), state,
and cache directories. It also deletes the system-wide shared directory used by
`mise install --system` (MISE_SYSTEM_DATA_DIR, default /usr/local/share/mise),
which other users on the machine may rely on. It asks before each removal;
--yes skips the prompts. The config directory stays unless you pass --config.

If a package manager such as Homebrew or apt installed mise, uninstall it with
that package manager instead. Remove the `mise activate` line from your shell
startup file yourself. See
[../installing-mise.md#uninstalling](../installing-mise.md#uninstalling).

## Flags
- **`-n --dry-run`** — Print what would be removed, without removing anything
- **`--config`** — Also remove the config directory
- **`-h --help`** — Print help

## Examples

List what would be removed

```
mise implode --dry-run
```

## Related documentation

- [Uninstalling mise](../installing-mise.md#uninstalling).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
