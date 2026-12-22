<a id="deps-in-mise-toml"></a>
# `deps` in mise.toml

Part of the [mise.toml reference](../reference.md), generated from https://mise.jdx.dev/schema/mise.json. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list.

Type: `table`, experimental

configure deps providers.

- `deps.disable` (`string[]`): Disable specific deps providers.
- `deps.npm` (`table`): Prepare provider configuration.
- `deps.npm.auto` (`boolean`): Auto-run before `mise x` and `mise run`. Default: `false`.
- `deps.npm.run` (`string`): Command to run when stale.
- `deps.npm.sources` (`string[]`): Files/patterns to check for changes.
- `deps.npm.outputs` (`string[]`): Files/directories that should be newer than sources.
- `deps.npm.env` (`table`): Environment variables to set.
- `deps.npm.env.<NAME>` (`string`): value of this environment variable.
- `deps.npm.dir` (`string`): Working directory for the command.
- `deps.npm.description` (`string`): Description shown in output.
- `deps.npm.depends` (`string[]`): Other deps providers that must complete before this one runs.
- `deps.npm.timeout` (`string`): Timeout for the run command (e.g., "30s", "5m", "1h").
- `deps.yarn` (`table`): Prepare provider configuration.
- `deps.yarn.upgrade` (`table`): Optional provider for mise deps upgrade, independent of installation.
- `deps.yarn.upgrade.files` (`string[]`): Existing project-relative text files.
- `deps.yarn.upgrade.run` (`string`): Shell command to run during an upgrade.
- `deps.yarn.upgrade.plan` (`string`): Read a JSON request on stdin and print an array of proposed changes.
- `deps.yarn.upgrade.apply` (`string`): Read the selected changes on stdin and update the files.
- `deps.yarn.upgrade.plugin` (`string`): Installed plugin name. No plugin is installed automatically.
- `deps.yarn.auto` (`boolean`): Auto-run before `mise x` and `mise run`. Default: `false`.
- `deps.yarn.run` (`string`): Command to run when stale.
- `deps.yarn.sources` (`string[]`): Files/patterns to check for changes.
- `deps.yarn.outputs` (`string[]`): Files/directories that should be newer than sources.
- `deps.yarn.env` (`table`): Environment variables to set.
- `deps.yarn.env.<NAME>` (`string`): value of this environment variable.
- `deps.yarn.dir` (`string`): Working directory for the command.
- `deps.yarn.description` (`string`): Description shown in output.
- `deps.yarn.depends` (`string[]`): Other deps providers that must complete before this one runs.
- `deps.yarn.timeout` (`string`): Timeout for the run command (e.g., "30s", "5m", "1h").
- `deps.pnpm` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.bun` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.aube` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.deno` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.go` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.pip` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.poetry` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.uv` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.bundler` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.composer` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.dart` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.flutter` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.git-submodule` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.
- `deps.cargo` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.github-actions` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.docker` (`table`): Prepare provider configuration. Same keys as `deps.npm`.
- `deps.<key>` (`table`): Prepare provider configuration. Same keys as `deps.yarn`.

## Examples

### `deps`

```toml
[settings]
experimental = true

[tools]
node = "24"

[deps.npm]
auto = true

[deps.uv]
auto = true
```

<a id="deps-disable"></a>
### `deps.disable`

```toml
[deps]
disable = ["npm"]
```

<a id="deps-npm"></a>
### `deps.npm`

```toml
# Run `npm install` automatically when package-lock.json changes
[deps.npm]
auto = true
```

<a id="deps-npm-auto"></a>
### `deps.npm.auto`

```toml
[deps.npm]
auto = true
```

<a id="deps-yarn"></a>
### `deps.yarn`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.yarn]
auto = true
```

<a id="deps-pnpm"></a>
### `deps.pnpm`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.pnpm]
auto = true
```

<a id="deps-bun"></a>
### `deps.bun`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.bun]
auto = true
```

<a id="deps-aube"></a>
### `deps.aube`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.aube]
auto = true
```

<a id="deps-deno"></a>
### `deps.deno`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.deno]
auto = true
```

<a id="deps-go"></a>
### `deps.go`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.go]
auto = true
```

<a id="deps-pip"></a>
### `deps.pip`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.pip]
auto = true
```

<a id="deps-poetry"></a>
### `deps.poetry`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.poetry]
auto = true
```

<a id="deps-uv"></a>
### `deps.uv`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.uv]
auto = true
```

<a id="deps-bundler"></a>
### `deps.bundler`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.bundler]
auto = true
```

<a id="deps-composer"></a>
### `deps.composer`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.composer]
auto = true
```

<a id="deps-dart"></a>
### `deps.dart`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.dart]
auto = true
```

<a id="deps-flutter"></a>
### `deps.flutter`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.flutter]
auto = true
```

<a id="deps-git-submodule"></a>
### `deps.git-submodule`

```toml
# Run this provider before `mise exec` and `mise run` when it is stale
[deps.git-submodule]
auto = true
```

<a id="deps-cargo"></a>
### `deps.cargo`

```toml
[deps.cargo]
run = "cargo fetch --locked"
sources = ["Cargo.toml", "Cargo.lock"]
```

<a id="deps-github-actions"></a>
### `deps.github-actions`

```toml
# Optional installation hook, independent of the built-in upgrade command
[deps.github-actions]
run = "jactionlint"
sources = [".github/workflows/*.yml"]
```

<a id="deps-docker"></a>
### `deps.docker`

```toml
# Optional installation hook, independent of the built-in upgrade command
[deps.docker]
run = "docker build -t local-app ."
sources = ["Dockerfile"]
```

<a id="deps-key"></a>
### `deps.<key>`

```toml
# A provider of your own
[deps.protos]
sources = ["proto/**/*.proto"]
outputs = ["gen/**/*"]
run = "buf generate"
```
