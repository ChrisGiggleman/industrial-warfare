# C5B-A — Interactive ordinary Press manual verification

2026-12-02: Developer confirmed C5B-A preliminary interactive manual gameplay verification all 12/12 scenario groups M01–M12 and their subtrials passed locally in Godot. Manual ACCEPTED separately; actual local HEAD, individual screenshots and logs not independently supplied/inspected. Expected manual checkpoint 7d74b9d (runtime and smoke unchanged from 96860a9). C5B-A isolated smoke remains accepted 1 suite / 14 labeled sections, C5P-C full fresh remains closed 99/1276 (88/1153 tracked and 11/123 supplemental separately); combined distinct accepted automated inventory 100/1290, not a fresh 100-suite regression. Manual scenarios are not automated counts. C5B-B targeted read-only source review and separate relay sandbox proposal prepared, NOT IMPLEMENTED or RUN; explicit approval required. Proposed separate opt-in scene/controller and isolated smoke, preserving A unchanged. No gameplay, existing tests, regression inventories, project defaults or Main changes. C5B-C combined compatibility/manual gate and C5B-D integration readiness review remain pending. No repair, demolition or new power generation types. [C5B-B scoped proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md).

2026-12-02: Developer confirmed corrected C5B-A isolated F6 smoke all 14/14 labeled sections A–N passed locally in Godot against 96860a9. C5B-A isolated smoke ACCEPTED (1 distinct new suite / 14 expected sections); corrected staged-recovery movement bound confirmed by developer-local rerun. C5P-C full fresh 99/1276 remains CLOSED / ACCEPTED, historical tracked 88/1153 and supplemental 11/123 preserved separately; B3-D 81/1032 remains a separate overlapping gate. Combined distinct accepted inventory 100 suites / 1290 expected sections, not a new full fresh regression. No assistant Godot execution or independent local logs/HEAD inspection. Manual C5B-A interactive verification prepared, NOT RUN: 12 checklist scenarios, separately recorded from automated coverage; use actual opt-in scene F6 and real controls/HUD, capture evidence of visual presentation, physical custody/blackout/cancellation, terminal settlement and reset. No code, existing tests, regression manifests, CSV, project defaults or Main changes in this acceptance. C5B-B remains pending separate approval; C5B-C combined compatibility/manual gate and C5B-D readiness review remain pending. [C5B-A manual verification checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_A_MANUAL_VERIFICATION.md).

## Launch and evidence

- Pull the feature/e3d5c6f-stage-a-role-contracts documentation checkpoint containing this checklist. Confirm git log -1 --oneline; tested smoke checkpoint is 96860a9b5c4742afb38a32041f65e5870a4e6ce2. Record actual local HEAD with manual evidence.
- Godot 4.6.2 Stable: open res://scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn and press F6. Do not use F5 (existing Main remains unchanged).
- Smoke res://tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn accepted separately at 14/14. This manual checklist is 12 scenario groups, not 12 additional automated sections or suites.
- Use the real UI, not direct script calls, debugger state changes or simulated HUD values. Controls are Start, Pause, Resume, Step 0.1 s, Toggle generator, Toggle hub service, Cancel construction, Block recovery, Restore capacity, New settled scenario, Discard test world….
- For short phases click Start then Pause, use Step 0.1 s until named phase appears. Pause stops wrapper ticks, not SceneTree deletion/physics. Toggle buttons queue a command; wait for HUD update and step/resume to let controllers respond. Use Resume for long flight legs. Capture screenshots of key states and final settlement; scroll HUD if needed.
- Fresh scenario starts with generator and service enabled, stock 15/20, zero cargo/escrow/workers/progress, original two distinct berths, authorized queued job not dispatched. Use New settled scenario only after terminal settlement; explicit discard (with confirmation) is allowed to abandon a disposable trial, not as a substitute for cancellation recovery or a refund.
- Common complete settlement: c4_complete, job COMPLETE, 100%, stock 10/20, Building present true, both at berth, zero cargo/staged/held/active workers/reserved/return space; New settled scenario enabled. Common cancelled settlement: c1_complete, c2_complete or c3_complete as appropriate, job CANCELLED, stock 15/20, Building present false, both at berth, zero cargo/staged/held/active workers/reserved/return space; progress may retain its value at cancellation. Terminal power fields may read unavailable because the site is gone.
- A normal power interruption is not a wrapper STOP fault. Stop on unexpected error, stuck phase, wrong stock, lost cargo, missing/incorrect visuals or unexplained diagnostic. Capture phase, owner, Last action, power reason, progress, stock, cargo, staged/held, worker count, diagnostics, screenshots, debugger/Output and local HEAD. Do not discard failed scope until evidence captured. No deliberate owner-metadata tampering in manual UI testing; this was covered by smoke N.

