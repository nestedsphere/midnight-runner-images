# `mise reshim`

- **Usage:** `mise reshim [-f --force] [--system]`
- **Effect:** modifies state
- **Source code:** [`src/cli/reshim.rs`](https://github.com/jdx/mise/blob/main/src/cli/reshim.rs)

Create shims for executables provided by installed tools

Run this when an executable was added to an existing installation outside
mise, for example after a language package manager installed a CLI globally.
It rebuilds your shim directory (~/.local/share/mise/shims by default).
`--system` rebuilds the system shim directory used by `mise install --system`.

Shims are created for all installed versions. When invoked, a shim picks the
version to run from the current config. `--force` rebuilds mise-owned shims;
it does not turn unrelated files into mise-owned shims.
See [../dev-tools/shims.md](../dev-tools/shims.md)

## Flags
- **`-f --force`** — Rebuild all mise-owned shims
- **`--system`** — Rebuild the system shims, for tools installed with `mise install --system`
- **`-h --help`** — Print help

## Examples

Rebuild shims, then run node through its shim

```
mise reshim
~/.local/share/mise/shims/node -v
v24.11.0
```

## Related documentation

- [Shims](../dev-tools/shims.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
