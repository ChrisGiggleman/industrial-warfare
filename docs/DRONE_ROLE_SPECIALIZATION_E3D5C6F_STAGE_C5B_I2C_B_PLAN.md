# I2C-B — Main-derived interactive ordinary Press construction

## Current status — I2C-B-F1 corrective candidate / isolated verification pending (2026-12-08)

Developer-local F6 encountered three sequential candidate defects: native Node.owner member collision (test-only correction `1f3aeb8082979b93aca147509d7df545dad4b2f1`), staging scene Node versus Node3D mismatch (scene-only correction `d8c74fd83fd4a6060592f5f3f4d947c48972657c`), then Section B first Press placement assertion at test line 76: initialized authority, valid stock ledger 15, generation 12, assigned site ID but job_guarded=false and quarantined=true. Source trace found independent old-scene-only ConstructionJob._i2b_live_owner() admission. Developer explicitly approved F1 extension to five new and four modified runtime/test files. Corrected runtime `e956aac7cd2538101f0f981aab068fc6fbda288a` adds four lines only in scripts/components/construction_job.gd: exact I2C-B scene, live root, named authority and script identity, startup latch, interactive context and exact scope. Original I2B branch unchanged; original job identity, token and permit checks untouched. No bypass of quarantine. Source inspection only; engine parsing/execution not independently performed. Rerun the entire new isolated scene `res://tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn` with expected 16/16 footer. No partial acceptance recorded. Distinct inventory **111 suites / 1477 sections** remains unchanged. Preserve all previously accepted tests, 27 manifests and protected Main `7763828e076ec2663fa614fc7d927eff567723d3`. No I2C-C, normal Main activation, PR or merge. Manual and focused compatibility gates remain pending; review expanded shared job scope before approving compatibility.

## Previous status — I2C-B interactive runtime candidate / isolated F6 pending (2026-12-08)

Developer explicitly approved actual I2C-B implementation at proposal checkpoint `188516f7e6d261fd56bb8bec87d74d36dff113cb`, within five new and three modified files and bounded authored policy. Candidate runtime `f55f1d136e43b0797c3792c537daf3e1b8d5ecb5` implements the separate direct-Main-derived interactive scene, exact opt-in root/host/adapter/driver admission, startup role latch, one-shot driver dispatch, P/E/Ctrl+E/X adapter routing, physical construction/cancel/recovery/resume/retire/rearm scheduling, actual Hub generator switch, and authority-derived HUD and role labels. Candidate commits `c4334d4e86dc0964ad46fbcd73029e623601207c`, `392df2798441f9a8223db7b2f59df93119c9fcb9`, `f55f1d136e43b0797c3792c537daf3e1b8d5ecb5`. Shared transaction bodies, original allocator/clock, 15 ingot once-only stock, 5 bill, 18s work and 12/7 generation/demand retained. Startup-only B admission and old A fixture calls remain distinct; player-facing generator switch only changes actual Hub source state. Outages outside the proven active/paused recovery transitions wait for restored power rather than fabricate grant or broaden guards. No general battery/charging, inventory replenishment, multi-site or additional power topology.

New isolated F6: `res://tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn`; expected `I2C-B INTERACTIVE SMOKE: 16/16 sections passed`. A–P include exact/default-off/foreign scope, real adapter keyboard P/Ctrl+E and geometry seam, forged dispatch rejection, real claim, physical logistics, finite work, terminal/return/rearm, planned/reserved/unpicked/loaded/staged/sealed/active/paused cancellation, preterminal race, actual repeated outage and resumption, stale callbacks and three-completion stock depletion, foreign/competing driver/dock loss quarantine, conservation and telemetry. Full live pointer/preview and normal manual gameplay remain separate manual F6 gate at `res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn` (12 scenarios; not run). Driver is real-time bounded, so automated run may contain lengthy actual movement and construction intervals; do not treat interim output as final acceptance. No independent Godot executable/parser or runtime execution; source checks only, including exact changed-file scope, scene/resource reference presence, duplicate function and A–P label checks. Candidate **NOT RUN / NOT ACCEPTED**; stop on first parser/runtime/assertion error and correct within scope. Distinct inventory **111/1477 unchanged**, projected 112/1493 only after explicit local isolated acceptance. Focused compatibility minimum proposed 30/469 pending post-diff scope approval; all existing 27 CSVs unchanged. Protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, existing gameplay scenes and tests preserved. No I2C-C, normal Main activation, PR or merge.

