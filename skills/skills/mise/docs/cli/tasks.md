# `mise tasks`

- **Usage:** `mise tasks [FLAGS] [TASK] [SUBCOMMAND]`
- **Aliases:** `t`, `task`
- **Effect:** read-only
- **Source code:** [`src/cli/tasks/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/tasks/mod.rs)

Manage tasks

With no subcommand, lists tasks like `mise tasks ls` and accepts the same flags. With a task name, shows that task like `mise tasks info`. To run a task, use `mise run`.

## Arguments
- **`[TASK]`** — Task to show, as `mise tasks info` does

## Flags
- **`-g --global`** — Only show global tasks
- **`-J --json`** — Output in JSON format
- **`-l --local`** — Deprecated alias for --no-global

  Removed in mise 2027.7.0.
- **`--no-global`** — Only show non-global tasks
- **`--include-global`** — Show global tasks alongside the project's tasks, even when
  `task.ls_global` is `false`
- **`-x --extended`** — Show all columns
- **`-a --all`** — Include tasks from every project in the monorepo, not only the current directory's hierarchy
- **`--hidden`** — Show hidden tasks
- **`--name-only`** — Print only task names, one per line (for fzf and similar tools)
- **`--tag <TAG>`** — Only show tasks that have this tag; repeat to accept any of several
- **`--no-header`** — Do not print the table header
- **`--sort <COLUMN>`** — Column to sort by (default: name)

  **Choices:** `name`, `alias`, `description`, `source`
- **`--sort-order <SORT_ORDER>`** — Sort direction (default: asc)

  **Choices:** `asc`, `desc`
- **`-h --help`** — Print help

## Examples

List tasks

```
mise tasks
```

Show the build task

```
mise tasks build
```

Include hidden tasks, sorted by source

```
mise tasks --hidden --sort source
```

## Subcommands

- [`mise tasks add [FLAGS] <TASK> [-- RUN]…`](tasks/add.md)
- [`mise tasks deps [FLAGS] [TASKS]…`](tasks/deps.md)
- [`mise tasks edit [-p --path] <TASK>`](tasks/edit.md)
- [`mise tasks graph [FLAGS]`](tasks/graph.md)
- [`mise tasks history [-s --summary] [-J --json] [TASK]`](tasks/history.md)
- [`mise tasks info [-J --json] <TASK>`](tasks/info.md)
- [`mise tasks log [--path] <TASK>`](tasks/log.md)
- [`mise tasks ls [FLAGS]`](tasks/ls.md)
- [`mise tasks plan [-J --json] <TASK> [ARGS]…`](tasks/plan.md)
- [`mise tasks rm [FLAGS] <TASKS>…`](tasks/rm.md)
- [`mise tasks set [FLAGS] <TASK> [-- RUN]…`](tasks/set.md)
- [`mise tasks validate [--errors-only] [--json] [TASKS]…`](tasks/validate.md)

## Related documentation

- [Task configuration reference](../tasks/task-configuration.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
