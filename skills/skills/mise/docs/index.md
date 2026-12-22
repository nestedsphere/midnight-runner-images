# mise-en-place

> Dev tools, env vars, and tasks in one CLI

Each link is a page of the mise documentation as Markdown.
https://mise.jdx.dev/llms-full.txt has every page in one file. mise also holds these
pages for the version that is installed, as a skill for coding agents:
`mise skills ls` prints where.

## Start here

- [Getting started](getting-started.md): Install mise, then give a project its own Node.js version, environment variable, and task.
- [Installing mise](installing-mise.md): Install mise on macOS, Linux, or Windows, verify the executable, and keep it up to date.
- [Shell setup](shell-setup.md): Add mise activation to bash, zsh, fish, PowerShell, Nushell, Xonsh, or Elvish, and install shell completions.
- [Existing projects](walkthrough.md): Adopt mise in an existing repository, share the setup with your team, and run the project's commands as tasks.
- [Editors and IDEs](ide-integration.md): Connect your editor, language servers, debugger, and dev containers to the tools mise manages.
- [Continuous integration](continuous-integration.md): Use the same mise.toml in CI and development so both environments select the same tools.
- [Docker](mise-cookbook/docker.md): Run mise in Docker: choose an official image, install project tools during a build, and share tools between users.
- [Coding agents](agents.md): Put a project's mise tools and environment variables on the PATH of a coding agent's non-interactive shell, with a tested Claude Code hook.
- [AI assistants (MCP)](mcp.md): Connect an AI assistant to a project's mise tools, tasks, environment, and config through the mise MCP server.

## Dev tools

