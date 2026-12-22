# `mise generate github-action`

- **Usage:** `mise generate github-action [FLAGS]`
- **Effect:** modifies state
- **Source code:** [`src/cli/generate/github_action.rs`](https://github.com/jdx/mise/blob/main/src/cli/generate/github_action.rs)

Generate a GitHub Actions workflow that runs a mise task

The workflow runs the task named by --task on pull requests, tags, manual
dispatch, and pushes to the current branch. It prints YAML unless you pass
--write, which saves `.github/workflows/<NAME>.yml` in the repository root and
replaces an existing file. Define the task and review the triggers before
committing the workflow.

With --upgrade-pr, the workflow instead runs `mise upgrade --bump --pr` every
Monday and on manual dispatch, which keeps one pull request open with the
newest versions of the project's tools; --task then names a task that must
pass before the pull request is opened or updated. See
[../../dev-tools/mise-lock.md#upgrade-pull-requests](../../dev-tools/mise-lock.md#upgrade-pull-requests)

## Flags
- **`-t --task <TASK>`** — The task to run when the workflow is triggered [default: ci]

  With --upgrade-pr, the task that verifies the upgrade, and no task by default.
- **`-w --write`** — Write the workflow to `.github/workflows/<NAME>.yml` instead of printing it
- **`--name <NAME>`** — Name of the workflow and its file [default: ci, or mise-upgrade with --upgrade-pr]
- **`--upgrade-pr`** — Generate a scheduled workflow that opens a pull request upgrading the project's tools
- **`--deps`** — Include project dependency updates in the upgrade pull request

  The npm provider updates the first existing lockfile. It checks aube-lock.yaml, pnpm-lock.yaml, bun.lock, yarn.lock, npm-shrinkwrap.json and package-lock.json, in that order.
- **`-h --help`** — Print help

## Examples

Print a workflow that runs the ci task

```
mise generate github-action
```

Save it as .github/workflows/ci.yml

```
mise generate github-action --write
```

Save a workflow that runs the lint task as .github/workflows/lint.yml

```
mise generate github-action --task lint --name lint --write
```

Save a weekly workflow that opens a tool upgrade pull request as .github/workflows/mise-upgrade.yml

```
mise generate github-action --upgrade-pr --write
```

## Related documentation

- [Continuous integration](../../continuous-integration.md#github-actions).
- [`mise generate <SUBCOMMAND>`](../generate.md).
- [Global flags and argument syntax](../index.md#global-flags).