Historical proposal status before implementation approval: PROPOSED / NOT APPROVED / NOT IMPLEMENTED / NOT RUN — 2026-12-08.
Accepted runtime 282f9139f7af5efa06a538298ec56d1759e8dc3f; A closure 1572eda8d5c41f9312f302ee8240526ca8e57888; protected Main 7763828e076ec2663fa614fc7d927eff567723d3. Distinct inventory 111/1477; A isolated 24/24 and 29/29 subtrials, focused 29/445, combined 30/469.

## 1. Objective and pinned source findings

Deliver a separately launched F6 playable world derived directly from unchanged main.tscn. Normal player controls actually plan, authorize, transport, construct, cancel, recover, pause/resume and repeat ordinary Ammunition Press construction without manually invoking test actions. No change to normal Main. Pinned source review of I2B scene, interaction, authority, reservations, logistics, staging, escrow, builder, recovery, worker, Hub, WorldInteraction and A test:
- Existing adapter _i2_scope binds I2B scene; _i2_owner binds named authority; inherited creation revalidates preview/collision. E/Ctrl+E deny execution today, X invokes planned cancel. WorldInteraction handles P toggle, E hovered, Ctrl+E all, X hovered and selected-area E (area-selection disabled). Preserve input semantics and reject direct/instant Press bypass.
- Authority _exact_scope, _composition_reason, _modes_match, _c_context, _c_fixture_caller, _c2_services_live, _i2c_recovery_controller and action/rearm entrypoints bind exact scene/script/current_scene identities. Worker _i2b_c_scope and builder role latch independently restrict old fixtures. Recovery exact_context/request/take_request enforces one-shot identity. Helpers delegate context to same authority; preserve permits/tokens/ledger.
- A uses real stock seeded once (15 ingots, capacity 40), 5-ingot bill, 18s work, 12 generation, 7 all-or-nothing demand, 4.5 coverage, one Hub power node and actual dock. History requires prior completed Press identity, transform and intact health; damage/deletion or unexpected stock mutation quarantines. Not general economy or multi-source power.
- Terminal preflight requires 17.9 elapsed plus final 0.1 (existing tolerance); motion delta <=0.1 and unique physics frame. Preserve clock and exact final tick.
- A test creates helpers/dock before tree entry and manually drives actions. B authors equivalent real nodes and single driver, never imports A test or its synthetic shortcuts.

## 2. Proposed file scope

Five new files:
- scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn — direct Main instance; authored Hub at (-4.5,0,3.5), original role offsets, actual dock, network, allocator, reservations, staging, logistics, escrow, builder, recovery and driver; non-colliding visible drone meshes/labels and CanvasLayer status.
- scripts/ui/main_ordinary_construction_interaction_c5b_i2c.gd — extends I2B adapter, overrides exact scope and authorization/cancellation, routes only to registered driver intent API. Inherit genuine preview/site creation and guarded non-Press path.
- scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd — single tick owner, intent processing, actual generator switch and read-only HUD. No authority bypass/inventory writes/fake motion.
- tests/main_ordinary_construction_interactive_c5b_i2c_test.gd and tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn — new exact F6 host exercises same playable scene, driver and adapter; no privileged direct action in positive gameplay paths.

