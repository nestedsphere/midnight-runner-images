# Use mise in an existing project

Bring mise into a project you already work on: declare its tools, keep personal
settings out of the shared config, share the setup with your team, and run the
project's commands through mise. If you have not installed mise yet, start with
[Getting started](getting-started.md).

The examples use `mise exec` and `mise run`, so shell activation is optional.
With [activation](getting-started.md#activate-mise), the selected tools also
run directly at your prompt.

<a id="installing-dev-tools"></a>
## Declare the project's tools

Start from the version files the project already has. mise reads
`.tool-versions` without any setup:

```sh
cat .tool-versions
# nodejs 24
mise ls --current
# node  24.x.x  ~/src/app/.tool-versions  24
```

Files from other version managers, such as `.nvmrc`, `.node-version`,
`.python-version` and `.ruby-version`, are
[idiomatic version files](dev-tools/versions.md#idiomatic-version-files).
mise reads them only for the tools you enable, so enable them in the project's
config to keep those files as the source of truth:

`mise.toml`:

```toml
[settings]
idiomatic_version_file_enable_tools = ["node", "python"]
```

For tools the project does not declare yet, run [`mise use`](cli/use.md)
from the project root. It installs the tools and writes the requests to
`mise.toml`:

```sh
mise use node@24 python@3.14
```

`mise.toml`:

```toml
[tools]
node = "24"
python = "3.14"
```

If the directory has a `.tool-versions` and no `mise.toml`, `mise use` adds the
tools to `.tool-versions` instead. To start a `mise.toml` there, create an empty
one first with `touch mise.toml`; see
[Which file mise writes to](configuration.md#target-file-for-write-operations).

Choose how precise each request is. A prefix such as `node@24` accepts any
Node.js 24 release, so machines can resolve it differently. `mise use --pin`
writes the exact version instead, and a [lockfile](#share-the-setup) records
exact versions while keeping prefixes in `mise.toml`. Without a version,
`mise use node` writes `node = "latest"`. See
[Version requests](dev-tools/versions.md) for how each form resolves, and
[Choose the right command](dev-tools/index.md#choose-the-right-command) for how
`mise use` differs from `mise install`.

Language package managers work as backends too. Declare the runtime they need
next to them:

```sh
mise use node@24 'npm:@antfu/ni'
mise use rust@stable cargo:starship
```

See [Backends](dev-tools/backends/index.md) for the other sources mise can install
from. [`mise edit`](cli/edit.md) opens an interactive editor for `mise.toml`
that can search the registry for tools.

<a id="mise-toml-configuration"></a>
## Keep personal settings local

`mise.toml` is shared with everyone who clones the project. Put your own
overrides, such as a different version for testing or a local
`DATABASE_URL`, in `mise.local.toml` next to it, and add that file to
`.gitignore`:

```sh
mise use --env local node@26
echo 'mise.local.toml' >> .gitignore
```

mise merges the config files in the current directory and every parent
directory, plus your global config. Files closer to the current directory win:

1. `~/.config/mise/config.toml`: your global defaults
2. `~/work/mise.toml`: settings for every project under `~/work`
3. `~/work/app/mise.toml`: the shared project config
4. `~/work/app/mise.local.toml`: your personal overrides for the project

Run [`mise config ls`](cli/config/ls.md) to see which files are active, and
see [Config files](configuration.md#mise-toml) for every location mise
reads.

`mise.local.toml` is plain text: the name does not encrypt it or keep it out of
Git. Keep secrets out of committed config, and use a
[secret provider](environments/secrets/index.md) for values that must stay private.

## Share the setup

Commit `mise.toml`. To record the exact versions and download checksums that the
requests resolved to, create a lockfile and commit it too:

```sh
mise lock
git add mise.toml mise.lock
```

See [Lockfile](dev-tools/mise-lock.md) for updating and enforcing it. If the
config uses a feature from a recent mise release, require that release with
[`min_version`](configuration.md#minimum-mise-version) instead of asking
everyone to install one exact version:

`mise.toml`:

```toml
min_version = "2026.10.0"
```

After cloning, a teammate reads the project's config, since tasks, hooks and
`[env]` can run code, then runs:

```sh
mise install    # installs the declared tools and trusts the project
mise tasks ls   # lists the project's tasks
```

See [Configuration trust](security.md#configuration-trust) for what trust
allows.

For contributors who do not have mise, commit a wrapper script that downloads a
pinned mise release on first use:

```sh
mise generate install-script --localize --write
./bin/mise install
```

The [CI page](continuous-integration.md#bootstrapping) covers the wrapper's
options, including a Windows launcher.

<a id="tasks"></a>
## Run project commands as tasks

Wrap the commands the project already runs, so they get mise's tools and
environment:

`mise.toml`:

```toml
[tasks]
build = "npm run build"
test = "npm test"
```

```sh
mise run test
```

`mise run test` installs missing tools, sets `[env]`, then runs `npm test`,
with or without shell activation.

A task can also be an executable script in `mise-tasks/`. Do not define the
same task name in both `mise.toml` and `mise-tasks/`:

`mise-tasks/build`:

```sh
#!/usr/bin/env bash
npm run build
```

On Unix, make the script executable with `chmod +x mise-tasks/build`. File
tasks can declare flags and arguments in `#USAGE` comments; mise parses them,
adds `--help`, and completes them in your shell. See
[Task arguments](tasks/task-arguments.md).

To call executables from the project's npm packages directly, add
`node_modules/.bin` to `PATH` for the project:

`mise.toml`:

```toml
[env]
_.path = "./node_modules/.bin"
```

The path is relative to the directory that holds `mise.toml`, so it also works
from subdirectories. See [Environment variables](environments/index.md) for more.

<a id="upgrading-dev-tools"></a>
## Keep tools current

[`mise outdated`](cli/outdated.md) lists tools with newer versions, and
[`mise upgrade`](cli/upgrade.md) installs them within the requests in
`mise.toml`. See [Upgrade tools](dev-tools/index.md#upgrade-tools) for `--bump`,
lockfiles and automatic updates.

<a id="common-commands"></a>
## Everyday commands

| Goal                           | Command                                                                                |
| ------------------------------ | -------------------------------------------------------------------------------------- |
| Show active config files       | [`mise config ls`](cli/config/ls.md)                                                |
| Inspect selected tool versions | [`mise ls --current`](cli/ls.md)                                                    |
| Find available releases        | [`mise ls-remote TOOL`](cli/ls-remote.md)                                           |
| See tools with updates         | [`mise outdated`](cli/outdated.md)                                                  |
| List project tasks             | [`mise tasks ls`](cli/tasks/ls.md)                                                  |
| Diagnose environment problems  | [`mise doctor`](cli/doctor.md)                                                      |
| Update mise itself             | [`mise self-update`](cli/self-update.md), or the package manager used to install it |

<a id="final-thoughts"></a>
## Further reading

- [Dev tools](dev-tools/index.md): versions, backends and tool options
- [Environments](environments/index.md): variables, `.env` files and secrets
- [Tasks](tasks/index.md)
- [Configuration](configuration.md) and [Settings](configuration/settings.md)
- [Registry](registry.md): short names such as `node` and the backend each maps to
- [CLI reference](cli/index.md)
