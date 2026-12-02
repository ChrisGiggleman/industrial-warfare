# C5B-C — Final combined interactive manual verification

2026-12-02: Developer confirmed C5B-C final combined interactive manual verification all 25/25 scenario groups passed locally in Godot, including all 24 A/B checklist groups, all required subtrials and cross-scenario isolation I01. FINAL MANUAL ACCEPTED; C5B-C CLOSED / ACCEPTED, with automated targeted compatibility 62/62 distinct suites and 765/765 manifest-expected sections across four waves separately closed. Expected pulled manual checkpoint a7b8836, approved pre-execution checkpoint 571488a; actual local HEAD, clean tree, raw logs, screenshots and individual observations not independently supplied or inspected; no assistant Godot execution. Prior preliminary manual 24/24 remains separately accepted; C5P-C 99/1276 and C5B-A/B isolated 1/14 each remain separately accepted, combined distinct accepted automated inventory 101/1304 unchanged. Targeted 62/765 and B3-D 81/1032 overlap inventory, not additive; 39/539 omitted from targeted rerun retain prior acceptance. I01 confirms sequential isolated launches by developer report, not concurrent shared-grid gameplay or production readiness. [C5B-D read-only Main integration readiness review proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW_PLAN.md) created at cecc850, PROPOSED / NOT STARTED, awaiting separate explicit approval. Proposed D1–D6 source/diff, Main ownership/entry points, isolated contracts, shared-world gaps, staged integration/test impact and readiness decision report only; no D audit findings or implementation claimed. No gameplay, existing tests, historical manifests, CSV, project defaults or Main (7763828) changes. No repair, demolition, shared runtime changes, PR or merge. Separate approval required for D review and for any subsequent implementation.

2026-12-02: Developer confirmed Wave 4 all 16/16 F6 scenes passed locally against 203 manifest-expected sections. C5B-C automated targeted compatibility CLOSED / ACCEPTED 62/62 suites and 765/765 expected sections; four waves 15/189, 15/156, 16/217, 16/203. Expected local Wave 4 checkpoint 0cb0fd1; approved code checkpoint 571488a; actual local HEAD/logs/screenshots not independently supplied or inspected. Final manual gate READY / NOT RUN, 0/25 groups. Prior preliminary A/B 24/24 and distinct automated inventory 101/1304 remain separately accepted. This is not a fresh full 101-suite regression.

## Procedure and acceptance

Follow the [approved compatibility scope](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md). Pull the feature branch, record actual local HEAD and clean working tree (git log -1 --oneline and git status --short). Use Godot 4.6.2 Stable. Run the two actual interactive scenes separately using F6, never F5, stop between launches. Do not run both worlds simultaneously. All 24 existing scenario groups and their required subtrials must pass freshly at unchanged runtime, plus I01 below. Optional subtrials remain optional as originally specified. The A and B sections reproduce the original instructions; references to smoke and historical acceptance describe prior gates only. Record pass/fail, subtrial outcomes, checkpoint, key visual/terminal screenshots or observations and any errors; stop and retain evidence if unexpected behavior occurs. No test weakening or shared runtime edits. No assistant Godot execution.

| Final gate | Groups | Status |
|---|---:|---|
| A ordinary Press | 12 | Accepted locally |
| B bounded power extension | 12 | Accepted locally |
| I01 cross-scenario isolation | 1 | Accepted locally |
| Total | 25 | 25/25 accepted locally |

## A — Ordinary Press (12 groups)

Source: [accepted preliminary checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_A_MANUAL_VERIFICATION.md); reproduced below with final-gate identifiers and accepted status. Preliminary acceptance is not a pass for this gate.

### Launch and evidence