- [Overview](dev-tools/index.md): Install tools such as Node.js and Python, pick their versions per project, and upgrade or remove them.
- [Version requests and version files](dev-tools/versions.md): Write version requests such as 24, latest or prefix:1.20, and choose which version files mise reads.
- [Tool options](dev-tools/tool-options.md): Set options on a tool in mise.toml or on the command line, such as its platforms, install dependencies, install environment, and postinstall command.
- [Registry](registry.md): Look up the short tool names mise knows and the backends each one installs from.
- [Backends](dev-tools/backends/index.md): Choose a tool's backend, write backend identifiers, and control which backend a short name uses.
- [aqua](dev-tools/backends/aqua.md): Install prebuilt release binaries from aqua registry recipes, with signature and provenance checks.
- [asdf (legacy)](dev-tools/backends/asdf.md): Install tools with legacy asdf plugins, Git repositories of shell scripts, on Linux and macOS.
- [cargo](dev-tools/backends/cargo.md): Install Rust command-line tools from crates.io or Git, as prebuilt binaries or built with Cargo.
- [conda](dev-tools/backends/conda.md): Install conda packages and their dependencies from conda-forge or another channel, without conda.
- [dotnet](dev-tools/backends/dotnet.md): Install .NET command-line tools from NuGet with dotnet tool install, each into its own directory.
- [forgejo](dev-tools/backends/forgejo.md): Install prebuilt tools from Forgejo release assets on Codeberg or another Forgejo server.
- [gem](dev-tools/backends/gem.md): Install Ruby command-line applications from RubyGems, each in its own directory and GEM_HOME.
- [github](dev-tools/backends/github.md): Install prebuilt tools from GitHub releases, with the asset options gitlab and forgejo share.
- [gitlab](dev-tools/backends/gitlab.md): Install prebuilt tools from GitLab release links on gitlab.com or a self-managed instance.
- [go](dev-tools/backends/go.md): Build and install Go command-line packages with go install, using the Go version configured in mise.
- [http](dev-tools/backends/http.md): Install a binary, script or archive from a URL, with URL templates, version lists and checksums.
- [npm](dev-tools/backends/npm.md): Install npm command-line packages, each in its own directory, with the embedded aube installer.
- [packslip](dev-tools/backends/packslip.md): Install tools from signed packslip releases, with publisher verification, checksum checks, and version-matched completions and skills.
- [Verification and policy](dev-tools/packslip-verification.md): Understand how mise finds packslip releases, verifies their publishers, enforces trust policies, and picks a build for your platform.
- [Man pages, completions, and skills](dev-tools/packslip-resources.md): Use the man pages, shell completions, and agent skills a packslip release declares, matched to the tool version active in each project.
- [pypi](dev-tools/backends/pypi.md): Install Python command-line applications from PyPI or Git into isolated environments.
- [s3](dev-tools/backends/s3.md): Install tools from Amazon S3 or S3-compatible storage such as MinIO, using your AWS credentials.
- [spinel (experimental)](dev-tools/backends/spinel.md): Compile a Ruby command-line tool from GitHub into a native executable with Spinel.
- [spm](dev-tools/backends/spm.md): Install Swift package executables from GitHub or GitLab, from an artifact bundle or a source build.
- [vfox](dev-tools/backends/vfox.md): Install tools with vfox plugins: Lua plugins that run on Linux, macOS and Windows.
- [Shims](dev-tools/shims.md): Choose between shell activation, shims and mise exec, and run the right tool version from editors and scripts.
- [Tool aliases](dev-tools/aliases.md): Use [tool_alias] to point a tool name at a different backend or give a version request a stable name.
- [Tool stubs](dev-tools/tool-stubs.md): Commit an executable file that names one tool and version, so ./bin/tool installs and runs it through mise.
- [Self-updating tools](dev-tools/self-updating-tools.md): Update a self-updating tool, such as a coding agent, through mise and move its running sessions to the new version.
- [Lockfile (mise.lock)](dev-tools/mise-lock.md): Lock resolved tool versions and artifact checksums for reproducible installations.
- [mise.lock reference](dev-tools/mise-lock-reference.md): Look up the mise.lock format: format versions, entry fields, platform keys, dependency sidecars, and lock-entry precedence.
- [Git provider tokens](dev-tools/github-tokens.md): Set GitHub, GitLab, and Forgejo tokens for private releases, self-hosted instances, and higher API rate limits.
- [System installs](dev-tools/system-installs.md): Install tools into a shared system directory so every user account on a machine can run one copy.
- [OCI images (experimental)](dev-tools/mise-oci.md): Build container images from a project's mise.toml with one OCI layer per tool, then run them locally or push them to a registry.
- [Identity install layout (experimental)](dev-tools/install-layout.md): Name each tool installation by what it is, so shorthands share one install and variants of one version coexist.
- [Migrating from asdf](dev-tools/comparison-to-asdf.md): Move projects and personal defaults from asdf to mise, with command equivalents and the differences to expect.

## Languages

- [Core tools overview](core-tools.md): Install Node.js, Python, Go, Java and other languages with installers built into mise, no plugin needed.
- [Bun](lang/bun.md): Install Bun with mise and select its version from mise.toml, .bun-version, or package.json.
- [Deno](lang/deno.md): Install Deno with mise and select its version from mise.toml, .deno-version, or package.json.
- [.NET](lang/dotnet.md): Install .NET SDKs and runtimes with mise, selected by global.json or isolated per version.
- [Elixir](lang/elixir.md): Install Elixir with mise from Hex's precompiled builds, paired with a compatible Erlang/OTP.
- [Erlang](lang/erlang.md): Install Erlang/OTP with mise from precompiled builds where available, or from source with kerl.
- [Go](lang/go.md): Install Go with mise, read toolchain lines from go.mod and go.work, and manage GOROOT and GOBIN.
- [Java](lang/java.md): Install JDKs from Temurin, Zulu, Corretto and other vendors with mise, and set JAVA_HOME.
- [Node.js](lang/node.md): Install Node.js with mise, read .nvmrc or package.json, and pin npm, pnpm, or Yarn per project.
- [Python](lang/python.md): Install Python with mise, select it per project, and create or activate a virtualenv automatically.
- [Ruby](lang/ruby.md): Install Ruby with mise from precompiled binaries or ruby-build, and select it per project.
- [Rust](lang/rust.md): Install Rust toolchains with mise through rustup, with components, targets and rust-toolchain.toml.
- [Swift](lang/swift.md): Install the swift.org Swift toolchains for macOS and Linux with mise and select one per project.
- [Zig](lang/zig.md): Install Zig with mise from ziglang.org or its mirrors, including nightly and Mach versions.

