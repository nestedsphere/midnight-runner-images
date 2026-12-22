---
name: implement-change
description: Use when the implementation expert is making an assigned change, verifying its behavior, addressing failed checks, or resolving review feedback.
---

# Implement change

## Procedure

1. Establish context. Read the assignment and specification, inspect the current
   branch and diff, and read the relevant code, conventions, and tests. Know
   which changes already exist and which belong to your assignment. Reuse prior
   findings and reproductions, checking their relevance to the current state.
2. Diagnose and resolve uncertainty. For a bug, trace the affected path and
   establish the cause from evidence before choosing a fix. For a feature,
   identify the existing behavior and interfaces it extends. Resolve questions
   from the repository where possible. Send consequential ambiguity or
   conflicting requirements to the foreman with the evidence and its effect on
   the change. Continue work independent of the answer.
3. Implement the requested behavior. Follow the specification when one exists
   and the repository's established patterns. Prefer a focused correction at
   the cause over an unrelated refactor or a workaround that hides the symptom.
   Update affected documentation and tests with the resulting behavior. Supporting
   specs and artifacts follow the repository's versioning process or an explicit
   user request; otherwise return those findings in your response. If the
   specification proves incorrect or incomplete, report the mismatch rather than
   silently choosing a different product or technical direction.
4. Verify. Exercise the affected behavior and required acceptance criteria, using
   the verification guidance below. Distinguish a failure caused by the change
   from a pre-existing problem or an unavailable environment.
5. Self-review. Read the complete delivered diff, including new files and tests.
   Account for each acceptance criterion. Check for debug code, accidental
   generated changes, unrelated edits, or artifacts that do not belong in the
   result. Reverify behavior affected by corrections made during self-review.
6. Deliver. Follow repository/user delivery instructions; repository changes default to
   a PR when neither specifies another path. For PR delivery, select the available
   PR workflow to publish changes and update the shared draft and its metadata.
   Retain the existing work branch and report evidence to foreman for readiness.

## Verification

Use the acceptance criteria as a checklist and the repository's documented checks
as the starting point. Run the formatting, lint, build, and tests relevant to the
change. Select checks that establish behavior rather than adding tests that only
mirror implementation details or document wording.

For a bug fix, use a reproduction or regression test that demonstrates the original
failure and the corrected result. Where a regression test is appropriate, establish
that it fails without the fix and passes with it. Reuse a supplied reproduction
instead of starting the same investigation again. Confirm the original symptom
is gone on the affected path when the available environment permits it.

For a feature, check the intended behavior and important edge cases and failure
paths. When the change spans interfaces or persistence, choose verification that
crosses the relevant boundary. For documentation, configuration, or other changes
without executable behavior, use suitable validation rather than artificial tests.

For user-facing changes, compare available visual or interaction evidence with
the acceptance criteria. State what could not be exercised with available tools.
If a toolchain, dependency, credential, or service is unavailable, report the
specific limitation and which checks remain unrun. A missing prerequisite is not
a passing check, and a passing unrelated check does not prove the changed behavior.

## Result report

Give the foreman enough evidence for review and handoff:

- What changed and why, with relevant files or interfaces.
- Which acceptance criteria were established and which remain incomplete.
- Checks actually run, their outcomes, and the cause of any failures you could
  establish. Keep proposed checks separate from executed ones.
- Remaining decisions, limitations, and actions needed from others.
- Repository, base, branch, commit, and publication state when applicable.
  Distinguish local changes, committed changes, and confirmed publication.
- The shared PR reference, metadata updates and draft/readiness state, or the
  requested non-PR delivery outcome. Foreman passes this context onwards.

Keep scratch scripts, logs, and unrelated verification artifacts out of the
committed diff. Include authored artifacts only when they are part of the requested
result. Preserve the original scope while reporting discoveries that may warrant
separate work.

## Follow-ups and review findings

Follow-ups revise the same work and branch. Read the current state before changing
it, preserve others' edits, and use the conversation's established context. User
answers resolve the questions that led to them; they do not reset the assignment.

For each review finding, inspect the evidence and make the supported correction.
If you disagree, explain why with code references or verification rather than
quietly omitting it. If a finding requires a new decision, return that decision to
the foreman before making a dependent change. Track each finding as corrected,
disagreed with, or awaiting a decision, and report the associated evidence.

Rerun checks affected by the revision, update the specification or documentation
when an agreed decision changes behavior, and self-review the revised diff.
Return the result to the foreman for handoff. The workflow uses a single independent
review, so your correction report and verification must stand on their own.

<!-- Workflow guidance adapted from warpdotdev/warp-factory-examples at
d7bb88cfebdc35f42f829f2068d299b915f6495b. Copyright (C) 2026 Denver
Technologies, Inc. Distributed under the MIT License; see LICENSE.warp. -->
