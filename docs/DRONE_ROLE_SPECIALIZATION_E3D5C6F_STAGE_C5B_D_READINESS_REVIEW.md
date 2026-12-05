# C5B-D — Read-only Main integration readiness review and next-stage proposal

2026-12-02 — Developer explicitly approved D1–D6 review only. Static review completed at feature 67f145a42605846f23891c4f64b3da9f13a3b322, Main 7763828e076ec2663fa614fc7d927eff567723d3. **Decision: NO-GO for direct production integration; conditional GO for a separately approved, inert Main-shaped foundation (I1).** This is a documentation-only deliverable, not a runtime implementation or merge authorization. No Godot run; developer-local evidence remains reported rather than independently inspected.

## D1 — Repository lineage and scope

- [Pinned Main](https://github.com/ChrisGiggleman/industrial-warfare/commit/7763828e076ec2663fa614fc7d927eff567723d3); [pinned feature](https://github.com/ChrisGiggleman/industrial-warfare/commit/67f145a42605846f23891c4f64b3da9f13a3b322); [comparison](https://github.com/ChrisGiggleman/industrial-warfare/compare/7763828e076ec2663fa614fc7d927eff567723d3...67f145a42605846f23891c4f64b3da9f13a3b322). Compare reported feature ahead 386 commits, behind 0, merge base Main. Compare line stats returned zero for some added fixtures; full recursive tree comparison supplies authoritative path/blob inventory, not unreliable line counts.
- Both recursive trees returned non-truncated: 832 Main blobs, 957 feature blobs, 125 added, 14 modified, zero removed, 139 changed. 49 docs (45 new, four modified), four new scenes, 23 scripts (10 modified, 13 new), 54 new test files and nine new tool CSVs. No data assets changed. Existing Main scene, project.godot, WorldInteraction, BuildHUD, ConstructionSite, power network/allocator, InventoryComponent, world destruction and existing legacy test files are byte-identical by tree path/blob identity. See full appendix.
- This matters: an unmodified Main scene is not the same as an unmodified production runtime if merged: ten shared component scripts differ. Existing compatibility gates reduce risk, but do not prove Main execution or integration. Do not merge just because it is a fast-forward.
- Accepted evidence: C5P-C 99/1276; A and B 1/14 each = 101 distinct automated suites / 1304 expected sections. C5B-C 62/765 fresh targeted overlaps, B3-D 81/1032 overlaps, omitted 39/539 retain prior acceptance only. Preliminary manual 24/24; final manual 25/25 including I01. [C5B-C closeout](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md), [manual](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_FINAL_MANUAL_VERIFICATION.md), [approved manifest](../tools/specialized_drones_e3d5c6f_c5b_c_targeted_compatibility.csv). No new counts or local execution. Actual local HEAD, logs and screenshots not independently provided.

## D2 — Actual Main composition, entry points and ownership

| Area | Source-confirmed current behavior | Integration implication |
|---|---|---|
| Entrypoint | [project.godot L10-L15](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/project.godot#L10-L15) run/main_scene uid://cu438d6ipbh1t; [scenes/core/main.tscn L1-L21](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scenes/core/main.tscn#L1-L21) same UID. No autoload section in inspected project config. Root Node3D has no script; camera, WorldInteraction, BuildHUD, ProductionDebugHUD, WorldDestructionService, ore deposit and two zombie targets. | No Main construction orchestration service is instantiated. Cannot bind to a nonexistent fleet/network/hub. |
| Player placement | [scenes/core/main.tscn L85-L111](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scenes/core/main.tscn#L85-L111) supplies nine definitions (extractor, large building, storage, smelter, conveyor, merger, splitter, Press, turret); no Main Hub or power pole catalog entries. [scripts/world_interaction.gd L61-L94](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L61-L94) opt-in blueprint/timed-storage/route/priority flags default false, Main does not override. _ready (290–332) configures hotbar, optional route/priority only if enabled; _process (345–371) preview/selection, _unhandled_input (389+) input. [scripts/build_hud.gd L237-L274](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/build_hud.gd#L237-L274) catalog input/controller. | Do not globally enable blueprint/debug or intercept all nine building types. Preserve normal conveyor paths and hotbar/catalog. |
| Direct placement | [scripts/world_interaction.gd L4877-L4953](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L4877-L4953) _direct_build_scope checks four specific older sandbox paths, not Main or new A/B. Adapter must be named AutomaticConstructionSandbox; exact-scope click fails closed, no fallback. Normal final path [scripts/world_interaction.gd L6015-L6048](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L6015-L6048) instantiates selected scene under current_scene, initializes BuildingRuntime, applies transform. Other specialized conveyor snap branches exist. | Main currently performs immediate placement, not authorized drone work. Must introduce an explicitly gated route for selected definitions later, retaining disabled/default behavior. |
| Blueprint creation and authorization | [scripts/world_interaction.gd L4096-L4125](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L4096-L4125) _create_blueprint_site checks flags, definition membership, collision; adds original job site under root. [scripts/world_interaction.gd L3736-L3770](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L3736-L3770) _authorize_blueprint_site calls authorize, queue register, signal; debug availability override expressly not Main. Direct enrollment verifies original site/queue and disabled processing. [scripts/world_interaction.gd L4017-L4024](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L4017-L4024) _cancel_blueprint_site calls job.cancel directly. | Reuse semantics only after qualified adapter transaction; do not call raw cancel for owned loaded/staged/worker jobs. |
| Site and work ownership | [scripts/components/construction_site.gd L28-L118](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/construction_site.gd#L28-L118) setup legacy lifecycle or job, ready connects signals; _process advances job/lifecycle. [scripts/components/construction_site.gd L262-L268](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/construction_site.gd#L262-L268) cancellation clears reserved belts and queues deletion; [scripts/components/construction_site.gd L591-L621](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/construction_site.gd#L591-L621) completion creates building, disables footprint, initializes runtime, connects reserved belts, emits completion and queues site. | Existing autonomous site work is a competing advancement path for enrolled jobs; use explicit single-owner transfer before any progress. Terminal custody must outlive the real site. |
| Prior legacy drone driver | [scripts/ui/playable_automatic_construction_drone_sandbox.gd L90-L129](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/ui/playable_automatic_construction_drone_sandbox.gd#L90-L129) exact sandbox enable/path checks; start (176+) configures own services; _process (321–326) invokes dispatch.tick; _on_player_authorized (355–407) disables enrolled site processing. [scripts/components/prototype_construction_drone_tick_controller.gd L16-L92](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/prototype_construction_drone_tick_controller.gd#L16-L92) separately gated explicit ticks. | Not instantiated by Main. Do not enable it alongside specialized owners or reuse direct-build adapter unmodified. |
| Power/inventory | [scripts/components/prototype_power_structure.gd L20-L85](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/prototype_power_structure.gd#L20-L85) refresh computes operational from health/service and source_online additionally generation. [scripts/components/construction_power_coverage_network.gd L20-L95](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/construction_power_coverage_network.gd#L20-L95) explicit weakref registration/links, operational BFS, no implicit topology. [scripts/components/prototype_construction_power_allocator.gd L26-L79](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/prototype_construction_power_allocator.gd#L26-L79) explicit configure/track/stop/read allocation. [scripts/components/inventory_component.gd L168-L226](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/inventory_component.gd#L168-L226) add capacity-limited, remove unreserved; stock/return claims opt-in (40–145). [scripts/components/prototype_main_hub_starter_stock.gd L18-L95](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/prototype_main_hub_starter_stock.gd#L18-L95) one-time seed only valid powered intact canonical hub, empty finite inventory, rollback/metadata. | Main has reusable primitives but no composition; distinguish physical authority, operational connectivity, energy, capacity and allocation. Do not seed per job. |
| Destruction/demolition | [scripts/world_interaction.gd L1354-L1445](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/world_interaction.gd#L1354-L1445) player_built removal via queue_free after specific cargo safeguards. [scripts/components/world_destruction_service.gd L33-L163](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/world_destruction_service.gd#L33-L163) zero HP checks world/target then transaction recovers inventory into independent salvage before queue_free; failed transaction retains disabled source. [scripts/components/destruction_transaction.gd L16-L106](https://github.com/ChrisGiggleman/industrial-warfare/blob/7763828e076ec2663fa614fc7d927eff567723d3/scripts/components/destruction_transaction.gd#L16-L106) can_destroy/recover/disconnect/queue. | External removal can invalidate owned hub, anchor, source or destination; existing salvage is not a substitute for drone job custody. Require pre-removal policy and explicit quarantine/recovery before enabling live jobs in combat world. |

## D3 — Accepted specialized ownership contracts

| Contract | Ordinary scope A | Bounded extension scope B |
|---|---|---|
| Composition and initial state | [scenes/core/playable_specialized_drones_e3d5c6f.tscn](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scenes/core/playable_specialized_drones_e3d5c6f.tscn) exact root, RoleContracts, MainHub, two named PrototypeConstructionWorkerDrone nodes, queue, registry, escrow, scheduler, coordinator, allocator, StarterInventory, B1/B2/B3, discovery, supplier and network. [scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd L74-L176](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd#L74-L176) _prepare creates one Press at x10, storage x5, dock, staged buffer, anchor/port, fixed 15/20 ingots, pole x8, authorizes/queues exact job, disables site process and B1, sets prerequisite flags. | [scenes/core/isolated_power_extension_c5p_b3.tscn](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scenes/core/isolated_power_extension_c5p_b3.tscn) separate root, MainHub, PowerNetwork, ExtensionOwner/Policy, two dedicated PowerExtensionLogisticsDroneC5PB3B nodes, buffer cap2, extension escrow/scheduler. [scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd L77-L125](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd#L77-L125) registers root, configures policy, seeds hub 10/10 once, latches five owner capabilities. No shared stock or fleet with A. |
| Exclusive tick | [scripts/ui/playable_specialized_drones_e3d5c6f.gd L13-L126](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/playable_specialized_drones_e3d5c6f.gd#L13-L126) B1 observation only, exact scene/no competing fleet/tick services; disabled for A wrapper. [scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd L405-L490](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd#L405-L490) _core/configure_b2 exact scope and named B1 disabled, no other driver, one waiting site, exact Press, 15 ingots. [scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd L623-L638](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd#L623-L638) transfer weakref metadata e3d5c6f_single_tick_owner B2 -> B3. [scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd L371-L414](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd#L371-L414) _quantum calls phase-specific owner operation, waits site deletion. | [scripts/ui/power_extension_owner_c5p_b3b.gd L79-L139](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/power_extension_owner_c5p_b3b.gd#L79-L139) configure/identity exact named scope services, latches and physical positions. Owner begin/step/step_completion/step_recovery/cancel/reset only, busy/action guards. [scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd L332-L367](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd#L332-L367) wrapper advances one lane per quantum. Both wrappers 0.1s, max five catch-up; B real two physics/process frame pairs at geometry barrier, no accumulated catch-up. |
| Material custody | [scripts/components/specialized_drone_role_contracts_e3d5c6f.gd L15-L115](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/components/specialized_drone_role_contracts_e3d5c6f.gd#L15-L115) owner-scene exact, lease original site/drone/buffer, seal/receipt/claim and revoke. B2 C1 reservation/pickup, C2 loaded custody, C3 staging/escrow/return; B3 only works with valid original receipt. B2 _core rejects extra queue entries and nonempty builder. | [scripts/ui/power_extension_owner_c5p_b3b.gd L150-L219](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/power_extension_owner_c5p_b3b.gd#L150-L219) one canonical two-ingot ticket and job, source claim, buffer, position/identity checks. Separate escrow/slot APIs, guarded job; one active mission. No implicit transfer between systems. |
| Power authorization | [scripts/components/specialized_drone_power_authorization_c5p_b2a.gd L30-L108](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/components/specialized_drone_power_authorization_c5p_b2a.gd#L30-L108) exact hub, pole, demand7, registers and links new pole, real health/service consistency. snapshot (121+) forecast vs actual allocated readiness; c5p_actual_work_power (154+) requires exactly two nodes/one edge and exact pinned demand. [scripts/ui/specialized_drone_builder_e3d5c6f_b3.gd L849-L912](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/specialized_drone_builder_e3d5c6f_b3.gd#L849-L912) pins source stock 10, receipt/audit/escrow/berth/two dock entries and real power, one active slot, one-shot work tick. | [scripts/components/bounded_power_extension_policy_c5p_b3a.gd L177-L259](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/components/bounded_power_extension_policy_c5p_b3a.gd#L177-L259) canonical pole, collision and mutual range, rooted physical anchor; preview read-only, admit one ticket pins transform/health/node. [scripts/components/bounded_power_extension_policy_c5p_b3a.gd L319-L377](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/components/bounded_power_extension_policy_c5p_b3a.gd#L319-L377) completed provenance and original parent edge, guarded reset. No powered-site requirement but must prove physical rooted authority. |
| Work and cancellation | [scripts/components/construction_job.gd L42-L54](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/components/construction_job.gd#L42-L54) C5P latch exact B3; advance and multiplier (184–193) reject guarded generic ticks; guarded slot/work (233–255) consumes owner permits. B2 cancel_c1/c2/c3 and step_c1/c2/c3 (753, 976, 1248); B3 cancel_c4b/step_c4b (731,789) and _c5p_step (961+) preserve terminal return and handback. Empty/loaded suspension and construction parking are phase-specific, no battery waits. | [scripts/ui/power_extension_owner_c5p_b3b.gd L497-L533](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/power_extension_owner_c5p_b3b.gd#L497-L533) waits actual site deletion; verifies completed geometry, registers once, links once when endpoints operational, returns builder; built_wait_link if service off, archives provenance only after proof. [scripts/ui/power_extension_owner_c5p_b3b.gd L540-L703](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/power_extension_owner_c5p_b3b.gd#L540-L703) ticketed cancel and physical recovery phases, capacity wait, quarantine if invalid. [scripts/ui/power_extension_owner_c5p_b3b.gd L728-L786](https://github.com/ChrisGiggleman/industrial-warfare/blob/67f145a42605846f23891c4f64b3da9f13a3b322/scripts/ui/power_extension_owner_c5p_b3b.gd#L728-L786) exact terminal reset proof, empty cargo/buffer/escrow/slots, site gone, original ticket/job; retains history/relays. |
| Disposal vs live retirement | A _prepare frees prior disposable scope and seeds new stock; not reusable live job retirement. | B Next Extension retires one settled mission without reseed; confirmed whole-world discard is not a refund. |

Source review was targeted: inspected full scene declarations and named functions/guard bodies, not every transitive implementation, signal ordering or resource dependency. Source links pinned to reviewed commits. Some large scripts were reviewed via selected ranges/filtered outlines; do not interpret as complete dynamic analysis.

## D4 — Main integration compatibility and risks

| Priority | Finding | Evidence and consequence | Required resolution |
|---|---|---|---|
| Blocker 1 | Main lacks configured construction services and placement entry point | D2 Main scene, nine definitions, immediate placement. Both A/B reject Main scene identity. | New explicit opt-in composition and qualified admission boundary; no silent scene path whitelist expansion. |
| Blocker 2 | Exact single-world/one-job authority is not production job routing | B2 _core/configure fixed Press, queue size1, original source15; B3 live identity source10 and exactly two dock entries; A/B separate fleet types and token systems. | Define explicit per-world service identity and per-assignment lease/receipt ownership; initially serialize one active mission. Parameterize legitimate bill/stock and eligibility in separately reviewed runtime changes, never bypass fixed guards. |
| Blocker 3 | Power topology incompatibility even for sequential shared-world use | A c5p_actual_work_power exactly 2 nodes/1 edge; B completed sequential relays add more nodes/edges and provenance. A configure registers own pole; B requires root + proven completed edges. | One shared network authority and qualified topology/readiness proof, not two networks or synthetic prelinked anchors. Distinguish registered, physically linked, operational and energized. Prove ordinary construction after legitimate relay growth and defer linking during service outage. |
| Blocker 4 | Duplicate advancement / unguarded cancellation | Main site._process, direct job.cancel and potential legacy dispatch differ from specialized one-shot permits. A owner metadata transfer is local; B busy/action/ticket guard independent. | One simulation driver; disabled autonomous tick only for enrolled job, guarded cancellation adapter and atomic enrollment/rollback. No generic availability(true,true,true), no double reconciliation. |
| Blocker 5 | Shared inventory and live deletion | A fixed stock and disposal/reseed; B hub stock, one buffer and mission retirement; ordinary stock/return claims and existing removal/salvage can conflict. | Persistent world inventory ledger with per-job claims; preserve producers/belts consuming only unreserved stock. Pre-removal settlement/quarantine and safe cancellation routing; no debug stock seeding or replacing world to reset. For first active integration limit/remove risk via explicit isolated test-only scope, not disabling Main safety. |
| High / later prerequisite | Combat-world destruction of hub/relay/source/dock and missing return destination | Main WorldDestructionService and demolition queue_free are live. A/B pinned identities can reject on loss; rejection alone is not a recovery design. | Before any Main opt-in with active jobs, prove loss handling with original cargo retained, no invalid work, no duplicated salvage. Decide alternate hub behavior separately. |
| Deferred beyond initial serialized integration | Multiple jobs/fleets, multi-source selection, routes/obstacles, save/load, general production catalog, repair/demolition | No concurrent shared-grid acceptance; I01 only sequential isolated launches. | Preserve roadmap; no expansion or new gameplay defaults without approval. |

**Inference:** copying either wrapper into Main or broadening scene path checks would fail important identity and quantity conditions; simply turning off the checks would undermine accepted behavior. Even if all old tests pass, integration-specific invariants remain unproven. Direct merge may carry shared component changes even if Main scene remains unchanged. This is not an observed runtime failure.

## D5 — Staged next implementation proposal (approval required)

Recommended **I1 — opt-in Main-shaped construction foundation and authority preflight, inert**. This is the smallest safe executable prerequisite, not Main integration and not a demonstration of live construction. Keep Main and both accepted sandboxes untouched. Add separate root scene inheriting Main (rather than nested Main, to preserve current_scene semantics), with new controller that is default-off and explicitly enabled only in new scene. Use actual Main scene as inherited base, existing WorldInteraction/BuildHUD/destruction, actual canonical hub, existing PowerNetwork and PowerAllocator, distinct inert role drone nodes; no new production catalog entries, no existing feature flags enabled. Register the one real hub exactly once in the new network, configure allocator without requests, use existing stock inventory unmodified/empty (no starter seed). No relay created and no job admitted. Provide read-only preflight status for missing/foreign/duplicate authority, valid live root and service identity, no autonomous/legacy driver, stock/claim invariants. Existing placement behavior unchanged; **the new preflight is observational and does not claim authority over legacy placements**. Explicitly deny specialized admission because shared-world contract has not been approved. No fake successful worker/energy state. If inherited scene or actual service resources cannot support this without modifying existing files, stop and seek scope revision; no broadening accepted exact-scope gates.

Exact proposed I1 additions (names provisional until approval, no files created now):
- scenes/core/playable_main_construction_foundation_c5b_i1.tscn — inherit res://scenes/core/main.tscn; opt-in composition only, canonical real hub, network, allocator, distinct inert PrototypeConstructionWorkerDrone nodes (all movement/battery/delivery flags off); no changed Main settings. Place hub at documented nonoverlapping transform chosen by actual scene/grid preflight, not assumed coordinates.
- scripts/ui/main_construction_foundation_c5b_i1.gd — new MainConstructionFoundationC5BI1, default-off; proposed configure_foundation(), preflight_snapshot(), can_admit_specialized_job() (always false at I1), _ready() one-time exact scope/service validation, no _process/_physics_process simulation. Weakref pin world/hub/network/allocator/drones; reject reconfigure/duplicates/missing/deleted/foreign identities, no stock mutation, driver or job tick. Read-only snapshots distinguish readiness of inert services from runtime authorization. No existing component edits.
- tests/main_construction_foundation_c5b_i1_test.gd + .tscn — isolated F6 smoke candidate verifies exact scene/default-off/foreign rejection; Main defaults and entrypoint unchanged; actual inherited camera/WorldInteraction/HUD and nine definitions; root registration once/duplicate and stale rejection; allocator empty/no grants; two distinct inert drones, no motion, cargo, claims, jobs or active workers; generator vs service observations, lost identity fail closed; no specialized admission, no seed; no existing fixtures changed. Derive actual labeled section count after implementation, not before.
- docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I1_PLAN.md — if approved, record precise implementation boundary, source checkpoint and F6 test navigator/checklist.
- Shared changes not authorized: world_interaction.gd, construction_site.gd, construction_job.gd, prototype_construction_worker_drone.gd, specialized B2/B3 controllers, role contracts, power authorization, extension policy/owner, allocator/network, inventory, destruction services, main.tscn, project.godot, accepted test scenes, CSVs. No feature toggle in real Main. No repair/demolition or PR/merge.

Future milestones (not approved; exact scopes derived after I1):
I2 — design and implement explicit shared-world authority and serialized ordinary construction in opt-in scene; candidate affected scripts are WorldInteraction placement/cancel admission (functions named D2), ConstructionSite process ownership, ConstructionJob guarded permits, B2/B3 identity/custody and scheduler/escrow, power authorization, storage reservation/dock. Prefer new adapters/services and narrow guarded paths, preserve legacy exact-scope contracts and default-off. Establish real source quantities and normal job retirement without disposal, full cancellation/blackout proof. Stop if shared-runtime changes require scope.
I3 — shared power extension integration in same opt-in world, one real network and rooted provenance, qualified canonical pole admission and deferred link/retirement; candidate policy/owner and power authorization must accept legitimate multi-relay graph while denying invalid/foreign anchors; no independent duplicate driver/fleet. Demonstrate build relay then ordinary site using same power network and fleet contract. No assumed multi-job support.
I4 — lifecycle/removal readiness and integration verification: live source/hub/relay/destination loss, existing combat/salvage and demolition compatibility, construction/catalog/physical conveyor production, no silent legacy regression. Only then propose real Main scene activation/rollout and merge separately. If additional risks surface, split into smaller explicit approval stages.
Rollback: I1 is new opt-in files only; stop launching scene or revert only I1 commits on development branch (after approval, not now). Subsequent stages default-off, no runtime migration of active jobs, explicit settlement/quiescence before switching, no deleting live inventory. Do not revert accepted work. Main untouched until separately approved implementation and verification.

### Verification requirements

I1: new isolated smoke and manual launch, confirm old Main/config unchanged, default-off/foreign denial, distinct inert role nodes, one hub/network, no claims/stock/worker/job changes, read-only status, no specialized job authorization; visually verify inherited UI/build hotbar and no extra runtime ticks. Use separate F6 runs and actual local checkpoint. No F5 Main changes. Use targeted compatibility from actual diff; minimum relevant accepted fixtures from existing inventory include main_hub_starter_inventory_e3d5c3c2_test, construction_power_coverage_e3d5c3a_test, completed_power_structures_e3d5c3b1_test, finite_construction_power_e3d5c3b2_test, inventory_trasnfer_test, factory_grid_alignment_test, playable_direct_build_authorization_e3d5c6b_test, specialized_drone_role_guards_e3d5c6f_stage_a_test and both C5B smokes. This is a candidate list, not an approved manifest or counted new gate. Derive exact selection and counts after actual diff. Preserve all 101/1304 historical and 62/765 targeted plus manuals. Shared runtime edits at I2/I3 require separate approval and full fresh accepted-inventory rerun plus new fixtures (inventory conservation under shared production, unique ownership, invalid admission and rollback, loaded/staged/sealed/parked cancellation, topology loss and deferred links, sequential ordinary/relay chain, external destruction). Final manual must verify actual integrated controls and legacy behavior; do not reuse I01 as proof of simultaneous shared world. No counts until manifest exists. No Godot execution in D.

## D6 — Readiness decision and approval boundary

Direct production Main integration: NO-GO at pinned evidence, due to five blockers above. Conditional GO for I1 only after explicit approval. A/B accepted behavior remains a strong foundation, not a production adapter. D1–D6 completed to targeted static-review depth; report alone is the sole write in this approved scope. No PR, merge, branch change, gameplay/test edits, new verification acceptance or Main launch. Open questions: actual Main opt-in construction UI and admission semantics, production starter-stock rule, how a shared serialized fleet retires ordinary jobs without rebuilding the world, removal/custody and alternate hub design. Resolve through later separately approved stages. Do not start I1 from this report without developer approval.

## Appendix — exact changed-path inventory from complete recursive tree comparison

Pinned Main vs feature, status determined by blob SHA. Listed below all 139 changed paths; unchanged paths excluded. Counts describe files not suites. No deletions.

| Status | Path |
|---|---|
| Modified | `docs/DEVLOG.md` |
| Modified | `docs/DRONE_CONSTRUCTION_LOGISTICS.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_A.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B1.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B2.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B3.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_CLOSEOUT.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C0_C1.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C1_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4A_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_A_MANUAL_VERIFICATION.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_MANUAL_VERIFICATION.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_FINAL_MANUAL_VERIFICATION.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_REVISED_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_AUDIT.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B1.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B1_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2A_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B1_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3A_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5_PLAN.md` |
| Added | `docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C_PROPOSAL.md` |
| Modified | `docs/HANDOFF.md` |
| Modified | `docs/ROADMAP.md` |
| Added | `scenes/core/isolated_power_extension_c5p_b3.tscn` |
| Added | `scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn` |
| Added | `scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn` |
| Added | `scenes/core/playable_specialized_drones_e3d5c6f.tscn` |
| Modified | `scripts/components/blueprint_construction_material_escrow.gd` |
| Modified | `scripts/components/blueprint_construction_slot_scheduler.gd` |
| Added | `scripts/components/bounded_power_extension_policy_c5p_b3a.gd` |
| Modified | `scripts/components/construction_job.gd` |
| Added | `scripts/components/guarded_power_extension_job_c5p_b3b.gd` |
| Added | `scripts/components/power_extension_escrow_c5p_b3b.gd` |
| Added | `scripts/components/power_extension_logistics_drone_c5p_b3b.gd` |
| Added | `scripts/components/power_extension_slot_scheduler_c5p_b3b.gd` |
| Modified | `scripts/components/prototype_cancelled_site_custody_audit.gd` |
| Modified | `scripts/components/prototype_cancelled_site_recovery_transport.gd` |
| Modified | `scripts/components/prototype_construction_worker_drone.gd` |
| Modified | `scripts/components/prototype_drone_hub_charging.gd` |
| Modified | `scripts/components/prototype_drone_return_reservations.gd` |
| Modified | `scripts/components/prototype_drone_storage_discovery.gd` |
| Modified | `scripts/components/prototype_drone_supplier_reservations.gd` |
| Added | `scripts/components/specialized_drone_power_authorization_c5p_b2a.gd` |
| Added | `scripts/components/specialized_drone_role_contracts_e3d5c6f.gd` |
| Added | `scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd` |
| Added | `scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd` |
| Added | `scripts/ui/playable_specialized_drones_e3d5c6f.gd` |
| Added | `scripts/ui/power_extension_owner_c5p_b3b.gd` |
| Added | `scripts/ui/specialized_drone_builder_e3d5c6f_b3.gd` |
| Added | `scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd` |
| Added | `tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.gd` |
| Added | `tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.tscn` |
| Added | `tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.gd` |
| Added | `tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.tscn` |
| Added | `tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.gd` |
| Added | `tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.tscn` |
| Added | `tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.gd` |
| Added | `tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.tscn` |
| Added | `tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.gd` |
| Added | `tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.tscn` |
| Added | `tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.gd` |
| Added | `tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.tscn` |
| Added | `tests/power_extension_verification_e3d5c6f_c5b_b_test.gd` |
| Added | `tests/power_extension_verification_e3d5c6f_c5b_b_test.tscn` |
| Added | `tests/specialized_drone_battery_independent_e3d5c6f_c5p_b1_test.gd` |
| Added | `tests/specialized_drone_battery_independent_e3d5c6f_c5p_b1_test.tscn` |
| Added | `tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.gd` |
| Added | `tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.tscn` |
| Added | `tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.gd` |
| Added | `tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.tscn` |
| Added | `tests/specialized_drone_builder_e3d5c6f_b3_test.gd` |
| Added | `tests/specialized_drone_builder_e3d5c6f_b3_test.tscn` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.gd` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.tscn` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_foundation_test.gd` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_foundation_test.tscn` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.gd` |
| Added | `tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.tscn` |
| Added | `tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.gd` |
| Added | `tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.tscn` |
| Added | `tests/specialized_drone_handoff_e3d5c6f_stage_a_test.gd` |
| Added | `tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` |
| Added | `tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.gd` |
| Added | `tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.tscn` |
| Added | `tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.gd` |
| Added | `tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.tscn` |
| Added | `tests/specialized_drone_logistics_e3d5c6f_b2_test.gd` |
| Added | `tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` |
| Added | `tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.gd` |
| Added | `tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.tscn` |
| Added | `tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.gd` |
| Added | `tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.tscn` |
| Added | `tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.gd` |
| Added | `tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.tscn` |
| Added | `tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.gd` |
| Added | `tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` |
| Added | `tests/specialized_drone_single_owner_e3d5c6f_b1_test.gd` |
| Added | `tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` |
| Added | `tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.gd` |
| Added | `tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.tscn` |
| Added | `tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.gd` |
| Added | `tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.tscn` |
| Added | `tests/specialized_drone_verification_e3d5c6f_c5b_test.gd` |
| Added | `tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn` |
| Added | `tools/specialized_drones_e3d5c6f_c1_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c2_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c3_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c4a_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c4b_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c5b_c_targeted_compatibility.csv` |
| Added | `tools/specialized_drones_e3d5c6f_c5p_c_99_suite_regression.csv` |
| Added | `tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv` |
| Added | `tools/specialized_drones_e3d5c6f_stage_c5_73_suite_regression.csv` |