Three existing files proposed for narrow edits:
- scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd — separate default-off startup-latched interactive mode; exact root, adapter, driver and explicit F6 host identity; composition/role binding and dispatch. Shared guarded transaction bodies, verification entrypoints remain restricted to old fixtures. Only registered driver with one-shot phase/site/generation/action/delta/frame token; player intents separate from action dispatch; preserve mode checks, service counts, immutable receipts, terminal and stale callbacks. No fixture auxiliary transfers or arbitrary action strings exposed.
- scripts/components/prototype_construction_worker_drone.gd — narrow exact B branch in _i2b_c_scope and builder role latch, same root/authority/role identity and startup state; no autonomous role work/flight.
- scripts/ui/main_construction_recovery_c5b_i2c.gd — separate exact interactive context/registered driver request path; preserve one-shot take_request and non-reentrant tokens; old fixture calls remain restricted.

No edits proposed to existing helper implementations, job/site/clock, allocator, inventory, power network, base WorldInteraction, project settings, other definitions, existing tests/scenes/manifests or Main. Verify delegated helper contexts in pre-edit call-site check; if material additional file/policy is necessary, stop for narrow amendment. Generated new UIDs only if needed. B cannot enable from old fixture flags, scene name alone, runtime toggles or Main inheritance. Old fixture roots/scripts/flags remain mutually exclusive with B. New F6 host can only exercise same intent/driver, not old verification entrypoints or phase jumps.

## 3. Explicit authored playable policy

One Hub, one Logistics Drone, one Construction Drone, one admitted ordinary Press. Retain real helper startup seed exactly once: 15 ingots, capacity40, bill5, duration18, work multiplier1; actual stock/dock/claims/stage/escrow; real 12 generation / 7 finite demand and 4.5 coverage; fixed single-source topology and authored geometry. Generator switch calls actual set_generator_enabled; actual network/allocator observations, never forced availability. Health/service/destructive dependency loss quarantines, not reversible power outage. Preserve accepted bounded physical flight policy, no general battery/charging. No refill/reseed/auxiliary fixture transfer/extra power services/replacement drones; three successful Presses can exhaust stock; deny subsequent authorization without loss. Normal supported non-Press instant placement remains, but block competing construction/power routes or access to owned Hub stock. Preserve camera, selection, allowed production/conveyor/combat behavior outside protected construction ownership. Completed Press damage/deletion/transform corruption visibly quarantines, no refund. Broader Main economy, multiple jobs/sources and damage-tolerant history deferred to separately approved C or later.

## 4. Actual input, driver and telemetry

P toggles Blueprint Mode; existing HUD selects Press, actual validated preview places site. E hovered / Ctrl+E all (at most one admitted site) authorize, X hovered requests planned/active cancel. Area selection/route/direct/alternate Press creation closed. Enqueue once with original site ID/generation; cancel wins before next work/final tick; reject stale/foreign/repeated requests with feedback. HUD generator button calls real Hub switch, no pause/finish/teleport/material-injection buttons.

Single physics driver checks exact context and reentry; fixed 0.1s simulation quantum accumulated from finite physics time, at most one advancing action per physics frame; discard excess debt, no idle banking or catch-up bursts. Zero-delta transitions separately scheduled; await actual physics/process registration and site exit. Never work during flight, pause or recovery. Preserve 17.9 + 0.1 terminal. Sequence: planned -> reserve/queue -> physical pickup/delivery/home -> seal -> allocate -> dispatch/arrive/grant -> work -> terminal activation/commit -> exit proof -> builder return -> retire -> rearm. Power loss during work: pause/park, wait for actual grant restoration, travel, arrival, fresh slot and same clock. Outage before allocation waits; cancellation without power follows existing guards or visibly waits/quarantines, never mutates custody artificially. Cancel phase-specific unpicked/loaded/staged/sealed/active/paused recovery; capacity/destination waiting; both-home and site exit before retirement; rearm only after valid evidence. No auto retry of destructive fault. Failed preflight unchanged or quarantined per accepted semantics.