## Environments

- [Environment variables](environments/index.md): Set project environment variables in mise.toml, load them from files and scripts, and add directories to PATH.
- [Secrets](environments/secrets/index.md): Choose how to supply secret values to a project, and mask sensitive values in task output and CI logs.
- [fnox (experimental)](environments/secrets/fnox.md): Use fnox as a project's secrets source: tasks receive only the secrets they list, and --secrets grants a secret for one command.
- [SOPS files](environments/secrets/sops.md): Commit SOPS-encrypted .env.json, .env.yaml or .env.toml files and load their values with env._.file.
- [age values (experimental)](environments/secrets/age.md): Encrypt individual environment variables in mise.toml with age, and decrypt them when mise loads the environment.
- [Shell aliases](shell-aliases.md): Define shell aliases in mise.toml that mise sets when you enter a project and removes when you leave.
- [Hooks](hooks.md): Run commands when an activated shell changes directory or sees a watched file change, or when mise installs or removes tools.
- [Migrating from direnv](direnv.md): Move .envrc settings into mise.toml and remove direnv from a project that mise now manages.

## Tasks

- [Overview](tasks/index.md): Run builds, tests, and deployments with your project's tools and environment.
- [TOML tasks](tasks/toml-tasks.md): Define short commands and task groups in the [tasks] table of mise.toml.
- [File tasks](tasks/file-tasks.md): Write tasks as executable scripts in a task directory and configure them with #MISE comments.
- [Task arguments](tasks/task-arguments.md): Define task arguments and flags with a usage spec to get parsing, validation, --help, and completions.
- [Running tasks](tasks/running-tasks.md): Run tasks with mise run, select them by name or pattern, pass arguments, and control parallelism and output.
- [Task discovery and precedence](tasks/task-discovery.md): Control where mise looks for tasks, how included and remote task files load, and which definition wins when names collide.
- [Dependencies and execution order](tasks/architecture.md): Order tasks with depends, wait_for, depends_post and run steps, and debug how mise schedules them.
- [Task templates](tasks/templates.md): Share commands, tools, environment variables, and dependencies across tasks by extending a named task template.
- [Built-in shell (experimental)](tasks/builtin-shell.md): Run task scripts with mise's built-in shell, so a task written for sh works the same on Windows, macOS and Linux without bash.
- [Matrix runs (experimental)](tasks/matrix.md): Run a task once per combination of tool versions, locally and as one CI job per combination.
- [Task caching](tasks/caching.md): Skip tasks whose inputs have not changed, and restore earlier results from mise's experimental artifact cache.
- [Remote task cache](tasks/remote-cache.md): Share task cache results between CI and developer machines through a self-hosted cache server.
- [Remote cache protocol](tasks/remote-cache-protocol.md): Implement a server or client for version 1 of the protocol behind mise's remote task cache.
- [Remote task execution](tasks/remote-execution.md): Run a task's commands on another machine over SSH with mise run --on, and get its output and declared outputs back.
- [Monorepo tasks](tasks/monorepo.md): Run tasks across the projects in one repository with //path:task names, per-project tools and environment, and shared root configuration.
- [Workspace project graph (experimental)](tasks/workspace-graph.md): Infer projects and dependencies from Cargo, uv, Go, Gradle, and Node.js workspaces to run affected and upstream tasks in a monorepo.
- [Project dependencies (experimental)](dev-tools/deps.md): Run your project's package installers, such as npm install or uv sync, when their lockfiles change or their outputs go missing.
- [OpenTelemetry (experimental)](tasks/opentelemetry.md): Export OpenTelemetry traces and task output logs from mise run to Jaeger, Grafana Tempo, or any OTLP backend.
- [Task configuration reference](tasks/task-configuration.md): Look up every task property, task_config option, task environment variable, and setting that controls mise tasks.

