# C5B-D — Read-only Main integration readiness review proposal

Status: PROPOSED / NOT STARTED / explicit approval required. Prepared after developer reported C5B-C final manual 25/25 (24 A/B scenario groups with required subtrials plus I01), following fresh targeted automated acceptance 62/765. Pre-closeout review reference a7b8836cf35bcfde9cef8c197a015c7d4ee4c761; Main reference 7763828e076ec2663fa614fc7d927eff567723d3. This document proposes the review, not its findings or integration approval. No runtime audit has been performed for D.

## Purpose and accepted evidence

Determine whether the currently isolated construction drone and logistics drone contracts can be integrated into Main safely, and identify exactly what would need to change, what must remain unchanged, and what verification would be required. Do not assume sandbox acceptance proves production readiness or a shared-grid architecture.

- [C5B-C targeted compatibility closeout](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md): 62 distinct suites / 765 manifest-expected sections, four waves, accepted locally.
- [Final combined manual verification](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_FINAL_MANUAL_VERIFICATION.md): 25/25 groups including I01; preliminary A/B manual 24/24 preserved separately. I01 demonstrates sequential isolated scene launch behavior, not simultaneous or shared-world gameplay.
- [C5P-C closed full fresh regression](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md): 99/1276; C5B-A and B isolated smoke 1/14 each; combined distinct accepted automated inventory 101/1304. Targeted 62/765 and B3-D 81/1032 overlap; never add these counts. 39/539 omitted from the targeted rerun retain historical acceptance, not new execution.
- [Revised C5B plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_REVISED_PLAN.md) and [bounded extension B plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md): approved constraints and deferred work.
- Developer-local reports are acceptance evidence; actual local HEAD, clean working tree, individual logs and screenshots were not independently inspected. No assistant Godot execution. Record missing evidence explicitly; do not invent production verification.

## Proposed read-only review work packages

| ID | Review area | Required output |
|---|---|---|
| D1 | Pin branch and Main refs, merge base, full diff and accepted checkpoint lineage | File-level change inventory, scope classification, changed and untouched contracts; confirm manifests and project entry point |
| D2 | Main scene, composition, initialization, autoloads, managers, process/physics drivers, existing build placement and catalog | Current runtime ownership/entry-point map with exact source paths and symbols; distinguish actual behavior from inference |
| D3 | Ordinary Press and bounded extension scopes, B2/B3 ownership, handoff, power authorization, reservations, staging/escrow, worker slots, completion and recovery | Contract/dependency matrix with exact owner, mutation authority, lifecycle prerequisites, real frame boundaries and fail-closed behavior |
| D4 | Shared-world integration gaps: actual hub and fleet discovery, power network topology, placement authority, inventory and construction lifecycle, reset/disposal, cancellation and destruction boundaries | Main vs sandbox compatibility matrix; identify duplicate drivers, cross-job ownership, scope-only assumptions, and risks; rank blockers vs deferrable limitations |
| D5 | Candidate integration strategy and test impact | Smallest staged integration proposal with exact proposed files/symbols and rationale, explicit feature/opt-in boundaries, migration/rollback plan, required isolated/compatibility/full-fresh verification strategy; no implementation |
| D6 | Readiness decision and approval gate | Evidence-linked findings, unresolved questions, go/conditional-go/no-go recommendation, required prerequisites and separately approvable next milestone |

Review D1–D6 in a read-only manner after explicit approval, using GitHub source, scene resources, tree/diff and existing documentation. Discover exact paths and symbols from source rather than presume Main uses sandbox wiring. Trace relevant dependencies and distinguish direct evidence, inference and unverified behavior. A static review is not Godot runtime verification. Do not modify source, tests, manifests, project configuration, branches, PRs or merge state. A documentation-only review report on the feature branch is the sole proposed write after approval; preserve acceptance records and Main. If tool output is truncated or a dependency is inaccessible, document it and avoid unsupported conclusions.

## Contract questions to answer during the review

1. What owns each job, each drone and each tick in Main today? Can opt-in specialization coexist without duplicate movement, worker admissions, allocation reconciliation or cargo transactions?
2. Can existing Main hub, inventory, network, grid and build authorization supply the exact identity and lifetime guarantees currently enforced by isolated scopes? Where do single-job/fleet assumptions prevent direct reuse?
3. Can ordinary sites retain the accepted building-driven power rule, real return/parking and same-job resumption while bounded relay construction remains exempt from site power only through valid rooted placement authority?
4. Are actual registration/linking, provenance, service-disabled deferral and guarded retirement preserved without treating physical completion as energized authorization? Can shared topology avoid stale/foreign anchors and duplicate registration?
5. Can physical recovery, capacity waits, escrow custody, worker release, site deletion and cancellation settle once without reseeding or using disposable-world reset as live gameplay? What happens where Main destruction/salvage and alternate hub cases are not covered?
6. Which existing player-facing build/catalog/placement, production, conveyor, storage, power, health/destruction and legacy drone contracts must remain intact? Which tests and additional isolated fixtures would establish this without weakening accepted guards?

## Known limitations and exclusions

Existing acceptance is for exact opt-in isolated scopes, one mission/fleet at a time, not integrated Main. Shared Press+relay grid, concurrent jobs/fleets, generic route avoidance, alternate or destroyed hub recovery, exhaustive fault injection, persistence/save-load, generalized automation and production catalog are not established by these gates. Assess impact and classify prerequisites; do not implement those features or expand scope.

Repair and demolition are future design only: construction drone repair, free time-limited default with optional material costs; configurable 0–100% player demolition refund (prototype 100%), separate stored inventory recovery and no default enemy-destruction refund. No new resources, generation types, combat, generalized camera/build UI, repair, demolition, production gameplay, shared runtime changes, new tests or Main integration authorized.

## Deliverable and decision boundary

Proposed report: docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW.md with pinned refs, source-linked findings, compatibility/risk matrix, minimal integration sequence, exact proposed file impact, test plan and approval boundaries. If evidence cannot establish readiness, recommend prerequisite milestone(s), not a bypass. No invented regression counts: derive any future manifest from actual approved implementation diff and existing accepted inventory, preserve historical counts, and obtain separate approval before execution or modifications. Full fresh regression can be required for shared runtime changes; targeted scope must be justified.

C5B-D approval authorizes read-only review and documentation report only. It does not authorize implementation, PR creation, merge, Main changes, or automatic approval of the resulting integration plan. Stop after report and seek separate explicit approval for any implementation milestone.
