# C5B-B — Interactive bounded power extension manual verification

2026-12-02: Developer confirmed all 14/14 labeled isolated smoke sections A–N passed locally in Godot. Expected pulled feature checkpoint bf54f0fd026395b60332e92c31765251ba720af3 (runtime/smoke checkpoint 4cacda8817e72a1d7244e3ee1f40298dac481f1d); actual local HEAD, raw logs and screenshots were not independently supplied or inspected. This checklist is prepared, NOT RUN. C5B-A manual 12/12 remains separately accepted. No change to accepted regression manifests or gameplay.

## Launch and evidence

- Pull the existing feature/e3d5c6f-stage-a-role-contracts branch and record actual `git log -1 --oneline`. In Godot 4.6.2 Stable open `res://scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn` and press F6 (not F5/Main).
- Automated smoke `res://tests/power_extension_verification_e3d5c6f_c5b_b_test.tscn` is already developer-locally accepted as 1 suite / 14 labeled sections; do not count manual scenarios as additional automated suites.
- Test via actual UI only. Build starts paused in reserved; wait for Sync true. Resume for long flight legs; Pause then Step 0.1 s for short phases. A command is queued, so wait for HUD change before issuing another. Pausing stops driver advancement, not actual SceneTree physics/deletion. After Build, Cancel or physical completion wait for Sync true before stepping or selecting a guarded next mission. A rapidly settled deletion may not be visually observable; verify no early Next/Build and rely on accepted smoke for exact frame guard.
- Fresh trial = stop F6 (F8 or close game), relaunch the same scene. Next Extension is NOT a fresh trial: it retires only the exact settled job, retains actual relays, drones, stock and historical consumption. Use fresh trials where specified. Discard requires confirmation and abandons the whole disposable scope, not a refund.
- Always check Accounted 10/10, builder cargo 0, workers <=1, no unexplained fault, no phantom geometry/edge/cargo or unauthorized mission. Reservation is a claim on stock, not extra material; recovered receipt is informational, not additional material. Read unavailable as unavailable, not zero.
- At first-mission recovery_deposit (stock 8, cargo 2, historical consumed 0) driver auto-pauses; for normal cancellation resume/step to recovered without blocking. For capacity test M10 keep paused and use Block recovery at 8, Step, Restore capacity to 10, Step. At built_wait_link the driver also auto-pauses; restore service then Step/Resume. Generator-off alone does not disable operational endpoints; no ordinary Press parking rules should be imposed on extension construction.
- Record screenshots/observations of key phases, real drone markers, actual relay/links and HUD. If failure, capture actual HEAD, scenario/subtrial, phase, action, fault/diagnostic, Sync, candidate and rejection, job/progress, stock/capacity/reserved, cargo/staged/held/committed/historical, workers, nodes/edges/energized, provenance and Godot Output/Debugger before discarding or restarting. No deliberate debugger tampering or foreign anchor injection in manual UI; covered by existing smoke/regression where applicable.

## Manual scenarios (12 groups, all pending)

| ID | Scenario | Status |
|---|---|---|
| M01 | Initial presentation, actual placement preview and control gating | Pending |
| M02 | Pause/step, physical delivery, escrow and normal completion | Pending |
| M03 | Service-disabled construction and deferred linking | Pending |
| M04 | Generator-only outage and existing physical link | Pending |
| M05 | Sequential x6/14/22 chain, third cancellation and retry | Pending |
| M06 | Eligible placement with insufficient inventory | Pending |
| M07 | Pre-pickup cancellation and settled retirement | Pending |
| M08 | Loaded cargo cancellation during outage | Pending |
| M09 | Staged and sealed cancellation (two fresh subtrials) | Pending |
| M10 | Blocked final deposit and restored capacity | Pending |
| M11 | Builder cancellation with partial progress and physical return | Pending |
| M12 | Explicit discard confirmation and fresh isolated relaunch | Pending |

