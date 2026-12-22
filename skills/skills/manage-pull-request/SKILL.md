---
name: manage-pull-request
description: Use when spec or implement is creating or updating the work item's pull request, or resolving an uncertain pull request operation.
---

# Manage pull request

Spec and implement maintain one shared work branch and at most one PR per work
item. Repository changes default to PR delivery unless repository/user instructions
specify otherwise; report non-PR delivery to foreman. Foreman owns decisions,
review routing, readiness and completion. Merging belongs to the user.

## Prepare in the workspace

Inspect, edit, test and review in the shared workspace, using its Git branch,
diff and commit as working evidence. Foreman's brief and prior reports supply
the repository, base, work branch, known PR and exact work-item ID. Reuse them.

Read applicable instructions, commit conventions and PR template. Confirm the
assigned changes and relevant checks, commit them and push the non-base work
branch. Distinguish local, committed and confirmed published state.

Use GitHub MCP at delivery/metadata boundaries, for explicit feedback or CI
investigation, or uncertain-operation recovery. Wait for follow-ups rather than
repeatedly fetching PR/Actions progress. A requested proposal draft can expose
pending decisions before independent feature review; publication never authorizes
implementation.

## Create or update the shared draft

Use the known PR. If none is known, find the open PR matching repository/head/base
before creating one. Reuse a match; otherwise create a draft for the published
branch. A closed or mismatched known PR is a discrepancy to report to foreman,
not a reason to create a second PR.

Keep draft while decisions, implementation or required review are pending.
Report readiness to foreman, which marks the PR ready after decisions, checks,
review and corrections. Revisions reuse the PR; report any reason to return it
to draft.

Follow the repository's title conventions and body template. Update agent-authored
metadata as scope evolves from proposal to implementation. Describe the actual
changes, checks performed, review disposition supplied by foreman, pending
decisions and material limits. Preserve user content and unrelated references;
replace stale agent claims. Preserve unclear-authorship content and report the
ambiguity. Pending decisions stay visible until foreman supplies their resolution.

Include this visible line after the repository template content:

```text
Midnight-Runner-Work-Item: <work-item-id>
```

Use foreman's exact ID; obtain it before a PR mutation if missing. Never infer it
from branches, sessions or request IDs. Preserve other work-item references and
avoid duplicating the same marker.

After an uncertain creation/update, read the known PR or find the matching PR
before retrying. Confirm resulting reference and metadata before reporting success.
Report unresolved delivery failures to foreman.

## Report to foreman

Return:

- Repository, base, branch, final commit and publication confirmation.
- PR URL/number, draft/readiness state and metadata updates, or non-PR outcome.
- Checks performed, results/limits and supplied review disposition.
- Pending decisions, blockers and the next action needed from foreman.

Findings without repository changes go in the response. Expert delivery never
completes the work item.

<!-- Workflow guidance adapted from warpdotdev/warp-factory-examples at
d7bb88cfebdc35f42f829f2068d299b915f6495b. Copyright (C) 2026 Denver
Technologies, Inc. Distributed under the MIT License; see LICENSE.warp. -->