Read-only HUD: bill, stock/reserved/unreserved, cargo/stage/escrow, cumulative committed, phase/job/site/generation, demand/grant/generator state, work seconds, role/berth, recovery wait/fault, completed count and conservation; denial reasons/key hints. Meshes follow actual transforms, no independent fake animation.

## 5. Isolated F6 smoke (16 sections A–P)

A. Exact default-off scope, wrong host/duplicate driver denial, old Main legacy.
B. Actual adapter P/preview/E/Ctrl+E routing; invalid preview/alternate Press denied.
C. Single registered driver; external actions/reentry/double-frame work rejected.
D. Real one-time stock, claim and depletion guards.
E. Physical pickup/delivery/stage/logistics home.
F. Finite allocation, builder flight/grant and bounded work.
G. Exact final tick, actual activation/commit, exit/return.
H. Planned/reserved pre-pickup cancellation.
I. Loaded cancellation, physical return/conservation.
J. Staged cancellation, protected pickup/return.
K. Sealed/active/paused cancel, stale terminal and both-home guards.
L. Actual generator loss, frozen clock and parking.
M. Actual restore, travel, new slot, same-job resumption.
N. Same-world cancel/complete successors, fresh IDs, cumulative stock, no reseed, exhaustion denial.
O. Unsupported/legacy routes, foreign/stale intents, competing owner/driver and destructive quarantine.
P. HUD truth, conservation and no independent ticks.
Expected footer: I2C-B INTERACTIVE SMOKE: 16/16 sections passed. Positive paths exercise same adapter intent and scheduled driver, await real frame evidence; negative direct probes only test rejection. Manual acceptance separate. Projected distinct inventory 112/1493 only after local isolated acceptance.

## 6. Manual playable F6 (12 scenarios)

1. Startup: visible Hub and original roles, stock15, no unsolicited movement, single driver.
2. P/select/preview/place Press; blocked/unsupported/instant placement denied.
3. E/Ctrl+E authorization; duplicate/second site rejected.
4. Physical logistics outbound/pickup/delivery/home, stock10 and cargo/stage5, no premature work.
5. Actual grant7, builder arrives, clock progresses only after slot.
6. Actual Press, committed5, site gone, both home, no refund.
7. X loaded cancel, physical return, no Press, restored mission stock.
8. X staged/sealed cancel, protected physical return, no duplicate refund.
9. X active/paused cancel, stop work, both home/exit before release, cancel wins before final tick.
10. Generator off/on: actual loss, freeze/park, restore/travel/resume, no instant work.
11. Same world build/cancel/build, fresh IDs, two Presses, stock5+committed10, no reset.
12. Allowed normal building/camera/selection/manufacturing/conveyors and truthful HUD; competing routes/stock mutation denied or visibly quarantined.
Record positive and negative checks and developer-local acceptance separately; manual counts not additive.

## 7. Compatibility and approval gate

Minimum proposed 30 existing suites /469 sections: immutable A focused 29/445 plus A isolated 1/24. Candidate waves 15/250 and 15/219 in A manifest order plus A isolated. Recheck actual changed shared call sites after B diff; expand targeted scope if needed, especially legacy worker/role and Main-derived sandbox callers. No new manifest until compatibility approval; final full distinct regression mandatory after C. B requires new isolated 16/16, manual 12/12 and fresh focused compatibility at one runtime. Preserve all 111 existing accepted suites, 27 manifests, protected Main. Source review bounded, not exhaustive transitive audit or independent Godot execution. B implementation only after explicit approval. C separately approved; no PR/merge.

Approval: implement only B within five new and three modified files above, bounded authored policy, 16 isolated sections and 12 manual scenarios. Proceed to actual coding after narrow pre-edit checks, no additional architecture loop unless material scope conflict requires amendment. No Main activation or I2C-C.
