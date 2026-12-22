# `mise token`

- **Usage:** `mise token <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/token/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/token/mod.rs)

Show which Git provider token mise uses

Shows the token mise would send to a GitHub, GitLab, or Forgejo host and
where it came from, to debug authentication.
See [../dev-tools/github-tokens.md](../dev-tools/github-tokens.md)

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise token forgejo [--unmask] [HOST]`](token/forgejo.md)
- [`mise token github [FLAGS] [HOST]`](token/github.md)
- [`mise token gitlab [--unmask] [HOST]`](token/gitlab.md)

## Related documentation

- [Git provider authentication](../dev-tools/github-tokens.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