### M01 — Initial presentation, actual preview and control gating
Fresh F6. Observe actual hub at x0, non-colliding ground/ticks, fixed camera, blue logistics and orange builder markers at separate berths, readable scrollable HUD and usable controls. Idle, Sync true, stock 10/10, reservation/cargo/staged/held/committed/historical/workers 0, both at berth, generator/service true, nodes/edges/energized 1/0/1, provenance 0. Cancel/Next/Step/Resume/Block/Restore disabled. Select x0: occupied_body, red, Build disabled. x6: eligible, hub anchor, distance 6/8, green, dashed proposed link only; x8 eligible at 8/8; x9 and x14 rejected no_rooted_anchor. Verify no node/link/stock change from preview. Check spinbox and shortcut buttons, zoom/readability by inspection (no new camera controls expected). Any overlap/occlusion or unresponsive control is a manual defect.

### M02 — Pause/step, physical delivery, escrow and normal completion
Continue M01 or fresh. Select x6, Build extension (paused), wait Sync true: reserved 2, stock 10, both cargo 0, job queued, Next/Build disabled. Wait a few seconds; no motion/progress. Step once: picked_up, stock 8, logistics cargo 2, reserved 0. Step again: bounded physical flight, orange stays home. Resume, Pause during flight and confirm positions/progress freeze; Step once. Step through at_site/returning: staged 2, cargo 0, held 0. At delivered_docked/builder_outbound verify original blue returns before handoff, staged becomes 0, held 2, blue docked, workers 0. At building workers 1; Step advances progress. At built_pending_link job complete, committed 2, held 0, workers 0, actual pole exists, no early Next/Build; wait Sync. Finish completed_docked: stock 8, committed 2, historical 0, both docked, zero cargo/staged/held/reservation/workers, nodes/edges/energized 2/1/2, provenance 1, registered/linked true. Select x6 occupied_body; x14 eligible anchored to relay x6. Next Extension -> idle, same pole/link/drones, stock 8, committed 0, historical 2; no reseed.

### M03 — Service-disabled construction and deferred linking
Fresh. Toggle hub service off (generator switch may still show true, output 0, energized 0); select x6, preview remains eligible through physical rooted authority. Build, Resume after Sync. Observe material handoff and work proceed despite service disabled. At built_wait_link automatic pause: actual pole registered, unlinked, stock 8, committed 2, both docked, nodes/edges/energized 2/0/0, provenance 0; Next/Build disabled, x14 rejected. Step while service remains off: link_wait, no extra debit or link. Toggle hub service on; Step/Resume: completed_docked, edge 1, energized 2, provenance 1. Next -> historical 2; x14 now eligible. Do not confuse physical completion with energized authorization.

### M04 — Generator-only outage and existing physical link
Fresh. Toggle generator off while hub service true. Build x6 and finish; completed_docked (not built_wait_link), actual registered/linked true, 2 nodes/1 edge/0 energized, provenance 1, stock 8 committed 2. Existing solid link shown de-energized; Next allowed. Toggle generator on: same two nodes and single edge, energized 2, stock and provenance unchanged. Next -> idle. Optional observe generator off/on after retirement; no new edge or material transaction. This is the required distinction from M03.

### M05 — Sequential chain and third cancellation/retry
Fresh. Build x6 then Next -> 8 stock, historical 2, 2 nodes/1 edge. Build x14 using same drones then Next -> 6 stock, historical 4, 3 nodes/2 edges. x23 rejected; x22 eligible at 8/8 from x14. Build x22, Pause at building after a work Step (positive incomplete progress), Cancel. After sync, observe builder returns to berth before logistics collects sealed material; stock remains 4 until physical deposit then 6, both docked, zero cargo/staged/held/workers/reservation, no new relay/link, historical 4, 3 nodes/2 edges, provenance 2. Next -> idle. Retry x22, complete and Next -> stock 4, historical 6, 4 nodes/3 edges/4 energized, provenance 3, four settled missions (including cancellation), same fleet, total 10. No new stock or duplicate refund.

### M06 — Eligible geometry but insufficient inventory
Continue settled M05 (or reproduce its completed three-relay chain). Build x20 then Next; build x18 then Next. Final stock 0, historical 10, 6 nodes/5 edges, provenance 5. Select x16: geometry eligible, green preview, Build disabled for stock, no reservation or job admitted, no phantom node/link. Next unavailable in idle. This is a separate UI gate from invalid placement.