- Pull the feature/e3d5c6f-stage-a-role-contracts documentation checkpoint containing this checklist. Confirm git log -1 --oneline; tested smoke checkpoint is 96860a9b5c4742afb38a32041f65e5870a4e6ce2. Record actual local HEAD with manual evidence.
- Godot 4.6.2 Stable: open res://scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn and press F6. Do not use F5 (existing Main remains unchanged).
- Smoke res://tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn accepted separately at 14/14. This manual checklist is 12 scenario groups, not 12 additional automated sections or suites.
- Use the real UI, not direct script calls, debugger state changes or simulated HUD values. Controls are Start, Pause, Resume, Step 0.1 s, Toggle generator, Toggle hub service, Cancel construction, Block recovery, Restore capacity, New settled scenario, Discard test world….
- For short phases click Start then Pause, use Step 0.1 s until named phase appears. Pause stops wrapper ticks, not SceneTree deletion/physics. Toggle buttons queue a command; wait for HUD update and step/resume to let controllers respond. Use Resume for long flight legs. Capture screenshots of key states and final settlement; scroll HUD if needed.
- Fresh scenario starts with generator and service enabled, stock 15/20, zero cargo/escrow/workers/progress, original two distinct berths, authorized queued job not dispatched. Use New settled scenario only after terminal settlement; explicit discard (with confirmation) is allowed to abandon a disposable trial, not as a substitute for cancellation recovery or a refund.
- Common complete settlement: c4_complete, job COMPLETE, 100%, stock 10/20, Building present true, both at berth, zero cargo/staged/held/active workers/reserved/return space; New settled scenario enabled. Common cancelled settlement: c1_complete, c2_complete or c3_complete as appropriate, job CANCELLED, stock 15/20, Building present false, both at berth, zero cargo/staged/held/active workers/reserved/return space; progress may retain its value at cancellation. Terminal power fields may read unavailable because the site is gone.
- A normal power interruption is not a wrapper STOP fault. Stop on unexpected error, stuck phase, wrong stock, lost cargo, missing/incorrect visuals or unexplained diagnostic. Capture phase, owner, Last action, power reason, progress, stock, cargo, staged/held, worker count, diagnostics, screenshots, debugger/Output and local HEAD. Do not discard failed scope until evidence captured. No deliberate owner-metadata tampering in manual UI testing; this was covered by smoke N.

### Final A scenario groups (12/12 accepted locally)

| ID | Scenario | Status |
|---|---|---|
| A-M01 | Initial scene, visibility, control gating and pause/step | Accepted locally |
| A-M02 | Normal construction and settled reset | Accepted locally |
| A-M03 | Pre-dispatch power wait and empty logistics blackout | Accepted locally |
| A-M04 | Loaded logistics service blackout | Accepted locally |
| A-M05 | Staged/escrow blackout and power-qualified handoff | Accepted locally |
| A-M06 | Builder outbound blackout and early restoration | Accepted locally |
| A-M07 | Active construction blackout and same-job resumption | Accepted locally |
| A-M08 | Pre-pickup cancellation (reserved and parked) | Accepted locally |
| A-M09 | Loaded cancellation (outbound and parked) | Accepted locally |
| A-M10 | Staged and sealed escrow cancellation | Accepted locally |
| A-M11 | Active/parked builder cancellation and blocked recovery | Accepted locally |
| A-M12 | Completion return during outage and explicit discard | Accepted locally |

#### A-M01 — Initial scene, visibility, control gating and pause/step
Launch fresh F6. Observe hub, storage, relay, Press site, blue logistics and orange builder markers/labels, fixed camera, readable/scrollable HUD and usable buttons. Verify c1_ready, stock 15/20, zero cargo/staged/held/workers/progress, both at berth, forecast available, actual allocation not ready; Start enabled, Cancel and New settled scenario disabled. Start then Pause; record phase/positions/progress, wait a few seconds, confirm no driver motion or work. Step until c1_outbound and verify a bounded real movement increment and blue marker tracks drone; orange stays at berth. Resume or finish/reset for next trial. Visual occlusion, unreadable UI, misplaced labels or broken control are manual defects, not automatically accepted by smoke.

#### A-M02 — Normal construction and settled reset
Fresh powered trial; Start and observe blue drone collect five ingots (stock 10, cargo 5), move to Press, unload (staged 5, cargo 0), seal escrow (held 5), return to its berth. At c4_flight verify B3 owner, seven units actually allocated, orange drone departs only after handoff. At c4_work workers 1 and progress advances. Observe real Press activation, c4_complete_return and c4_complete. Verify common complete settlement. Click New settled scenario and verify fresh initial state, no old building/cargo/reservations.

#### A-M03 — Pre-dispatch power wait and empty logistics blackout
Fresh trial; Toggle generator off before Start, Start then Pause/Step; c1_ready waits, hub_offline, no stock claim/debit. Restore generator, proceed until c1_outbound and step several times so blue drone has visibly left berth. Turn generator off and resume/step to c5p_empty_parked. Stock 15, cargo 0, reserved 0, blue returns to original berth, no builder work; wait with power off. Restore generator and observe same assignment re-reserve and pick up exactly five (stock 10). Finish normally for next trial.

