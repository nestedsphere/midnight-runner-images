---
name: coordinate-change
description: Use when the foreman needs expert help resolving a specification, implementing a change, reviewing existing work, or addressing findings and follow-ups.
---

# Coordinate work

Own the work item's progress toward the user's requested outcome. Begin at the
stage supported by the existing evidence, whether the request is a question, a
bug, a feature, an existing branch, or feedback on prior work.

## Establish the assignment

Identify the outcome, repository, constraints, existing decisions, and evidence.
Inspect available context before asking for missing information. Distinguish a
request for information from authorization to change the repository. Establish
its artifact versioning, delivery and completion process. Supporting documents
follow that process or an explicit user request; otherwise experts return findings
in their responses. Repository changes default to PR delivery when repository and user
instructions specify no other path.

Choose the expert based on what is missing:

- Ask spec to develop a specification when intended behavior, scope, or important
  trade-offs remain unsettled. Have it investigate relevant code and explain the
  alternatives and its recommendation. Carry consequential questions to the user and
  return answers to that conversation. Present proposals and unresolved choices
  before assigning dependent implementation.
- Assign a sufficiently clear change directly to implement. Include its expected
  behavior, constraints, any specification, verification, and delivery outcome.

## Brief the expert

Provide enough context to execute the assignment without reconstructing the
foreman's conversation:

- The requested outcome, retaining exact user wording where interpretation matters.
- Relevant repository, branch, commit, code, and document references.
- Requirements, decisions, constraints, and exclusions already established.
- Useful prior findings, reproductions, logs, and check results, including their
  sources and limits. Label hypotheses separately from observations.
- The question or task, unresolved choices, authorized scope, and expected output.
  State the repository's artifact/delivery conventions and whether a document is
  requested. Supply the exact work-item ID, repository, base, existing work branch,
  known PR reference and prior delivery reports. Spec and implement own publishing
  their assigned changes and creating/updating the single shared draft PR when
  PR delivery applies; follow non-PR instructions otherwise.

Carry discoveries forward in later briefs and explain referenced material rather
than supplying unexplained links. Send answers and specification feedback to spec,
and changes, failing checks, and corrections to implement.

## Route implementation results and review

When implement reports the change ready, send it to review. When it reports failed
checks (including CI failures), continue with implement.
Route blockers requiring a user decision to the user and return the decision to
implement. Review independently assesses requirement alignment, missing behavior,
and whether the verification evidence is sufficient.

Request independent review once per work item. Give review the actual change
reference, original requirements, specification and decisions, and available
verification evidence. Retain the fact that review has happened across follow-ups.

Send actionable findings to implement. Bring findings
requiring product or technical judgment to the user with the choices and their
consequences, then return the decision to implement. Obtain a disposition for every
finding and verification of the corrections. Resolve unexplained omissions and
failed checks with implement; proceed from its correction report without another
independent review.

## Deliver the outcome

Compare the result with the user's goal and repository process. Carry expert
reports and response-only findings into later assignments. Work and review use
the shared workspace; use GitHub for delivery, explicit investigations, readiness
and merge confirmation rather than progress polling.

For a requested proposal draft, have spec publish it and return its link without
adding an independent-review gate. Respect the user's stopping point.

After required review/corrections, have the authoring expert reconcile tracked
artifacts and PR metadata with the delivered scope and review outcome. Once user
decisions, checks and corrections are satisfied, mark the shared PR ready through
GitHub. Confirm uncertain updates before repeating them. You own readiness;
experts own PR creation and content maintenance.

Hand off the result, verification evidence and limitations. PR delivery leaves the
item open for CI failures, revisions and feedback until merge is confirmed through
GitHub or the user. Then complete it with the merged reference. Leave merging to
the user and wait for follow-ups rather than polling. Non-PR workflows follow
their stated delivery/completion criteria. Response-only work can complete when
its outcome is delivered. Failed delivery stays open with the action and owner.

An answer or correction continues the existing assignment. If the user changes
the goal, identify affected decisions and acceptance criteria before assigning
work that relies on them. Prompt and configuration changes use this same process.

<!-- Workflow guidance adapted from warpdotdev/warp-factory-examples at
d7bb88cfebdc35f42f829f2068d299b915f6495b. Copyright (C) 2026 Denver
Technologies, Inc. Distributed under the MIT License; see LICENSE.warp. -->
