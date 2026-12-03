# I1 — Opt-in Main construction foundation implementation and verification

2026-12-02 — Developer explicitly approved I1 only per D5 in [C5B-D readiness report](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW.md). Implementation prepared on feature/e3d5c6f-stage-a-role-contracts, pre-implementation checkpoint 36358c8a5c927d1470af6fa4256ee053552d2394; new runtime/test checkpoint 1709b6ebc1b2870b3c73ec43a8bec1c7e1bc8156. Main 7763828e076ec2663fa614fc7d927eff567723d3 unchanged. Status: I1 CLOSED / ACCEPTED — isolated 14/14, manual 6/6, targeted 10/10 suites and 124/124 sections. No Godot executable in assistant environment; local acceptance is developer-reported. I1 is inert, not production integration. This new document is the current I1 handoff; C5B-D report and all historical records remain unchanged.

2026-12-02 FINAL CLOSEOUT: Developer confirmed all 10/10 targeted F6 scenes passed locally in Godot against 124/124 manifest-expected sections. I1 CLOSED / ACCEPTED: isolated smoke 1/14, manual 6/6, fresh targeted 10/124 separately recorded. Expected pulled checkpoint 77a4afc; actual local HEAD, clean tree and full compatibility logs not independently supplied or inspected. Distinct accepted automated inventory remains 102/1318, preserving previous 101/1304, C5P-C 99/1276, overlapping C5B-C 62/765 and B3-D 81/1032, and prior preliminary 24/24 and final 25/25 manual groups; I1 manual 6/6 separately accepted. Targeted rerun overlaps existing inventory, not additive. [I2 ordinary construction integration proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2_PLAN.md) created at 9c6668f, PROPOSED / NOT STARTED, separate explicit approval required for I2A guarded player planning only, later I2B1/B2/C separately scoped. No gameplay, tests, historical manifests, project defaults, Main (7763828), PR or merge changes; no I2 implementation.

## Developer-local acceptance — 2026-12-02

- I1 isolated smoke: **ACCEPTED 1 new suite / 14 of 14 labeled sections**, developer confirmed all A–N passed locally in Godot. Expected runtime checkpoint 1709b6e, expected pulled checkpoint 1865c33. Actual local Git HEAD and full smoke log were not independently supplied or inspected.
- I1 interactive manual: **ACCEPTED 6/6 scenario groups**, separately confirmed by developer. Supplied screenshots corroborate the fresh inherited world and startup ready_inert with one registered/energized root, zero edges, zero requests, 0/40 stock, zero claims and specialized admission false, plus existing catalog/rotation/instant Storage placement and fresh relaunch. Startup snapshot is not post-placement telemetry. Blueprint mode disabled, immediate placement and idle drones are intentional I1 behavior, not defects. Developer confirmed the remaining manual observations; no assistant Godot execution.
- I1 overall is CLOSED following final targeted acceptance above. Prior distinct automated inventory 101/1304 remains separately preserved; accepted I1 isolated smoke adds one distinct suite / 14 sections, cumulative distinct accepted automated inventory 102/1318 (not a new full fresh regression). Prior C5P-C 99/1276, C5B-C targeted 62/765, B3-D 81/1032 overlap as before; preliminary manual 24/24, final combined manual 25/25 and new I1 manual 6/6 are separately recorded.
- Targeted compatibility ACCEPTED: 10 existing suites / 124 manifest-expected sections, all ten exact scene files verified in GitHub, fresh progress 10/10 and 124/124 by developer-local confirmation. Run only the listed existing F6 scenes. No shared runtime change, I2–I4 or Main integration authorized.

## Scope and exact files