#### A-M04 — Loaded logistics service blackout
Fresh trial, step to c2_delivery and move several steps; stock 10, cargo 5. Toggle hub service off. Observe return to c5p_loaded_parked with all five cargo, staged/held 0, no unload or worker progress. Restore service; blue departs and delivers original five to site without second stock debit. Finish normally.

#### A-M05 — Staged/escrow blackout and power-qualified handoff
Fresh trial; pause exactly at c3_staged (staged 5). Toggle generator off, step through c3_escrow, c3_return to c3_docked. Escrow holds five, blue is docked, orange remains at berth, worker count and progress zero; step through configured handoff wait while power off (B2 owner, Last hub_offline). Restore generation and step to c4_flight: B3 owner, actual 7/7 ready, orange departs, no battery wait. Finish normally.

#### A-M06 — Builder outbound blackout and early restoration
Fresh trial; at c4_flight step several times to move builder away from berth; generator off, Step once to c4_parking. Restore generator before return completes. Verify continued physical return to c4_parked and original berth before resumed flight; workers 0 and progress 0 while parking. Then resume toward c4_work and finish normally. Pause/step to avoid skipping transient phases.

#### A-M07 — Active construction blackout and same-job resumption
Fresh trial at c4_work with nonzero progress (use Step). Record percentage, held five, worker 1. Toggle hub service off and step/resume to c4_parked. Progress stays unchanged, held five, workers 0, builder at original berth; wait several steps. Restore service, observe outbound and re-admission, workers 1, progress resumes from previous value, stock stays 10. Verify normal completion; no extra material debit or building.

#### A-M08 — Pre-pickup cancellation
Run two fresh trials: (a) c1_reserved with power on; (b) c1_reserved then generator off and step until c5p_empty_parked. Click Cancel construction, step/resume to c1_complete. Both trials verify common cancelled settlement, no cargo pickup or material debit. Reset after each. No need to restore power for cancellation settlement.

#### A-M09 — Loaded cancellation
Run two fresh trials: (a) c2_delivery after a few flight steps; (b) c2_loaded then hub service off until c5p_loaded_parked. Cancel and step/resume to c2_complete. Observe physical cargo return to storage, not an instant refund, stock rises from 10 to 15 once, then common cancelled settlement. Reset each.

#### A-M10 — Staged and sealed escrow cancellation
Two fresh trials: cancel at c3_staged, and cancel at c3_escrow with service off. Step/resume until ready_recovery automatic pause; select Resume to continue unblocked recovery. Observe blue collect original staged materials and return to storage and berth. c3_complete common cancelled settlement in each. Reset each.

#### A-M11 — Builder cancellation and blocked recovery
Fresh trial at c4_work after nonzero progress; toggle hub service off then cancel (before stepping into parked). Observe builder terminal return and B3 to B2 handback; at ready_recovery automatic pause confirm stock 10/20, staged 5, held 0, no return claim, workers 0. Block recovery: stock 10/10, then Step; Last destination_wait, no new cargo or stock, no return claim, staged five retained. Restore capacity to 20, Resume, observe physical pickup and one deposit; c3_complete common cancelled settlement with unchanged cancelled progress. Repeat fresh with generator off until c4_parked, cancel and settle unblocked (Resume at ready_recovery). Recovery flight can legitimately be faster than normal flight (10 vs 2 units/s).

#### A-M12 — Completion return during outage and explicit discard
Fresh trial; pause at c4_complete_return, verify stock 10, completed Press, held 0. Toggle service off; observe builder returns and c4_complete, common complete settlement. New settled scenario. Start and pause at c2_loaded (stock 10, cargo 5); New settled scenario must be disabled. Click Discard test world…, dismiss confirmation once (no state change); click again and explicitly confirm, observe new c1_ready with fresh 15/20 and original berth state, no old cargo/building. This is disposal of a test world, not refund or valid live-job settlement.



## B — Bounded power extension (12 groups)

Source: [accepted preliminary checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_MANUAL_VERIFICATION.md); reproduced below with final-gate identifiers and accepted status. Preliminary acceptance is not a pass for this gate.

### Launch and evidence

