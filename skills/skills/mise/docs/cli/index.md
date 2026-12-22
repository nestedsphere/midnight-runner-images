# `mise`

**Author:** Jeff Dickey <@jdx>

**Usage:** `mise [FLAGS] [COMMAND | TASK] [ARGS]…`

Use `mise COMMAND --help` for the help shipped with your installed version. Put mise
flags before a task name; arguments after the name are passed to that task.
Square brackets mark optional input, angle brackets mark required input, and `…`
means the argument can repeat. Do not type those notation characters.

## Arguments
- **`[TASK]`** — Task to run

  Shorthand for `mise run <TASK>`.

## Global Flags

These flags provide shared context. A command can define its own flag with the same
name, so consult that command's page for placement and meaning. Effect labels describe
the command's intended operation; configuration evaluation, caches, and required tool
installation can still have side effects. They are not sandbox guarantees.

- **`-C --cd <DIR>`** — Run as if mise were started in DIR
- **`-E --env <ENV>`** — Load the `mise.<ENV>.toml` config files (same as MISE_ENV)

  Repeat the flag or separate names with commas to load several environments.
- **`-j --jobs <JOBS>`** — How many jobs to run in parallel; defaults to the `jobs` setting

  Values below 1 are treated as 1.

  **Environment Variable:** `MISE_JOBS`
- **`-q --quiet`** — Suppress non-error messages

  **Environment Variable:** `MISE_QUIET`
- **`-v --verbose`** — Show extra output (use -vv for even more)
- **`-y --yes`** — Answer yes to all confirmation prompts
- **`--raw`** — Connect tasks and install commands directly to the terminal

  Commands then run one at a time. Same as `MISE_RAW=1` or the `raw` setting.
- **`--locked`** — Require download URLs from the lockfile when installing

  Installing fails when the lockfile has no pre-resolved URL for a tool on the current platform, so mise does not call the GitHub or aqua registry APIs to find one. Same as `MISE_LOCKED=1` or the `locked` setting.
- **`--silent`** — Suppress all task output and mise non-error messages

## Flags
- **`--no-config`** — Do not load any config files

  Same as `MISE_NO_CONFIG=1`.
- **`--no-env`** — Do not load environment variables from config files

  Same as `MISE_NO_ENV=1`.
- **`--no-hooks`** — Do not run hooks from config files

  Same as `MISE_NO_HOOKS=1`.
- **`-h --help`** — Print help

## Subcommands

Choose a command family below. Its page lists the available subcommands.

### Install and inspect tools

- [`mise use`](use.md) — Install a tool and add it to configuration
- [`mise install`](install.md) — Install the tools in your config, or specific tool versions
- [`mise install-into`](install-into.md) — Install a tool version into a directory outside mise
- [`mise installs`](installs.md) — [experimental] Inspect and choose identity-layout installations
- [`mise uninstall`](uninstall.md) — Remove installed tool versions
- [`mise unuse`](unuse.md) — Remove tool requests from config files and prune unused installations
- [`mise upgrade`](upgrade.md) — Upgrade outdated tools
- [`mise outdated`](outdated.md) — Show outdated tool versions
- [`mise lock`](lock.md) — Create or refresh lockfile versions, checksums, and download URLs
- [`mise sbom`](sbom.md) — Print a software bill of materials (SBOM) for the project's tools
- [`mise latest`](latest.md) — Print the latest version that matches a version request
- [`mise ls`](ls.md) — List installed and active tool versions
- [`mise ls-remote`](ls-remote.md) — List tool versions available to install
- [`mise tool`](tool.md) — Show information about a tool
- [`mise where`](where.md) — Show the install directory of a tool version
- [`mise which`](which.md) — Show the path a tool's executable resolves to
- [`mise bin-paths`](bin-paths.md) — List the bin directories of the active tools
- [`mise registry`](registry.md) — List registry shorthand names and their backends
- [`mise search`](search.md) — Search for available tools
- [`mise backends`](backends.md) — Manage backends
- [`mise link`](link.md) — Symlink a tool version into mise
- [`mise sync`](sync.md) — Use tool versions installed by other version managers
- [`mise prune`](prune.md) — Delete tool versions that nothing uses
- [`mise reshim`](reshim.md) — Create shims for executables provided by installed tools
- [`mise tool-stub`](tool-stub.md) — Run a tool stub file
- [`mise packslip`](packslip.md) — Inspect and reset the signers mise has pinned for packslip tools