## Manual scenarios (12/12 accepted locally)

| ID | Scenario | Status |
|---|---|---|
| M01 | Initial scene, visibility, control gating and pause/step | Accepted locally |
| M02 | Normal construction and settled reset | Accepted locally |
| M03 | Pre-dispatch power wait and empty logistics blackout | Accepted locally |
| M04 | Loaded logistics service blackout | Accepted locally |
| M05 | Staged/escrow blackout and power-qualified handoff | Accepted locally |
| M06 | Builder outbound blackout and early restoration | Accepted locally |
| M07 | Active construction blackout and same-job resumption | Accepted locally |
| M08 | Pre-pickup cancellation (reserved and parked) | Accepted locally |
| M09 | Loaded cancellation (outbound and parked) | Accepted locally |
| M10 | Staged and sealed escrow cancellation | Accepted locally |
| M11 | Active/parked builder cancellation and blocked recovery | Accepted locally |
| M12 | Completion return during outage and explicit discard | Accepted locally |

### M01 — Initial scene, visibility, control gating and pause/step
Launch fresh F6. Observe hub, storage, relay, Press site, blue logistics and orange builder markers/labels, fixed camera, readable/scrollable HUD and usable buttons. Verify c1_ready, stock 15/20, zero cargo/staged/held/workers/progress, both at berth, forecast available, actual allocation not ready; Start enabled, Cancel and New settled scenario disabled. Start then Pause; record phase/positions/progress, wait a few seconds, confirm no driver motion or work. Step until c1_outbound and verify a bounded real movement increment and blue marker tracks drone; orange stays at berth. Resume or finish/reset for next trial. Visual occlusion, unreadable UI, misplaced labels or broken control are manual defects, not automatically accepted by smoke.

### M02 — Normal construction and settled reset
Fresh powered trial; Start and observe blue drone collect five ingots (stock 10, cargo 5), move to Press, unload (staged 5, cargo 0), seal escrow (held 5), return to its berth. At c4_flight verify B3 owner, seven units actually allocated, orange drone departs only after handoff. At c4_work workers 1 and progress advances. Observe real Press activation, c4_complete_return and c4_complete. Verify common complete settlement. Click New settled scenario and verify fresh initial state, no old building/cargo/reservations.

### M03 — Pre-dispatch power wait and empty logistics blackout
Fresh trial; Toggle generator off before Start, Start then Pause/Step; c1_ready waits, hub_offline, no stock claim/debit. Restore generator, proceed until c1_outbound and step several times so blue drone has visibly left berth. Turn generator off and resume/step to c5p_empty_parked. Stock 15, cargo 0, reserved 0, blue returns to original berth, no builder work; wait with power off. Restore generator and observe same assignment re-reserve and pick up exactly five (stock 10). Finish normally for next trial.

### M04 — Loaded logistics service blackout
Fresh trial, step to c2_delivery and move several steps; stock 10, cargo 5. Toggle hub service off. Observe return to c5p_loaded_parked with all five cargo, staged/held 0, no unload or worker progress. Restore service; blue departs and delivers original five to site without second stock debit. Finish normally.

