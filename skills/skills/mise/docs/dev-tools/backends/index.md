# Backends

A backend is the source mise installs a tool from. It lists the tool's
versions, downloads or builds the version you ask for, and tells mise where the
executables are. A registry short name such as `ripgrep` picks a backend for
you; write an identifier such as `github:BurntSushi/ripgrep` to pick one
yourself.

<a id="identifiers"></a>
## Backend identifiers

<a id="what-are-backends"></a>
<a id="backend-specific-settings"></a>

An identifier is a backend name, a colon, and the tool's name within that
backend. A version request can follow `@`:

```sh
mise ls-remote github:BurntSushi/ripgrep
mise use github:BurntSushi/ripgrep@15
mise exec -- rg --version
```

In `github:BurntSushi/ripgrep@15`, `github` is the backend,
`BurntSushi/ripgrep` is the project, and `15` is the version request. `mise use`
installs ripgrep from its GitHub releases and writes the identifier to
`mise.toml`:

```toml
[tools]
"github:BurntSushi/ripgrep" = "15"
```

The part after the colon is whatever the backend uses to find the tool: an
`owner/repo` for `github:`, a package name for `npm:`, a module path for `go:`.
Each backend's page lists its forms. Tool options can follow the name in
brackets, such as `'pypi:black[extras=jupyter]'`. Options belong to a backend,
and most backends fail the install when given
[an option they do not read](../tool-options.md#unknown-options), so
check the backend's page before you add one.

Any identifier works in `mise.toml` without a registry entry; the
[registry](../../registry.md) only adds short names. Run `mise backends ls` to list
the backends your mise supports. Tools with built-in support, such as Node.js
and Python, use the `core` backend (`core:node`); see
[core tools](../../core-tools.md).

Versions are not necessarily semantic versions. Each backend decides what
`latest` and a prefix such as `20` mean; see
[version requests](../versions.md).

## Which backend to use

<a id="choose-an-installation-source"></a>
<a id="backend-types"></a>
<a id="when-to-use-each-backend"></a>
<a id="backend-capabilities-comparison"></a>

Start with the tool's registry short name: its registry entry lists the
backends that can install the tool, most preferred first, with the options the
tool needs. When you choose a backend yourself, use the first of these that
can install the tool. The order runs from backends that need nothing but mise
and can check what they download to backends that need a language toolchain or
run a plugin's code:

1. `packslip:` when the publisher signs its releases with packslip manifests.
   mise checks the signer and every artifact digest.
2. `aqua:` when the aqua registry has a recipe for the tool. The recipe names
   the asset for each platform and the checksums, signatures or provenance the
   publisher provides, so mise does not have to guess them.
3. `github:`, `gitlab:` or `forgejo:` for release assets on those forges. mise
   picks the asset for your platform by its file name, and options correct a
   wrong pick.
4. `http:` or `s3:` for archives at URLs you provide, such as ones you host
   yourself.
5. `conda:` when the tool has no self-contained release but a conda channel
   packages it. mise installs the package and its dependencies itself.
6. A language package backend when the tool ships only as a package, or when
   you need package options such as Cargo features or Python extras. You then
   supply that language's runtime or toolchain.
7. A plugin (`vfox:`, or the legacy `asdf:`) only when installing the tool
   needs custom logic. A plugin is code from its author's repository that runs
   with your permissions.

| Backend                                                                                                                           | Installs                                      | Example                            | Needs                                            |
| --------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------- | ---------------------------------- | ------------------------------------------------ |
| [packslip](packslip.md)                                                                                     | Releases with signed manifests                | `packslip:github.com/jdx/hk`       | A publisher that ships packslip manifests        |
| [aqua](aqua.md)                                                                                             | Release assets described by the aqua registry | `aqua:BurntSushi/ripgrep`          | An aqua registry entry for the tool              |
| [github](github.md), [gitlab](gitlab.md), [forgejo](forgejo.md) | Release assets from a forge                   | `github:BurntSushi/ripgrep`        | A release asset for your OS and architecture     |
| [http](http.md), [s3](s3.md)                                                          | Archives at URLs you provide                  | `http:my-tool` with a `url` option | Download URLs; S3 also needs AWS credentials     |
| [cargo](cargo.md)                                                                                           | Rust crates                                   | `cargo:eza`                        | Rust; cargo-binstall for prebuilt binaries       |
| [go](go.md)                                                                                                 | Go modules                                    | `go:github.com/DarthSim/hivemind`  | Go                                               |
| [npm](npm.md)                                                                                               | npm packages                                  | `npm:prettier`                     | Node.js to run most packages                     |
| [pypi](pypi.md) (also `pipx:`)                                                                              | Python packages                               | `pypi:black`                       | uv or pipx, and Python                           |
| [gem](gem.md)                                                                                               | Ruby gems                                     | `gem:rubocop`                      | Ruby                                             |
| [dotnet](dotnet.md)                                                                                         | .NET tools from NuGet                         | `dotnet:GitVersion.Tool`           | The .NET SDK and the tool's runtime              |
| [spm](spm.md)                                                                                               | Swift package executables                     | `spm:nicklockwood/SwiftFormat`     | Swift                                            |
| [conda](conda.md)                                                                                           | Conda packages and their dependencies         | `conda:ffmpeg`                     | Nothing else                                     |
| [spinel](spinel.md) (experimental)                                                                          | Ruby programs compiled to native executables  | `spinel:tobi/try`                  | `experimental = true`, Spinel, Git, a C compiler |
| [vfox](vfox.md)                                                                                             | Tools installed by a Lua plugin               | `vfox:version-fox/vfox-cmake`      | Trust in the plugin's code                       |
| [asdf](asdf.md) (legacy)                                                                                    | Tools installed by a shell-script plugin      | `asdf:MetricMike/asdf-awscli`      | Bash and Unix tools; not available on Windows    |
| core                                                                                                                              | Tools built into mise                         | `core:node`                        | See [core tools](../../core-tools.md)               |

Language package backends (cargo, go, npm, pypi, gem, dotnet) install
command-line tools, each into its own directory. They do not manage your
project's dependencies: keep those in `package.json`, `Cargo.toml`, `go.mod`,
`Gemfile` or `pyproject.toml`, or see
[project dependencies](../deps.md).

Verification differs by backend and by tool. A backend can check a signature or
provenance only when the publisher provides one, so read
[security](../../security.md) before you rely on a particular check.

mise no longer has the `ubi:` backend. Use the `github:` backend (or `gitlab:`
or `http:` for other hosts); see the
[ubi migration guide](ubi.md).

[Backend plugins](../../backend-plugin-development.md) add a backend of your own
that manages a family of tools under its own prefix. The registry has stricter
rules for which backends a new short name can use; see
[backend acceptance tiers](../../contributing/registry.md#backend-acceptance-tiers).

<a id="how-backend-selection-works"></a>
## How mise picks a backend

An identifier with a backend prefix, such as `aqua:BurntSushi/ripgrep`, always
uses that backend. For a short name such as `ripgrep`, mise uses the first of
these that applies:

1. A [`MISE_BACKENDS_<TOOL>`](#environment-variable-overrides) environment
   variable.
2. A [`[tool_alias]`](../aliases.md) entry that names a backend, such
   as `node = "core:node"`.
3. A plugin URL for the tool under `[plugins]` in a config file.
4. The backend recorded for the tool in [`mise.lock`](../mise-lock.md),
   when that backend can serve the requested version.
5. An installed plugin with the same name, unless its backend is disabled.
6. The first backend in the tool's registry entry that runs on this platform,
   is allowed by [`enable_backends`](#enable-backends) and
   [`disable_backends`](#disable-backends), and supports the requested
   version. Experimental backends count only with
   [`experimental = true`](../../configuration/settings.md#experimental).

`mise tool` shows the result, and `mise registry` shows the registry's list in
order:

```sh
mise tool ripgrep --backend
# aqua:BurntSushi/ripgrep
mise registry ripgrep
# aqua:BurntSushi/ripgrep cargo:ripgrep
```

When the registry moves a tool to another backend, a lockfile keeps the tool on
the backend it recorded, and mise warns that the registry has a newer one.
[`mise backends switch`](../../cli/backends/switch.md) moves those lock entries to
the registry's current backend and reinstalls the affected versions.

### Version-specific backends

A registry entry can limit a backend to part of a tool's version range. hk's
entry starts packslip at 1.58.1, so `mise use hk@1.58.0` installs from aqua and
`mise use hk@1.58.1` installs from packslip. A prefix entirely below the
boundary, such as `hk@1.57`, also uses aqua. `latest` and prefixes that span the
boundary, such as `hk@1.58`, keep the normal order.

A backend can also set an exclusive `max_version`, so that requests below it use
that backend and newer ones use the next backend in the list. These
boundaries apply only to short names: an explicit identifier ignores them, and a
matching lockfile entry keeps its recorded backend. For the registry format,
see [minimum backend versions](../../contributing/registry.md#minimum-backend-versions).

## Choose a backend yourself

<a id="configuration-and-overrides"></a>
<a id="force-backend-for-tool"></a>
<a id="registry-system"></a>

To use a particular source in one project, write its identifier as the key:

`mise.toml`:

```toml
[tools]
"aqua:BurntSushi/ripgrep" = "15"
```

To keep the short name in `[tools]` and change only its backend, add a
[tool alias](../aliases.md). Teammates get the same backend because
the alias lives in the same file:

`mise.toml`:

```toml
[tool_alias]
node = "core:node"

[tools]
node = "24"
```

<a id="environment-variable-overrides"></a>
### Environment variable override

`MISE_BACKENDS_<TOOL>` overrides the backend for one short name, ahead of
aliases, the lockfile and the registry. Use it for a single command or CI job:

```sh
# install ripgrep from GitHub releases instead of aqua
MISE_BACKENDS_RIPGREP='github:BurntSushi/ripgrep' mise install ripgrep@15
```

Write the tool name in uppercase with `-` replaced by `_`: `my-tool` becomes
`MISE_BACKENDS_MY_TOOL`. An exported override applies to every later command in
that shell, so check your environment when two machines resolve the same short
name differently.

### Disable backends

Set [`disable_backends`](../../configuration/settings.md#disable_backends) to stop
mise from resolving or installing tools through those backends. To apply it
everywhere, put it in your global config:

`~/.config/mise/config.toml`:

```toml
[settings]
disable_backends = ["asdf", "vfox"]
```

`mise settings disable_backends=asdf,vfox` writes the same setting to your
global config. It replaces the whole list, so name every backend you want
disabled.

Short names then skip those backends in their registry list, and installing an
explicit identifier such as `asdf:owner/asdf-tool` fails. Versions already
installed stay on disk, keep their shims, and work again if you enable the
backend. To list the bins for those shims, reshim still runs the
`list-bin-paths` script or hooks of an installed or `path:` asdf or vfox plugin
tool. mise
never uses the asdf backend on Windows, whatever this setting says.

<a id="enable-backends"></a>
### Allow only some backends

Set [`enable_backends`](../../configuration/settings.md#enable_backends) to list
the only backends mise may use. A backend mise adds later stays off until you
add it to the list. Core tools such as `node` and `python` use the `core`
backend:

`mise.toml`:

```toml
[settings]
enable_backends = ["core", "aqua", "github"]
```

A short name then skips registry backends that are not listed, so `fnox`,
whose registry entry lists `packslip` before `github`, installs from
`github:jdx/fnox`. An identifier whose backend is not listed fails:

```sh
mise install gem:rake
# mise ERROR backend gem is not listed in enable_backends
```

`disable_backends` still applies to the backends in the list. An empty list,
the default, allows every backend. The setting checks the backend each tool is
configured with, not tools a backend runs itself, such as the `node` that the
`npm` backend uses.

## Troubleshooting

<a id="verify-the-result"></a>
<a id="troubleshooting-backend-issues"></a>
<a id="debug-backend-selection"></a>

These commands show why a short name resolved the way it did:

```sh
mise tool node --backend   # the backend mise uses
mise registry node         # the registry's backends, in order
mise plugins ls            # installed plugins, which can replace the registry choice
mise config ls             # config files that apply in this directory
mise ls --current          # selected versions and where each was set
```

A version listed by `mise ls-remote` can still lack a build for your OS and
architecture. After `mise use`, run the tool with
`mise exec -- <command> --version`. If mise cannot find a matching asset, the
backend's page lists its platform and asset options. If selection is right but
installation fails, check the backend's requirements and authentication.
`MISE_DEBUG=1 mise install <tool>` adds diagnostic output; remove credentials
from it before you share it.

To make installs reproducible, record resolved versions and checksums in
[`mise.lock`](../mise-lock.md).