- Pull the existing feature/e3d5c6f-stage-a-role-contracts branch and record actual `git log -1 --oneline`. In Godot 4.6.2 Stable open `res://scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn` and press F6 (not F5/Main).
- Automated smoke `res://tests/power_extension_verification_e3d5c6f_c5b_b_test.tscn` is already developer-locally accepted as 1 suite / 14 labeled sections; do not count manual scenarios as additional automated suites.
- Test via actual UI only. Build starts paused in reserved; wait for Sync true. Resume for long flight legs; Pause then Step 0.1 s for short phases. A command is queued, so wait for HUD change before issuing another. Pausing stops driver advancement, not actual SceneTree physics/deletion. After Build, Cancel or physical completion wait for Sync true before stepping or selecting a guarded next mission. A rapidly settled deletion may not be visually observable; verify no early Next/Build and rely on accepted smoke for exact frame guard.
- Fresh trial = stop F6 (F8 or close game), relaunch the same scene. Next Extension is NOT a fresh trial: it retires only the exact settled job, retains actual relays, drones, stock and historical consumption. Use fresh trials where specified. Discard requires confirmation and abandons the whole disposable scope, not a refund.
- Always check Accounted 10/10, builder cargo 0, workers <=1, no unexplained fault, no phantom geometry/edge/cargo or unauthorized mission. Reservation is a claim on stock, not extra material; recovered receipt is informational, not additional material. Read unavailable as unavailable, not zero.
- At first-mission recovery_deposit (stock 8, cargo 2, historical consumed 0) driver auto-pauses; for normal cancellation resume/step to recovered without blocking. For capacity test M10 keep paused and use Block recovery at 8, Step, Restore capacity to 10, Step. At built_wait_link the driver also auto-pauses; restore service then Step/Resume. Generator-off alone does not disable operational endpoints; no ordinary Press parking rules should be imposed on extension construction.
- Record screenshots/observations of key phases, real drone markers, actual relay/links and HUD. If failure, capture actual HEAD, scenario/subtrial, phase, action, fault/diagnostic, Sync, candidate and rejection, job/progress, stock/capacity/reserved, cargo/staged/held/committed/historical, workers, nodes/edges/energized, provenance and Godot Output/Debugger before discarding or restarting. No deliberate debugger tampering or foreign anchor injection in manual UI; covered by existing smoke/regression where applicable.

### Final B scenario groups (12/12 accepted locally)

| ID | Scenario | Status |
|---|---|---|
| B-M01 | Initial presentation, actual placement preview and control gating | Accepted locally |
| B-M02 | Pause/step, physical delivery, escrow and normal completion | Accepted locally |
| B-M03 | Service-disabled construction and deferred linking | Accepted locally |
| B-M04 | Generator-only outage and existing physical link | Accepted locally |
| B-M05 | Sequential x6/14/22 chain, third cancellation and retry | Accepted locally |
| B-M06 | Eligible placement with insufficient inventory | Accepted locally |
| B-M07 | Pre-pickup cancellation and settled retirement | Accepted locally |
| B-M08 | Loaded cargo cancellation during outage | Accepted locally |
| B-M09 | Staged and sealed cancellation (two fresh subtrials) | Accepted locally |
| B-M10 | Blocked final deposit and restored capacity | Accepted locally |
| B-M11 | Builder cancellation with partial progress and physical return | Accepted locally |
| B-M12 | Explicit discard confirmation and fresh isolated relaunch | Accepted locally |

#### B-M01 — Initial presentation, actual preview and control gating
Fresh F6. Observe actual hub at x0, non-colliding ground/ticks, fixed camera, blue logistics and orange builder markers at separate berths, readable scrollable HUD and usable controls. Idle, Sync true, stock 10/10, reservation/cargo/staged/held/committed/historical/workers 0, both at berth, generator/service true, nodes/edges/energized 1/0/1, provenance 0. Cancel/Next/Step/Resume/Block/Restore disabled. Select x0: occupied_body, red, Build disabled. x6: eligible, hub anchor, distance 6/8, green, dashed proposed link only; x8 eligible at 8/8; x9 and x14 rejected no_rooted_anchor. Verify no node/link/stock change from preview. Check spinbox and shortcut buttons, zoom/readability by inspection (no new camera controls expected). Any overlap/occlusion or unresponsive control is a manual defect.