### M05 — Staged/escrow blackout and power-qualified handoff
Fresh trial; pause exactly at c3_staged (staged 5). Toggle generator off, step through c3_escrow, c3_return to c3_docked. Escrow holds five, blue is docked, orange remains at berth, worker count and progress zero; step through configured handoff wait while power off (B2 owner, Last hub_offline). Restore generation and step to c4_flight: B3 owner, actual 7/7 ready, orange departs, no battery wait. Finish normally.

### M06 — Builder outbound blackout and early restoration
Fresh trial; at c4_flight step several times to move builder away from berth; generator off, Step once to c4_parking. Restore generator before return completes. Verify continued physical return to c4_parked and original berth before resumed flight; workers 0 and progress 0 while parking. Then resume toward c4_work and finish normally. Pause/step to avoid skipping transient phases.

### M07 — Active construction blackout and same-job resumption
Fresh trial at c4_work with nonzero progress (use Step). Record percentage, held five, worker 1. Toggle hub service off and step/resume to c4_parked. Progress stays unchanged, held five, workers 0, builder at original berth; wait several steps. Restore service, observe outbound and re-admission, workers 1, progress resumes from previous value, stock stays 10. Verify normal completion; no extra material debit or building.

### M08 — Pre-pickup cancellation
Run two fresh trials: (a) c1_reserved with power on; (b) c1_reserved then generator off and step until c5p_empty_parked. Click Cancel construction, step/resume to c1_complete. Both trials verify common cancelled settlement, no cargo pickup or material debit. Reset after each. No need to restore power for cancellation settlement.

### M09 — Loaded cancellation
Run two fresh trials: (a) c2_delivery after a few flight steps; (b) c2_loaded then hub service off until c5p_loaded_parked. Cancel and step/resume to c2_complete. Observe physical cargo return to storage, not an instant refund, stock rises from 10 to 15 once, then common cancelled settlement. Reset each.

### M10 — Staged and sealed escrow cancellation
Two fresh trials: cancel at c3_staged, and cancel at c3_escrow with service off. Step/resume until ready_recovery automatic pause; select Resume to continue unblocked recovery. Observe blue collect original staged materials and return to storage and berth. c3_complete common cancelled settlement in each. Reset each.

### M11 — Builder cancellation and blocked recovery
Fresh trial at c4_work after nonzero progress; toggle hub service off then cancel (before stepping into parked). Observe builder terminal return and B3 to B2 handback; at ready_recovery automatic pause confirm stock 10/20, staged 5, held 0, no return claim, workers 0. Block recovery: stock 10/10, then Step; Last destination_wait, no new cargo or stock, no return claim, staged five retained. Restore capacity to 20, Resume, observe physical pickup and one deposit; c3_complete common cancelled settlement with unchanged cancelled progress. Repeat fresh with generator off until c4_parked, cancel and settle unblocked (Resume at ready_recovery). Recovery flight can legitimately be faster than normal flight (10 vs 2 units/s).

### M12 — Completion return during outage and explicit discard
Fresh trial; pause at c4_complete_return, verify stock 10, completed Press, held 0. Toggle service off; observe builder returns and c4_complete, common complete settlement. New settled scenario. Start and pause at c2_loaded (stock 10, cargo 5); New settled scenario must be disabled. Click Discard test world…, dismiss confirmation once (no state change); click again and explicitly confirm, observe new c1_ready with fresh 15/20 and original berth state, no old cargo/building. This is disposal of a test world, not refund or valid live-job settlement.

## Manual acceptance boundary

Submit 12/12 only when every scenario and all listed subtrials pass in local UI. Record partial pass/fail if any differ. Automated 14/14 remains accepted separately; all 12 manual scenario groups and their subtrials are now accepted on developer report. Individual evidence and local HEAD were not independently inspected. This is preliminary C5B-A manual acceptance only, not the combined C5B-C gate, no production integration and no implicit C5B-B approval. After acceptance record evidence in GitHub, prepare scoped C5B-B proposal for explicit approval. Shared-runtime fixes require separate approval; do not weaken accepted guards. Repair/demolition and Main integration remain excluded.