## Daemons (experimental)

- [Overview](daemons.md): Run databases, message brokers, and development servers for a project with mise and pitchfork.
- [Set up a development stack](daemons/development-stack.md): Set up a development stack with project daemons, a stable URL for each Git worktree, and a supervisor that starts at login.
- [Service presets](daemons/presets.md): Run PostgreSQL, Redis, CockroachDB, NATS, and SpiceDB as project daemons with built-in service presets.
- [Container daemons](daemons/containers.md): Run a container image with Docker, Podman or wslc as a project daemon, with per-worktree ports, stale-container cleanup, and clean shutdown.
- [Ports, URLs, and worktrees](daemons/worktrees.md): Run the same daemons in several Git worktrees at once, with separate daemon IDs, ports, and stable HTTPS hostnames.
- [Share daemons across projects](daemons/sharing.md): Start a daemon defined in another repository, or share one PostgreSQL, CockroachDB, or NATS server across checkouts.
- [Data and cleanup](daemons/data.md): Find where daemon data and generated config live, keep data in a checkout, reset a database, and prune deleted projects.

## Bootstrap

- [Overview](bootstrap.md): Declare machine setup in mise configuration and apply it: packages, files, services, repositories, dotfiles, and tools.
- [Set up a machine](bootstrap/setup.md): Track your dotfiles, declare tools and packages, and bring a second machine to the same setup through a private Git repository.
- [Bootstrap from a repository](bootstrap/from-repository.md): Bootstrap a machine from a Git repository: a bootstrap project with --from, or global config and setup repositories with --adopt.
- [Machine modules](bootstrap/modules.md): Group optional machine setup into config environments, choose the modules each machine loads, and remove a module's resources.
- [Remote hosts](bootstrap/remote.md): Apply your bootstrap configuration to other machines over SSH, from an inventory or from ad-hoc hosts.
- [GitHub relay (mise ssh)](bootstrap/github-relay.md): Lend a remote host read-only access to private GitHub repositories for one SSH session, without copying your token to it.
- [Pull mode](bootstrap/pull.md): Keep a host converged with a configuration repository: a root service fetches it on a timer and applies only commits signed by allowed SSH keys.
- [Packages](bootstrap/packages/index.md): Declare machine-wide packages in mise.toml and install them with apt, Homebrew, WinGet, and other package managers.
- [apk](bootstrap/packages/apk.md): Install Alpine Linux packages with apk from mise.toml, including version pins.
- [apt](bootstrap/packages/apt.md): Install Debian and Ubuntu packages with apt-get from mise.toml, including version pins.
- [aur](bootstrap/packages/aur.md): Install Arch User Repository packages from mise.toml with the yay or paru AUR helper.
- [brew](bootstrap/packages/brew.md): Install Homebrew formulae into the standard Homebrew prefix, with or without Homebrew installed.
- [brew-cask](bootstrap/packages/brew-cask.md): Install Homebrew casks, such as macOS apps and fonts, from mise.toml without installing Homebrew.
- [choco](bootstrap/packages/choco.md): Install and upgrade Windows packages with Chocolatey from mise.toml, including version pins.
- [dnf](bootstrap/packages/dnf.md): Install Fedora, RHEL, Rocky Linux, and AlmaLinux packages with dnf from mise.toml.
- [flatpak](bootstrap/packages/flatpak.md): Install Flatpak apps and runtimes system-wide or for the current user from mise.toml.
- [macos-app](bootstrap/packages/macos-app.md): Install a macOS app from a vendor download or a Homebrew cask, verified by its checksum, without writing to the Homebrew prefix.
- [macports](bootstrap/packages/macports.md): Install and remove MacPorts ports on macOS with port from mise.toml.
- [mas](bootstrap/packages/mas.md): Install Mac App Store apps from mise.toml with the mas command, using numeric App Store IDs.
- [nix](bootstrap/packages/nix.md): Install Nix packages into your user profile from mise.toml, or export them as a NixOS module.
- [pacman](bootstrap/packages/pacman.md): Install and remove Arch Linux packages with pacman from mise.toml.
- [scoop](bootstrap/packages/scoop.md): Install, pin, and remove Windows apps with Scoop from mise.toml.
- [snap](bootstrap/packages/snap.md): Install, move between channels, and remove Snap packages with snapd from mise.toml.
- [winget](bootstrap/packages/winget.md): Install and upgrade Windows packages with WinGet from mise.toml, including version pins.
- [zypper](bootstrap/packages/zypper.md): Install and remove openSUSE and SUSE Linux Enterprise packages with zypper from mise.toml.
- [Package manager plugins](bootstrap/packages/plugins.md): Extend bootstrap packages with plugins for VS Code extensions, Helm plugins, and similar state.
- [Linux users and groups](bootstrap/accounts.md): Create, update, and remove local Linux and macOS users and groups with mise bootstrap.
- [Tools for other accounts](bootstrap/account-tools.md): Install tools as another account, such as a CI runner's service account, with mise bootstrap.
- [System files and directories](bootstrap/files.md): Write system files and directories with exact content, owner, group, and mode, using sudo only where a change needs it.
- [SSH keys and agents](bootstrap/ssh.md): Declare which public keys may log in as each user, and keep SSH client Host entries in ~/.ssh/config, with mise bootstrap.
- [Secret inputs](bootstrap/secrets.md): Declare the secret values that bootstrap templates need without storing them in mise configuration.
- [Services](bootstrap/services.md): Run your own programs and mise's built-in services in the background, or start and enable existing Linux system and user units.
- [Host firewall](bootstrap/firewall.md): Manage a Linux host firewall with nftables, firewalld, or UFW, or the macOS Application Firewall, from mise.toml.
- [Docker Compose projects](bootstrap/compose.md): Keep Docker Compose projects running, stopped, or removed on a host, after mise bootstrap installs Docker and writes their files.
- [Repeated entries](bootstrap/repeat.md): Declare bootstrap entries once and apply them once per item, with the count or list taken from a host's inventory vars.
- [Git repositories](bootstrap/repos.md): Clone Git repositories to declared paths and keep them on a branch, tag, or commit with mise bootstrap.
- [Git configuration](bootstrap/git-config.md): Set keys in your global Git configuration from mise.toml, and let mise bootstrap keep them there with git config --global.
- [Shell activation and login shell](bootstrap/shell.md): Write mise activation into bash, zsh, and fish startup files, and set your login shell, as part of mise bootstrap.
- [Xcode Command Line Tools](bootstrap/command-line-tools.md): Install the Xcode Command Line Tools on a new Mac from mise bootstrap, without the GUI dialog, so it works over SSH.
- [macOS defaults](bootstrap/macos-defaults.md): Set macOS user preferences, such as Dock, Finder, keyboard, and trackpad settings, from mise.toml as the defaults command would.
- [macOS power and host checks](bootstrap/macos-host.md): Set macOS power settings with pmset, and check host state such as FileVault, automatic login, and screen lock that mise cannot set.
- [macOS LaunchAgents](bootstrap/launchd.md): Declare macOS LaunchAgents and LaunchDaemons in mise.toml, then write and load them with launchctl.
- [systemd user units](bootstrap/systemd.md): Declare systemd user services and timers in mise.toml, then write, enable, and start them with systemctl --user.
- [Bootstrap settings plugins](bootstrap/settings-plugins.md): [experimental] Apply desktop and app settings from mise.toml through bootstrap settings plugins, such as one a Linux distro ships.

