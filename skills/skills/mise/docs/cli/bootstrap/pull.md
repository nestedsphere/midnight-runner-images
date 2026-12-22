# `mise bootstrap pull`

- **Usage:** `mise bootstrap pull <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Keep this host converged with a configuration repository, as root

`install` pins a repository URL, a ref, and the SSH keys allowed to sign
its commits, then installs a LaunchDaemon (macOS) or a systemd timer
(Linux) that runs `mise bootstrap pull run` on an interval. Each run
fetches the ref from the pinned URL and applies its commit with
`mise bootstrap --yes` only if the commit's SSH signature verifies against
the pinned signers and it fast-forwards the last commit that applied.
Unsigned commits, other signers, rewound or rewritten history, and a
checkout whose origin changed are refused and reported by `status`.

See [../../bootstrap/pull.md](../../bootstrap/pull.md).

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise bootstrap pull install [FLAGS]`](pull/install.md)
- [`mise bootstrap pull run [--dir <DIR>] [--force]`](pull/run.md)
- [`mise bootstrap pull status [--dir <DIR>] [-J --json]`](pull/status.md)
- [`mise bootstrap pull uninstall [--dir <DIR>] [--purge]`](pull/uninstall.md)

## Related documentation

- [Pull mode](../../bootstrap/pull.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
