# Releases

This page lists every mise release with its changes and the issues it
resolved, and explains how version numbers work. mise ships several releases a
week. To update, run `mise self-update` or use the package manager that
installed mise; see [Updating mise](installing-mise.md#updating).

<a id="timeline"></a>
## Release timeline

Each bar is one release, oldest on the left. Click a bar or a release in the
list to read its notes.

The site draws the timeline from the release list: see [releases.md](releases.md) or <https://github.com/jdx/mise/releases>.

<a id="versioning"></a>
## Version numbers

mise uses calendar versions in the form `YEAR.MONTH.RELEASE`, such as
`2026.9.1`. The last number counts releases within the month, starting at 0;
it is not the day of the month.

The numbers say nothing about compatibility, so do not read the first number as
a SemVer major version. New features can arrive behind settings such as
`experimental = true`. A feature that is going away prints a deprecation
warning that names the mise version that removes it, normally 12 months after
the warning starts. The [release notes](https://github.com/jdx/mise/releases)
describe each change in behavior. To require a minimum mise version for a
project, set [`min_version`](configuration.md#minimum-mise-version) in its
`mise.toml`.

<a id="counts"></a>
## What the counts include

A change is one entry in the
[changelog](https://github.com/jdx/mise/blob/main/CHANGELOG.md): a feature, fix,
registry addition, or dependency update. The count leaves out the New
Contributors section and updates to the aqua registry that mise bundles.