## Dotfiles

- [Overview](dotfiles.md): Track configuration files where they are, or deploy them from a dotfiles repository as links, copies, and templates.
- [Managed files](dotfiles/managed.md): Link, copy, or render configuration files from sources you maintain, and control their permissions, conflicts, and removal.
- [Groups](dotfiles/groups.md): Deploy whole directory trees of dotfiles as named groups, and choose which groups each machine applies.
- [Edit part of a file](dotfiles/edits.md): Manage one block, one line, or a few keys of a file that something else owns, and leave the rest of the file alone.
- [History](dotfiles/history.md): Save versions of your tracked dotfiles in local Git history, compare them, roll back a change, and choose what gets saved.
- [Sync across machines](dotfiles/sync.md): Share the history of your tracked dotfiles between machines through a private Git repository, and resolve sync conflicts.
- [Encrypted files](dotfiles/encryption.md): Encrypt tracked dotfiles before mise saves them to Git, choose age or SSH recipients, and remove plaintext from shared history.
- [Dotfiles reference](dotfiles/reference.md): Look up every [dotfiles] and [history] key, the keys each mode accepts, pattern and variant rules, status states, and what history saves.

## Configuration

- [mise.toml](configuration.md): Configure tools, environment variables, and tasks in mise.toml, and control where mise finds and writes config files.
- [mise.toml reference](configuration/reference.md): Look up every key mise reads from mise.toml, with its type, description and where it goes, generated from the mise.toml schema.
- [mise.toml playground](configuration/playground.md): Write a mise.toml in the browser: hover any key to see what it does, get completions for keys and values, and see mistakes as you type.
- [Language server](lsp.md): Run the mise lsp language server in your editor for diagnostics, completion, hover, formatting and task navigation in mise config files.
- [Config environments](configuration/environments.md): Load extra config files such as mise.production.toml by selecting a config environment with -E or MISE_ENV.
- [Settings](configuration/settings.md): Change how mise installs tools, loads config and runs tasks, and see which value wins when a setting is set in several places.
- [Config variables](configuration/vars.md): Define reusable values in mise.toml vars and reference them from Tera templates without exporting them to commands.
- [Tera templates](templates.md): Render config values with Tera templates: the variables, functions, filters, and tests available in mise.toml, tasks, and .miserc.toml.
- [MISE_* variables](configuration/environment-variables.md): Look up the MISE_* environment variables that are not settings: directories, logging, per-tool version overrides, and terminal output.
- [Directories](directories.md): Find where mise keeps config, installed tools, caches, and state, and which MISE_*_DIR variable moves each one.
- [Caches](cache-behavior.md): Refresh or clear the version lists, environments, and task results mise caches, and see when mise refetches them.
- [URL replacements](url-replacements.md): Rewrite the URLs mise requests with url_replacements to send downloads and release metadata through a mirror or proxy.
- [Project diagnostics](configuration/project-diagnostics.md): Declare project checks with actionable failures and run them with mise doctor project.