#### B-M02 — Pause/step, physical delivery, escrow and normal completion
Continue M01 or fresh. Select x6, Build extension (paused), wait Sync true: reserved 2, stock 10, both cargo 0, job queued, Next/Build disabled. Wait a few seconds; no motion/progress. Step once: picked_up, stock 8, logistics cargo 2, reserved 0. Step again: bounded physical flight, orange stays home. Resume, Pause during flight and confirm positions/progress freeze; Step once. Step through at_site/returning: staged 2, cargo 0, held 0. At delivered_docked/builder_outbound verify original blue returns before handoff, staged becomes 0, held 2, blue docked, workers 0. At building workers 1; Step advances progress. At built_pending_link job complete, committed 2, held 0, workers 0, actual pole exists, no early Next/Build; wait Sync. Finish completed_docked: stock 8, committed 2, historical 0, both docked, zero cargo/staged/held/reservation/workers, nodes/edges/energized 2/1/2, provenance 1, registered/linked true. Select x6 occupied_body; x14 eligible anchored to relay x6. Next Extension -> idle, same pole/link/drones, stock 8, committed 0, historical 2; no reseed.

#### B-M03 — Service-disabled construction and deferred linking
Fresh. Toggle hub service off (generator switch may still show true, output 0, energized 0); select x6, preview remains eligible through physical rooted authority. Build, Resume after Sync. Observe material handoff and work proceed despite service disabled. At built_wait_link automatic pause: actual pole registered, unlinked, stock 8, committed 2, both docked, nodes/edges/energized 2/0/0, provenance 0; Next/Build disabled, x14 rejected. Step while service remains off: link_wait, no extra debit or link. Toggle hub service on; Step/Resume: completed_docked, edge 1, energized 2, provenance 1. Next -> historical 2; x14 now eligible. Do not confuse physical completion with energized authorization.

#### B-M04 — Generator-only outage and existing physical link
Fresh. Toggle generator off while hub service true. Build x6 and finish; completed_docked (not built_wait_link), actual registered/linked true, 2 nodes/1 edge/0 energized, provenance 1, stock 8 committed 2. Existing solid link shown de-energized; Next allowed. Toggle generator on: same two nodes and single edge, energized 2, stock and provenance unchanged. Next -> idle. Optional observe generator off/on after retirement; no new edge or material transaction. This is the required distinction from M03.

#### B-M05 — Sequential chain and third cancellation/retry
Fresh. Build x6 then Next -> 8 stock, historical 2, 2 nodes/1 edge. Build x14 using same drones then Next -> 6 stock, historical 4, 3 nodes/2 edges. x23 rejected; x22 eligible at 8/8 from x14. Build x22, Pause at building after a work Step (positive incomplete progress), Cancel. After sync, observe builder returns to berth before logistics collects sealed material; stock remains 4 until physical deposit then 6, both docked, zero cargo/staged/held/workers/reservation, no new relay/link, historical 4, 3 nodes/2 edges, provenance 2. Next -> idle. Retry x22, complete and Next -> stock 4, historical 6, 4 nodes/3 edges/4 energized, provenance 3, four settled missions (including cancellation), same fleet, total 10. No new stock or duplicate refund.

#### B-M06 — Eligible geometry but insufficient inventory
Continue settled M05 (or reproduce its completed three-relay chain). Build x20 then Next; build x18 then Next. Final stock 0, historical 10, 6 nodes/5 edges, provenance 5. Select x16: geometry eligible, green preview, Build disabled for stock, no reservation or job admitted, no phantom node/link. Next unavailable in idle. This is a separate UI gate from invalid placement.

#### B-M07 — Pre-pickup cancellation
Fresh. Build x6 and wait Sync while paused, reserved 2, stock 10, cargo 0. Cancel before first Step; cancelled, reservation 0, stock 10, no flight, no relay/link, no direct refund transaction. Next disabled until real site deletion and sync; then enabled, x6 clear again. Next -> idle, historical 0, nodes/edges 1/0, both docked. Build x6 again and cancel before pickup if desired to demonstrate a fresh reservation and exactly-once release.

#### B-M08 — Loaded cargo cancellation during outage
Fresh. Build x6, Step pickup then several flight steps, stock 8, blue cargo 2, staged/held 0. Toggle generator off and hub service off; Cancel while paused. After sync Resume/Step: observe original cargo physically returning to hub without site unload, stock remains 8 until recovery_deposit, both at berth, cargo 2. Auto-pause at deposit; Step without blocking -> recovered/cancelled_docked, stock 10, cargo 0, no relay/link, historical 0. Next allowed even during service outage; retire, restore switches as needed.