### M07 — Pre-pickup cancellation
Fresh. Build x6 and wait Sync while paused, reserved 2, stock 10, cargo 0. Cancel before first Step; cancelled, reservation 0, stock 10, no flight, no relay/link, no direct refund transaction. Next disabled until real site deletion and sync; then enabled, x6 clear again. Next -> idle, historical 0, nodes/edges 1/0, both docked. Build x6 again and cancel before pickup if desired to demonstrate a fresh reservation and exactly-once release.

### M08 — Loaded cargo cancellation during outage
Fresh. Build x6, Step pickup then several flight steps, stock 8, blue cargo 2, staged/held 0. Toggle generator off and hub service off; Cancel while paused. After sync Resume/Step: observe original cargo physically returning to hub without site unload, stock remains 8 until recovery_deposit, both at berth, cargo 2. Auto-pause at deposit; Step without blocking -> recovered/cancelled_docked, stock 10, cargo 0, no relay/link, historical 0. Next allowed even during service outage; retire, restore switches as needed.

### M09 — Staged and sealed cancellation (both subtrials required)
(a) Fresh: build x6 and step to returning (staged 2, logistics cargo 0, held 0, stock 8). Cancel; wait sync. Observe blue return empty to berth, fly to cancelled-site hover, recovery_collect before cargo transfer; staged 2 until collection, then staged 0/cargo 2, stock 8. Return to recovery_deposit, Step -> stock 10, cancelled_docked. Next -> historical 0, no relay/link.
(b) Fresh: build x6, pause at builder_outbound immediately after handoff (held 2, staged 0, blue docked, workers 0, progress 0). Cancel; after sync observe appropriate return/collection, held remains 2 until actual recovery_collect Step; then held 0, cargo 2, recovered receipt 2, stock 8. Step/Resume to deposit, Step -> stock 10, recovered receipt 2 (not extra stock), Accounted 10/10, no relay/link. Next -> held/committed/recovered receipt reset, historical 0.

### M10 — Blocked final cargo deposit
Fresh. Build x6, Step pickup, Cancel, wait Sync; resume/step to recovery_deposit. Driver auto-pauses with stock 8/10, blue cargo 2, both docked; Block recovery at 8 enabled. Click Block: stock 8/8, cargo 2. Step -> capacity_wait; stays recovery_deposit, no credit, no loss, Next/Build disabled. Repeat Step to confirm unchanged state. Click Restore capacity to 10: stock 8/10, cargo 2 still. Step -> recovered, cancelled_docked, stock 10/10, cargo 0. Next -> idle, historical 0; no duplicate refund. Do not test this by editing inventory through debugger.

### M11 — Active builder cancellation and return
Fresh. Build x6, step to building, advance several work steps (progress strictly between 0 and 1; workers 1, held 2). Toggle hub service off if desired while paused; Cancel. Job CANCELLED, progress retained, workers 0, held 2, stock 8. After sync, observe orange returns to original berth before blue travels to recover; no further construction progress or pole activation. At recovery_collect Step: held 0, blue cargo 2, receipt 2, stock unchanged. Return and deposit (auto-pause then Step); stock 10, both docked, no pole/link, historical 0, total 10. Next -> idle; no residual worker or custody. If service was disabled, restore before a fresh powered trial.

### M12 — Confirmed discard and fresh relaunch
Fresh, build x6 and pick up two ingots, pause while loaded (stock 8, cargo 2). Click Discard test world... and dismiss the confirmation; world/custody remains intact, no refund. Open again and confirm; entire isolated scope disappears, phase unavailable, action discarded_no_refund, no further Build/Next/Step/Resume, no claim of returned stock. Stop and relaunch F6, initial fresh stock 10, zero cargo, one hub/no links, no old job/poles; this is a new world, not mission retirement. Main not launched or modified.

## Acceptance and next boundary

All 12 groups and all stated required subtrials must pass locally. Record actual commit, deviations and any evidence. Smoke acceptance is separate: C5P-C 99 suites / 1276 expected sections + C5B-A 1/14 + C5B-B 1/14 = 101 distinct accepted automated suites / 1304 expected sections; not a fresh 101-suite regression. C5B-A 12 manual groups accepted separately; B manual remains pending until developer reports. After manual acceptance, prepare a scoped C5B-C combined compatibility proposal/manifest for review; do not implement C5B-C or change Main, shared gameplay, accepted tests, repair or demolition in this checklist.