## Security

- [Security overview](security.md): Control which project config can run code, verify downloads, hold back new releases, and restrict the commands mise starts.
- [Paranoid mode](paranoid.md): Require content-bound trust for project config and env files, refuse unregistered plugins, and re-verify provenance, each selectable on its own.
- [Sandboxing](sandboxing.md): Restrict the files, network access, and environment variables available to commands that mise exec and mise run start.

## Plugins

- [Plugins](plugins.md): Install, configure, update and remove plugins that add tools, environment variables or package managers to mise.
- [Tool plugins](tool-plugin-development.md): Write a Lua plugin that lists, downloads, verifies and sets up the versions of one tool.
- [Backend plugins](backend-plugin-development.md): Write a Lua plugin that installs a family of tools under its own prefix, such as acme:deploy.
- [Environment plugins](env-plugin-development.md): Write a Lua plugin that sets environment variables and PATH entries from an [env] directive.
- [Package manager plugins](package-plugin-development.md): Write a Lua plugin that adds a package manager, such as VS Code extensions, to bootstrap packages.
- [Settings plugins](settings-plugin-development.md): [experimental] Write a Lua plugin that applies bootstrap settings, such as the appearance settings of a Linux desktop.
- [Plugin Lua reference](plugin-lua-modules.md): Look up the globals, metadata fields, hook files and Lua modules that mise provides to plugin hooks.
- [Publishing plugins](plugin-publishing.md): Release a mise plugin from Git or as a signed archive, test the published revision, and show users how to pin it.
- [asdf plugins (legacy)](asdf-legacy-plugins.md): Use, maintain and test shell-script asdf plugins with mise, and port them to Lua tool plugins.

