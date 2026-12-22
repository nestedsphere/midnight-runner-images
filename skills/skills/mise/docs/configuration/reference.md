<a id="mise-toml-reference"></a>
# mise.toml reference

Every key mise reads from a mise.toml, generated from https://mise.jdx.dev/schema/mise.json,
with a file for each top-level section. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list. The same reference as a
page you can filter and browse: https://mise.jdx.dev/configuration/reference.html

## Tools

- [`tools`](reference/tools.md): dev tools to use (305 keys). Guide: [Dev tools](../dev-tools/index.md)
- [`tool_alias`](reference/tool_alias.md): Tool version aliases (5 keys). Guide: [Tool aliases](../dev-tools/aliases.md)
- [`tool_config`](reference/tool_config.md): policy for tools declared by this config root (1 key). Guide: [Tool policy](../configuration.md#tool-config)
- [`plugins`](reference/plugins.md): plugins to use (1 key). Guide: [Plugins](../configuration.md#plugins)
- [`wrappers`](reference/wrappers.md): commands that intercept a binary name before delegating to the active toolset (5 keys). Guide: [Command wrappers](../dev-tools/shims.md#command-wrappers)

## Environment

- [`env`](reference/env.md): environment variables to set (34 keys). Guide: [Environment variables](../environments/index.md)
- [`vars`](reference/vars.md): variables to set for use in config templates (15 keys). Guide: [Config variables](vars.md)
- [`redactions`](reference/redactions.md): env or vars keys to redact from logs. Guide: [Redaction](../environments/secrets/index.md#redaction)
- [`secrets`](reference/secrets.md): Sources for mise secrets: values resolved only when mise starts a task or `mise x` command that was granted them. Project config only. (2 keys). Guide: [fnox](../environments/secrets/fnox.md)

## Tasks

- [`tasks`](reference/tasks.md): task runner tasks (110 keys). Guide: [Tasks](../tasks/index.md)
- [`task_config`](reference/task_config.md): configuration for task execution and management (19 keys). Guide: [Task configuration](../tasks/task-configuration.md#task-config-options)
- [`task_templates`](reference/task_templates.md): task templates that can be extended by tasks via extends (52 keys). Guide: [Task templates](../tasks/templates.md)
- [`monorepo`](reference/monorepo.md): configuration for monorepo task discovery (16 keys). Guide: [Monorepo tasks](../tasks/monorepo.md)
- [`monorepo_root`](reference/monorepo_root.md): marks this config as a monorepo root for task path syntax. Guide: [Monorepo tasks](../tasks/monorepo.md)

## Hooks and shell

- [`hooks`](reference/hooks.md): hooks to run on events like cd, enter, leave (19 keys). Guide: [Hooks](../hooks.md)
- [`watch_files`](reference/watch_files.md): files to watch for changes and run scripts when modified (4 keys). Guide: [Hooks](../hooks.md)
- [`shell_alias`](reference/shell_alias.md): shell aliases (1 key). Guide: [Shell aliases](../shell-aliases.md)

## Config file

- [`settings`](reference/settings.md): mise settings. Guide: [Settings](settings.md)
- [`include`](reference/include.md): config files merged into this one, ranking just below it: a local path (relative to this file), `git::<url>//<path>.toml?ref=<ref>` `oci::<registry>/<repo>[:tag|@sha256:<digest>]` (the artifact holds a mise.toml) or zip::<http(s) url> (a zip archive with a mise.toml at its root). Paranoid mode requires a commit sha or digest for remote includes (so it rejects zip::) and rejects local ones; otherwise a branch or tag is refreshed after fetch_remote_versions_cache. Guide: [include](../configuration.md#include)
- [`min_version`](reference/min_version.md): minimum version of mise required to use this config (2 keys). Guide: [Minimum mise version](../configuration.md#minimum-mise-version)
- [`doctor`](reference/doctor.md): Project diagnostic checks, run explicitly with mise doctor project. (10 keys). Guide: [Project diagnostics](project-diagnostics.md)
- [`_`](reference/_.md): free-form data for your own use; mise never reads it. Guide: [Free-form data](../configuration.md#free-form-data)

## Project services

- [`deps`](reference/deps.md): configure deps providers (46 keys). Guide: [Project dependencies](../dev-tools/deps.md)
- [`oci`](reference/oci.md): configuration for `mise oci build` (16 keys). Guide: [OCI images](../dev-tools/mise-oci.md)
- [`daemons`](reference/daemons.md): Project daemons: custom pitchfork commands or managed presets. (38 keys). Guide: [Daemons](../daemons.md)
- [`daemon_groups`](reference/daemon_groups.md): Named groups of project daemons. Members are daemon names or other group names declared in the same project. (2 keys). Guide: [Daemon groups](../daemons.md#groups)
- [`daemons_settings`](reference/daemons_settings.md): Project-wide daemon options. (2 keys). Guide: [Ports, URLs, and worktrees](../daemons/worktrees.md#namespaces)
- [`daemon_providers`](reference/daemon_providers.md): Shared servers owned by the user. Only allowed in global configuration. (16 keys). Guide: [Share daemons across projects](../daemons/sharing.md)

## Machine setup

- [`bootstrap`](reference/bootstrap.md): machine-global bootstrapping (system packages, repos, macOS defaults, launchd agents, login shell) (610 keys). Guide: [Bootstrap](../bootstrap.md)
- [`dotfiles`](reference/dotfiles.md): dotfiles applied with `mise dotfiles apply` or `mise bootstrap`, keyed by target path or a logical name when every variant overrides the target; an omitted source for the latter resolves the relative key under dotfiles.root (31 keys). Guide: [Dotfiles](../dotfiles.md)
- [`dotfile_groups`](reference/dotfile_groups.md): named directory trees of dotfiles, applied with `mise dotfiles apply` or `mise bootstrap` while [bootstrap] dotfile_groups selects them (or is unset) (36 keys). Guide: [Dotfile groups](../dotfiles/groups.md)
- [`history`](reference/history.md): dotfiles history: what is never captured, reload commands, and the setup repository (https://mise.jdx.dev/dotfiles/history.html) (11 keys). Guide: [Dotfiles history](../dotfiles/history.md)

## Other

- [`completions`](reference/completions.md): shell completions for commands that active tools provide, keyed by the command; registered while the tool is active, in shells mise is activated in (5 keys)
- [`skills`](reference/skills.md): agent skills from a GitHub repository or a local directory, linked with `mise skills sync` and keyed by the name each is linked under (10 keys)

## Deprecated

- [`alias`](reference/alias.md): custom shorthands; same keys as `tool_alias`. Guide: [Tool aliases](../dev-tools/aliases.md)
- [`dotenv`](reference/dotenv.md): dotenv file(s) to load. Deprecated; use env._.file instead. This will be removed in mise 2027.4.0.. Guide: [Environment variables](../environments/index.md)
- [`env_file`](reference/env_file.md): dotenv file(s) to load. Deprecated; use env._.file instead. This will be removed in mise 2027.4.0.. Guide: [Environment variables](../environments/index.md)
- [`env_path`](reference/env_path.md): PATH entries to add. Deprecated; use env._.path instead. This will be removed in mise 2027.4.0.. Guide: [Environment variables](../environments/index.md)
- [`experimental_monorepo_root`](reference/experimental_monorepo_root.md): deprecated alias of monorepo_root. Guide: [Monorepo tasks](../tasks/monorepo.md)
