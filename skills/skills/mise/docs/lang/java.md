# Java

mise installs JDKs from many vendors and sets `JAVA_HOME` to the one your
project selects.

## Quick start

Select a JDK vendor and release for the current project:

```sh
mise use java@temurin-25
mise exec -- java -version
mise exec -- javac -version
```

Use `mise use -g java@temurin-25` for a personal default. Naming the vendor
makes the project's distribution choice explicit.

<a id="choosing-a-version"></a>
## Choosing a vendor and version

| Request                  | Selects                                                                                   |
| ------------------------ | ----------------------------------------------------------------------------------------- |
| `java@temurin-25`        | The newest Temurin 25 build                                                               |
| `java@temurin`           | The newest Temurin build of any major                                                     |
| `java@zulu-21`           | The newest Zulu 21 build; `corretto-21` and other vendors work the same way               |
| `java@temurin-jre-25`    | The newest Temurin 25 JRE, without the compiler                                           |
| `java@oracle-graalvm-25` | The newest Oracle GraalVM for JDK 25                                                      |
| `java@25`                | The newest 25 build from [`java.shorthand_vendor`](java.md#java.shorthand_vendor) |
| `java@lts`               | The current LTS major (25) from `java.shorthand_vendor`                                   |

A request without a vendor uses `java.shorthand_vendor`, which defaults to
`temurin`, so `java@21` resolves to the newest Temurin 21 build. Set it to
`openjdk` for the builds published on jdk.java.net, which stop at the last
update jdk.java.net published for a release (`java@21` is then 21.0.2). Name a
vendor in shared config so every machine resolves the same build.

`mise.lock` records the `java.shorthand_vendor` value that resolved a request
without a vendor, and the entry matches only while the setting has that value.
With an entry written under `openjdk` and the setting at `temurin`,
`mise install --locked` fails, and plain `mise lock` or `mise install` replaces
the entry with the newest matching Temurin build. The exception is an OpenJDK
build that is still installed: it keeps working, and plain `mise lock` locks it
again, so machines without it install the same build from the lockfile.
`mise lock --bump java` always moves to the newest matching Temurin build. To
keep such an entry valid, set `java.shorthand_vendor = "openjdk"`.

Temurin publishes no builds for some releases, such as Java 12, so request
those with a vendor, for example `openjdk-12`.

Vendor names also carry variants, such as `temurin-jre`, `zulu-javafx`,
`zulu-crac` and `liberica-nik-openjdk`. On Alpine and other musl systems, mise
lists the vendors' musl builds under the usual names. The full list has
thousands of entries; filter it with a prefix:

```sh
mise ls-remote java temurin-25
```

## Version files

mise can read `.java-version` and `.sdkmanrc`. Enable them for Java:

```sh
mise settings add idiomatic_version_file_enable_tools java
```

This changes your global config. Add `--local` to enable it in the project's
`mise.toml` instead, so teammates get the same behavior. A Java version in
`mise.toml` takes precedence over these files. See
[idiomatic version files](../dev-tools/versions.md#idiomatic-version-files).

A version without a vendor in `.java-version`, such as `21`, uses
`java.shorthand_vendor` like any other request.

For `.sdkmanrc`, mise installs the same build SDKMAN names, including its build
number and its JavaFX or CRaC variant. For example, `21.0.13.1-fx+5-librca`
becomes `liberica-javafx-21.0.13.1+5`, `26.0.2.0+11.1-amzn` becomes
`corretto-26.0.2.11.1`, and `8.0.512.0-fx+9-zulu` becomes the Zulu JavaFX build
of Java 8.0.512, `zulu-javafx-8.98.0.111`. When mise has no build that matches
the identifier exactly, installing it fails instead of picking a different
build. Write the mise name in `mise.toml` in that case, such as
`java = "temurin-21"`. BiSheng is not available through mise.

<a id="using-unsupported-versions"></a>
## Use a JDK installed elsewhere

To use a JDK that SDKMAN, a package manager or an installer put on the machine,
point mise at its home directory:

`mise.toml`:

```toml
[tools]
java = { path = "/path/to/jdk-home" }
```

The directory must contain `bin/java` and, for a full JDK, `bin/javac`. For a
macOS `.jdk` bundle, this is usually its `Contents/Home` directory. Check it
with `mise exec -- java -version`.

Alternatively, register the installation under a name with
[`mise link`](../cli/link.md), then select it with `mise use`:

```sh
mise link java@local /path/to/jdk-home
mise use java@local
```

mise uses these installations in place. Updates remain the job of whatever
installed them.

<a id="java-home"></a>
## `JAVA_HOME`

mise sets `JAVA_HOME` to the selected JDK for commands run with
[`mise exec`](../cli/exec.md), for tasks, and in shells where mise is
activated. With [shims](../dev-tools/shims.md) alone, only the shimmed `java`
process sees it. Your shell, your IDE and build tools that read `JAVA_HOME`
directly do not.

If `JAVA_HOME` still points at an old JDK, run `mise env | grep JAVA_HOME`. If
mise reports the new path, something else is overriding it: usually a
`JAVA_HOME` export in your shell startup file, or a shims-only setup. An IDE
that reads `JAVA_HOME` at startup needs a restart after you switch versions.

<a id="macos-java-home-integration"></a>
## Registering a JDK with macOS

Some macOS apps find Java through `/usr/libexec/java_home`. If the selected JDK
has a `Contents` bundle, register it:

```sh
mise_java_home="$(mise where java)"
if test -d "$mise_java_home/Contents"; then
  sudo mkdir -p /Library/Java/JavaVirtualMachines/mise-java.jdk
  sudo ln -s "$mise_java_home/Contents" /Library/Java/JavaVirtualMachines/mise-java.jdk/Contents
fi
/usr/libexec/java_home -V
```

Not every distribution includes the bundle. Run the link command only when the
destination is not already registered. The link points to the selected
installation and does not follow later upgrades.

<a id="gradle-toolchains-detection"></a>
## Gradle toolchains

Run Gradle through mise so it inherits the selected `JAVA_HOME`, then list the
JDKs Gradle detects and how it found them:

```sh
mise exec -- ./gradlew -q javaToolchains
```

This assumes the project has a Gradle wrapper and a JVM build. To offer the
selected JDK as an explicit toolchain candidate, add:

`gradle.properties`:

```properties
org.gradle.java.installations.fromEnv=JAVA_HOME
```

For several JDKs, Gradle also accepts a comma-separated list of JDK homes in
`org.gradle.java.installations.paths`. It does not search those directories
recursively, so list actual JDK homes, not mise's whole `installs/java`
directory; see
[Gradle's custom toolchain locations](https://docs.gradle.org/current/userguide/toolchains.html#sec:custom_loc).

The build's toolchain requirements still decide which candidate Gradle uses.
After changing toolchain configuration, stop the running daemon with
`mise exec -- ./gradlew --stop` before checking again.

## How mise installs Java

mise reads a catalog of vendor builds from `mise-java.jdx.dev`, downloads the
selected vendor's archive, and checks it against the catalog's checksum when
there is one. It then runs `java -version`. On macOS, mise keeps the bundle's
`Contents` directory and prints the commands that
[register the JDK with macOS](#macos-java-home-integration).

An installed plugin named `java` takes precedence over the built-in
installer. If mise behaves differently from this page, check
[`mise plugins ls`](../cli/plugins/ls.md) and see
[selecting another implementation](../core-tools.md#selecting-another-implementation).

## Tool options

<a id="release-type"></a>
### `release_type`

Selects general-availability builds (`ga`, the default) or early-access builds
(`ea`):

`mise.toml`:

```toml
[tools]
java = { version = "openjdk-28", release_type = "ea" }
```

Generic options such as `install_env` and `postinstall` work as described in
[tool options](../dev-tools/tool-options.md). `install_env` reaches the
`java -version` check and `postinstall` commands, not the download. To download
through a proxy, set `https_proxy` in the environment that runs mise (see the
[FAQ](../faq.md#how-do-i-use-mise-with-http-proxies)).

## Settings

Set these under `[settings]` in a config file, with [`mise settings set`](../cli/settings/set.md), or with a setting's environment variable where it has one. See [which value wins](../configuration/settings.md#which-value-wins) when a setting is set in more than one place.

<a id="java.shorthand_vendor"></a>
### `java.shorthand_vendor`

Vendor used for a Java version without a vendor prefix, such as `java@21`.

- Type: `string`
- Default: `"temurin"`
- Environment variable: `MISE_JAVA_SHORTHAND_VENDOR`

Versions without a vendor prefix, such as `java@21`, `java@lts` or
`java@latest`, install this vendor's builds. The default is `temurin` (Eclipse
Temurin), which keeps publishing quarterly updates for long-term-support
releases.

Set this to `openjdk` to install builds from jdk.java.net instead, or request
`openjdk-21` explicitly. jdk.java.net publishes OpenJDK builds only until the
next feature release, so with that vendor `java@21` stays on 21.0.2. Temurin
has no builds of Java 9, 10 or 12 through 15; request those with an `openjdk-`
prefix.

Installed versions are not changed: a version such as `21.0.2` installed from
OpenJDK keeps resolving to that OpenJDK build when the current vendor does not
publish it. A lockfile entry records the vendor setting that resolved it, so an
entry written with `openjdk` matches only while this setting is `openjdk`. With
another vendor, `mise install --locked` reports that the tool is not in the
lockfile. Plain `mise lock` locks the installed OpenJDK build again under the
new setting; run `mise lock --bump java` to lock the new vendor's build instead.

```toml
[settings]
java.shorthand_vendor = "openjdk"
```
