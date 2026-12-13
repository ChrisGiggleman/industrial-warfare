# U1A historical compatibility regression — exact proposal, 2026-12-13

Status: PROPOSED ONLY; STOP FOR EXPLICIT APPROVAL. Formal F5 6/6 accepted; isolated U1A 4/28 accepted at 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a. Distinct inventory 120/1564 remains unchanged. Fresh historical progress 0/116 suites /0/1536 expected sections.

## Scope and rationale

Compared protected Main 4cc18872918f04863f3c951eabb0c46116330fe2 to accepted U1A 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a (tree 27de519f2b24c49df39b3e03bb4638d3b93b38fd). 13 modified shared runtime scripts, new U1A scene and entry change, four new test pairs; no historical test or manifest changes in comparison. Both protected branch refs verified at 4cc18872918f04863f3c951eabb0c46116330fe2. The readiness minimum 27/365 was provisional. Recommend expanding to ALL 116 historical accepted suites /1536 sections (additional 89/1171), not because all individual suites are proven directly dependent, but because the shared core and inherited scene paths create broad regression exposure and final U1A acceptance should not leave untested historical behaviors. This is a deliberate broader scope recommendation requiring developer approval, not a claim of mandatory direct dependency for every row. The four U1A suites already accepted remain separate; no redundant reruns planned unless code changes or unexpected failures.

Changed runtime families (actual paths):
- scripts/components/construction_job.gd, construction_lifecycle.gd: exact-root guarded mode, duration pinning, original 18/17.9 and new 10/9.9 boundary, terminal authorization. Cover core jobs/sites, all legacy timed/blueprint paths, readiness, construction slots and duration.
- scripts/components/prototype_construction_worker_drone.gd: adds U1A root to scope, return amount now authority-derived rather than constant five. Cover role/ownership, fleet, docking, charging, logistics, physical custody, cancel/recovery, power interruption, reuse and stale callbacks.
- scripts/components/world_destruction_service.gd: guarded Storage destruction added only for U1A exact root, shared service and authority lookup changed. Cover health, destruction, cargo recovery, salvage and prior Press paths.
- scripts/ui/main_construction_builder_c5b_i2b2b.gd, main_construction_escrow_c5b_i2b2a.gd, main_construction_logistics_c5b_i2b.gd, main_construction_reservations_c5b_i2b.gd: canonical amount and clock, reserve/return, sealed custody, fixture-specific capacity guards. Cover all ordinary mission stages and legacy ownership/reservation/escrow behavior.
- scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd, main_ordinary_construction_driver_c5b_i2c.gd, main_ordinary_construction_interaction_c5b_i2b.gd, main_ordinary_construction_interaction_c5b_i2c.gd, main_ordinary_construction_interaction_c5b_i2c_c.gd: generalized mission identities, geometry, admission, direct/blueprint routing, historical count/loss validation, rearm, HUD/coverage and reciprocal port connection. Cover placement, legacy exact-root restrictions, ordinary Press, factory/grid/conveyor/port interactions and integration. Unmodified leaf manufacturing/transport suites retained as broader baseline assurance, not asserted direct dependencies.

Static scope assessment based on actual changed paths and inspected source deltas in core clock/job, worker, destruction and reservations, plus prior documented authority/driver/interaction review; not an exhaustive transitive call graph. No execution performed.

## Exact matrix and provenance

New proposed CSVs: tools/industrial_warfare_u1a_historical_production_proposed.csv and tools/industrial_warfare_u1a_historical_legacy_proposed.csv. Derived row-for-row in original order from immutable historical approved manifests: tools/industrial_warfare_c5b_i2c_c1r_final_production_approved.csv blob 46c71847a572da9f8912931aaa10c294c3c4fad8 and tools/industrial_warfare_c5b_i2c_c1r_final_legacy_approved.csv blob 018271a3e67d13551c54760916b3a259c29ab97d. Verified source blobs unchanged from Main, 116 unique paths, all present in non-truncated candidate tree, expected totals computed from CSV. No supplemental historical 7/77 added; no double counting. Every proposed row names exact scene, expected count, configuration, code and config source.

| Configuration | Wave | Suites | Expected sections |
|---|---:|---:|---:|
| Historical production | 1 | 15 | 254 |
| Historical production | 2 | 15 | 260 |
| Historical production | 3 | 15 | 200 |
| Historical production | 4 | 15 | 169 |
| Historical production | 5 | 15 | 173 |
| Historical production | 6 | 15 | 169 |
| Historical production | 7 | 15 | 145 |
| Historical production | 8 | 7 | 105 |
| Historical legacy | 1 | 4 | 61 |
| Total | | 116 | 1536 |

Historical production 112/1475, legacy 4/61. Combined with already accepted new U1A 4/28, coverage of distinct inventory 120/1564 upon fresh historical success; not 236 suites and not a fresh 120-suite single configuration run.

## Configuration discipline (after approval only)

All F6 tests run against EXACT U1A code 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, Godot 4.6.2 Stable Forward+/Jolt. Do not run historical code from Main as a substitute. Retain existing E:\GameDev\industrial-warfare-u1a-verify unchanged. Proposed new separate detached worktrees E:\GameDev\industrial-warfare-u1a-historical-production and E:\GameDev\industrial-warfare-u1a-historical-legacy, only if paths do not already exist. No overwriting/reusing older worktrees. Restore ONLY working-tree project.godot from respective source, not staged:
- production: 4cc18872918f04863f3c951eabb0c46116330fe2, normalized blob 8cddcd7737b7c7a1240ec6104892ec01c561f700, entry res://scenes/core/main_gameplay_c5b_i2c_c.tscn.
- legacy: 995bdcaf4116bee654819d50f691da6075de4289, normalized blob 448ebf3578229d3d030289f825157060b0128681, entry uid://cu438d6ipbh1t.
- protected U1A original config blob 38fe5557a3fe88f7c60bb2343386b3509bf057a3, entry res://scenes/core/main_gameplay_u1a.tscn.
Compared all three config texts: only run/main_scene line differs. Before/after each wave verify HEAD, normalized git hash-object project.godot, git diff --name-only (only project.godot), git diff --cached --name-only empty, exact config diff, inspect untracked generated metadata. Stop on unexpected tracked edits; preserve evidence, no blanket reset/clean, no test edits, no commits/push of temporary settings. Use F6 per immutable order and record full output/expected sections, actual failure/error or warnings. Stop on first substantive failure; no silent skips. Any corrective runtime change requires separate impact review and revalidation plan. After all waves review local serialization changes and debugger evidence, restore only temporary config to own HEAD, review local generated files, retain worktrees unless separately approved safe removal. Final U1A acceptance separate. No execution or checkout instructions activated before approval.

No Main/prior branch updates, PR, merge, U1B, starting economy, procedural world, menu or operational power.