## Help

- [Troubleshooting](troubleshooting.md): Diagnose problems with shell activation, tool versions, downloads, tasks, and Windows setups.
- [Error messages](errors.md): Look up a mise error or warning message to find what caused it and how to fix it.
- [FAQ](faq.md): Get short answers about mise commands, version requests, shell activation, config trust, and related tools.
- [Glossary](glossary.md): Look up the terms used across the mise docs, from backends and version requests to trust, shims, and bootstrap.

## Cookbook

- [Cookbook overview](mise-cookbook/index.md): Start from a working mise.toml for Node.js, Python, Rails, C++, Bazel, Terraform or Docker projects.
- [Tips and tricks](tips-and-tricks.md): Apply short recipes for everyday mise commands, scripts, configuration, shell prompts, and Intel tools on Apple silicon.
- [Bazel](mise-cookbook/bazel.md): Install the Bazel version a project pins in .bazelversion, or run Bazelisk, with mise.
- [C++ and CMake](mise-cookbook/cpp.md): Install CMake with mise and define configure, build and clean tasks for a C++ project.
- [Neovim](mise-cookbook/neovim.md): Highlight scripts embedded in mise.toml and metadata in file tasks, then add language-server features with otter.nvim.
- [Node.js](mise-cookbook/nodejs.md): Pin Node.js and a package manager per project, run package scripts as tasks, and replace Corepack.
- [Python](mise-cookbook/python.md): Set up Python projects with mise: a requirements.txt virtualenv, a uv project, and uv scripts with inline dependencies.
- [Ruby on Rails](mise-cookbook/ruby.md): Select Ruby from a Rails app's .ruby-version and run its Bundler and Rails commands as mise tasks.
- [Project scaffolding tasks](mise-cookbook/presets.md): Write a global mise task that adds tools and tasks to a new project, such as a Python and uv setup.
- [Terraform and OpenTofu](mise-cookbook/terraform.md): Run Terraform or OpenTofu commands for a subdirectory as mise tasks: init, check, plan and apply.

## About

- [About mise](about.md): Learn what the name mise-en-place means, who makes mise, and how to support its development.
- [Releases](releases.md): Browse every mise release with its number of changes and the issues resolved since September 2026, and learn how version numbers work.
- [Contact](contact.md): Find where to ask questions, report bugs and security issues, suggest features, and reach the mise maintainer.
- [Demo](demo.md): Watch mise run one-off commands with mise exec, install global tools, and switch Node.js versions between a global default and a project.
- [mise run: the song](mise-en-place.md): Watch the mise run music video, the mise theme song, and read the lyrics. Download the video in 1080p or 4K, or the MP3.
- [External resources](external-resources.md): Find community articles, podcasts, and videos about mise, and other tools from its author that work alongside it.

## Contributing

- [Contributing](contributing.md): Find where to report bugs and request changes, since mise accepts no external pull requests, and how to build, test, and document mise.
- [Adding tools to the registry](contributing/registry.md): Add a shorthand for a widely used tool to the mise registry: the popularity bar, accepted backends, the entry format, and the test.
- [Codebase architecture](architecture.md): Find where commands, configuration, backends, tasks, environments, and bootstrap live in the mise source tree.
- [Packaging mise](packaging.md): Package mise for a distribution: choose build features, turn off self-update, ship update instructions, and test the package.

## CLI reference

- [CLI overview](cli/index.md): Explore mise commands for managing tools, environments, tasks, and machine setup. Each of the 271 commands and subcommands has a page it links to, such as [mise activate](cli/activate.md).
