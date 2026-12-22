# `mise bootstrap packages export`

- **Usage:** `mise bootstrap packages export <--format <FORMAT>>`
- **Effect:** read-only
- **Source code:** [`src/cli/system/export.rs`](https://github.com/jdx/mise/blob/main/src/cli/system/export.rs)

Print the configured `nix:` packages as a NixOS module

Prints a module that adds each package to `environment.systemPackages`,
without running Nix. Import it into a NixOS configuration; packages resolve
against that configuration's `pkgs`. Entries for another OS or environment,
and entries with `state = "absent"`, are left out. Only shorthand
attributes such as `nix:ripgrep` can be exported: a flake reference or a
version pin is an error, because the importing configuration decides where
packages come from.

## Flags
- **`--format <FORMAT>`** — Output format

  **Choices:** `nix`
- **`-h --help`** — Print help

## Examples

Write the module to a file you can import from a NixOS configuration

```
mise bootstrap packages export --format nix > packages.nix
```

## Related documentation

- [Bootstrap packages](../../../bootstrap/packages/index.md).
- [`mise bootstrap packages <SUBCOMMAND>`](../packages.md).
- [Global flags and argument syntax](../../index.md#global-flags).
