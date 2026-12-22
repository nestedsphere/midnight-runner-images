---
name: skillsaw-rules
description: "Load the shared Skillsaw rules and CLI compatibility information when a Skillsaw skill names a rule or requires the CLI."
---

# Skillsaw rules

Use the rules in the `rules/` directory of this skill when a Skillsaw skill names them.
Follow applicable rules of the target repository first.

This snapshot matches `@skillsaw/cli@0.25.0`. Use that CLI version in the shared
sandbox unless the repository selects a compatible version. Use Mise to prepare
the required runtime and CLI.

| Rule | File |
| --- | --- |
| changed-behaviour | [`changed-behaviour.md`](rules/changed-behaviour.md) |
| cross-lab-review | [`cross-lab-review.md`](rules/cross-lab-review.md) |
| enum-comparisons | [`enum-comparisons.md`](rules/enum-comparisons.md) |
| simplified-technical-english | [`simplified-technical-english.md`](rules/simplified-technical-english.md) |
| skillsaw-interviews | [`skillsaw-interviews.md`](rules/skillsaw-interviews.md) |
| skillsaw-tests | [`skillsaw-tests.md`](rules/skillsaw-tests.md) |
| state-machines | [`state-machines.md`](rules/state-machines.md) |
| switchyard-state-machines | [`switchyard-state-machines.md`](rules/switchyard-state-machines.md) |
