# `mise generate`

- **Usage:** `mise generate <SUBCOMMAND>`
- **Aliases:** `gen`, `g`
- **Effect:** read-only
- **Source code:** [`src/cli/generate/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/generate/mod.rs)

Generate project files such as CI workflows, git hooks, and scripts

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise generate config [FLAGS] [PATH]`](generate/config.md)
- [`mise generate devcontainer [FLAGS]`](generate/devcontainer.md)
- [`mise generate git-pre-commit [FLAGS] [-- MISE_ARG]…`](generate/git-pre-commit.md)
- [`mise generate github-action [FLAGS]`](generate/github-action.md)
- [`mise generate install-script [FLAGS]`](generate/install-script.md)
- [`mise generate task-docs [FLAGS]`](generate/task-docs.md)
- [`mise generate task-stubs [FLAGS]`](generate/task-stubs.md)
- [`mise generate tool-stub [FLAGS] <OUTPUT>`](generate/tool-stub.md)

## Related documentation

- [Tasks and automation](../tasks/index.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
