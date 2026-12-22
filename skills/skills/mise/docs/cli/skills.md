# `mise skills`

- **Usage:** `mise skills [SUBCOMMAND]`
- **Aliases:** `skill`
- **Effect:** read-only
- **Source code:** [`src/cli/skills/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/skills/mod.rs)

Add, remove, list and link agent skills

An agent skill is a directory holding `SKILL.md` and whatever it references,
in the Agent Skills format. A tool installed with the `packslip:` backend may
ship one, and mise knows which version of each tool is active here, so it can
hand an agent the skill for exactly that version. `[skills]` in `mise.toml`
declares others, from GitHub repositories. mise also provides one of its own,
named `mise`, that describes the version that is running; see
[../agents.md#mise-skill](../agents.md#mise-skill)

`mise skills add` writes such an entry from a GitHub URL, and
`mise skills remove` takes it out again.

With no subcommand, lists the skills (same as `mise skills ls`).
See [../dev-tools/packslip-resources.md#skills](../dev-tools/packslip-resources.md#skills)

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise skills add [FLAGS] <SOURCE> [PATH]…`](skills/add.md)
- [`mise skills ls [-J --json]`](skills/ls.md)
- [`mise skills remove [FLAGS] <NAME>…`](skills/remove.md)
- [`mise skills sync [FLAGS]`](skills/sync.md)
- [`mise skills upgrade [FLAGS] [NAME]…`](skills/upgrade.md)

## Related documentation

- [Skills and other Packslip resources](../dev-tools/packslip-resources.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