### Shell and environment

- [`mise activate`](activate.md) — Print the script to activate mise in an interactive shell
- [`mise deactivate`](deactivate.md) — Print the script to disable mise in the current shell session
- [`mise completion`](completion.md) — Generate shell completions
- [`mise en`](en.md) — Start a subshell with mise's tools and environment
- [`mise env`](env.md) — Print the environment for the current configuration
- [`mise exec`](exec.md) — Run a command with mise's tools and environment
- [`mise shell`](shell.md) — Set a tool version for the current shell session
- [`mise set`](set.md) — Set, show, or list environment variables in mise.toml
- [`mise unset`](unset.md) — Remove environment variables from mise.toml
- [`mise vars`](vars.md) — List, set, and ask for config vars
- [`mise shell-alias`](shell-alias.md) — Manage shell aliases
- [`mise tool-alias`](tool-alias.md) — Manage tool backend and version aliases
- [`mise secrets`](secrets.md) — [experimental] Inspect the project's secrets source
- [`mise token`](token.md) — Show which Git provider token mise uses
- [`mise ssh`](ssh.md) — Open an SSH session, optionally borrowing read-only GitHub access

### Tasks and project automation

- [`mise run`](run.md) — Run tasks and their dependencies
- [`mise tasks`](tasks.md) — Manage tasks
- [`mise watch`](watch.md) — Run tasks and rerun them when files change
- [`mise deps`](deps.md) — [experimental] Manage project dependencies
- [`mise daemons`](daemons.md) — [experimental] Manage project daemons with pitchfork
- [`mise generate`](generate.md) — Generate project files such as CI workflows, git hooks, and scripts

### Machine setup and images

- [`mise bootstrap`](bootstrap.md) — Set up this machine from your mise config
- [`mise dotfiles`](dotfiles.md) — Deploy, track, and sync dotfiles
- [`mise oci`](oci.md) — [experimental] Build, push, and run OCI images of a project's tools

### Configuration and diagnostics

- [`mise config`](config.md) — Manage config files
- [`mise edit`](edit.md) — Edit mise.toml interactively
- [`mise fmt`](fmt.md) — Format mise TOML configuration
- [`mise settings`](settings.md) — Manage settings
- [`mise trust`](trust.md) — Mark a config file as trusted
- [`mise untrust`](untrust.md) — Remove explicit trust for a config
- [`mise doctor`](doctor.md) — Check your mise setup for problems
- [`mise cache`](cache.md) — Manage the mise cache
- [`mise version`](version.md) — Show the version of mise
- [`mise self-update`](self-update.md) — Update mise itself
- [`mise implode`](implode.md) — Remove the mise CLI and all related data

### Plugins

- [`mise plugins`](plugins.md) — Manage plugins
- [`mise test-tool`](test-tool.md) — Test that a tool installs and runs

### Integrations and community

- [`mise mcp`](mcp.md) — Run the Model Context Protocol server over stdin/stdout
- [`mise skills`](skills.md) — Add, remove, list and link agent skills
- [`mise patrons`](patrons.md) — Show the individuals supporting mise as Patron-tier members
- [`mise sponsors`](sponsors.md) — Show the companies sponsoring mise and the jdx.dev open source tools

### Other commands

- [`mise audit`](audit.md) — Check tool versions for known vulnerabilities
- [`mise lsp`](lsp.md) — Run the language server for mise config files over stdin/stdout
- [`mise status`](status.md) — Summarize what mise sets up here

## Configuration

- [Settings](configuration.md)