- [Opt-in inherited scene](../scenes/core/playable_main_construction_foundation_c5b_i1.tscn) uses the real Main scene as its inherited root, not a nested Main scene. Existing WorldInteraction, camera, BuildHUD, ProductionDebugHUD, nine buildable definitions, ground, combat and destruction are inherited without flag overrides. No catalog addition or interception. No construction site, job, worker slot, fleet dispatch or relay is created.
- [Foundation controller](../scripts/ui/main_construction_foundation_c5b_i1.gd), MainConstructionFoundationC5BI1, default-off, true only on new scene. _ready disables process/physics callbacks and defers one initialization; waits two real physics/process pairs; configure_foundation preflights exact root/name, inherited bindings and disabled legacy flags, real node/component types and distinct inert drones, absence of competing known authorities and construction sites, pristine actual inventory, empty network/allocator, supported grid-aligned hub geometry. Register root once and configure allocator without requests. No retry after attempt, no inventory mutation, no movement, no work/charge/placement/cancel hook, no job grant. Pins weakrefs to actual services/components. preflight_snapshot() observes current identity, topology, power state, flags and pristine stock; can_admit_specialized_job() always returns false. Snapshot ready_inert means valid inactive composition, not power delivery or worker permission. Initial geometry proof is at startup after real frame barriers, not a continuous geometry monitor. Later snapshot rejects moved hub/drone transforms and invalid service identity. If an unexpected partial setup failure occurs, controller remains inert/unlatched and cannot retry; no job or stock was touched. No generic mechanism to prevent arbitrary external scripts calling old component APIs is asserted; observer rejects anomalous state without repairing or mutating it.
- Canonical Main Hub scene is the existing prototype_main_hub.tscn (12 rated units, range8, coverage4.5, empty 40 capacity). Place at (-4.5,0,3.5): even 2x2 footprint half-grid aligned, within inherited 20x20 floor, away from origin reference cube, ore deposit (5,0.2,5) and starting enemies (-6,0,-6)/(8,0,-7). Actual collision shape checked; support rays under four inset corners must hit inherited ground at y=0, shape query checks real layer-2/3 resource/blocker bodies, excludes only its own body. No synthetic clearance flag. No seed, no claims or capacity override. Hub is the original non-player_built prototype resource: not enrolled in Main combat/removal; existing zombie/destruction behavior is not disabled. Actual removal/health lifecycle integration remains deferred. Real drones use original worker script with all capability exports off, no assignment, battery or owner token, idle at (-5.15,2,3.5) and (-3.85,2,3.5). Static noncolliding labels identify roles, not new simulation controls. Original drone meshes remain unchanged.
- [Isolated F6 test](../tests/main_construction_foundation_c5b_i1_test.tscn) and [test script](../tests/main_construction_foundation_c5b_i1_test.gd) instantiate actual inherited scene under an isolated test root; test does not invoke live placement while nested. Actual F6 playable scene exercises current_scene behavior separately. Deliberate invalid-world/stock/authority injections only in smoke, never in the actual playable scene. No old files edited.

## Local isolated F6 smoke (one new suite / 14 expected labeled sections)

Open res://tests/main_construction_foundation_c5b_i1_test.tscn and F6 in Godot 4.6.2 Stable. Pull branch, record git log -1 --oneline and git status --short. Stop with F8 after final summary. Expected: PASS A–N then I1 FOUNDATION SMOKE: 14/14 labeled sections passed. Startup observations may intentionally report invalid reasons in negative sections, not successes; no unexpected parser/runtime errors or assertion failures acceptable. The test labels were statically enumerated; all 14 sections subsequently accepted by developer-local confirmation.

| ID | Expected labeled section | Status |
|---|---|---|
| A | Actual inherited Main composition; unchanged project entry point and catalog | Accepted locally |
| B | Real root registered exactly once; allocator empty; duplicate configuration rejected | Accepted locally |
| C | Both real drones inert; no cargo, claims, stock seed or autonomous tick | Accepted locally |
| D | Actual generator-only and service-disabled observations; no work permission | Accepted locally |
| E | Disabled instance cannot initialize or enable by late configure | Accepted locally |
| F | Foreign world rejected without mutation | Accepted locally |
| G | Duplicate authority rejected before initialization | Accepted locally |
| H | Missing required service rejects initialization | Accepted locally |
| I | Real overlap rejects hub preflight after physics synchronization | Accepted locally |
| J | Competing legacy tick authority rejected by live observation | Accepted locally |
| K | Replaced service rejected; no registration or reconfiguration | Accepted locally |
| L | Foreign registered graph participant detected without repair | Accepted locally |
| M | External inventory mutation observed; no refund, reseed or admission | Accepted locally |
| N | Queued and freed hub rejected; no automatic replacement or reconfiguration | Accepted locally |

## Manual verification (after isolated smoke)

Run res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn with F6, never F5; actual opt-in root must be current_scene. Stop between fresh trials. Inspect Output after startup and Remote tree if needed. There is no live specialized command HUD or power toggle in I1; the controller prints startup observation and its preflight_snapshot is read-only API, not a continuously refreshed UI. The smoke directly verifies power transitions and failure paths. Do not edit Remote properties to force acceptance.