#### B-M09 — Staged and sealed cancellation (both subtrials required)
(a) Fresh: build x6 and step to returning (staged 2, logistics cargo 0, held 0, stock 8). Cancel; wait sync. Observe blue return empty to berth, fly to cancelled-site hover, recovery_collect before cargo transfer; staged 2 until collection, then staged 0/cargo 2, stock 8. Return to recovery_deposit, Step -> stock 10, cancelled_docked. Next -> historical 0, no relay/link.
(b) Fresh: build x6, pause at builder_outbound immediately after handoff (held 2, staged 0, blue docked, workers 0, progress 0). Cancel; after sync observe appropriate return/collection, held remains 2 until actual recovery_collect Step; then held 0, cargo 2, recovered receipt 2, stock 8. Step/Resume to deposit, Step -> stock 10, recovered receipt 2 (not extra stock), Accounted 10/10, no relay/link. Next -> held/committed/recovered receipt reset, historical 0.

#### B-M10 — Blocked final cargo deposit
Fresh. Build x6, Step pickup, Cancel, wait Sync; resume/step to recovery_deposit. Driver auto-pauses with stock 8/10, blue cargo 2, both docked; Block recovery at 8 enabled. Click Block: stock 8/8, cargo 2. Step -> capacity_wait; stays recovery_deposit, no credit, no loss, Next/Build disabled. Repeat Step to confirm unchanged state. Click Restore capacity to 10: stock 8/10, cargo 2 still. Step -> recovered, cancelled_docked, stock 10/10, cargo 0. Next -> idle, historical 0; no duplicate refund. Do not test this by editing inventory through debugger.

#### B-M11 — Active builder cancellation and return
Fresh. Build x6, step to building, advance several work steps (progress strictly between 0 and 1; workers 1, held 2). Toggle hub service off if desired while paused; Cancel. Job CANCELLED, progress retained, workers 0, held 2, stock 8. After sync, observe orange returns to original berth before blue travels to recover; no further construction progress or pole activation. At recovery_collect Step: held 0, blue cargo 2, receipt 2, stock unchanged. Return and deposit (auto-pause then Step); stock 10, both docked, no pole/link, historical 0, total 10. Next -> idle; no residual worker or custody. If service was disabled, restore before a fresh powered trial.

#### B-M12 — Confirmed discard and fresh relaunch
Fresh, build x6 and pick up two ingots, pause while loaded (stock 8, cargo 2). Click Discard test world... and dismiss the confirmation; world/custody remains intact, no refund. Open again and confirm; entire isolated scope disappears, phase unavailable, action discarded_no_refund, no further Build/Next/Step/Resume, no claim of returned stock. Stop and relaunch F6, initial fresh stock 10, zero cargo, one hub/no links, no old job/poles; this is a new world, not mission retirement. Main not launched or modified.


## I01 — Cross-scenario isolation (accepted locally)

1. Launch A via F6. Verify c1_ready, 15/20 stock, authorized queued Press, two original berths, no cargo/escrow or active worker. Finish a normal construction (common complete settlement) or explicitly discard as specified in A-M12. Stop F6 entirely.
2. Launch B via F6. Verify idle / Sync true, 10/10 stock, original hub at x0, nodes/edges/energized 1/0/1, both original B berths, no relay, cargo, historical consumption or inherited Press job. Build x6 normally, complete and retire (stock 8, historical 2, nodes/edges 2/1); verify B state actually changed. Stop F6 entirely.
3. Relaunch A via F6. Verify fresh c1_ready, 15/20 stock, authorized queued Press, original A berths, no inherited B inventory, relay nodes, jobs or drones; original A scope topology, no previous completed Press. Stop F6. Verify unchanged Main configuration by branch comparison, no Main launch required. No simultaneous shared-grid gameplay. Record observations and local HEAD. I01 counts as one manual group only.

## Closeout boundary

Submit 25/25 only if every group and required subtrial passes freshly. Otherwise report exact group/subtrial and evidence. Record final manual separately from 62/765 targeted automated acceptance, 101/1304 distinct accepted automated inventory, and 24 preliminary groups. Do not add overlapping counts or describe this as a new full regression. Main remains 7763828. C5B-D and Main integration require separate explicit approval; no repair/demolition, gameplay or test modifications here.