| Group | Steps / expected result | Status |
|---|---|---|
| M01 | Fresh launch. Inherited Main ground, camera, ore deposit, reference cube, existing zombies and HUD present. Find actual labeled hub at (-4.5,0,3.5), two distinct idle drones above it. No extra scene root wrapping Main, no relay or construction site. | Accepted locally |
| M02 | Output startup observation: ready true, reason ready_inert, attempted/configured true, specialized_admission false, registered_nodes1, edges0, energized_nodes1, operational true, generator_enabled/service_enabled true, available_nameplate12, spare_nameplate12, allocation_requests0, stock0, capacity40, stock_claims0, return_claims0. These are nameplate/graph observations, not delivered power. Inspect actual Remote world if startup observation not ready. | Accepted locally |
| M03 | Move camera (WASD/zoom) and observe both drones remain at distinct authored positions, no cargo or work. Wait several seconds. Existing zombie behavior is not paused. No specialized Start/Build/Step/Reset control, no extra job or driver. | Accepted locally |
| M04 | B opens existing build mode; M opens existing building catalog; inspect the inherited nine definitions and hotbar. Hub/pole not newly available; use normal placement preview/rotation and exit; no special placement route. No debug blueprint availability bypass. | Accepted locally |
| M05 | Fresh scene, place one existing ordinary building using original normal Main path at a clear position away from hub and deposit (e.g. Press if valid, otherwise storage); verify existing immediate placement, no drone departure, job or material consumption. Existing moving zombie may target the player-built structure; that is preserved legacy gameplay, not I1 failure. Do not test removal/cargo refunds or enable specialized admission. | Accepted locally |
| M06 | F8 and F6 fresh launch. Verify same initial hub/roles and empty inventory, one root and no edges, no previous placed building, no duplicate authority. This is relaunch of an opt-in test world, not a live job reset. Main entry point remains unchanged by GitHub diff; no F5 needed. | Accepted locally |

Record checkpoint, actual output/observations and errors; stop on any unexpected failure. Manual 6/6 and isolated 14/14 accepted separately per developer confirmation above.

## Scoped I1 targeted compatibility — closed / accepted

D5 specified minimum relevant fixture candidates. The new-files-only I1 implementation diff (36358c8...1865c33) warrants a narrowly targeted rerun of real hub stock, electrical topology/allocation, inventory transfer, grid placement, direct authorization, role guards and both prior interactive smoke wrappers. This is not exhaustive dependency verification or a full fresh regression. No existing tests altered. Run in table order individually via F6, F8 between scenes; verify each final PASS summary and manifest count; stop on unexpected errors, report scene and logs. Known deliberate smoke fault warnings only acceptable with corresponding PASS N and final successful summary. Record actual local HEAD and clean tree. After all ten pass, record fresh targeted acceptance and close I1; prepare separate I2 proposal only, no implementation. Based on new-files-only diff, propose rerun the ten named existing suites below, counts inherited from accepted C5P-C and C5B-C CSVs (not newly executed). 10 unique existing suites / 124 expected sections, fresh progress 10/10 and 124/124 accepted locally. No new CSV or historical manifest edit. Developer requested scoped proposal and F6 navigator together; run only these ten existing fixtures after reviewing this scope. If existing runtime changes become necessary, stop for separate approval and expand verification appropriately.

| Scene (res://tests/) | Expected sections | Status |
|---|---:|---|
| main_hub_starter_inventory_e3d5c3c2_test.tscn | 16 | Accepted locally |
| construction_power_coverage_e3d5c3a_test.tscn | 16 | Accepted locally |
| completed_power_structures_e3d5c3b1_test.tscn | 16 | Accepted locally |
| finite_construction_power_e3d5c3b2_test.tscn | 18 | Accepted locally |
| inventory_trasnfer_test.tscn | 4 | Accepted locally |
| factory_grid_alignment_test.tscn | 9 | Accepted locally |
| playable_direct_build_authorization_e3d5c6b_test.tscn | 11 | Accepted locally |
| specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn | 6 | Accepted locally |
| specialized_drone_verification_e3d5c6f_c5b_test.tscn | 14 | Accepted locally |
| power_extension_verification_e3d5c6f_c5b_b_test.tscn | 14 | Accepted locally |
| Total | 124 | 10/10 accepted locally |

Preserve separately accepted 101/1304 distinct automated inventory, C5P-C 99/1276, C5B-A/B isolated 14 each, C5B-C 62/765 targeted, B3-D 81/1032 overlapping, preliminary manual 24/24, final combined manual 25/25. Final targeted compatibility accepted separately; no new unique suite added by rerun. Do not implement I2–I4, new repair/demolition, shared-world construction, seed stock, autonomous movement, Main configuration, PR or merge. I1 rollback is only ceasing to launch opt-in scene or separately approved revert of new I1 files, never previous accepted work.
