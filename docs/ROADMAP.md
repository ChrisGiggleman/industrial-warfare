# Industrial Warfare — Development Roadmap

## Current status — I2C-B-F2 implemented / isolated verification pending (2026-12-08)

Developer-local clean-scene startup M01 passed: ready_for_planning, site/mission zero, both drones idle, stock15, accounted15, Presses0. M02 reproduced on Press selection: visual placement ghost, Presses1, site/mission0, stock15, committed0, work0, quarantine. Startup log and screenshots confirm the defect without a construction transaction. Prior local authored-scene accidental save (including zombie process mode and ground transform) was identified; diagnostic run restored the accepted scene per developer workflow. Exact local git status following restoration not independently verified. Source confirms inherited WorldInteraction creates the actual Press PackedScene under current_scene, whereas authority _c2_press_count counted every live matching root child. The authored Press carries player_built even as a preview; a blanket group or process-mode exemption is unsafe.

Developer approved F2: two modified runtime scripts and two new isolated test files, no changes to accepted tests, Main or historical CSVs. Runtime/test candidate `235bd96d16b4b5abc104504b775c31cfeb18df89` (adapter registration f1593400, authority count 1b36a133, test 84c2bb32, scene 235bd96d). Historical isolated I2C-B acceptance 16/16 at 31f82cb5 remains valid at that checkpoint; manual M01 passed historically, M02 blocked, M03–M12 pending. Manual gate not accepted; repeat M01/M02 at corrected candidate before continuing. Distinct accepted automated inventory **112 suites / 1493 sections**, no new acceptance until F2 8/8 passes; projected 113/1501. Protected Main 7763828e076ec2663fa614fc7d927eff567723d3. No I2C-C, normal Main activation, PR or merge.

See [I2C-B plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_B_PLAN.md) for exact F2 scope, A–H and F6 protocol. Existing I2C-B 16/16 fresh rerun required after F2. Expanded compatibility remains pending scope approval.

## Previous status — I2C-B isolated accepted / manual gameplay pending (2026-12-08)

Developer-local Godot F6 verification confirmed all 16/16 A–P sections and associated subtrials at runtime/test checkpoint `31f82cb5b8b45e9b6512c0087cbf2ec320b3c227`, including actual inherited zombie destruction and quarantine. Accepted distinct automated inventory **112 suites / 1493 expected sections** (111/1477 + 1/16). Manual 0/12; focused compatibility pending. I2C-B not closed. See [I2C-B plan and manual protocol](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_B_PLAN.md) for acceptance, runtime-only Remote Inspector enemy isolation during positive trials, separate genuine combat run, and expanded compatibility recommendation: all 111 prior suites / 1477 sections, including original minimum 30/469, subject to explicit scope approval. No new manifest or compatibility acceptance. Track future damage-tolerant completed-building history separately; no implementation authorization. Preserve protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, all accepted tests and 27 historical manifests. No I2C-C, normal Main activation, PR or merge.

## Previous status — I2C-B-F1 corrective candidate / isolated verification pending (2026-12-08)

Developer-local F6 encountered three sequential candidate defects: native Node.owner member collision (test-only correction `1f3aeb8082979b93aca147509d7df545dad4b2f1`), staging scene Node versus Node3D mismatch (scene-only correction `d8c74fd83fd4a6060592f5f3f4d947c48972657c`), then Section B first Press placement assertion at test line 76: initialized authority, valid stock ledger 15, generation 12, assigned site ID but job_guarded=false and quarantined=true. Source trace found independent old-scene-only ConstructionJob._i2b_live_owner() admission. Developer explicitly approved F1 extension to five new and four modified runtime/test files. Corrected runtime `e956aac7cd2538101f0f981aab068fc6fbda288a` adds four lines only in scripts/components/construction_job.gd: exact I2C-B scene, live root, named authority and script identity, startup latch, interactive context and exact scope. Original I2B branch unchanged; original job identity, token and permit checks untouched. No bypass of quarantine. Source inspection only; engine parsing/execution not independently performed. Rerun the entire new isolated scene `res://tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn` with expected 16/16 footer. No partial acceptance recorded. Distinct inventory **111 suites / 1477 sections** remains unchanged. Preserve all previously accepted tests, 27 manifests and protected Main `7763828e076ec2663fa614fc7d927eff567723d3`. No I2C-C, normal Main activation, PR or merge. Manual and focused compatibility gates remain pending; review expanded shared job scope before approving compatibility.

## Previous status — I2C-B interactive runtime candidate / isolated F6 pending (2026-12-08)

Developer explicitly approved actual I2C-B implementation at proposal checkpoint `188516f7e6d261fd56bb8bec87d74d36dff113cb`, within five new and three modified files and bounded authored policy. Candidate runtime `f55f1d136e43b0797c3792c537daf3e1b8d5ecb5` implements the separate direct-Main-derived interactive scene, exact opt-in root/host/adapter/driver admission, startup role latch, one-shot driver dispatch, P/E/Ctrl+E/X adapter routing, physical construction/cancel/recovery/resume/retire/rearm scheduling, actual Hub generator switch, and authority-derived HUD and role labels. Candidate commits `c4334d4e86dc0964ad46fbcd73029e623601207c`, `392df2798441f9a8223db7b2f59df93119c9fcb9`, `f55f1d136e43b0797c3792c537daf3e1b8d5ecb5`. Shared transaction bodies, original allocator/clock, 15 ingot once-only stock, 5 bill, 18s work and 12/7 generation/demand retained. Startup-only B admission and old A fixture calls remain distinct; player-facing generator switch only changes actual Hub source state. Outages outside the proven active/paused recovery transitions wait for restored power rather than fabricate grant or broaden guards. No general battery/charging, inventory replenishment, multi-site or additional power topology.

New isolated F6: `res://tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn`; expected `I2C-B INTERACTIVE SMOKE: 16/16 sections passed`. A–P include exact/default-off/foreign scope, real adapter keyboard P/Ctrl+E and geometry seam, forged dispatch rejection, real claim, physical logistics, finite work, terminal/return/rearm, planned/reserved/unpicked/loaded/staged/sealed/active/paused cancellation, preterminal race, actual repeated outage and resumption, stale callbacks and three-completion stock depletion, foreign/competing driver/dock loss quarantine, conservation and telemetry. Full live pointer/preview and normal manual gameplay remain separate manual F6 gate at `res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn` (12 scenarios; not run). Driver is real-time bounded, so automated run may contain lengthy actual movement and construction intervals; do not treat interim output as final acceptance. No independent Godot executable/parser or runtime execution; source checks only, including exact changed-file scope, scene/resource reference presence, duplicate function and A–P label checks. Candidate **NOT RUN / NOT ACCEPTED**; stop on first parser/runtime/assertion error and correct within scope. Distinct inventory **111/1477 unchanged**, projected 112/1493 only after explicit local isolated acceptance. Focused compatibility minimum proposed 30/469 pending post-diff scope approval; all existing 27 CSVs unchanged. Protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, existing gameplay scenes and tests preserved. No I2C-C, normal Main activation, PR or merge.

## Previous status — I2C-A CLOSED / I2C-B scoped implementation PROPOSED (2026-12-08)

A closure `1572eda8d5c41f9312f302ee8240526ca8e57888`: 24/24 isolated sections, 29/29 subtrials, 29/29 focused suites / 445/445 sections, combined 30/469. Distinct inventory **111/1477** unchanged. [I2C-B scoped implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_B_PLAN.md) prepared for explicit approval. New Main-derived playable scene, separate exact interactive admission, one fixed 0.1s bounded driver, actual P/E/Ctrl+E/X routing, real generator control and read-only HUD. Five new files / three narrowly modified shared runtime files proposed; 16 isolated sections, 12 manual scenarios, minimum proposed focused 30/469 subject to post-diff scope review. Existing A fixture contracts preserved; no normal Main activation. B NOT APPROVED / NOT IMPLEMENTED / NOT RUN; no C, PR or merge. Source review only; no independent Godot execution. Preserve runtime `282f9139f7af5efa06a538298ec56d1759e8dc3f`, protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, all accepted tests and 27 historical manifests. Stop for explicit B implementation approval.

## Previous status — I2C-A CLOSED / final focused compatibility ACCEPTED (2026-12-08)

Developer confirms all 14/14 final Wave 2 F6 scenes passed locally in Godot against 195/195 manifest-expected sections at pinned runtime `282f9139f7af5efa06a538298ec56d1759e8dc3f`. Wave 1 15/250 remains accepted. **I2C-A CLOSED / ACCEPTED: 29/29 fresh focused compatibility suites / 445/445 expected sections**, using approved immutable manifest `tools/industrial_warfare_c5b_i2ca_focused_compatibility.csv` blob `19f5c3bffe278df2819156ffbd142cab8f6b0a01`. Final isolated A–X 24/24 sections and 29/29 actual subtrials separately accepted at the same runtime. Combined I2C-A verification **30 suites / 469 expected sections**. Distinct accepted project inventory remains **111 suites / 1477 expected sections**; compatibility reruns and subtrials are not additive. Prior I2B2-D 110/1453 remains historical. Results are developer-local confirmation, not independent engine execution, raw-log or local working-tree inspection.

Next gate: prepare I2C-B scoped Main-derived interactive construction gameplay proposal for separate explicit implementation approval. No I2C-B/C runtime changes, Main-scene changes, PR or merge. Protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, existing runtime, scenes, tests and all 27 manifests preserved. Final full regression remains mandatory after interactive and actual Main integration.

## Previous status — I2C-A focused compatibility APPROVED / Wave 1 ACCEPTED / Wave 2 READY (2026-12-08)

Developer explicitly approves the 29 existing suites / 445 expected sections verification-only scope using [immutable I2C-A focused compatibility manifest](../tools/industrial_warfare_c5b_i2ca_focused_compatibility.csv), blob `19f5c3bffe278df2819156ffbd142cab8f6b0a01`, prepared at `11732e3908ec3d312773740aeeaf8f387c7ee5d6`. Developer confirms all 15/15 Wave 1 F6 scenes passed locally in Godot against 250/250 manifest-expected sections at pinned runtime `282f9139f7af5efa06a538298ec56d1759e8dc3f`. Fresh compatibility progress **15/29 suites / 250/445 expected sections**. Final Wave 2 READY / NOT RUN: 14 scenes / 195 expected sections (orders 16–29 in exact immutable manifest order). After Wave 2 passes cumulative fresh compatibility becomes 29/29 and 445/445, subject to recorded closure. Final isolated A–X 24/24 sections and 29/29 subtrials remain separately accepted; distinct accepted inventory **111 suites / 1477 expected sections** unchanged, no double counting. Results are developer-local confirmation, not independent engine execution, raw-log or local working-tree inspection.

Run final Wave 2 at the same pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected parser/runtime/assertion errors, missing sections or hangs; report evidence and obtain scoped correction approval if needed. No exclusions or test weakening. Preserve Main `7763828e076ec2663fa614fc7d927eff567723d3`, runtime, existing scenes/tests and all 27 existing CSV manifests (including approved A focused manifest). No I2C-B/C implementation, PR or merge authorized. I2C-A remains open pending final compatibility acceptance.

## Previous status — I2C-A final isolated ACCEPTED / focused compatibility proposed (2026-12-08)

Developer explicitly confirms all **24/24 A–X sections and 29/29 actual P1–P24/N1–N5 subtrials** passed locally in Godot at pinned runtime `282f9139f7af5efa06a538298ec56d1759e8dc3f`. This is developer-local acceptance, not independent Godot execution or raw-log inspection. The final isolated suite `res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn` adds one distinct suite and 24 expected sections: **111 suites / 1477 expected sections** (110/1453 + 1/24). Provisional subtrials and future reruns are not additive. Prior I2B2-D 110/1453 fresh results remain historical at `65abd02392d547035d97be7e2cb2c46067e7a358`.

Prepared separate [I2C-A focused compatibility manifest](../tools/industrial_warfare_c5b_i2ca_focused_compatibility.csv) for explicit verification-only approval: 29 existing suites / 445 expected sections, fresh progress 0/29 and 0/445. Wave 1: 15/250; Wave 2: 14/195. Preserve exact prior C focused order (28/425, blob `3867ff9bb1077c4b0fc32a307e197e8078c29a9c`) and append C completion isolated 1/20. All 29 unique paths present in pinned runtime-identical tree and counts match immutable D manifest (110 unique / 1453, blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`). Changed-file scope review against D covers ordinary construction authority, reservations, staging, logistics, escrow, builder, worker, job and site via prior C focused suites plus actual completion; new recovery-only paths covered by accepted isolated A. This is a bounded focused proposal, not an exhaustive transitive call-site audit or a replacement for final full regression; shared legacy callers outside scope remain for full regression. No fresh compatibility evidence yet. Run only at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications; stop on first unexpected failure and preserve all tests. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Existing gameplay, scenes, tests and 26 historical CSVs preserved. No I2C-B/C, PR or merge. I2C-A remains open pending focused compatibility acceptance.

## Previous status — I2C-A final isolated runtime candidate / A–X local verification pending (2026-12-08)

Developer-local 22/22 provisional P1–P22 accepted at `1e115df637d3d8aea3f6bcfb13769db770d84fa6`, recorded in `c95f503366831259cb545956d242d1a0ba627dd0`. New runtime candidate `282f9139f7af5efa06a538298ec56d1759e8dc3f` adds explicit exact-fixture rearm after proven cancellation and successful construction retirement, same original Hub/inventory/roles/services without reseeding, immutable mission receipts and cumulative committed/external balance, fresh job/generation/flight/slot, preserved prior completed Press identities, generation-bound job/escrow/builder callbacks, original destination unavailable waiting and guarded retry, and destruction/transform/synthetic-event quarantine checks. Rearm resets only settled mission bindings and frees only empty mission-owned staging children; permanent role-scope latch remains. Historical committed materials remain counted, not refunded. The same-world positive subtrial cancels, completes Press 1, cancels another sealed mission, completes Press 2, and verifies 5 stock + 10 committed = initial15 with original world, stock and drones. Historical auxiliary capacity transfer remains explicit fixture-only add26/remove1 on initial baseline; no general production or charging integration is claimed. Existing accepted tests, existing scenes, historical manifests, Main `7763828e076ec2663fa614fc7d927eff567723d3`, allocator and clock untouched in this slice. No I2C-B/C, PR or merge.

Final proposed isolated F6: `res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn`. Retain actual P1–P22 subtrials, add P23 same-world and unavailable destination, P24 destroyed destination, N1–N5 foreign scope/identity, nested mutation and signal ordering, synthetic cancel, temporary unavailable dock with cargo/claim, builder corruption. Total 29 actual subtrial labels mapped to 24 approved A–X coverage sections; each section emitted only after all mapped subtrials succeeded. Expected final footer `I2C-A FINAL ISOLATED F6: 24/24 sections passed (29/29 subtrials)`. P/N output is intermediate, not 29 additional sections. Static source/duplicate-function/label mapping and tree checks completed; no independent GDScript parser or Godot execution. Candidate NOT RUN / NOT ACCEPTED. Distinct inventory remains **110/1453**, projected 111/1477 only after explicit developer-local A–X acceptance. Correct any runtime failure before acceptance. Focused compatibility proposed 29 existing suites /445 expected sections, subject to final pinned call-site scope review; no new compatibility manifest or I2C-B implementation authorized here.

## Previous status — I2C-A expanded cancellation recovery ACCEPTED / successor implementation ongoing (2026-12-08)

Developer confirms all 22/22 provisional P1–P22 subtrials passed locally in Godot at runtime `1e115df637d3d8aea3f6bcfb13769db770d84fa6` (runtime-identical documentation `c62c7455cc2b25f337ed7aa9e1a19498a8826eb6`). Partial developer-local acceptance only, not final A–X isolated verification. Distinct accepted inventory remains **110 suites / 1453 expected sections**. Continue actual I2C-A implementation under existing authorization for same-world successive missions, cumulative custody, stale callbacks and remaining destination/fault guards. Preserve Main `7763828e076ec2663fa614fc7d927eff567723d3`, all previously accepted tests and historical manifests. No I2C-B/C, PR or merge. No independent Godot execution or raw log inspection.

## Previous status — I2C-A expanded cancellation recovery candidate / 22 provisional F6 subtrials pending (2026-12-08)

Developer-local P1–P12 12/12 accepted at runtime `45ebf3440cef4e0da141b03d14978fb01caccc71`, recorded in `bdfc5daf2e4df6eec4badb2e6d8afc31c408167d`. New partial runtime `1e115df637d3d8aea3f6bcfb13769db770d84fa6` extends the exact I2C-A cancellation path to active and outage-paused construction (revoke old work slot, preserve elapsed time, freeze resume, release only original allocation and physically park original builder), outbound unpicked and loaded logistics flights, staged delivery/return phases, queued builder outbound cancellation and insufficient return-capacity waiting/retry. The original footprint remains reserved until both drones are home, custody and original claims settled, cancellation signal accepted and actual site exit proved. I2C-only synthetic cancellation signal guard on ConstructionSite. Capacity tests use the existing audited fixture-only D auxiliary stock add26/remove1, so final stock40 equals initial15 plus external25; no arbitrary inventory edit or new allocator policy. P1–P12 retained; P13–P22 added for active cancellation/release, both-home gate, outage-paused cancellation, unpicked/loaded return, loaded capacity retry, planned/reserved cancel, outbound builder cancel, preterminal cancellation race and staged capacity retry. New candidate NOT RUN / NOT ACCEPTED. F6 `res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn`; final expected footer `I2C-A EXPANDED PARTIAL RECOVERY SMOKE: 22/22 provisional subtrials passed (not final 24-section acceptance)`. Earlier 8/8 and 12/12 footers are intermediate only. These 22 provisional subtrials are not the approved final A–X suite. Distinct accepted inventory remains 110/1453. No independent Godot execution or GDScript parser; source/duplicate-function/label and tree checks only.

Remaining: same-world safe successor rearm after settled cancellation and completed construction, generalized stock/committed-material and building-count history across successive missions, stale callbacks and residual dependency/receipt faults, additional negative subtrials including unavailable destination behavior, final A–X 24-section isolated suite and compatibility gates. Continue coding under existing approval once provisional evidence received; no new architecture milestone. Protected Main, prior accepted tests, existing scenes and historical manifests preserved; no I2C-B/C, PR or merge.

## Previous status — I2C-A parked staged/sealed recovery ACCEPTED / remaining recovery implementation ongoing (2026-12-08)

Developer explicitly confirms all 12/12 provisional P1–P12 subtrials passed locally in Godot at runtime `45ebf3440cef4e0da141b03d14978fb01caccc71` (runtime-identical documentation checkpoint `d33f51d76d6788e046e6b8b134d3632736180e5a`). This accepts the power recovery reruns and parked staged/sealed cancellation paths at that runtime as partial developer-local verification only. Distinct accepted inventory remains **110 suites / 1453 expected sections**. I2B2-D full fresh regression remains historical at `65abd02392d547035d97be7e2cb2c46067e7a358`. Continue actual coding under existing I2C-A approval: active/paused builder cancellation, cancellation during logistics flight, capacity waiting/retry, physical return, safe repeated successor missions and full 24-section A–X isolated suite. Preserve protected Main `7763828e076ec2663fa614fc7d927eff567723d3`, existing accepted tests and historical manifests. No I2C-B/C, PR or merge. No independent Godot execution or raw log inspection.

## Previous status — I2C-A parked staged/sealed cancellation recovery candidate / provisional F6 pending (2026-12-08)

Power-only provisional P1–P8 developer-local 8/8 accepted at `36da3e51348bee6b1ab9a3a4afe57478faf3cd46` in acceptance commit `883b7db544022bbcc5cb8495c9769b5abaf611cc`. New partial runtime `45ebf3440cef4e0da141b03d14978fb01caccc71` implements parked staged and sealed queued-delivery cancellation intent, exact original destination capacity claim before pickup, separate immutable escrow settlement into protected original stage, bounded physical logistics travel to original stage/dock/home, actual stage debit to cargo and guarded original inventory return credit, expected cancellation and site exit, immutable retirement evidence. The footprint/job remains reserved and normal execution blocked during recovery; actual CANCELLED transition occurs after physical return/home, not immediately on intent. This is a narrow queued, delivered-and-parked, unallocated/no-builder slice; not active cancellation or successor rearm. Existing P1–P8 checks retained; provisional P9–P12 add staged and sealed paths. F6 `res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn`, expected final footer `I2C-A PARTIAL RECOVERY SMOKE: 12/12 provisional subtrials passed (not final 24-section acceptance)`. The earlier eight-subtrial footer is intermediate only. Candidate NOT RUN / NOT ACCEPTED at new runtime. No distinct inventory increase; remains 110/1453. Static scope and duplicate-function checks only; no independent Godot execution or parser.

Remaining: cancellation before/while logistics in flight in I2C-A, active/paused builder and allocation release/return, capacity wait/retry and destructive faults, safe repeated successor missions, full A–X 24-section isolated suite and compatibility gates. Continue coding under existing approval after local evidence, not a new architecture cycle. Main, existing accepted tests, historical manifests preserved; no I2C-B/C, PR or merge.

## Previous status — I2C-A partial power recovery ACCEPTED / cancellation recovery implementation ongoing (2026-12-08)

Developer confirmed all 8/8 provisional P1–P8 subtrials passed locally in Godot at runtime checkpoint `36da3e51348bee6b1ab9a3a4afe57478faf3cd46` (runtime-identical documentation checkpoint `ee55ed7590db5098d0c412c841a5f575f362befb`). This is partial developer-local acceptance, not the final A–X isolated suite or fresh regression. Distinct accepted inventory remains **110 suites / 1453 expected sections**; no new distinct coverage counted. I2B2-D fresh regression 110/1453 remains historical at `65abd02392d547035d97be7e2cb2c46067e7a358`. Continue actual I2C-A coding under existing approval for staged/sealed material recovery, active cancellation, physical return and safe successive missions. No I2C-B/C, PR or merge. Main `7763828e076ec2663fa614fc7d927eff567723d3`, existing accepted tests and manifests preserved. No independent Godot execution or raw log inspection.

## Previous status — I2C-A partial power recovery implementation / provisional F6 pending (2026-12-08)

Developer explicitly approved I2C-A at documentation checkpoint `077758950bd9007f90d07de3ab1b0c802012f73e`. Narrow pinned source checks identified the existing job clock as `scripts/components/construction_lifecycle.gd`; it needs no edit for this power-only slice because the existing guarded clock remains CONSTRUCTING and the job gates all ticks while PAUSED. The finite allocator is deliberately all-or-nothing, not partial-grant; preserve its accepted semantics and test actual zero grant during an outage, not fabricated partial allocation. Runtime checkpoint `36da3e51348bee6b1ab9a3a4afe57478faf3cd46` is an **I2C-A PARTIAL implementation candidate / NOT RUN / NOT ACCEPTED**: startup-latched exact fixture controller, reversible job pause separate from permanent quarantine, original mission bounded builder parking/return and resumption, fresh slot with same job/generation/clock/escrow, repeat outage during resumption, and C completion/return candidate after recovery. Four existing runtime scripts modified (authority, job, builder, worker); new recovery controller and provisional F6 scene/script. No existing scene, test, CSV, allocator, clock, inventory, escrow, staging, logistics or reservation script changed. All 26 historical CSVs and protected Main `7763828e076ec2663fa614fc7d927eff567723d3` preserved. I2B2-D accepted runtime remains `65abd02392d547035d97be7e2cb2c46067e7a358`; its 110/1453 results are historical, not a fresh run against the new candidate. Distinct accepted inventory stays 110 suites / 1453 sections.

Provisional local F6: `res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn` at `36da3e51348bee6b1ab9a3a4afe57478faf3cd46` (or runtime-identical documentation descendant). Expected footer: `I2C-A POWER RECOVERY PARTIAL SMOKE: 8/8 subtrials passed (not final 24-section acceptance)`. P1–P8 are provisional power-only subtrials, not the approved A–X final isolated suite; do not increase distinct coverage or close I2C-A even if all eight pass. No assistant Godot executable/parser or runtime execution; source/tree/duplicate-function and static label checks only. Staged and sealed material recovery, active cancellation, cancellation-driven logistics/builder return and safe repeated successor missions, remaining full 24-section isolated suite and compatibility gates remain unfinished. Continue actual coding under existing I2C-A approval once this checkpoint is locally verified or corrected; no separate architecture review or scope expansion approved. No I2C-B/C, Main activation, PR or merge.


## Previous status — I2B2-D CLOSED / I2C proposal awaiting approval (2026-12-08)

Developer explicitly confirms all 5/5 final Wave 8 F6 scenes passed locally in Godot against 71/71 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–7 remain accepted at 105/105 suites / 1382/1382 sections. **I2B2-D CLOSED / ACCEPTED: 110/110 fresh regression suites / 1453/1453 expected sections**, all at the same pinned runtime; waves 1–8: 15/250, 15/270, 15/210, 15/168, 15/175, 15/158, 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**, without double-counting reruns. Prior I2B2-C isolated 20/20 and focused 28/425 and other historical acceptance remain separate. Results are developer-local confirmation, not independent engine execution, raw log inspection or local working-tree inspection. Approved immutable D manifest blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1` contains 110 unique scenes, 1453 sections and all paths exist at runtime. Pre-update feature head runtime/test files match the pinned checkpoint; protected Main `7763828e076ec2663fa614fc7d927eff567723d3`.

Next gate: [I2C construction recovery and Main gameplay integration proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_PLAN.md) — PROPOSED / NOT APPROVED / NOT IMPLEMENTED / NOT RUN. Recovery A first, followed by Main-derived interactive B and separately approved actual Main-scene C on feature branch. Explicit approval required before runtime edits; no I2C implementation, PR or merge in this closure. Preserve existing runtime, tests, historical manifests and accepted inventory.


## Previous status — I2B2-D full fresh regression Wave 7 ACCEPTED / Wave 8 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 7 F6 scenes passed locally in Godot against 151/151 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–6 remain accepted at 90/90 suites / 1231/1231 sections. Fresh I2B2-D regression progress **105/110 suites / 1382/1453 expected sections**. Final Wave 8 READY / NOT RUN: 5 scenes / 71 expected sections in exact manifest order. After Wave 8 passes, cumulative fresh progress becomes 110/110 suites / 1453/1453 expected sections, subject to final recorded closure. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 6 ACCEPTED / Wave 7 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 6 F6 scenes passed locally in Godot against 158/158 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–5 remain accepted at 75/75 suites / 1073/1073 sections. Fresh I2B2-D regression progress **90/110 suites / 1231/1453 expected sections**. Wave 7 READY / NOT RUN: 15 scenes / 151 expected sections in exact manifest order. After Wave 7 passes, cumulative fresh progress becomes 105/110 suites / 1382/1453 expected sections. Remaining Wave 8: 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 5 ACCEPTED / Wave 6 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 5 F6 scenes passed locally in Godot against 175/175 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–4 remain accepted at 60/60 suites / 898/898 sections. Fresh I2B2-D regression progress **75/110 suites / 1073/1453 expected sections**. Wave 6 READY / NOT RUN: 15 scenes / 158 expected sections in exact manifest order. After Wave 6 passes, cumulative fresh progress becomes 90/110 suites / 1231/1453 expected sections. Remaining waves 7–8: 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 4 ACCEPTED / Wave 5 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 4 F6 scenes passed locally in Godot against 168/168 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–3 remain accepted at 45/45 suites / 730/730 sections. Fresh I2B2-D regression progress **60/110 suites / 898/1453 expected sections**. Wave 5 READY / NOT RUN: 15 scenes / 175 expected sections in exact manifest order. After Wave 5 passes, cumulative fresh progress becomes 75/110 suites / 1073/1453 expected sections. Remaining waves 6–8: 15/158, 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 3 ACCEPTED / Wave 4 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 3 F6 scenes passed locally in Godot against 210/210 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Waves 1–2 remain accepted at 30/30 suites / 520/520 sections. Fresh I2B2-D regression progress **45/110 suites / 730/1453 expected sections**. Wave 4 READY / NOT RUN: 15 scenes / 168 expected sections in exact manifest order. After Wave 4 passes, cumulative fresh progress becomes 60/110 suites / 898/1453 expected sections. Remaining waves 5–8: 15/175, 15/158, 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 2 ACCEPTED / Wave 3 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 2 F6 scenes passed locally in Godot against 270/270 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Wave 1 remains accepted at 15/15 suites / 250/250 sections. Fresh I2B2-D regression progress **30/110 suites / 520/1453 expected sections**. Wave 3 READY / NOT RUN: 15 scenes / 210 expected sections in exact manifest order. After Wave 3 passes, cumulative fresh progress becomes 45/110 suites / 730/1453 expected sections. Remaining waves 4–8: 15/168, 15/175, 15/158, 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression Wave 1 ACCEPTED / Wave 2 READY (2026-12-08)

Developer explicitly confirms all 15/15 Wave 1 F6 scenes passed locally in Godot against 250/250 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Fresh I2B2-D regression progress **15/110 suites / 250/1453 expected sections**. Wave 2 READY / NOT RUN: 15 scenes / 270 expected sections in exact manifest order. After Wave 2 passes, cumulative fresh progress becomes 30/110 suites / 520/1453 expected sections. Remaining waves 3–8: 15/210, 15/168, 15/175, 15/158, 15/151, 5/71. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**; fresh reruns do not add distinct coverage. Prior I2B2-C isolated 20/20 and focused 28/425 remain separately accepted. Results are developer-local confirmation, not independent engine execution or raw log inspection.

Use unchanged [approved immutable D regression manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`, approved at documentation checkpoint `5166983ca2adf53a2ddb45b738c09041cb8824e6`. Run at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected failures, report evidence, and seek separately scoped correction approval if required; no exclusions, test weakening or runtime changes under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Preserve gameplay, existing tests and historical manifests. No I2C implementation, PR or merge. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-D full fresh regression APPROVED / Wave 1 READY (2026-12-08)

Developer explicitly approved verification-only full fresh regression as scoped in [I2B2-D plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_D_PLAN.md) at documentation checkpoint `28355ecc7124086fdf0b39ac8ad4abc0cb529296`, against pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`, using [immutable approved manifest by reference](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`. Manifest contents and filename unchanged. Approved scope **110 distinct suites / 1453 expected sections** across eight waves. Fresh D progress **0/110 suites / 0/1453 expected sections**; Wave 1 READY / NOT RUN, 15 F6 scenes / 250 sections in exact manifest order. Waves 2–8 pending: 15/270, 15/210, 15/168, 15/175, 15/158, 15/151, 5/71. After Wave 1 passes, cumulative fresh progress 15/110 and 250/1453. Historical distinct accepted inventory remains 110/1453; I2B2-C isolated 20/20 and focused 28/425 remain accepted separately, not credited toward D.

Run locally in Godot 4.6.2 stable at pinned runtime or runtime/test-identical documentation descendant, with no relevant local modifications. Stop on unexpected parser/runtime/assertion errors, missing sections or hangs; report evidence and obtain separate scoped correction approval if required. No exclusions, test weakening, runtime changes, I2C implementation, PR or merge authorized. Record each wave after developer-local confirmation. Main remains protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Existing tests and historical A/B/C manifests preserved. Full D closure requires all 110/1453 fresh at one identical runtime before separately proposed I2C recovery and Main integration.


## Previous status — I2B2-C CLOSED / I2B2-D full fresh regression PROPOSED (2026-12-08)

Developer explicitly confirms all 13/13 final Wave 2 F6 scenes passed locally in Godot against 175/175 manifest-expected sections at pinned runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. I2B2-C is formally closed: **28/28 focused compatibility suites / 425/425 expected sections** (W1 15/250; W2 13/175); isolated 1/1 suite / 20/20 sections remains separately accepted; combined C 29/29 suites / 445/445 expected sections. Distinct accepted automated inventory remains **110 suites / 1453 expected sections**. Evidence is developer-local, not independent engine execution or raw log inspection. Complete successful ordinary construction lifecycle accepted in opt-in fixture; not playable Main activation or full regression acceptance.

Next gate: [I2B2-D full fresh regression proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_D_PLAN.md) and [proposed immutable manifest](../tools/industrial_warfare_c5b_i2b2d_proposed_regression.csv), blob `3b5adb3413b51dd9f4e025108b5b34fb80c185d1`. **Awaiting explicit approval**, fresh D progress 0/110 suites / 0/1453 expected sections. Manifest preserves all 108 historical A rows in exact order, appends B isolated 18 and C isolated 20 to Wave 8; 110 unique scenes, 1453 sections; all scene paths verified present at pinned runtime, all 28 C compatibility counts match. Eight waves: 1 15/250; 2 15/270; 3 15/210; 4 15/168; 5 15/175; 6 15/158; 7 15/151; 8 5/71. Prior reruns do not count toward fresh D. Stop on unexpected failure, pin runtime and seek scoped correction approval if needed; no test weakening, no exclusions, no runtime edits under regression-only approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`. Historical A/B/C manifests and existing tests unchanged. No I2C implementation, PR or merge. D acceptance precedes separately approved I2C recovery and Main integration.


## Previous status — I2B2-C focused compatibility Wave 1 ACCEPTED / final Wave 2 READY (2026-12-07)

Developer explicitly confirms 15/15 Wave 1 F6 scenes passed locally in Godot against 250/250 manifest-expected sections at runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Fresh focused compatibility **15/28 suites / 250/425 expected sections**. Wave 2 READY: orders 16–28, 13 scenes / 175 expected sections. Isolated acceptance remains 1/1 suite / 20/20 sections, separately recorded. Combined C progress 16/29 suites / 270/445 sections. Distinct accepted inventory remains **110 suites / 1453 expected sections**. Developer-local evidence; no independent engine run or logs inspected.

Use unchanged [C focused compatibility manifest](../tools/industrial_warfare_c5b_i2b2c_focused_compatibility.csv), blob `3867ff9bb1077c4b0fc32a307e197e8078c29a9c`. Wave 2 must use the same runtime. After final Wave 2 passes, close C at 28/28 focused suites / 425/425 sections, 29/29 combined / 445/445, then prepare I2B2-D full fresh regression (110/1453) for explicit approval. Main protected at `7763828e076ec2663fa614fc7d927eff567723d3`; preserve runtime, tests, historical manifests. No I2B2-D or I2C implementation, PR or merge.


## Previous status — I2B2-C isolated ACCEPTED / focused compatibility READY (2026-12-07)

Developer reported "All 20 tests passed" following the corrective fixture checkpoint `65abd02392d547035d97be7e2cb2c46067e7a358`. Record as developer-local isolated acceptance of the single new F6 scene `res://tests/main_ordinary_construction_completion_c5b_i2b2c_test.tscn`, 20/20 labeled sections A–T, including their in-fixture subtrials as reported by successful completion. Checkpoint attribution is inferred from the immediately preceding pull-and-rerun instructions; no local git HEAD, logs, or independent Godot execution inspected. Implementation commit `84e91f61e6df07e7274350fbc4885503c1919278` modified exactly seven authorized runtime scripts and added two fixture files; correction `65abd02392d547035d97be7e2cb2c46067e7a358` changed only the new test script (constant assignment / explicit WeakRef typing). Prior accepted suites unchanged. Distinct accepted inventory increases from 109/1433 to **110 suites / 1453 expected sections**. This is isolated acceptance, not compatibility closure or Main acceptance.

Isolated results support the authored Press activation at 18/18 seconds, original job COMPLETE, five Test Ingots committed exactly once (source 10, cargo/stage/active sealed 0, conserved total 15), original finite construction power request removed and spare 12, builder slot released, original site and footprint removed, original builder physically returned to Main Hub berth, and successful job retirement. Verification scope remains the opt-in fixture. B cap and historical acceptance preserved.

Next gate: [I2B2-C focused compatibility manifest](../tools/industrial_warfare_c5b_i2b2c_focused_compatibility.csv) — 28 existing suites / 425 expected sections, new immutable manifest constructed in the approved order from B's 23/367 plus B isolated 1/18 and four existing activation/geometry suites 4/40. Wave 1 READY: 15 scenes / 250 sections; Wave 2 PENDING: 13 scenes / 175 sections. Fresh compatibility progress 0/28 and 0/425 at runtime `65abd02392d547035d97be7e2cb2c46067e7a358`. Combined C scope after both waves pass: 29 suites / 445 sections; distinct inventory remains 110/1453 (do not double count). I2B2-D full fresh regression and I2C recovery/Main integration not authorized for implementation. Main remains `7763828e076ec2663fa614fc7d927eff567723d3`; no PR or merge. This checkpoint changes only documentation and adds the C compatibility manifest; all runtime and existing tests and historical manifests preserved.


## Historical status — I2B2-B CLOSED / ACCEPTED (2026-12-07)

Developer confirms all 8/8 final Wave 2 F6 scenes passed locally in Godot against 117/117 manifest-expected sections at pinned runtime `eefcc4ebb6548e7c73eaec3c83e1f3a2d036263c`. Fresh focused compatibility **23/23 suites / 367/367 expected sections** (Wave 1 15/250; Wave 2 8/117). B isolated **1/1 suite / 18/18 labeled sections and associated subtrials** remains separately accepted at the same runtime; combined B verification 24/24 suites / 385/385 expected sections. Distinct accepted automated inventory remains **109 suites / 1433 expected sections**; no double counting existing-suite reruns. I2B2-A full fresh 108/108 / 1415/1415 remains historical at f19ae5f. Evidence is developer-local; no assistant engine run, raw logs or local HEAD/status inspection.

Both approved immutable manifests remain untouched: [B focused compatibility](../tools/industrial_warfare_c5b_i2b2b_focused_compatibility.csv) blob `37ecde55e4d71ac45b2cccb712dd47005c165a8f`; [A regression](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv) blob `c6ce3b711cc06618900dff5becbd9f199417bd55`. Protected Main checked at `7763828e076ec2663fa614fc7d927eff567723d3`. No gameplay, existing tests, scenes, settings or manifests changed; no PR or merge.

Next: [I2B2-C scoped construction completion audit and implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_C_PLAN.md) — read-only source review, **awaiting explicit implementation approval**. Actual terminal tick, completed Press activation, immutable material commitment, exact allocation and slot release, bounded physical builder return and successful retirement. No runtime changes authorized by this acceptance. Preserve B's 17.9/18 cap in its existing fixture, all earlier guards, and the distinct inventory. Proposed C isolated 20 labeled sections and 28 existing focused compatibility suites / 425 expected sections; projected distinct 110/1453 only after C isolated developer-local acceptance. D full fresh regression and I2C recovery/Main integration remain subsequent gates. Targeted review, not exhaustive repository-wide call-site sweep; complete pinned sweep before edits within approved scope. Stop if additional runtime files or materially different behavior are required.


## Previous status — I2B2-B focused compatibility Wave 1 ACCEPTED (2026-12-07)

Developer confirms all 15/15 Wave 1 F6 scenes passed locally in Godot against 250/250 manifest-expected sections at pinned runtime `eefcc4ebb6548e7c73eaec3c83e1f3a2d036263c`. Fresh focused compatibility progress **15/23 suites / 250/367 expected sections**. Distinct accepted automated inventory remains **109 suites / 1433 expected sections**; B isolated 18/18 at the same runtime remains accepted and separate from existing-suite reruns. I2B2-A full fresh 108/108 suites / 1415/1415 expected sections at f19ae5f remains historical accepted evidence. No assistant engine execution or independent inspection of local HEAD/status/raw logs.

Final Wave 2 READY / NOT RUN: 8 scenes / 117 expected sections, exact order from [focused compatibility manifest](../tools/industrial_warfare_c5b_i2b2b_focused_compatibility.csv), immutable blob `37ecde55e4d71ac45b2cccb712dd47005c165a8f`:

1. `res://tests/prototype_construction_worker_drone_e3d5c4u_test.tscn` — 16 expected sections (manifest order 16)
2. `res://tests/prototype_construction_drone_fleet_e3d5c4w_test.tscn` — 21 expected sections (manifest order 17)
3. `res://tests/prototype_construction_drone_tick_e3d5c4z_test.tscn` — 20 expected sections (manifest order 18)
4. `res://tests/specialized_drone_builder_e3d5c6f_b3_test.tscn` — 12 expected sections (manifest order 19)
5. `res://tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.tscn` — 14 expected sections (manifest order 20)
6. `res://tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.tscn` — 14 expected sections (manifest order 21)
7. `res://tests/construction_job_test.tscn` — 14 expected sections (manifest order 22)
8. `res://tests/construction_lifecycle_test.tscn` — 6 expected sections (manifest order 23)

Upon developer-local Wave 2 acceptance at the same pinned runtime, fresh focused compatibility becomes 23/23 suites / 367/367 expected sections; only then close I2B2-B and prepare one scoped I2B2-C implementation proposal for the final authorized construction tick, actual building completion, escrow commitment, allocation release, physical builder return and successful job retirement. No later runtime changes authorized by this verification update. Full fresh regression remains planned at I2B2-D; I2C and Main integration follow. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3`. Historical A manifest blob `c6ce3b711cc06618900dff5becbd9f199417bd55` and B focused manifest unchanged; no gameplay code, existing tests or historical manifests modified, no PR or merge. Stop on unexpected failure.


## Previous status — I2B2-B isolated ACCEPTED / focused compatibility ready (2026-12-07)

Developer confirms all 18/18 labeled A–R sections and associated subtrials passed locally in Godot at pinned runtime `eefcc4ebb6548e7c73eaec3c83e1f3a2d036263c`. Isolated B acceptance recorded; distinct accepted automated inventory increases from 108 suites / 1415 expected sections to **109 suites / 1433 expected sections**. I2B2-A full fresh 108/108 suites / 1415/1415 sections remains historical accepted evidence at f19ae5f; do not count reruns as new suites. No assistant engine execution or independent examination of developer-local raw logs. Actual physical builder dispatch, arrival, exclusive slot, finite powered nonterminal work and fault guards accepted in the exact opt-in B verification fixture. Terminal construction, escrow commitment, builder return and Main activation remain outside B.

The approved B plan's 23 existing suites / 367 expected sections are preserved in exact plan order and cross-checked against the immutable A manifest and pinned B runtime tree. New separate [focused compatibility manifest](../tools/industrial_warfare_c5b_i2b2b_focused_compatibility.csv) records execution order, split into Wave 1 (15 suites / 250 sections) and Wave 2 (8 suites / 117 sections). Fresh B compatibility starts **0/23 suites / 0/367 sections**. Wave 1 ready / not run; Wave 2 pending. Execute at `eefcc4ebb6548e7c73eaec3c83e1f3a2d036263c` without runtime changes. B remains open until both waves pass. After focused acceptance, proceed to scoped I2B2-C proposal for actual completion, commitment, return and retirement. Full fresh regression remains planned at I2B2-D; I2C and Main integration are later. Main `7763828e076ec2663fa614fc7d927eff567723d3`, all existing tests and historical manifests preserved. No PR or merge.


## Previous status — I2B2-B implementation candidate / isolated F6 pending (2026-12-07)

Developer explicitly approved scoped B implementation at 0a1abe9. Uploaded Industrial-Warfare-I2B2B.zip archive comment matched that exact documentation checkpoint; original five modified runtime script blobs and A fixture blob matched GitHub. Local lexical sweep of all 424 GDScript files: 90 targeted matches across 17 paths and 1091 broad API matches across 175 paths; reviewed relevant runtime callers. Not a semantic compiler analysis. Implemented in ece18a8, hardened revoke and expanded fault trials in b9556c1, unexpected active state signal quarantine in eefcc4e. Runtime candidate `eefcc4ebb6548e7c73eaec3c83e1f3a2d036263c`. GitHub comparison against approved documentation checkpoint confirms exactly the five approved modified runtime scripts and three approved new files. Main `7763828e076ec2663fa614fc7d927eff567723d3` and approved A CSV blob `c6ce3b711cc06618900dff5becbd9f199417bd55` unchanged. No existing tests or historical manifests modified, no PR or merge.

Default-off exact B fixture: actual builder node dispatch and bounded kinematic movement (2 units/s, <=0.1 s explicit step), physical arrival, exclusive slot token, original sealed receipt and finite allocation, guarded job and clock start and nonterminal work, one movement or work quantum per physics frame, 17.9/18-second cap; fault revocation/quarantine retains elapsed work and sealed evidence. No terminal construction, escrow commitment, return, recovery/resume or Main activation. No automatic driver. The new isolated test is `res://tests/main_ordinary_construction_builder_c5b_i2b2b_test.tscn`; static label count A–R exactly 18. Source candidate only: no Godot executable or GDScript parser available here, no engine test or local acceptance claimed. Run F6 against runtime checkpoint above, report any first failure or 18/18 including subtrials. Expected footer: I2B2-B BUILDER EXECUTION SMOKE: 18/18 labeled sections passed. Distinct accepted inventory stays 108 suites / 1415 expected sections; projected 109/1433 only after developer-local isolated acceptance. Proposed 23-suite / 367-section targeted compatibility remains pending, not authorized as passed. No C/D/I2C implementation.


## Next milestone — I2B2-B scoped proposal ready (2026-12-07)

[I2B2-B exact implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_B_PLAN.md) prepared from accepted runtime f19ae5f. Awaiting explicit implementation approval; no runtime or test changes. Five existing runtime files, three new files (one builder/slot controller, isolated F6 script and scene), proposed 18 labeled sections A–R. Dedicated exclusive slot, real physical arrival and finite allocation, one bounded explicit movement/work quantum per physics frame, terminal cap 17.9 of 18 seconds; no completion/return/commit or Main activation. Proposed focused compatibility 23 existing suites / 367 sections after isolated acceptance, final full regression at D. Distinct inventory remains 108/1415. Targeted source review complete for proposal; repository-wide call-site sweep before edits within approval, no separate routine audit approval. Preserve Main, existing tests and historical manifests.


## Current status — I2B2-A CLOSED / ACCEPTED (2026-12-07)

Developer confirms all 3/3 final Wave 8 F6 scenes passed locally in Godot against 33/33 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Final full fresh compatibility regression **108/108 suites / 1415/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210; W4 15/168; W5 15/175; W6 15/158; W7 15/151; W8 3/33). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Approved immutable [CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv) blob `c6ce3b711cc06618900dff5becbd9f199417bd55`, 108 unique scenes, unchanged. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge. Builder activation and construction progress remain disabled in A scope.

Next: prepare one targeted I2B2-B physical builder dispatch, exclusive authorization, actual arrival and bounded powered work implementation proposal from pinned runtime; explicit implementation approval required before edits. I2B2-C completion/commitment/return, I2B2-D verification and I2C recovery and Main integration remain subsequent scopes. Prioritize playable Main and avoid redundant review loops.


## Previous status — I2B2-A fresh regression Wave 7 accepted (2026-12-07)

Developer confirms all 15/15 Wave 7 F6 scenes passed locally in Godot against 151/151 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **105/108 suites / 1382/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210; W4 15/168; W5 15/175; W6 15/158; W7 15/151). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Final Wave 8 READY / NOT RUN: 3 scenes / 33 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/blueprint_receiver_recovery_audit_e3d5c4j_test.tscn` — 12 expected sections
2. `res://tests/factory_grid_all_buildings_test.tscn` — 5 expected sections
3. `res://tests/all_building_blueprint_activation_e3c3b_test.tscn` — 16 expected sections

Upon developer-local Wave 8 acceptance at the same pinned runtime, fresh progress becomes 108/108 suites / 1415/1415 expected sections; only then close I2B2-A and prepare the next scoped I2B2-B proposal for physical builder dispatch/arrival and bounded powered work. I2B2-C completion/commitment/return, I2B2-D verification and I2C recovery and Main integration remain subsequent scopes. Stop on unexpected failure. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 6 accepted (2026-12-06)

Developer confirms all 15/15 Wave 6 F6 scenes passed locally in Godot against 158/158 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **90/108 suites / 1231/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210; W4 15/168; W5 15/175; W6 15/158). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 7 READY / NOT RUN: 15 scenes / 151 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/building_health_integration_test.tscn` — 11 expected sections
2. `res://tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn` — 14 expected sections
3. `res://tests/power_extension_verification_e3d5c6f_c5b_b_test.tscn` — 14 expected sections
4. `res://tests/item_port_transfer_test.tscn` — 7 expected sections
5. `res://tests/manufacturing_transaction_test.tscn` — 9 expected sections
6. `res://tests/recipe_output_capacity_test.tscn` — 11 expected sections
7. `res://tests/conveyor_automatic_loading_test.tscn` — 10 expected sections
8. `res://tests/conveyor_automatic_unloading_test.tscn` — 9 expected sections
9. `res://tests/conveyor_connected_transport_test.tscn` — 7 expected sections
10. `res://tests/conveyor_splitter_test.tscn` — 10 expected sections
11. `res://tests/conveyor_merger_test.tscn` — 10 expected sections
12. `res://tests/conveyor_physical_only_conservation_test.tscn` — 9 expected sections
13. `res://tests/timed_storage_conveyor_delivery_test.tscn` — 6 expected sections
14. `res://tests/world_salvage_destruction_test.tscn` — 12 expected sections
15. `res://tests/destruction_cargo_recovery_test.tscn` — 12 expected sections

Upon Wave 7 acceptance at the same pinned runtime, fresh progress becomes 105/108 suites / 1382/1415 expected sections. Remaining W8 3/33. Stop on unexpected failure and record developer-local results before advancing. Finish approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, then I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 5 accepted (2026-12-06)

Developer confirms all 15/15 Wave 5 F6 scenes passed locally in Godot against 175/175 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **75/108 suites / 1073/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210; W4 15/168; W5 15/175). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 6 READY / NOT RUN: 15 scenes / 158 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.tscn` — 8 expected sections
2. `res://tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.tscn` — 12 expected sections
3. `res://tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.tscn` — 8 expected sections
4. `res://tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.tscn` — 10 expected sections
5. `res://tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.tscn` — 9 expected sections
6. `res://tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.tscn` — 10 expected sections
7. `res://tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.tscn` — 10 expected sections
8. `res://tests/construction_job_test.tscn` — 14 expected sections
9. `res://tests/construction_lifecycle_test.tscn` — 6 expected sections
10. `res://tests/construction_site_test.tscn` — 4 expected sections
11. `res://tests/universal_construction_site_test.tscn` — 15 expected sections
12. `res://tests/blueprint_construction_slots_e3d5b_test.tscn` — 15 expected sections
13. `res://tests/factory_grid_alignment_test.tscn` — 9 expected sections
14. `res://tests/building_construction_duration_test.tscn` — 12 expected sections
15. `res://tests/main_hub_starter_inventory_e3d5c3c2_test.tscn` — 16 expected sections

Upon Wave 6 acceptance at the same pinned runtime, fresh progress becomes 90/108 suites / 1231/1415 expected sections. Remaining W7 15/151; W8 3/33. Stop on unexpected failure and record developer-local results before advancing. Finish approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, then I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 4 accepted (2026-12-06)

Developer confirms all 15/15 Wave 4 F6 scenes passed locally in Godot against 168/168 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **60/108 suites / 898/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210; W4 15/168). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 5 READY / NOT RUN: 15 scenes / 175 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` — 9 expected sections
2. `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` — 9 expected sections
3. `res://tests/specialized_drone_builder_e3d5c6f_b3_test.tscn` — 12 expected sections
4. `res://tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.tscn` — 12 expected sections
5. `res://tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.tscn` — 16 expected sections
6. `res://tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.tscn` — 14 expected sections
7. `res://tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.tscn` — 14 expected sections
8. `res://tests/specialized_drone_battery_independent_e3d5c6f_c5p_b1_test.tscn` — 10 expected sections
9. `res://tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.tscn` — 11 expected sections
10. `res://tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.tscn` — 12 expected sections
11. `res://tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.tscn` — 15 expected sections
12. `res://tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.tscn` — 13 expected sections
13. `res://tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.tscn` — 11 expected sections
14. `res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_foundation_test.tscn` — 7 expected sections
15. `res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.tscn` — 10 expected sections

Upon Wave 5 acceptance at the same pinned runtime, fresh progress becomes 75/108 suites / 1073/1415 expected sections. Remaining W6 15/158; W7 15/151; W8 3/33. Stop on unexpected failure and record developer-local results before advancing. Finish approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, then I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 3 accepted (2026-12-06)

Developer confirms all 15/15 Wave 3 F6 scenes passed locally in Godot against 210/210 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **45/108 suites / 730/1415 expected sections** (W1 15/250; W2 15/270; W3 15/210). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 4 READY / NOT RUN: 15 scenes / 168 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/playable_automatic_construction_drone_stage_a_test.tscn` — 8 expected sections
2. `res://tests/playable_automatic_construction_drone_stage_b_test.tscn` — 8 expected sections
3. `res://tests/playable_automatic_construction_drone_stage_c_test.tscn` — 13 expected sections
4. `res://tests/playable_construction_building_expansion_e3d5c6a_test.tscn` — 8 expected sections
5. `res://tests/playable_construction_building_expansion_e3d5c6a_stage_b_test.tscn` — 12 expected sections
6. `res://tests/playable_construction_building_expansion_e3d5c6a_stage_c_test.tscn` — 11 expected sections
7. `res://tests/playable_direct_build_authorization_e3d5c6b_test.tscn` — 11 expected sections
8. `res://tests/playable_direct_build_authorization_e3d5c6b_stage_b_test.tscn` — 14 expected sections
9. `res://tests/cancelled_site_custody_e3d5c6c_stage_a_test.tscn` — 13 expected sections
10. `res://tests/cancelled_site_physical_recovery_e3d5c6c_stage_b_test.tscn` — 13 expected sections
11. `res://tests/playable_cancelled_site_recovery_e3d5c6c_stage_c_test.tscn` — 14 expected sections
12. `res://tests/playable_unified_construction_e3d5c6d_stage_a_test.tscn` — 16 expected sections
13. `res://tests/playable_drone_power_interruption_e3d5c6e_stage_a_test.tscn` — 14 expected sections
14. `res://tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` — 6 expected sections
15. `res://tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` — 7 expected sections

Upon Wave 4 acceptance at the same pinned runtime, fresh progress becomes 60/108 suites / 898/1415 expected sections. Remaining W5 15/175; W6 15/158; W7 15/151; W8 3/33. Stop on unexpected failure and record developer-local results before advancing. Finish approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, then I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 2 accepted (2026-12-06)

Developer confirms all 15/15 Wave 2 F6 scenes passed locally in Godot against 270/270 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **30/108 suites / 520/1415 expected sections** (W1 15/250; W2 15/270). Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; isolated A 18/18 and partial compatibility 3/50 at f88dd31 remain separate, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before this documentation update. Builder activation and construction progress remain disabled in A scope. No gameplay, tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 3 READY / NOT RUN: 15 scenes / 210 expected sections, in exact order from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`:

1. `res://tests/playable_construction_drone_e3d5c5x2_test.tscn` — 11 expected sections
2. `res://tests/drone_physical_pickup_e3d5c5x5a_test.tscn` — 12 expected sections
3. `res://tests/blueprint_anchored_receiver_e3d5c4i_test.tscn` — 16 expected sections
4. `res://tests/drone_physical_delivery_e3d5c5x5b_test.tscn` — 13 expected sections
5. `res://tests/drone_delivered_worker_e3d5c5x5c_test.tscn` — 16 expected sections
6. `res://tests/drone_cancelled_cargo_recovery_e3d5c5x6_test.tscn` — 13 expected sections
7. `res://tests/construction_power_coverage_e3d5c3a_test.tscn` — 16 expected sections
8. `res://tests/completed_power_structures_e3d5c3b1_test.tscn` — 16 expected sections
9. `res://tests/drone_finite_hub_charging_e3d5c5x7a_test.tscn` — 13 expected sections
10. `res://tests/drone_cargo_worker_reuse_e3d5c5x7b_test.tscn` — 16 expected sections
11. `res://tests/drone_pre_pickup_cancellation_e3d5c5x7c1_test.tscn` — 12 expected sections
12. `res://tests/drone_post_delivery_cancellation_e3d5c5x7c2_test.tscn` — 13 expected sections
13. `res://tests/drone_lost_site_recovery_e3d5c5x7c3_test.tscn` — 14 expected sections
14. `res://tests/drone_automatic_dispatch_e3d5c5x8a_test.tscn` — 14 expected sections
15. `res://tests/drone_automatic_lifecycle_e3d5c5x8b_test.tscn` — 15 expected sections

Upon Wave 3 acceptance at the same pinned runtime, fresh progress becomes 45/108 suites / 730/1415 expected sections. Remaining W4 15/168; W5 15/175; W6 15/158; W7 15/151; W8 3/33. Stop on unexpected failure and record developer-local results before advancing. Finish approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, then I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize playable Main and avoid redundant review loops within approved scopes; no later runtime changes authorized here.


## Previous status — I2B2-A fresh regression Wave 1 accepted (2026-12-06)

Developer confirms all 15/15 Wave 1 F6 scenes passed locally in Godot against 250/250 manifest-expected sections at pinned runtime `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`. Fresh cumulative progress **15/108 suites / 250/1415 expected sections**. Distinct accepted automated inventory remains **108 suites / 1415 expected sections**; the isolated A 18/18 and partial compatibility 3/50 at f88dd31 are separate historical results, not additive. I2B1 final 107/1397 remains accepted. No assistant engine execution or independent inspection of local HEAD/status/raw logs. Main verified at `7763828e076ec2663fa614fc7d927eff567723d3` before documentation update. Builder activation and construction progress remain disabled. No gameplay code, existing tests, scenes, settings or historical manifests changed; no PR or merge.

Wave 2 READY / NOT RUN: 15 scenes / 270 sections from [approved immutable CSV](../tools/industrial_warfare_c5b_i2b2a_approved_regression.csv), blob `c6ce3b711cc06618900dff5becbd9f199417bd55`. Exact execution order:

1. `res://tests/construction_readiness_coordinator_e3d5c3c1_test.tscn` — 18 expected sections
2. `res://tests/blueprint_construction_readiness_e3d5c1_test.tscn` — 15 expected sections
3. `res://tests/prototype_construction_worker_drone_e3d5c4u_test.tscn` — 16 expected sections
4. `res://tests/prototype_construction_drone_fleet_e3d5c4w_test.tscn` — 21 expected sections
5. `res://tests/prototype_drone_battery_dock_e3d5c4x_test.tscn` — 20 expected sections
6. `res://tests/prototype_construction_drone_reuse_e3d5c4y_test.tscn` — 20 expected sections
7. `res://tests/prototype_construction_drone_tick_e3d5c4z_test.tscn` — 20 expected sections
8. `res://tests/sandbox_construction_drone_bridge_e3d5c5a_test.tscn` — 20 expected sections
9. `res://tests/drone_storage_discovery_e3d5c5x3_test.tscn` — 12 expected sections
10. `res://tests/drone_supplier_reservations_e3d5c5x4a_test.tscn` — 12 expected sections
11. `res://tests/drone_return_reservations_e3d5c5x4b_test.tscn` — 14 expected sections
12. `res://tests/inventory_trasnfer_test.tscn` — 4 expected sections
13. `res://tests/unified_receiver_consolidation_e3d5c5v_test.tscn` — 56 expected sections
14. `res://tests/playable_construction_logistics_e3d5c5w_test.tscn` — 13 expected sections
15. `res://tests/playable_construction_power_e3d5c5x1_test.tscn` — 9 expected sections

After Wave 2 passes at the same runtime, cumulative fresh progress becomes 30/108 suites / 520/1415 expected sections. Remaining W3 15/210; W4 15/168; W5 15/175; W6 15/158; W7 15/151; W8 3/33. Stop on unexpected failure; record developer-local results before advancing. Complete this approved regression before I2B2-B physical builder dispatch/arrival and bounded powered work, followed by I2B2-C completion/commitment/return, I2B2-D verification, and I2C recovery and Main integration. Prioritize stable playable Main and avoid redundant review loops within approved scopes; this documentation update does not authorize later runtime changes.


2026-12-05: I2B2-A detailed read-only audit explicitly approved by developer; pinned source review and [exact scoped implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_A_PLAN.md) prepared. Proposed 7 existing runtime files + 3 new files, isolated 18 labeled sections A–R; fixture-only demand7 (no authored demand field), dedicated escrow journal with guarded debit/rollback, no generic refund/commit, actual finite allocation, no job availability or builder work. Implementation AWAITING EXPLICIT APPROVAL / NOT IMPLEMENTED / NOT RUN. Distinct accepted inventory 107/1397, final I2B1 fresh 107/1397 preserved. Audit limitation: pinned relevant source/call paths reviewed; exhaustive repository-wide call-site sweep required before edits, connector search default branch only. Main 7763828 verified unchanged; no runtime/tests/scenes/manifests modifications, I2B2-B/C/D, I2C, PR or merge.

2026-12-05: I2B1 CLOSED / ACCEPTED (developer-local). Developer confirmed final Wave 8 2/2 F6 scenes and 21/21 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Final full fresh regression 107/107 suites / 1397/1397 expected sections (W1 15/255; W2 15/241; W3 15/196; W4 15/177; W5 15/173; W6 15/166; W7 15/168; W8 2/21). All 88 prior C targeted suites / 1185 sections, D 1/16 and restored 18/196 included once. Distinct accepted inventory 107/1397 unchanged. Prior A/B/C/D isolated and C targeted acceptance preserved separately; no double counting, no new manual verification claim. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged; CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. [I2B2 read-only source review and staged implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_PLAN.md) PROPOSED / AWAITING EXPLICIT APPROVAL / NOT IMPLEMENTED. Initial source review identifies exact guard, staging/escrow, allocation, slot and site completion boundaries; detailed stage-specific symbol audit and approval required before runtime changes. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged; gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C implementation, PR or merge.

2026-12-05: I2B1 final full fresh regression Wave 7 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 168/168 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 105/107 suites and 1376/1397 expected sections (W1 15/255; W2 15/241; W3 15/196; W4 15/177; W5 15/173; W6 15/166; W7 15/168). All 88 prior C targeted suites / 1185 expected sections have now been freshly rerun at D runtime, plus D 1/16 and 16 restored historical suites / 175 sections; these are subsets of current fresh totals, not additive. Final Wave 8 READY / NOT RUN: two restored historical scenes / 21 expected sections, in exact approved order: res://tests/factory_grid_all_buildings_test.tscn (5), res://tests/all_building_blueprint_activation_e3c3b_test.tscn (16). Upon developer-local Wave 8 acceptance cumulative 107/107 and 1397/1397; only then close I2B1 and prepare a scoped I2B2 architecture/implementation proposal for separate explicit approval. Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 8 confirmation.

2026-12-05: I2B1 final full fresh regression Wave 6 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 166/166 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 90/107 suites and 1208/1397 expected sections (W1 15/255; W2 15/241; W3 15/196; W4 15/177; W5 15/173; W6 15/166). All 88 prior C targeted suites / 1185 expected sections have now been freshly rerun at D runtime, plus D 1/16 and restored item-port transfer 1/7; these are subsets of current fresh totals, not additive. Wave 7 READY / NOT RUN: 15 restored historical scenes / 168 expected sections, covering manufacturing transactions, recipe output capacity, conveyor automatic loading/unloading, connected transport, splitter/merger, physical-only conservation, timed storage conveyor delivery, world salvage destruction, destruction cargo recovery, blueprint-owned readiness, receiver recovery audit, construction readiness coordinator and blueprint construction readiness. Upon Wave 7 acceptance cumulative 105/107 and 1376/1397. Final Wave 8 pending (2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 7 confirmation.

2026-12-05: I2B1 final full fresh regression Wave 5 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 173/173 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 75/107 suites and 1042/1397 expected sections (W1 15/255; W2 15/241; W3 15/196; W4 15/177; W5 15/173). Wave 6 READY / NOT RUN: 15 scenes / 166 expected sections, covering power extension completion, cancellation recovery and sequential construction, legacy construction job/lifecycle/site/universal site, blueprint slots, grid alignment, construction duration, starter inventory, health integration, both C5B sandbox smoke suites and restored item-port transfer. Upon Wave 6 acceptance cumulative 90/107 and 1208/1397. Remaining waves 7–8 pending (15/168, 2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 6 confirmation.

2026-12-05: I2B1 final full fresh regression Wave 4 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 177/177 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 60/107 suites and 869/1397 expected sections (W1 15/255; W2 15/241; W3 15/196; W4 15/177). Wave 5 READY / NOT RUN: 15 scenes / 173 expected sections, covering specialized drone staging recovery, builder blackout and cancellation, battery-independent operation, power authorization, empty and loaded suspension, staged custody, powered handoff, construction power foundation/runtime/edge guards, bounded power extension placement, extension logistics and builder execution. Upon Wave 5 acceptance cumulative 75/107 and 1042/1397. Remaining waves 6–8 pending (15/166, 15/168, 2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 5 confirmation.

2026-12-04: I2B1 final full fresh regression Wave 3 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 196/196 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 45/107 suites and 692/1397 expected sections (W1 15/255; W2 15/241; W3 15/196). Wave 4 READY / NOT RUN: 15 scenes / 177 expected sections, covering playable construction building expansion stage C, direct build authorization stages A/B, cancelled-site custody and physical recovery stages A/B/C, unified construction, drone power interruption, specialized drone role guards and handoff, single-owner authority, logistics and builder roles, pre-pickup and loaded cancellation. Upon Wave 4 acceptance cumulative 60/107 and 869/1397. Remaining waves 5–8 pending (15/173, 15/166, 15/168, 2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 4 confirmation.

2026-12-04: I2B1 final full fresh regression Wave 2 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 241/241 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 30/107 suites and 496/1397 expected sections (W1 15/255; W2 15/241). Wave 3 READY / NOT RUN: 15 scenes / 196 expected sections, covering construction power coverage, completed power structures, finite construction power and hub charging, cargo worker reuse, pre-pickup and post-delivery cancellation, lost-site recovery, automatic dispatch and lifecycle, playable automatic construction drone stages A/B/C and playable construction building expansion stages A/B. Upon Wave 3 acceptance cumulative 45/107 and 692/1397. Remaining waves 4–8 pending (15/177, 15/173, 15/166, 15/168, 2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 3 confirmation.

2026-12-04: I2B1 final full fresh regression Wave 1 ACCEPTED (developer-local). Developer confirmed all 15/15 F6 scenes and 255/255 manifest-expected sections passed locally in Godot at pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Fresh cumulative progress 15/107 suites and 255/1397 expected sections. Wave 2 READY / NOT RUN: 15 scenes / 241 expected sections, covering return reservations, inventory transfer, material escrow, unified receiver consolidation, playable logistics/power/drone integration, physical pickup, material and physical staging, site staging ownership, anchored receiver, physical delivery, delivered-worker and cancelled cargo recovery. Upon Wave 2 acceptance cumulative 30/107 and 496/1397. Remaining waves 3–8 pending (15/196, 15/177, 15/173, 15/166, 15/168, 2/21). Distinct accepted inventory 107/1397 unchanged; prior D isolated 16/16 and C fresh 88/1185 retained separately, no double counting. Approved [plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) order/counts unchanged, CSV blob 756621c81719779d594d52020ec9068b931c83df verified. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, gameplay, tests, scenes, project settings, historical manifests and CSV preserved. No I2B2/I2C, PR or merge. Stop on unexpected failures and await developer-local Wave 2 confirmation.

2026-12-04: Developer explicitly APPROVED I2B1 final full fresh regression ONLY, [approved proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [approved CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv), blob 756621c81719779d594d52020ec9068b931c83df. Pinned runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. All 107 unique accepted scene paths checked in runtime tree; eight wave counts verified (15/255, 15/241, 15/196, 15/177, 15/173, 15/166, 15/168, 2/21). Wave 1 READY / NOT RUN: 15 scenes / 255 expected sections, D/A/B/C, I1/I2A and nine core shared drone worker/readiness/fleet/battery/reuse/tick/bridge/discovery/supplier suites. Fresh progress 0/107 suites and 0/1397 expected sections. Distinct accepted inventory 107/1397 unchanged, D isolated 16/16 and prior C 88/1185 retained separately; no double counting, F1 diagnostic and manual groups excluded. Waves 2–8 pending sequential developer-local acceptance. Clean detached verification worktree at pinned D runtime, Godot 4.6.2 Stable; stop on unexpected parser/runtime/assertion failure, record exact scene/section/HEAD, no silent checkpoint mixing. This approval supersedes historical pending-approval wording. No assistant Godot execution or new acceptance claim. Documentation-only update; Main 7763828e076ec2663fa614fc7d927eff567723d3 verified unchanged, existing gameplay, tests, scenes, project settings, all manifests and CSV unchanged. No I2B2/I2C, PR or merge. Stop for Wave 1 developer-local confirmation.

2026-12-04: I2B1-D isolated F6 ACCEPTED (developer-local). Developer confirmed all 16/16 labeled sections A–P passed locally in Godot at runtime ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b. Distinct accepted automated inventory 106/1381 + 1/16 = 107 suites / 1397 expected sections. Prior C fresh 88/1185 and original C isolated 16/16, all earlier acceptance records preserved; no double counting. [I2B1 final full fresh regression proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_FINAL_REGRESSION.md) and [new CSV](../tools/industrial_warfare_c5b_i2b1_final_regression.csv) PROPOSED / AWAITING EXPLICIT APPROVAL / NOT RUN: all 107 distinct accepted scenes / 1397 expected sections, eight waves 15/255, 15/241, 15/196, 15/177, 15/173, 15/166, 15/168, 2/21, pinned D runtime; fresh progress 0/107 and 0/1397. Includes all 18/196 omitted from C targeted gate and D itself, no F1 diagnostic or manual count. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Main 7763828 untouched; documentation/new manifest only, no gameplay, existing tests, scenes, historical manifests or CSV changes, no I2B2/I2C/PR/merge. Stop for explicit final regression approval.

2026-12-04: Developer explicitly APPROVED I2B1-D only. Runtime candidate ebb79750d28b7f7c2aacf4ba49c1ddad52789e6b: exact default-off D fixture and role/owner latch; bounded physical empty and loaded return, exact original pre-pickup release, incoming capacity claim and guarded no-credit release/retry, arrival-gated actual return credit/cargo debit, separate read-only pickup/release/return receipts linked to original flight/claim/job, material conservation, terminal parked hold. D-only return flag is enabled in the guarded seed transaction after pristine validation; actual auxiliary capacity subtrial adds 26 and removes 1 separately accounted units, preserving original cohort. New isolated F6 UNRUN: res://tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.tscn, 16 labels A–P, expected footer I2B1-D PHYSICAL RETURN SMOKE: 16/16 labeled sections passed. Static review: four approved runtime files and two new test files, all existing function names retained, 54 existing legacy worker mutator guards and flight enum unchanged, 16 unique ordered labels. No Godot parser/runtime execution by assistant. Distinct accepted inventory remains 106/1381; C fresh 88/1185 and original isolated 16/16 remain accepted, no double counting. Main 7763828, old tests/scenes, inventory/staging/job/site, historical manifests and CSV unchanged. On observed integrity/power fault, preserve live cargo and incoming claim and quarantine; no complete blackout recovery or automatic resume. Stop for developer-local isolated F6 verification at pinned runtime; no I2B2/I2C, player activation, automatic reassignment, PR or merge.

2026-12-04: I2B1-C CLOSED / ACCEPTED (developer-local). Developer explicitly confirmed final Wave 6 13/13 F6 scenes and 150/150 manifest-expected sections passed locally in Godot at runtime 85ef2370fb25df0361139e47e56607e604f66710. Final fresh targeted compatibility 88/88 suites / 1185/1185 sections (W1 15/253; W2 15/243; W3 15/191; W4 15/184; W5 15/164; W6 13/150). Original C isolated 16/16 separately accepted at same runtime; C suite included in 88, not additive to distinct or fresh counts. Distinct accepted inventory 106 suites / 1381 sections unchanged; omitted 18/196 retain historical acceptance only. All prior acceptance records preserved, no new manual or full fresh regression claim. Local HEAD/status and raw logs not independently inspected; no assistant Godot execution. Approved CSV and historical manifests unchanged. [I2B1-D scoped physical return and logistics custody recovery proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_D_PLAN.md) PROPOSED / AWAITING EXPLICIT APPROVAL / NOT IMPLEMENTED / NOT RUN. Documentation only; Main 7763828e076ec2663fa614fc7d927eff567723d3 untouched; no gameplay, existing tests, scenes, project, CSV, I2B2/I2C, PR or merge. Stop for explicit D approval.

2026-12-04: I2B1-C targeted compatibility Wave 5 ACCEPTED (developer-local). Developer explicitly confirmed all 15/15 F6 scenes and 164/164 manifest-expected sections passed locally in Godot against runtime 85ef2370fb25df0361139e47e56607e604f66710. Fresh cumulative progress 75/88 suites and 1035/1185 expected sections (Wave 1 15/253; Wave 2 15/243; Wave 3 15/191; Wave 4 15/184; Wave 5 15/164). Final Wave 6 READY / NOT RUN: 13 existing scenes / 150 expected sections, covering power extension cancellation recovery and sequential construction, legacy construction jobs/lifecycle/sites/slots/grid/duration, starter inventory, health integration and both interactive sandbox smoke suites. On successful Wave 6 verification and acceptance cumulative 88/88 and 1185/1185. Original C isolated 16/16 remains separately accepted at 85ef237; distinct accepted automated inventory 106/1381 unchanged, no double counting. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; omitted 18/196 retain historical acceptance only. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. [Approved manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) unchanged in paths/counts/order. Documentation-only update; Main 7763828 untouched, no gameplay, tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 6 confirmation.

2026-12-04: I2B1-C targeted compatibility Wave 4 ACCEPTED (developer-local). Developer explicitly confirmed all 15/15 F6 scenes and 184/184 manifest-expected sections passed locally in Godot against runtime 85ef2370fb25df0361139e47e56607e604f66710. Fresh cumulative progress 60/88 suites and 871/1185 expected sections (Wave 1 15/253; Wave 2 15/243; Wave 3 15/191; Wave 4 15/184). Wave 5 READY / NOT RUN: 15 existing scenes / 164 expected sections, covering specialized builder blackout and cancellation, battery-independent operation, power authorization, empty and loaded suspension, staged custody, powered handoff, construction power foundation/runtime/edge guards, bounded power extension placement, extension logistics, builder and completion. On successful Wave 5 verification and acceptance cumulative 75/88 and 1035/1185. Final Wave 6 pending (13/150). Original C isolated 16/16 remains separately accepted at 85ef237; distinct accepted automated inventory 106/1381 unchanged, no double counting. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; omitted 18/196 retain historical acceptance only. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. [Approved manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) unchanged in paths/counts/order. Documentation-only update; Main 7763828 protected, no gameplay, tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 5 confirmation.

2026-12-04: I2B1-C targeted compatibility Wave 3 ACCEPTED (developer-local). Developer explicitly confirmed all 15/15 F6 scenes and 191/191 manifest-expected sections passed locally in Godot against runtime 85ef2370fb25df0361139e47e56607e604f66710. Fresh cumulative progress 45/88 suites and 687/1185 expected sections (Wave 1 15/253; Wave 2 15/243; Wave 3 15/191). Wave 4 READY / NOT RUN: 15 existing scenes / 184 expected sections, covering playable direct-build authorization stages A/B, cancelled-site custody and physical recovery stages A/B/C, playable unified construction, drone power interruption, specialized role guards, handoff, single-owner authority, logistics and builder roles, pre-pickup cancellation, loaded cancellation and staging recovery. On successful Wave 4 verification and acceptance cumulative 60/88 and 871/1185. Waves 5–6 pending (15/164, 13/150). Original C isolated 16/16 remains separately accepted at 85ef237; distinct accepted automated inventory 106/1381 unchanged, no double counting. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; omitted 18/196 retain historical acceptance only. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. [Approved manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) unchanged in paths/counts/order. Documentation-only update; Main 7763828 protected, no gameplay, tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 4 confirmation.

2026-12-04: I2B1-C targeted compatibility Wave 2 ACCEPTED (developer-local). Developer explicitly confirmed all 15/15 F6 scenes and 243/243 manifest-expected sections passed locally in Godot against runtime 85ef2370fb25df0361139e47e56607e604f66710. Fresh cumulative progress 30/88 suites and 496/1185 expected sections (Wave 1 15/253; Wave 2 15/243). Wave 3 READY / NOT RUN: 15 existing scenes / 191 expected sections, covering completed power structures, finite construction power, finite hub charging, cargo worker reuse, pre-pickup and post-delivery cancellation, lost-site recovery, automatic dispatch/lifecycle, playable automatic construction drone stages A/B/C and playable construction building expansion stages A/B/C. On successful Wave 3 verification and acceptance cumulative 45/88 and 687/1185. Waves 4–6 pending (15/184, 15/164, 13/150). Original C isolated 16/16 remains separately accepted at 85ef237; distinct accepted automated inventory 106/1381 unchanged, no double counting. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; omitted 18/196 retain historical acceptance only. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. [Approved manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) unchanged in paths/counts/order. Documentation-only update; Main 7763828 protected, no gameplay, tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 3 confirmation.

2026-12-04: I2B1-C targeted compatibility Wave 1 ACCEPTED (developer-local). Developer explicitly confirmed all 15/15 F6 scenes and 253/253 manifest-expected sections passed locally in Godot against runtime 85ef2370fb25df0361139e47e56607e604f66710. Fresh progress 15/88 suites and 253/1185 expected sections. Wave 2 READY / NOT RUN: 15 existing scenes / 243 expected sections, covering inventory transfer, material escrow, unified receiver consolidation, playable logistics/power/drone, physical pickup, material and physical staging, site staging ownership, anchored receiver, physical delivery, delivered-worker, cancelled cargo recovery and construction power coverage. On successful Wave 2 verification and acceptance cumulative 30/88 and 496/1185. Waves 3–6 pending (15/191, 15/184, 15/164, 13/150). Original C isolated 16/16 remains separately accepted at 85ef237; distinct accepted automated inventory 106/1381 unchanged, no double counting. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; omitted 18/196 retain historical acceptance only. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. [Approved manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) unchanged in paths/counts/order. Documentation-only update; Main 7763828 protected, no gameplay, tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 2 confirmation.

2026-12-04: Developer explicitly APPROVED I2B1-C targeted shared drone runtime compatibility only, docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md: 88 existing distinct F6 suites / 1185 manifest-expected sections across six waves (15/253, 15/243, 15/191, 15/184, 15/164, 13/150), pinned runtime 85ef2370fb25df0361139e47e56607e604f66710. Wave 1 READY / NOT RUN: 15 suites / 253 expected sections, original I2B1-A/B/C, I1/I2A and ten core shared worker, readiness, fleet, charging, reuse, tick, sandbox bridge, discovery and stock/return claim suites. Fresh progress 0/88 suites and 0/1185 sections; all other waves pending sequential developer-local acceptance. C isolated 16/16 accepted at 85ef237; distinct accepted inventory 106/1381 unchanged. Prior A/B isolated, B fresh A compatibility, I1/I2A, C5P-C, B3-D, C5B-C and all historical records preserved; 18/196 omitted from targeted gate retain historical acceptance, not freshly verified. No double counting; no full fresh regression or new manual claim. [Approved compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) and [CSV](../tools/industrial_warfare_c5b_i2b1c_targeted_compatibility.csv) retain exact approved paths/counts/order. Clean detached verification worktree at 85ef237; stop on unexpected parser/runtime/assertion failures and report exact scene/section/HEAD. No assistant Godot execution. This entry supersedes prior pending approval wording. Documentation only; Main 7763828 protected; no gameplay, existing tests, scenes, CSV, historical manifests, project changes, I2B1-D, I2B2, I2C, PR or merge. Stop for developer-local Wave 1 confirmation.

2026-12-03: I2B1-C isolated F6 smoke ACCEPTED (developer-local). Developer explicitly confirmed 16/16 labeled sections A–P passed locally in Godot at runtime/fixture 85ef2370fb25df0361139e47e56607e604f66710. New distinct accepted inventory 105/1365 + 1/16 = **106 suites / 1381 expected sections**; not a fresh full regression. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. Original A/B isolated 16/16 each and B fresh A compatibility 1/16 remain separately accepted; I1/I2A, C5P-C 99/1276, B3-D 81/1032, C5B-C 62/765 and all historical records preserved; F1 diagnostic excluded. [C targeted compatibility proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_COMPATIBILITY.md) PROPOSED / AWAITING EXPLICIT APPROVAL / NOT RUN: 88 existing distinct suites / 1185 expected sections in 6 waves (15/253, 15/243, 15/191, 15/184, 15/164, 13/150); risk-based scope covers prior C5B-C 62/765 plus 21 additional accepted shared-worker or controller integration suites and five Main-derived isolated suites (I1/I2A/A/B/C). Omitted 18/196 retain prior historical acceptance, not freshly verified; no double counting. New manifest only; historical manifests/CSV unchanged. Main 7763828 protected, docs and new manifest only; no gameplay, existing tests, scenes or project changes, no D/I2B2/I2C/PR/merge. Stop for explicit compatibility approval.

2026-12-03: Developer explicitly approved I2B1-C only including narrow shared PrototypeConstructionWorkerDrone edit. C candidate implemented: exact default-off C fixture mode, original B reserve/queue, permanent independent logistics scope/lease, real bounded explicit movement (2 units/sec, max0.1s, one step per physics frame), original stock-claim debit and immutable receipt, real worker cargo, pinned independent world-owned finite staging receiver, actual arrival-gated inventory credit and exact accepted cargo debit. Source15 reserved5 -> source10 cargo5 -> source10 staged5; no work grant. Prelaunch safe release only; postlaunch cancellation/return/rearm disabled; action-driven fault quarantine and surviving custody evidence, no fake recovery. Prior A/B mode/test behavior retained, no existing test or scene changes. Only approved shared worker runtime changed; I2B authority/helper extended and new logistics/staging helpers and isolated fixture. New C F6 16 labels A–P UNRUN: res://tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.tscn; expected footer I2B1-C PHYSICAL LOGISTICS SMOKE: 16/16 labeled sections passed. Static source/diff checks only; no Godot execution. Distinct accepted inventory remains 105/1365; B isolated 16/16 and fresh A compatibility 1/16 remain accepted at 6e18948, no double counting. Main 7763828 protected; no D, I2B2/C, escrow, builder work, player activation, PR/merge. Stop for developer-local C verification; separate targeted compatibility proposal after local acceptance, full fresh regression before I2B1 close. Pinned preimplementation 317c5c058f45857df6e659f3d01bb13dd36c996a.

2026-12-03: I2B1-B fresh compatibility CLOSED / ACCEPTED (developer-local). Developer explicitly confirmed original unchanged I2B1-A F6 smoke passed locally in Godot at B runtime checkpoint 6e18948cbbeed82e61842ac606c9105a06172818: 1/1 existing suites, 16/16 expected labeled sections. Original A isolated 16/16 at 9639d73 and B isolated 16/16 at 6e18948 remain separately accepted. Distinct accepted automated inventory **105 suites / 1365 expected sections**, unchanged; fresh compatibility overlaps, no double counting or fresh full regression claim. Local HEAD/status and raw logs/screenshots not independently inspected; no assistant Godot execution. Prior I1/I2A isolated/manual/targeted, C5P-C 99/1276, B3-D 81/1032, C5B-C 62/765 and all historical verification records preserved; F1 diagnostics excluded. B closed within approved scope, no manual active gameplay gate. [I2B1-C physical pickup/delivery proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_C_PLAN.md) PROPOSED / NOT APPROVED / NOT IMPLEMENTED / NOT RUN; explicit approval required including narrow shared worker runtime changes. Documentation only, Main 7763828 protected; no runtime/test/scene/historical manifest/CSV/project changes, no C/D, I2B2/C, PR or merge. This record supersedes prior pending wording without deleting history.

2026-12-03: Developer explicitly APPROVED the I2B1-B fresh compatibility rerun of the original unchanged I2B1-A guarded ownership smoke only. READY / NOT RUN: 0/1 existing suites, 0/16 expected sections, pinned runtime 6e18948cbbeed82e61842ac606c9105a06172818. Exact F6 res://tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn; expected footer I2B1-A GUARDED OWNERSHIP SMOKE: 16/16 labeled sections passed. [Approved compatibility protocol](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_B_COMPATIBILITY_PLAN.md). Original A fixture identities unchanged, no gameplay changes authorized. Developer-local B 16/16 and original A 16/16 historical acceptance remain separate; distinct accepted inventory 105/1365 unchanged, no double counting. This approval supersedes prior pending-approval wording, not historical acceptance records. No new runtime results, no assistant Godot execution, no manual or full regression claim. Stop for developer-local rerun confirmation; no I2B1-C/D, I2B2/C, PR or merge. Main 7763828 and existing tests, scenes, historical manifests, project settings and CSV preserved. Use clean detached verification worktree at B runtime, not original A or docs-only HEAD.

2026-12-03: I2B1-B isolated F6 smoke ACCEPTED (developer-local). Developer explicitly confirmed all 16/16 labeled sections A–P passed locally in Godot against runtime/fixture commit 6e18948cbbeed82e61842ac606c9105a06172818. New distinct suite / 16 expected sections: 104/1349 + 1/16 = **105 distinct accepted automated suites / 1365 expected sections**. This is accumulated distinct acceptance, not a fresh full regression. Local HEAD/status and raw logs/screenshots were not independently inspected; no assistant Godot execution. Original I2B1-A 16/16 at 9639d73 remains separately accepted; I1 isolated 14/14, manual 6/6, targeted 10/124; I2A isolated 15/15, manual 8/8, targeted 14/155; C5P-C 99/1276, B3-D 81/1032, C5B-C 62/765 and historical records retained, overlapping gates not additive. F1 diagnostics excluded. [Fresh A compatibility rerun proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_B_COMPATIBILITY_PLAN.md) PROPOSED / AWAITING EXPLICIT APPROVAL / NOT RUN: original unchanged A suite, 1 existing suite / 16 expected sections, pinned B runtime checkpoint 6e18948. GitHub A script and scene blob identities match original A checkpoint. Fresh compatibility gate remains open (0/1 suites, 0/16 sections); no additional distinct coverage on rerun. No B manual or wider regression acceptance claimed. This entry supersedes earlier pending status without deleting historical records. Documentation-only; Main 7763828 protected, no gameplay/test/scene/manifest/CSV/project changes, no I2B1-C/D, I2B2/C, PR or merge. Stop for explicit approval of A rerun before proceeding.

2026-12-03: Developer explicitly approved I2B1-B only. Implemented candidate (static source/diff review only, no Godot execution): existing exact I2B authority extended with default-off B fixture startup latch, actual original hub pickup marker and one-time 15 Test Ingots/cap40 via existing starter API, definition-driven canonical single-line bill, pinned original footprint with two real frame pairs and self-only RID exclusion, real energized coverage, separate exact stock token, one-shot reserve then guarded queue; no readiness grants. Reservation and release leave stock/revision unchanged; accounted test-only ordinary withdrawals exercise insufficiency and reserved stock protection. Safe unpicked release before guarded cancellation signal and actual exit barrier; denial-only fault seam verifies pre-transition rollback; unexpected claims/revision/site/owner loss quarantine, no reseed/refund. No pickup/consumption, movement, staging, builder work, allocation, return claim, I2B1-C/D, I2B2/C, PR/merge. A fixture and Main 7763828 preserved, only existing I2B authority modified; new helper and F6 fixture. New isolated 16 labeled sections A–P UNRUN: res://tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.tscn. Expected footer I2B1-B GUARDED RESERVATION SMOKE: 16/16 labeled sections passed. Accepted inventory remains 104/1349; A 16/16 acceptance at 9639d73 unchanged. Original A smoke rerun proposed separately after B isolated acceptance/approval, overlaps inventory. No existing tests, scene resources, shared runtime components, manifests/CSV or project settings changed. Pinned preimplementation 4779559fa92c0f96fc8fdf5fd156abee5becefdb. Stop for developer-local B verification.

2026-12-03: I2B1-A isolated F6 smoke ACCEPTED (developer-local). Developer explicitly confirmed all 16/16 labeled sections A–P passed against runtime/fixture commit 9639d738524709ca930dcbad82012594319cf070. One distinct new suite / 16 expected sections; accepted inventory 103/1333 + 1/16 = **104 suites / 1349 expected sections**, not a fresh full regression. Actual local HEAD and clean status independently uninspected; no raw logs or screenshots supplied in this acceptance turn, no assistant Godot execution. Prior I2A isolated 15/15, manual 8/8 and targeted 14/155; I1 isolated 14/14, manual 6/6 and targeted 10/124; C5P-C 99/1276, B3-D 81/1032 and C5B-C 62/765 and all prior records remain separate and unchanged. F1 diagnostics excluded. No I2B1-A manual gate or new compatibility run claimed. [I2B1-B reservation-only proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B1_B_PLAN.md) PROPOSED / NOT APPROVED / NOT IMPLEMENTED; explicit approval required. Documentation-only acceptance, no runtime/test/manifests/CSV/project changes, Main 7763828 unchanged. No seed, claims, drone movement, builder work, I2B1-C/D, I2B2/C, PR or merge. Full fresh regression of accepted inventory plus later accepted I2B1 suites remains proposed before milestone close.

2026-12-02: Developer confirmed C5B-C final combined interactive manual verification all 25/25 scenario groups passed locally in Godot, including all 24 A/B checklist groups, all required subtrials and cross-scenario isolation I01. FINAL MANUAL ACCEPTED; C5B-C CLOSED / ACCEPTED, with automated targeted compatibility 62/62 distinct suites and 765/765 manifest-expected sections across four waves separately closed. Expected pulled manual checkpoint a7b8836, approved pre-execution checkpoint 571488a; actual local HEAD, clean tree, raw logs, screenshots and individual observations not independently supplied or inspected; no assistant Godot execution. Prior preliminary manual 24/24 remains separately accepted; C5P-C 99/1276 and C5B-A/B isolated 1/14 each remain separately accepted, combined distinct accepted automated inventory 101/1304 unchanged. Targeted 62/765 and B3-D 81/1032 overlap inventory, not additive; 39/539 omitted from targeted rerun retain prior acceptance. I01 confirms sequential isolated launches by developer report, not concurrent shared-grid gameplay or production readiness. [C5B-D read-only Main integration readiness review proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_D_READINESS_REVIEW_PLAN.md) created at cecc850, PROPOSED / NOT STARTED, awaiting separate explicit approval. Proposed D1–D6 source/diff, Main ownership/entry points, isolated contracts, shared-world gaps, staged integration/test impact and readiness decision report only; no D audit findings or implementation claimed. No gameplay, existing tests, historical manifests, CSV, project defaults or Main (7763828) changes. No repair, demolition, shared runtime changes, PR or merge. Separate approval required for D review and for any subsequent implementation.

2026-12-02: Developer confirmed C5B-C targeted compatibility final Wave 4 all 16/16 F6 scenes passed locally in Godot against 203 manifest-expected sections. Wave 4 ACCEPTED; automated targeted compatibility CLOSED / ACCEPTED 62/62 distinct suites and 765/765 expected sections across four waves (15/189, 15/156, 16/217, 16/203). Expected pulled checkpoint 0cb0fd1, approved pre-execution checkpoint 571488a; actual local HEAD, raw logs and screenshots not independently supplied or inspected. C5B-C overall remains OPEN pending final combined manual verification. [Final combined manual checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_FINAL_MANUAL_VERIFICATION.md) created at 7e0ae97, READY / NOT RUN 0/25: full original A 12 and B 12 groups and required subtrials reproduced with separate final-gate identifiers, plus I01 cross-scenario isolation A -> B -> A via separate F6 runs, no simultaneous worlds or Main launch. Prior preliminary manual 24/24 remains separately accepted. C5P-C 99/1276 remains closed; C5B-A and B isolated 1/14 each, combined distinct accepted automated inventory 101/1304 remains unchanged. Targeted 62/765 overlaps that inventory, not additive or a fresh full 101-suite regression; B3-D 81/1032 remains separately closed and overlapping; 39/539 omitted from this targeted rerun retain prior acceptance. No assistant Godot execution, gameplay, existing tests, historical manifests, CSV, project defaults or Main (7763828) changes. Stop for separate explicit approval before shared runtime changes, C5B-D or Main integration. [C5B-C approved compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md).

2026-12-02: Developer confirmed C5B-C targeted compatibility Wave 3 all 16/16 F6 scenes passed locally in Godot against 217 manifest-expected sections. Wave 3 ACCEPTED; fresh compatibility progress 46/62 suites and 562/765 expected sections. Expected pulled checkpoint b3c3193, approved pre-execution checkpoint 571488a; actual local HEAD, raw logs and screenshots not independently supplied or inspected. Final Wave 4 READY / NOT RUN: 16 F6 scenes / 203 expected sections, covering construction power topology and allocation, completed power structures, direct-build authorization, cancelled-site custody/physical recovery, legacy construction jobs/lifecycle/sites/slots, factory grid, building duration, hub starter inventory and health integration. On successful Wave 4 verification and acceptance automated targeted gate reaches 62/62 and 765/765; final combined manual remains pending (24 checklist groups plus I01 isolation, 0/25). C5P-C 99/1276 remains closed; C5B-A and B isolated 1/14 each, combined distinct accepted automated inventory 101/1304 and preliminary manual 24/24 remain unchanged and separate. B3-D 81/1032 overlapping, not additive; 39/539 omitted from targeted rerun retain previous acceptance. No assistant Godot execution, gameplay, existing tests, historical manifests, CSV, project default or Main (7763828) changes. Stop for separate approval before shared runtime changes, C5B-D or Main integration. [C5B-C approved compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md).

2026-12-02: Developer confirmed C5B-C targeted compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 156 manifest-expected sections. Wave 2 ACCEPTED; fresh compatibility progress 30/62 suites and 345/765 expected sections. Expected pulled checkpoint e67dfa3, approved pre-execution checkpoint 571488a; actual local HEAD, raw logs and screenshots not independently supplied or inspected. Wave 3 READY / NOT RUN: 16 F6 scenes / 217 expected sections, covering inventory transfer, construction escrow, playable logistics/power/drone, supplier/return reservations, legacy worker and battery/dock, physical pickup/staging/delivery and cancelled cargo recovery. On successful Wave 3 verification and acceptance cumulative 46/62 and 562/765. Wave 4 pending 16/203. C5P-C 99/1276 remains closed; C5B-A and B isolated 1/14 each, combined distinct accepted automated inventory 101/1304 and preliminary manual 24/24 remain unchanged and separate. B3-D 81/1032 overlapping, not additive; 39/539 omitted from targeted rerun retain previous acceptance. Final combined manual 0/25, pending all four fresh waves. No assistant Godot execution, gameplay, existing tests, historical manifests, CSV, project default or Main (7763828) changes. Stop for separate approval before shared runtime changes, C5B-D or Main integration. [C5B-C approved compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md).

2026-12-02: Developer confirmed C5B-C targeted compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 189 manifest-expected sections. Wave 1 ACCEPTED; fresh compatibility progress 15/62 suites and 189/765 expected sections. Expected pulled checkpoint ee707e1, approved pre-execution checkpoint 571488a; actual local HEAD, raw logs and screenshots not independently supplied or inspected. Wave 2 READY / NOT RUN: 15 F6 scenes / 156 expected sections, covering all accepted C5P battery-independent lifecycle, power authorization, empty/loaded suspension, staged custody, powered handoff, construction power enforcement and six bounded power extension suites. On successful Wave 2 verification and acceptance cumulative 30/62 and 345/765. Waves 3–4 pending 16/217 and 16/203. C5P-C 99/1276 remains closed; C5B-A and B isolated 1/14 each, combined distinct accepted automated inventory 101/1304 and preliminary manual 24/24 remain unchanged and separate. B3-D 81/1032 overlapping, not additive; 39/539 omitted from targeted rerun retain previous acceptance. Final combined manual 0/25, pending all four fresh waves. No assistant Godot execution, gameplay, existing tests, historical manifests, CSV, project default or Main (7763828) changes. Stop for separate approval before shared runtime changes, C5B-D or Main integration. [C5B-C approved compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md).

2026-12-02: Developer explicitly APPROVED C5B-C only as scoped in DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md: targeted 62 distinct F6 suites / 765 manifest-expected sections across four waves (15/189, 15/156, 16/217, 16/203), followed by fresh final combined manual verification of both 12-group checklists and required subtrials plus I01 cross-scenario isolation (25 groups). Approved pre-execution checkpoint 571488ac6cf761a270c4873fb38951990a4f8ae2; original runtime/smoke checkpoints 96860a9 (A) and 4cacda8 (B) remain unchanged. Wave 1 READY for developer-local F6 execution, NOT RUN; fresh progress 0/62 suites, 0/765 sections, final manual 0/25. Other waves pending sequential acceptance. Existing C5P-C full fresh regression 99/1276, A and B isolated 1/14 each, combined distinct accepted automated inventory 101/1304, and separately accepted preliminary manual 24/24 preserved; 39/539 omitted from this targeted rerun retain previous acceptance. B3-D 81/1032 overlaps, not additive. Pin actual local HEAD/clean tree, stop between F6 scenes, report failures and exact manifest counts. Intentional smoke N fault warnings require corresponding PASS and final summary; stop on unexpected errors. No code, tests, historical manifests, CSV, Main (7763828) or project-default changes; no new verification claimed, no assistant Godot execution. Stop for separate explicit approval before any shared runtime change, C5B-D or Main integration. [Approved C5B-C manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md).

2026-12-02: Developer confirmed C5B-B preliminary interactive manual verification all 12/12 groups M01–M12 and required subtrials passed locally in Godot. PRELIMINARY MANUAL ACCEPTED separately; expected pulled checkpoint 92ffac1 (runtime/smoke unchanged from 4cacda8), actual local HEAD, raw logs and screenshots not independently supplied or inspected. C5B-A manual 12/12 remains separately accepted; combined preliminary manual 24 groups, not automated counts. C5P-C fresh regression 99/1276 closed, A isolated 1/14 and B isolated 1/14 separately accepted; combined distinct automated inventory remains 101/1304, not a fresh 101-suite regression. C5B-C targeted compatibility proposal/manifest prepared, NOT RUN and awaiting explicit approval: 62 unique suites / 765 expected sections across four waves (15/189, 15/156, 16/217, 16/203), including both smokes 2/28 and 60/737 selected from accepted 99-suite CSV; 39/539 omitted from fresh targeted rerun but retained as accepted historical coverage. Actual diff confirms only eight new A/B runtime/test files, no shared runtime or existing tests changed. Final combined manual proposal: rerun both 12-group checklists with required subtrials after compatibility and one separate cross-scenario isolation launch trial I01; no new automated count. Fresh progress 0/62 and 0/765. [C5B-C proposal and manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_C_COMPATIBILITY.md); [new CSV](../tools/specialized_drones_e3d5c6f_c5b_c_targeted_compatibility.csv). Main remains 7763828; no gameplay, previous test/CSV/manifest, project default or A checklist edits. C5B-D read-only readiness review and Main integration remain separately gated; repair and demolition excluded.

2026-12-02: Developer confirmed C5B-B isolated F6 smoke all 14/14 labeled sections A–N passed locally in Godot. ACCEPTED as one distinct new automated suite / 14 expected sections. Expected pulled checkpoint bf54f0f, implementation/smoke checkpoint 4cacda8; actual local HEAD, raw logs and screenshots not independently supplied or inspected. C5P-C fresh full regression 99/1276 remains CLOSED / ACCEPTED (88/1153 tracked, 11/123 supplemental separately); C5B-A isolated 1/14 and preliminary manual 12/12 remain separately accepted. Combined distinct accepted automated inventory 101 suites / 1304 expected sections, not a new full fresh regression. B3-D 81/1032 remains an overlapping targeted gate. Prepared C5B-B preliminary interactive manual checklist with 12 scenario groups M01–M12 and required subtrials, NOT RUN: launch actual opt-in res://scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn via F6, verify real presentation/placement gates, physical construction and retirement, service-disabled deferred link vs generator-only outage, sequential chain and cancellation/retry, insufficient inventory, reserved/loaded/staged/sealed recovery, blocked final deposit and capacity restoration, partial-progress builder cancellation and explicit discard/relaunch. Build starts paused; use real Sync, Step and Resume; auto-pause at first recovery_deposit and built_wait_link. Manual groups never counted as automated checks. [C5B-B manual verification checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_MANUAL_VERIFICATION.md) created at b0f2aaf. No code, existing tests, regression manifests, project defaults, Main or accepted A checklist changes. C5B-C combined compatibility proposal/manifest and C5B-D readiness review remain pending; no C5B-C implementation, repair, demolition or Main integration.

2026-12-02: Developer explicitly approved C5B-B only. Implemented candidate on feature branch at 4cacda8 (runtime/smoke checkpoint): four new isolated files, res://scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn, res://scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd, res://tests/power_extension_verification_e3d5c6f_c5b_b_test.gd and .tscn. Uses exact original isolated extension owner/policy/hub/network; one-time 10-ingot stock, canonical 2-ingot pole, all five owner latches and bounded placement policy. Integer snapped x0–23 preview and actual node/edge/energized telemetry, separate physical drone markers, real site geometry synchronization (two physics/process frame pairs), fixed 0.1s quantum with maximum five catch-up, one queued command or lane operation, scope/mission/ticket/job pins, conservation and 0.2001-unit physical displacement bound. Build starts paused to permit pre-pickup cancellation; Resume or Step after sync. Actual owner begin/step/step_completion/step_recovery/cancel_extension/reset_for_next_mission only, no shared gameplay mutations. At first-mission recovery_deposit auto-pause with 8 stock / 2 cargo; Block capacity to 8, step to capacity_wait, restore 10, then physical deposit. Deferred built_wait_link auto-pauses; restore service then Step or Resume. Next Extension only with actual reset proof; retains infrastructure, fleet and historical consumption, no reseed. Confirmed Discard abandons the whole isolated world, not a refund. Smoke contains 14 labeled sections A–N (UNRUN): exact scope/latches, preview, bounded queue, physical work, completion, chain and cancellation/retry, insufficient inventory, deferred link and generator-only distinction, reserved/loaded/staged/sealed recovery, blocked deposit, stale queue/ticket, quarantine/discard. F6 smoke first; expected final line C5B-B INTERACTIVE POWER EXTENSION PASSED: 14/14 labeled sections. Deliberate isolated unticketed fault in N may emit a C5B-B warning; PASS N and final summary still required. Then manual launch via the separate interactive scene F6; finalize interactive checklist only after local smoke acceptance. No Godot executable available to assistant; static source and diff review only, parser/runtime and visuals unverified. C5P-C 99/1276, A isolated 1/14 and A manual 12/12 remain accepted separately; combined distinct accepted automated inventory 100/1290 unchanged. New B smoke not added to accepted totals or existing manifests. Main, A code/tests, shared runtime, project defaults and all existing tests unchanged. No C5B-C/D, repair, demolition, new power types or Main integration. [C5B-B implementation and scope](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md).

2026-12-02: Developer confirmed C5B-A preliminary interactive manual gameplay verification all 12/12 scenario groups M01–M12 and their subtrials passed locally in Godot. Manual ACCEPTED separately; actual local HEAD, individual screenshots and logs not independently supplied/inspected. Expected manual checkpoint 7d74b9d (runtime and smoke unchanged from 96860a9). C5B-A isolated smoke remains accepted 1 suite / 14 labeled sections, C5P-C full fresh remains closed 99/1276 (88/1153 tracked and 11/123 supplemental separately); combined distinct accepted automated inventory 100/1290, not a fresh 100-suite regression. Manual scenarios are not automated counts. C5B-B targeted read-only source review and separate relay sandbox proposal prepared, NOT IMPLEMENTED or RUN; explicit approval required. Proposed separate opt-in scene/controller and isolated smoke, preserving A unchanged. No gameplay, existing tests, regression inventories, project defaults or Main changes. C5B-C combined compatibility/manual gate and C5B-D integration readiness review remain pending. No repair, demolition or new power generation types. [C5B-B scoped proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_B_PLAN.md).

2026-12-02: Developer confirmed corrected C5B-A isolated F6 smoke all 14/14 labeled sections A–N passed locally in Godot against 96860a9. C5B-A isolated smoke ACCEPTED (1 distinct new suite / 14 expected sections); corrected staged-recovery movement bound confirmed by developer-local rerun. C5P-C full fresh 99/1276 remains CLOSED / ACCEPTED, historical tracked 88/1153 and supplemental 11/123 preserved separately; B3-D 81/1032 remains a separate overlapping gate. Combined distinct accepted inventory 100 suites / 1290 expected sections, not a new full fresh regression. No assistant Godot execution or independent local logs/HEAD inspection. Manual C5B-A interactive verification prepared, NOT RUN: 12 checklist scenarios, separately recorded from automated coverage; use actual opt-in scene F6 and real controls/HUD, capture evidence of visual presentation, physical custody/blackout/cancellation, terminal settlement and reset. No code, existing tests, regression manifests, CSV, project defaults or Main changes in this acceptance. C5B-B remains pending separate approval; C5B-C combined compatibility/manual gate and C5B-D readiness review remain pending. [C5B-A manual verification checklist](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_A_MANUAL_VERIFICATION.md).

2026-12-02: Developer-local C5B-A smoke stopped at line 49 motion assertion (screenshot; exact phase/action and other debugger errors not supplied). Source review identified the new test's uniform 0.20004 distance bound was incorrect for existing C3 physical staged recovery, whose PrototypeCancelledSiteRecoveryTransport.SPEED is 10.0 units/s (1.0 per 0.1s quantum), versus ordinary logistics/builder 2.0 units/s (0.2). New smoke test only corrected: allow 1.00004 for logistics only when pre-step owner is B2, phase c3_recovery, pre-step flight state STAGED_TO_SITE/STAGED_TO_STORAGE/STAGED_HOME and matching returned action site_flight/storage_flight/home_flight. Builder and every other logistics step retain 0.20004; one-operation and material conservation checks unchanged. Added phase/action/actual-distance assertion diagnostics. No shared runtime, wrapper, existing accepted tests, manifest, CSV or Main edits; all 14 labels retained. Cause is source-supported but exact failing phase not visible; rerun entire 14-section smoke from beginning, still UNACCEPTED. Other debugger errors require exact output if persistent. C5P-C 99/1276 preserved. No C5B-B or other gameplay scope.

2026-12-02: Developer explicitly approved C5B-A only. New opt-in ordinary Press interactive wrapper and isolated smoke candidate implemented: res://scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn and res://tests/specialized_drone_verification_e3d5c6f_c5b_test.tscn (14 labeled sections A–N, UNRUN). Uses exact existing specialized scope, authorized prepared site, B1 disabled, all C5P prerequisite latches, real 15-ingot stock/five-ingot bill/seven-unit allocation, separate logistics and builder markers, fixed camera, phase-specific queued UI controls and read-only telemetry. Single explicit driver 0.1s quanta, max five catch-up, real weakref owner, one guarded controller call per quantum, real frame deletion, generation-scoped commands, fail-closed diagnostics; no independent charger, movement, work, allocation or escrow tick. start_c4a owns legitimate allocation reconciliation, so call it only for documented power waits/ready with no partial admission retry. Terminal staged recovery pauses at ready_recovery so controlled 10/20 capacity test can be selected before reservation; normal reset only when settled, separate explicit confirmed disposable-world discard. Smoke exercises wrapper queue/driver directly, including deliberate missing-owner warning, real frame boundaries, normal completion, blackout and cancellations. Static B2/B3 member check and 14 labels verified; Godot unavailable in assistant environment, parser/runtime and interactive UI unverified. Particular new risk: pre-pickup cancellation across actual site deletion has not been independently verified (old isolated C1 cases may settle before deletion); if existing guard blocks legitimate behavior, stop and propose separate shared-runtime scope; never bypass guard. No new acceptance yet. C5P-C 99/1276 remains accepted separately (88/1153 historical, 11/123 supplemental), B3-D 81/1032 unchanged. No shared runtime, Main, project.godot, existing test or regression manifest changes. C5B-B, repair, demolition and integration not implemented. First run F6 smoke locally, then review failures/results before any further stage. Manual launch scene is new opt-in wrapper only; manual acceptance pending smoke and later gate. [Revised C5B plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_REVISED_PLAN.md).

2026-12-01: Developer confirmed final C5P-C full fresh regression Wave 6 all 11/11 F6 scenes passed locally in Godot against 123 manifest-expected sections. C5P-C CLOSED / ACCEPTED: full fresh accepted-inventory regression 99/99 distinct suites and 1276/1276 expected sections across six waves (20/245, 20/333, 20/258, 13/161, 15/156, 11/123). Preserve historical tracked 88/1153 (73/997 C5A plus 15/156 C5P) and supplemental 11/123 separately. B3-D remains separately closed at 81/1032; overlapping gates not additive. Expected runtime 1a632a5 plus documentation checkpoints; Wave 6 checkpoint 38616fc; local HEAD and individual logs not independently inspected; no assistant Godot execution. C5B revised proposal prepared after targeted read-only source review, NOT IMPLEMENTED or RUN; separate explicit approval required. Two mutually exclusive exact-scope interactive scenarios proposed, ordinary Press and bounded relay extension, with one driver, authoritative telemetry and staged smoke/manual/compatibility gates. No shared runtime, gameplay, Main, existing tests, prior manifests or CSV changes; no repair/demolition implementation. [C5P-C regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md); [revised C5B proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_REVISED_PLAN.md).

2026-12-01: Developer confirmed C5P-C full fresh regression Wave 5 all 15/15 F6 scenes passed locally in Godot against 156 manifest-expected sections. Waves 1–5 now accepted: fresh C5P-C progress 88/99 suites and 1153/1276 expected sections, completing the fresh rerun of the entire historical tracked inventory (73 original C5A suites / 997 plus 15 C5P implementation suites / 156). Expected runtime 1a632a5 plus documentation checkpoints; Wave 5 checkpoint ca5fb43; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. Historical tracked acceptance remains 88 suites / 1153 expected sections; supplemental legacy acceptance remains 11 suites / 123 expected sections separately. C5P-B3-D remains CLOSED / ACCEPTED at 81/1032, not counted again as fresh C5P-C verification. Final Wave 6 ready: 11 supplemental suites / 123 expected sections; on successful developer-local verification and acceptance cumulative 99/99 and 1276/1276. C5P-C remains open pending Wave 6. No gameplay, existing tests, manifest inventory, prior regression records or Main changes in this acceptance. No repair or demolition implementation. C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed C5P-C full fresh regression Wave 4 all 13/13 F6 scenes passed locally in Godot against 161 manifest-expected sections. Waves 1–4 now accepted: fresh C5P-C progress 73/99 suites and 997/1276 expected sections, completing the original C5A inventory within the new fresh gate. Expected runtime 1a632a5 plus documentation checkpoints; Wave 4 checkpoint 0c3cf5d; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. Historical tracked acceptance remains 88 suites / 1153 expected sections; supplemental legacy acceptance remains 11 suites / 123 expected sections separately. C5P-B3-D remains CLOSED / ACCEPTED at 81/1032, not counted again as fresh C5P-C verification. Wave 5 ready: 15 suites / 156 expected sections covering newer C5P implementation; on successful local verification and acceptance cumulative 88/99 and 1153/1276. Final Wave 6 pending (11/123 supplemental). No gameplay, existing tests, manifest inventory, prior regression records or Main changes in this acceptance. No repair or demolition implementation. C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed C5P-C full fresh regression Wave 3 all 20/20 F6 scenes passed locally in Godot against 258 manifest-expected sections. Waves 1–3 now accepted: fresh C5P-C progress 60/99 suites and 836/1276 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 3 checkpoint ea0a61a; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. Historical tracked acceptance remains 88 suites / 1153 expected sections; supplemental legacy acceptance remains 11 suites / 123 expected sections separately. C5P-B3-D remains CLOSED / ACCEPTED at 81/1032, not counted again as fresh C5P-C verification. Wave 4 ready: 13 suites / 161 expected sections; on successful local verification and acceptance cumulative 73/99 and 997/1276, completing the original C5A inventory within the new fresh gate. Waves 5–6 pending (15/156, 11/123). No gameplay, existing tests, manifest inventory, prior regression records or Main changes in this acceptance. No repair or demolition implementation. C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed C5P-C full fresh regression Wave 2 all 20/20 F6 scenes passed locally in Godot against 333 manifest-expected sections. Waves 1–2 now accepted: fresh C5P-C progress 40/99 suites and 578/1276 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 2 checkpoint 0ababda; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. Historical tracked acceptance remains 88 suites / 1153 expected sections; supplemental legacy acceptance remains 11 suites / 123 expected sections separately. C5P-B3-D remains CLOSED / ACCEPTED at 81/1032, not counted again as fresh C5P-C verification. Wave 3 ready: 20 suites / 258 expected sections; on successful local verification and acceptance cumulative 60/99 and 836/1276. Waves 4–6 pending (13/161, 15/156, 11/123). No gameplay, existing tests, manifest inventory, prior regression records or Main changes in this acceptance. No repair or demolition implementation. C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed C5P-C full fresh regression Wave 1 all 20/20 F6 scenes passed locally in Godot against 245 manifest-expected sections. Fresh C5P-C progress 20/99 suites and 245/1276 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 1 checkpoint 9a60a03; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. Historical tracked acceptance remains 88 suites / 1153 expected sections; supplemental legacy acceptance remains 11 suites / 123 expected sections separately. C5P-B3-D remains CLOSED / ACCEPTED at 81/1032, not counted again as fresh C5P-C verification. Wave 2 ready: 20 suites / 333 expected sections; on successful local verification and acceptance cumulative 40/99 and 578/1276. Waves 3–6 pending (20/258, 13/161, 15/156, 11/123). No gameplay, existing tests, manifest inventory, prior regression records or Main changes in this acceptance. No repair or demolition implementation. C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed final C5P-B3-D compatibility Wave 6 all 13/13 F6 scenes passed locally in Godot against 137 manifest-expected sections. C5P-B3-D CLOSED / ACCEPTED: fresh targeted compatibility 81/81 distinct suites and 1032/1032 expected sections across six waves (15/174, 15/246, 15/204, 15/184, 8/87, 13/137). B3 isolated 6/59 included in this gate; no double counting. Historical tracked cumulative acceptance remains 88 suites / 1153 expected sections. Supplemental legacy acceptance now 11 suites / 123 expected sections separately (including building health integration 1/11). Expected runtime 1a632a5 plus documentation checkpoints; Wave 6 checkpoint b810de3; local HEAD and individual logs not independently inspected; no assistant Godot execution. C5P-C full fresh accepted-inventory regression prepared, NOT RUN: 99 distinct suites / 1276 expected sections (73/997 original C5A + 15/156 C5P tracked + 11/123 supplemental). Original four C5A waves preserved; Waves 5–6 cover new tracked and supplemental inventories. Wave 1 ready 20/245; fresh C5P-C progress 0/99 and 0/1276. No gameplay, existing tests, earlier regression manifests or Main changes. No repair/demolition implementation; C5B interactive specialized drone sandbox and Main integration readiness review remain gated. [C5P-C full fresh regression manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_C_REGRESSION.md).

2026-12-01: Developer confirmed C5P-B3-D compatibility Wave 5 all 8/8 F6 scenes passed locally in Godot against 87 manifest-expected sections. Waves 1–5 now accepted: fresh targeted compatibility progress 68/81 suites and 895/1032 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 5 checkpoint bc69009; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. B3 isolated acceptance remains six suites / 59 expected sections, all rerun in Wave 1; historical tracked cumulative unique acceptance remains 88 suites / 1153 expected sections, with 10 supplemental suites / 112 expected sections accepted separately. Final Wave 6 ready: 13 suites / 137 expected sections, including supplemental building health integration 1 suite / 11 sections still pending. On successful developer-local verification and acceptance of Wave 6, close B3-D at 81/81 suites and 1032/1032 expected sections; supplemental acceptance becomes 11 suites / 123 expected sections separately, with historical tracked baseline unchanged. This is not a fresh full regression. No gameplay, existing tests, historical manifests or Main changes in this acceptance. No repair or demolition implementation; preserve all previously approved power, custody, cancellation and provenance contracts. C5P-C full fresh regression, C5B interactive sandbox and Main integration review remain pending. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed C5P-B3-D compatibility Wave 4 all 15/15 F6 scenes passed locally in Godot against 184 manifest-expected sections. Waves 1–4 now accepted: fresh targeted compatibility progress 60/81 suites and 808/1032 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 4 checkpoint 578f07d; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. B3 isolated acceptance remains six suites / 59 expected sections, all rerun in Wave 1; historical tracked cumulative unique acceptance remains 88 suites / 1153 expected sections, with 10 supplemental suites / 112 expected sections accepted separately. Building health integration 1 suite / 11 sections remains pending in Wave 6. This is not a fresh full regression. Wave 5 ready: 8 suites / 87 expected sections; on acceptance cumulative 68/81 and 895/1032. Wave 6 pending (13/137). No gameplay, existing tests, historical manifests or Main changes in this acceptance. No repair or demolition implementation; preserve all previously approved power, custody, cancellation and provenance contracts. C5P-C full fresh regression, C5B interactive sandbox and Main integration review remain pending. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed C5P-B3-D compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 204 manifest-expected sections. Waves 1–3 now accepted: fresh targeted compatibility progress 45/81 suites and 624/1032 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 3 checkpoint ffcddba; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. B3 isolated acceptance remains six suites / 59 expected sections, all rerun in Wave 1; historical tracked cumulative unique acceptance remains 88 suites / 1153 expected sections, with 10 supplemental suites / 112 expected sections accepted separately. Building health integration 1 suite / 11 sections remains pending in Wave 6. This is not a fresh full regression. Wave 4 ready: 15 suites / 184 expected sections; on acceptance cumulative 60/81 and 808/1032. Waves 5–6 pending (8/87, 13/137). No gameplay, existing tests, historical manifests or Main changes in this acceptance. No repair or demolition implementation; preserve all previously approved power, custody, cancellation and provenance contracts. C5P-C full fresh regression, C5B interactive sandbox and Main integration review remain pending. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed C5P-B3-D compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 246 manifest-expected sections, without issues. Waves 1–2 now accepted: fresh targeted compatibility progress 30/81 suites and 420/1032 expected sections. Expected runtime 1a632a5 plus documentation checkpoints; Wave 2 checkpoint 4c4757b; local HEAD and individual logs not independently inspected, and no assistant Godot execution performed. B3 isolated acceptance remains six suites / 59 expected sections, all rerun in Wave 1; historical tracked cumulative unique acceptance remains 88 suites / 1153 expected sections, with 10 supplemental suites / 112 expected sections accepted separately. Building health integration 1 suite / 11 sections remains pending in Wave 6. This is not a fresh full regression. Wave 3 ready: 15 suites / 204 expected sections; on acceptance cumulative 45/81 and 624/1032. Waves 4–6 pending (15/184, 8/87, 13/137). No gameplay, existing tests, historical manifests or Main changes in this acceptance. No repair or demolition implementation; preserve all previously approved power, custody, cancellation and provenance contracts. C5P-C full fresh regression, C5B interactive sandbox and Main integration review remain pending. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed C5P-B3-D compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 174 manifest-expected sections. Fresh targeted compatibility progress 15/81 suites and 174/1032 expected sections. All six B3 isolated fixtures rerun successfully in Wave 1 (59 sections), together with four historical power/direct-build suites (57 sections) and five supplemental legacy suites (58 sections). Historical tracked cumulative unique acceptance remains 88 suites / 1153 expected sections; five previously accepted supplemental suites / 54 sections plus five newly accepted supplemental suites / 58 sections give 10 supplemental suites / 112 expected sections accepted across their respective gates, with building health integration 1/11 pending in Wave 6. This is not a fresh full regression. Expected runtime 1a632a5 plus documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 2 ready: 15 suites / 246 expected sections; on acceptance cumulative 30/81 and 420/1032. Waves 3–6 pending (15/204, 15/184, 8/87, 13/137). No gameplay, existing tests, historical manifests or Main changes. C5P-C full fresh regression, C5B interactive sandbox and Main integration review remain pending. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed C5P-B3-C3 isolated F6 all 10/10 labeled sections passed locally in Godot, expected 1a632a5. B3 isolated implementation CLOSED / ACCEPTED: six unique suites / 59 expected sections (12+8+10+9+10+10). Historical tracked cumulative unique acceptance 88 suites / 1153 expected sections, plus previously separately accepted five supplemental legacy suites / 54 sections. Local HEAD and individual logs not independently inspected. B3-D fresh targeted compatibility PENDING 81 unique suites / 1032 manifest-expected sections in six waves (15/174, 15/246, 15/204, 15/184, 8/87, 13/137). Retain all 61 distinct B2c gate suites / 812, rerun all six B3 isolated suites / 59, add eight historical C5A suites / 92 and six supplemental legacy suites / 69. New supplemental suites are not yet accepted in this gate; do not add them to historical tracked baseline. B3-D includes all B3 isolated suites; no double counting in combined distinct gate. B3-D not full fresh regression; C5P-C, C5B and Main integration review pending. Expected runtime 1a632a5 plus documentation checkpoints. No gameplay, accepted test, previous manifest or Main changes. Known limitations remain isolated single fleet, in-memory history, no save/load, general route avoidance, alternate/destroyed hub recovery, exhaustive transaction fault injection or interactive integration. [B3-D compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3D_COMPATIBILITY.md).

2026-12-01: Developer confirmed B3-C2 isolated F6 all 10/10 labeled sections passed locally in Godot, expected 2e4a076. B3-A/B1/B2/C1/C2 combined 5 suites / 49 sections; historical tracked cumulative 87 suites / 1143 expected sections plus supplemental 5/54, not fresh full regression. Local HEAD/logs not independently inspected. B3-C3 candidate adds default-off sequential latch requiring recovery mode, exact completed-relay archive (original pole/node/health/body/transform, completed job, receipt, placement ticket, two-ingot commitment and original parent edge), exclusive rooted traversal over archived relays and their approved parent edges. Only fully linked completed and docked or fully settled controlled cancelled missions can reset; exact owner/ticket/job, original site removed, both original drones docked, no cargo/staged bill/escrow/stock claim/active slot, one-shot staged policy/escrow/scheduler reset; retains historical consumed bill and completion provenance while creating new job/receipt/ticket next mission. No concurrent mission, external relay/shortcut, pending link, blocked recovery or quarantine reset. New F6 res://tests/power_extension_sequential_e3d5c6f_c5p_b3c3_test.tscn, 10 labeled sections A-J, UNRUN; real repeated construction, refund/retry, stale-ticket and external topology tests. Existing fixtures unchanged; original default-off modes preserved. No Main/shared legacy runtime changes. In-memory single-fleet mission history only; no save/load, arbitrary prebuilt relay adoption, generalized routing, parallel dispatch or recovery from destroyed hub. Archive count historical, live authority revalidated separately. No independent Godot parser/runtime execution. B3-D targeted compatibility remains pending after isolated C3 acceptance.

2026-12-01: Developer confirmed B3-C1 isolated F6 all 9/9 labeled sections passed locally in Godot, expected 6ec7f30. B3-A/B1/B2/C1 isolated combined 4 suites / 39 sections; historical tracked cumulative 86 suites / 1133 expected sections plus supplemental 5/54, not fresh full regression. Local HEAD/logs not independently inspected. B3-C2 candidate adds default-off recovery latch requiring completion mode; explicit cancellation ticket pins original job/site/progress/hover and custody kind; pre-pickup releases stock claim, loaded cargo returns directly, staged recovery completes empty return then physically collects at original site after deletion, sealed recovery returns builder first then logistics physically collects exact escrow. No automatic escrow refund; original hub/stock/worker/service identity and bounded movement rechecked; independent physical hub proof allows return without site anchor/electricity. Exact whole-load deposit at original berth only, waits on real capacity (including intervening stock changes), once-only terminal settlement. Unticketed external cancellation, invalid/destroyed physical hub and unexpected custody failures quarantine without automatic refund. New F6 res://tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.tscn, 10 labeled sections A-J, UNRUN. Existing accepted fixtures unchanged, legacy modes default-off, Main/shared services unchanged. No automatic alternative destination, recovery after destroyed/replaced hub, save/load, repeat mission reset or full fresh regression yet. B3-C3 sequential construction and provenance hardening remain pending. Straight-line physical movement uses the existing isolated prototype route convention; not general obstacle avoidance. Local parser/runtime not independently executed.

2026-12-01: Developer confirmed B3-B2 isolated F6 all 10/10 labeled sections passed locally in Godot, expected f289366. B3-A 12/12 and B3-B1 8/8 remain accepted; historical tracked acceptance 85 suites / 1124 expected sections plus supplemental 5/54, not fresh full regression. Combined B3 isolated 3/30. Local HEAD/logs not independently inspected. B3-C1 candidate: separate default-off completion latch at original configuration; exact real completed-pole/site/job/escrow provenance, original node/health/body/shape/transform pinned; wait until original site deletion before fresh placement/root revalidation, exclude only exact completed body; register once, link once via real network API when endpoints operational, otherwise retain pending intended link and retry with fresh proof. Empty builder return bounded to original physical berth independent of electrical supply, no fake allocation/generation. Reject foreign registration/edge, replaced or destroyed pole, invalid anchor, overlapping placement and external displacement; quarantine rather than fabricated return/refund. New F6 res://tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.tscn, 9 labeled sections A-I, UNRUN. Test demonstrates new rooted placement preview from completed linked relay, not second actual construction mission. Loaded/staged/sealed cancellation recovery, cancelled builder return, repeat mission reset and further provenance hardening remain B3-C2/C3. Existing B3-B2 and earlier fixture files unchanged, completion mode default-off. Main and shared network/worker/scheduler/escrow services unchanged. No local Godot parser/runtime execution.

2026-12-01: Developer confirmed B3-B1 isolated F6 all 8/8 labeled sections passed locally in Godot, expected bb28fed. B3-A 12/12 remains accepted; historical tracked acceptance 84 suites / 1114 expected sections plus supplemental 5/54, not fresh full regression. Local HEAD/logs not independently inspected. B3-B2 candidate adds separate default-off construction latch at logistics configuration, exact original staged material seal into dedicated extension escrow, empty logistics berth prerequisite, physical builder entity and bounded outbound movement, separate one-slot infrastructure scheduler, one-shot guarded job readiness and work advancement, six-second actual pole activation and once-only two-ingot commit. No synthetic electrical allocation, no network registration/link, no Main or Press contract/shared legacy scheduler/escrow changes. Controlled cancellation after handoff revokes slot and retains exact bill pending B3-C; invalid identity/site loss quarantines without automatic refund. Builder remains at original site on completion or cancellation until B3-C physical terminal return/recovery; no repeat mission or completed-node registration/deferred link yet. New F6 res://tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.tscn, 10 labeled sections A–J, UNRUN. Prior fixture source unchanged, earlier default-off modes preserved but need compatibility rerun. Implementation uses dedicated scheduler/escrow and a second instance of isolated drone visual class rather than generalizing Press services; direct API guards, not a security sandbox against arbitrary script mutation. Local Godot parser/runtime not independently executed.

2026-12-01: Developer confirmed B3-A isolated F6 12/12 labeled sections passed locally in Godot, expected b0a8b33. Historical tracked acceptance 83 suites / 1106 expected sections plus supplemental 5/54; no fresh full regression. Local HEAD and logs not independently inspected. B3-B1 candidate implements one exact guarded pole site (no site power requirement; materials/worker gates closed), owned-site-only footprint exclusion with fresh root revalidation, real hub inventory stock reservation and exact two-ingot pickup, bounded physical logistics entity movement, staged buffer delivery and original empty berth return even under electrical outage. Separate owner and guarded job subclass, dedicated isolated drone entity; no existing Press contract/worker/scheduler/escrow code modified. Existing B3-A test source unchanged; its isolated scope now has inert default-off owner, drone and buffer. New F6 res://tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.tscn, 8 labeled sections A–H, UNRUN. B3-B1 supports pre-pickup cancellation; loaded/staged loss quarantines preserving custody. No builder, escrow seal, slot admission, work, completed pole registration, loaded/staged cancellation recovery or repeat mission yet. The approved plan requires review before broadening exact specialized Press contracts: narrow independent extension lane chosen instead; next checkpoint must implement guarded escrow/slot/builder integration and review recovery semantics without weakening existing services. No Main, accepted fixture files or historical manifest changes. Local parser/runtime not independently executed.

2026-12-01: Developer approved C5P-B3 as scoped, starting B3-A only. Implementation candidate adds an isolated default-off exact-scope bounded pole placement policy and inert scope scene; canonical 1x1 pole/two-ingot/six-second definition, configured endpoint mutual range, original intact rooted hub, completed registered physical relay path independent of electrical state, nearest deterministic anchor, normal grid and layer-3 collision/blueprint overlap checks, single immutable placement admission token with live revalidation. No job created, no power exemption applied to a job, no drone motion, materials, scheduler or network mutation. New F6 res://tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.tscn, 12 labeled sections A–L, UNRUN. Existing B2c runtime and accepted fixtures, Main and historical manifest unchanged. Godot parser/runtime not independently executed. B3-A only validates unoccupied prospective placement; future B3-B needs exact owned-site exclusion and controlled material/worker readiness, not a caller-provided clearance bypass. The new policy treats canonical real direct-child completed scene instances as pre-existing structures; construction-produced relay provenance and sequential registration/link completion are B3-C work. Default-off latch is immutable after successful configuration; one pin per policy instance; no generic bootstrap or catalog integration. B2c accepted 61/812 distinct targeted gate, historical tracked 82/1094 plus supplemental 5/54 unchanged. B3-B/C/D remain pending.

2026-11-30: Developer confirmed final C5P-B2c compatibility Wave 5 all 8/8 F6 scenes passed locally in Godot against 91 manifest-expected sections. C5P-B2c CLOSED / ACCEPTED within scoped isolated and targeted gate: fresh compatibility 60/60 suites / 804/804 expected sections (15/246 + 15/204 + 15/184 + 7/79 + 8/91); isolated foundation 7/7, runtime 10/10 and edge 8/8 accepted separately. Foundation and runtime are already included in the compatibility denominator; combined distinct verification 61 suites / 812 expected sections. Historical tracked cumulative unique acceptance remains 82 suites / 1094 expected sections, with five supplemental legacy suites / 54 sections separately accepted outside that historical manifest. Not a full fresh regression. Expected runtime through e0457c3; local HEAD and individual logs not independently inspected. Known partial admission/unload/seal failure and exhaustive service-replacement limitations remain; external unticketed cancellation quarantined. No Main or interactive integration acceptance. Scoped C5P-B3 power extension construction proposal prepared for explicit approval: [B3 plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B3_PLAN.md). Documentation only; no gameplay, existing fixture or historical manifest changes. C5P-C and C5B remain pending.

2026-11-30: Developer confirmed C5P-B2c compatibility Wave 4 all 7/7 F6 scenes passed locally in Godot against 79 manifest-expected sections. Waves 1–4 now accepted: fresh targeted compatibility progress 52/60 suites and 713/804 expected sections. Isolated B2c foundation 7/7, runtime 10/10 and edge 8/8 remain accepted; historical cumulative unique acceptance remains 82 suites / 1094 expected sections, not a fresh full regression. Expected runtime through e0457c3 plus documentation checkpoints; local HEAD and individual logs not independently inspected. Final Wave 5 ready: 8 suites / 91 expected sections; on acceptance cumulative 60/60 and 804/804, plus the separately accepted 8-section edge suite for 61 distinct suites / 812 expected sections. Five supplemental legacy suites remain outside the historical manifest. No gameplay, existing test, historical manifest or Main changes. B3 extensions remain gated on B2c compatibility acceptance and separate approval. Known limitations remain unchanged; no interactive integration acceptance. [B2c compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md).

2026-11-30: Developer confirmed C5P-B2c compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 184 manifest-expected sections. Waves 1–3 now accepted: fresh targeted compatibility progress 45/60 suites and 634/804 expected sections. Isolated B2c foundation 7/7, runtime 10/10 and edge 8/8 remain accepted; historical cumulative unique acceptance remains 82 suites / 1094 expected sections, not a fresh full regression. Expected runtime through e0457c3 plus documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 4 ready: 7 suites / 79 expected sections; on acceptance cumulative 52/60 and 713/804. Wave 5 pending (8/91). No gameplay, existing test, historical manifest or Main changes. B3 extensions remain gated on B2c compatibility acceptance and separate approval. Known limitations remain unchanged; no interactive integration acceptance. [B2c compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md).

2026-11-30: Developer confirmed C5P-B2c compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 204 manifest-expected sections. Waves 1–2 now accepted: fresh targeted compatibility progress 30/60 suites and 450/804 expected sections. Isolated B2c foundation 7/7, runtime 10/10 and edge 8/8 remain accepted; historical cumulative unique acceptance remains 82 suites / 1094 expected sections, not a fresh full regression. Expected runtime through e0457c3 plus documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 3 ready: 15 suites / 184 expected sections; on acceptance cumulative 45/60 and 634/804. Waves 4–5 pending (7/79, 8/91). No gameplay, existing test, historical manifest or Main changes. B3 extensions remain gated on B2c compatibility acceptance and separate approval. Known limitations remain unchanged; no interactive integration acceptance. [B2c compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md).

2026-11-30: Developer confirmed C5P-B2c compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 manifest-expected sections. Fresh targeted compatibility progress 15/60 suites and 246/804 expected sections. Isolated B2c foundation 7/7, runtime 10/10 and edge 8/8 remain accepted; historical cumulative unique acceptance remains 82 suites / 1094 expected sections, not a fresh full regression. Expected runtime through e0457c3 plus documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 2 ready: 15 suites / 204 expected sections; on acceptance cumulative 30/60 and 450/804. Waves 3–5 pending (15/184, 7/79, 8/91). No gameplay, existing test, historical manifest or Main changes. B3 extensions remain gated on B2c compatibility acceptance and separate approval. Known limitations remain unchanged; no interactive integration acceptance. [B2c compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md).

2026-11-30: Developer confirmed C5P-B2c edge-case isolated F6 all 8/8 labeled sections A–H passed locally in Godot, expected runtime through e0457c3. Foundation 7/7 and runtime 10/10 accepted separately; combined B2c isolated 3 suites / 25 expected sections. Historical cumulative unique acceptance 82 suites / 1094 expected sections (81/1086 + 1/8), not fresh full regression. Local HEAD and individual logs not independently inspected.

Targeted compatibility PENDING 60 unique suites / 804 expected sections in five waves (15/246, 15/204, 15/184, 7/79, 8/91). Retain all previous 50 B2b-3B gate suites / 696 sections, add foundation and runtime reruns (2/17), three related historical readiness/logistics/power suites (3/37), and five foundational legacy job/lifecycle/site/universal-site/slot suites outside the tracked C5A 73-suite manifest (5/54). Edge suite 1/8 is separately accepted against the same expected runtime; combined distinct gate on success 61 suites / 812 sections, not 63/829 (foundation/runtime overlap). The five extra legacy suites are supplemental to the historical manifest; do not silently count them in the 82/1094 tracked cumulative baseline. Full fresh regression C5P-C remains pending. No gameplay, accepted tests, historical manifest or Main changes. B3 remains gated on B2c compatibility acceptance and separate approval. [B2c compatibility manifest](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_COMPATIBILITY.md). Known limits: partial admission, partial unload and unexpected receipt-seal failures not fault-injected; external unticketed cancellation quarantined, not a general recovery guarantee. Isolated edge verifies foreign power authority but not every possible service replacement or failure. No Main or interactive integration acceptance.

2026-11-30: Developer confirmed C5P-B2c runtime isolated F6 10/10 labeled sections A–J passed locally in Godot following fixture-only WeakRef parser correction a050a9a; expected runtime a73b89c. Foundation 7/7 remains accepted. Historical cumulative unique acceptance 81 suites / 1086 expected sections (80/1076 + 1/10), not fresh regression. Individual logs and local HEAD not independently inspected. Edge candidate adds a narrow B2c-only escrow recovery guard for unapproved external cancellation during builder ownership and a separate isolated fixture (inherits accepted runtime helpers without changing them): res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_edge_test.tscn, 8 labeled sections A–H, UNRUN. Covers blocked escrow and destination capacity, nonterminal site loss, competing owner, foreign power authority, destroyed hub, unticketed external cancellation and synchronous grant/step reentry. No Main, previously accepted fixture, historical manifest or B3 extension changes. Local parser/runtime not independently run. After isolated edge pass, prepare targeted compatibility including foundation and runtime suites plus affected legacy construction suites; full fresh regression remains C5P-C.

2026-11-29: C5P-B2c runtime candidate adds separate default-off execution latch (requires accepted construction power latch; preserves foundation and 3B fixtures), bounded controller action guards, independent physical berth proof and actual power/slot guards, one-shot job grant/work, blackout parking and full docking before resume, genuine completion and physical terminal return, scoped cancellation and existing C4B/C3 recovery. New F6 res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.tscn, 10 labeled sections A–J, UNRUN. Local Godot parser/runtime not independently executed. Terminal capacity waits, wrong/replaced service and nonterminal lost-site fault cases require further dedicated verification before full B2c acceptance; external cancellation is not automatically handled. Main, previously accepted test files, historical manifest and B3 power extensions unchanged.

2026-11-29: Developer confirmed C5P-B2c foundation isolated F6 all 7/7 labeled sections A–G passed locally in Godot, expected runtime fd7d4ce. Historical cumulative isolated/compatibility acceptance becomes 80 suites / 1076 expected sections, not a fresh regression. Previous B2b-3B targeted 50/696 unchanged. Individual runtime logs and local HEAD not independently inspected. Full B2c remains open.

2026-11-29: Developer confirmed final C5P-B2b-3B compatibility Wave 4 all 4/4 F6 scenes passed locally in Godot against 51 expected sections. B2b-3B CLOSED / ACCEPTED within scoped isolated and targeted gate: 49/49 compatibility suites / 685/685 expected sections (15/246 + 15/204 + 15/184 + 4/51); isolated 1/11 accepted separately; combined targeted verification 50 suites / 696 expected sections. Historical cumulative unique acceptance remains 79 suites / 1069 expected sections, not fresh full regression. Expected runtime through ce805c1; local HEAD and individual logs not independently inspected. Unexpected partial admission, partial unload and receipt-seal failure not fault-injected; external unticketed C3 cancellation quarantined. [Scoped B2c construction drone power enforcement, parking and resumption proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2C_PLAN.md) prepared at caa697b, awaiting explicit approval: separate default-off latch, guarded bounded explicit B3 movement/work ticks, fresh actual seven-unit allocation and powered hub, exact physical arrival and slot, fail-closed job/scheduler authorization, independent physical empty return to original intact berth on outage, full docking before resumption, original escrow/progress preserved, real completion and terminal cancellation with actual freed-site proof and single C4B handback. No batteries or charging, no general fleet/reassignment, repairs/demolition, power extensions or Main integration. Documentation only; Main, gameplay, existing tests and historical manifest unchanged. B2c/B3/C5P-C/C5B pending.

2026-11-29: Developer confirmed C5P-B2b-3B compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 184 expected sections. Waves 1–2 previously accepted 30/450. Fresh targeted compatibility progress 45/49 suites and 634/685 expected sections; isolated 1 suite / 11 labeled sections accepted separately. Historical cumulative unique acceptance remains 79 suites / 1069 expected sections, not fresh full regression. Expected runtime through ce805c1; local HEAD and individual Wave 3 logs not independently inspected. Final Wave 4 (4 suites / 51 expected sections) ready. Unexpected partial admission, partial unload and receipt-sealing failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2c remains gated on compatibility acceptance and separate approval; builder movement/work and post-departure outage enforcement outside 3B.

2026-11-29: Developer confirmed C5P-B2b-3B compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 204 expected sections. Wave 1 previously accepted 15/246. Fresh targeted compatibility progress 30/49 suites and 450/685 expected sections; isolated 1 suite / 11 labeled sections accepted separately. Historical cumulative unique acceptance remains 79 suites / 1069 expected sections, not fresh full regression. Expected runtime through ce805c1; local HEAD and individual Wave 2 logs not independently inspected. Wave 3 (15/184) ready; Wave 4 (4/51) pending. Unexpected partial admission, partial unload and receipt-sealing failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2c remains gated on compatibility acceptance and separate approval; builder movement/work and post-departure outage enforcement outside 3B.

2026-11-29: Developer confirmed C5P-B2b-3B compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 expected sections. Fresh targeted compatibility progress 15/49 suites and 246/685 expected sections; isolated 1 suite / 11 labeled sections accepted separately. Historical cumulative unique acceptance remains 79 suites / 1069 expected sections, not fresh full regression. Expected runtime through ce805c1; local HEAD and individual Wave 1 logs not independently inspected. Wave 2 (15/204) ready; Waves 3 (15/184) and 4 (4/51) pending. Unexpected partial admission, partial unload and receipt-sealing failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2c remains gated on compatibility acceptance and separate approval; builder movement/work and post-departure outage enforcement outside 3B.

2026-11-29: Developer confirmed C5P-B2b-3B isolated F6 all 11/11 labeled sections A–K passed locally in Godot, including fresh actual seven-unit power authorization, guarded single-owner handoff, initial OUTBOUND assignment at original right berth, and terminal cancellation recovery after actual site deletion. Expected runtime through ce805c1; local HEAD and individual logs not independently inspected. Historical cumulative unique acceptance 79 suites / 1069 expected sections (78/1058 + 1/11), not fresh full regression. Targeted compatibility PENDING 49 suites / 685 expected sections in four waves (15/246, 15/204, 15/184, 4/51); [B2b-3B compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_COMPATIBILITY.md), commit 9f9727d. Combined gate on success 50 suites / 696 expected sections. Retain previous 48 compatibility suites plus isolated 3A (13 sections) because of shared B2/B3 controllers, worker, dock, contracts and scheduler. Unexpected partial admission, partial unload and receipt seal failure not fault-injected; external unticketed C3 cancellation quarantined. B2c requires compatibility acceptance and separate approval; nonterminal builder movement/work and post-departure outage enforcement remain outside 3B. Main, gameplay, accepted fixtures and historical manifest unchanged by this documentation checkpoint; no interactive integration acceptance.

2026-11-29: Developer approved C5P-B2b-3B only. Implementation candidate through ce805c1dcce304b42211dcbd94984f8ff72f14cb adds separate default-off enable_c5p_powered_handoff latched before B2 configuration; original B2a topology and fresh actual seven-unit allocation checks; inert builder demand registration; exact original escrow, receipt, dock, job and service checks; one-time B2 capture/owner transfer and ordered configure/dock/claim/assign action guards; explicit partial-admission quarantine retaining original ticket/owner/escrow; stop at initial OUTBOUND assignment at original right berth. Nonterminal builder motion, parking/resume and scheduler binding blocked until B2c. Pre-transfer C3 cancellation and powered at-berth C4B terminal handback use existing exact custody recovery paths. New isolated F6 res://tests/specialized_drone_powered_handoff_e3d5c6f_c5p_b2b3b_test.tscn has 11 labeled sections A–K, UNRUN. Covers prerequisites/3A-only opt-out, direct bypass denial, topology and forecast-only wait, generator/service outage, inadequate generation, wrong receipt/escrow/berths, duplicate authority, wrong demand, successful initial assignment/replay denial, pre-transfer cancellation and powered at-berth post-transfer cancellation across actual site deletion, destroyed hub. Actual parser/runtime execution unavailable here; expected sections counted from fixture. Unexpected partial admission quarantine, partial unload and unexpected receipt seal failure not fault-injected; terminal builder flight during outage after departure remains B2c scope; external unticketed C3 cancellation quarantined. Compare from ff3c859 to 03bdd3a and follow-up ce805c1 shows six runtime files changed, two new test files, no historical test/Main/manifest changes. Historical accepted baseline 78/1058 and 3A targeted gate 49/685 unchanged; no new acceptance until local isolated F6 then targeted compatibility. B2c/B3/C5P-C/C5B remain pending.

2026-11-29: Developer confirmed final C5P-B2b-3A compatibility Wave 4 all 3/3 F6 scenes passed locally in Godot against 38 expected sections. B2b-3A CLOSED / ACCEPTED within scoped isolated and targeted gate: 48/48 compatibility suites / 672/672 expected sections (15/246 + 15/204 + 15/184 + 3/38); isolated 1/13 accepted separately; combined targeted verification 49 suites / 685 expected sections. Historical cumulative unique acceptance remains 78 suites / 1058 expected sections, not fresh full regression. Expected runtime through fe88eeb and diagnostic-only bce7bc4; local HEAD and individual logs not independently inspected. Actual freed-site C2/C3 terminal material recovery verified in isolated 3A; defensive partial unload and unexpected receipt-seal failure not fault-injected, external unticketed C3 cancellation quarantined. [Scoped B2b-3B powered builder handoff proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3B_PLAN.md) prepared at 4aca05d, awaiting explicit approval: separate default-off flag, fresh actual seven-unit site allocation and powered hub, exact berth/receipt/escrow/owner checks, guarded single transfer and initial OUTBOUND assignment only, quarantine for unexpected partial admission, pre-transfer C3 cancellation and powered at-berth C4B handback verification. No new builder movement/work or blackout resume enforcement until B2c. Documentation only; Main, gameplay, existing tests and historical manifest unchanged. B2c/B3/C5P-C/C5B pending.

2026-11-29: Developer confirmed C5P-B2b-3A compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 184 expected sections. Waves 1–2 previously accepted 30/450. Fresh targeted compatibility progress 45/48 suites and 634/672 expected sections; isolated 1 suite / 13 labeled sections accepted separately. Historical cumulative unique acceptance remains 78 suites / 1058 expected sections, not fresh full regression. Expected runtime through fe88eeb, diagnostic-only bce7bc4 retained; local HEAD and individual Wave 3 logs not independently inspected. Actual multi-frame C2/C3 deletion and terminal recovery accepted in isolated scope. Final Wave 4 (3 suites / 38 expected sections) ready. Defensive partial unload and unexpected receipt seal failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2b-3B remains gated on compatibility acceptance and separate approval; B2c not implemented.

2026-11-29: Developer confirmed C5P-B2b-3A compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 204 expected sections. Wave 1 previously accepted 15/246. Fresh targeted compatibility progress 30/48 suites and 450/672 expected sections; isolated 1 suite / 13 labeled sections accepted separately. Historical cumulative unique acceptance remains 78 suites / 1058 expected sections, not fresh full regression. Expected runtime through fe88eeb, diagnostic-only bce7bc4 retained; local HEAD and individual Wave 2 logs not independently inspected. Actual multi-frame C2/C3 deletion and terminal recovery accepted in isolated scope. Wave 3 (15/184) ready; Wave 4 (3/38) pending. Defensive partial unload and unexpected receipt seal failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2b-3B remains gated on compatibility acceptance and separate approval; B2c not implemented.

2026-11-29: Developer confirmed C5P-B2b-3A compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 expected sections. Fresh targeted compatibility progress 15/48 suites and 246/672 expected sections; isolated 1 suite / 13 labeled sections accepted separately. Historical cumulative unique acceptance remains 78 suites / 1058 expected sections, not fresh full regression. Expected runtime through fe88eeb, diagnostic-only bce7bc4 retained; local HEAD and individual Wave 1 logs not independently inspected. Actual multi-frame C2/C3 deletion and terminal recovery accepted in isolated scope. Wave 2 (15/204) ready; Waves 3 (15/184) and 4 (3/38) pending. Defensive partial unload and unexpected receipt seal failure not fault-injected; external unticketed C3 cancellation quarantined. No gameplay, previously accepted tests, historical manifest or Main changes. B2b-3B remains gated on compatibility acceptance and separate approval; B2c not implemented.

2026-11-29: Developer confirmed C5P-B2b-3A isolated F6 all 13/13 labeled sections passed locally in Godot 4.6.2; screenshot shows final summary and Section F terminal recovery ticks 0–80, original site freed, stock restored 15, staging/cargo/escrow zero and drone rearmed at original berth. Earlier stop after E was incomplete execution, not a confirmed assertion failure; diagnostic-only bce7bc4 retained, no runtime change required. Expected runtime through fe88eeb; local HEAD not independently inspected. Actual multi-frame C2/C3 deletion and terminal recovery accepted within isolated scope. Historical cumulative unique acceptance 78 suites / 1058 expected sections (77/1045 + 1/13), not a fresh full regression. Targeted compatibility PENDING 48 suites / 672 expected sections in four waves (15/246, 15/204, 15/184, 3/38); [B2b-3A compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3A_COMPATIBILITY.md), commit 4b20734. Combined gate on success 49/685. Defensive partial unload and unexpected receipt seal failure not fault-injected; external unticketed C3 cancellation quarantined. B2b-3B requires compatibility acceptance and separate approval. Main, gameplay, accepted fixtures and historical manifest unchanged by this checkpoint; no interactive integration acceptance.

2026-11-28: Developer approved C5P-B2b-3A only. Implementation candidate through fe88eeb544ef199787466b80b9a30312a232bcb2 adds default-off staged custody requiring prior C5P flags, original C2 terminal proof retained over actual site deletion, anchored C3 custody ticket/escrow, controller action guards for sealing/capture/empty return/physical recovery, intact hub physical-only staged cargo enrollment, exact original escrow refund, and explicit receipt-seal quarantine. B2b-3B remains closed: builder transfer and direct claim denied in 3A mode; no new builder work/B2c. New F6 res://tests/specialized_drone_staged_custody_e3d5c6f_c5p_b2b3a_test.tscn has 13 labeled sections A–M, UNRUN. Fixture awaits process_frame twice and checks original weakref null before C2/C3 recovery; subsequent recovery ticks span frames. Includes service/generator outage, escrow wait, original destination, capacity, bypass, moved/destroyed hub, nonterminal loss, inert configured builder, legacy opt-out. No Godot parser/runtime execution independently performed. Unexpected receipt seal failure and defensive partial unload quarantine not fault-injected; explicit controller C3 cancellation only, external un-ticketed cancellation quarantines. No new acceptance until local F6; historical 77 suites / 1045 expected sections and B2b-2 48/672 targeted gate remain unchanged. Compare from 78f3174 to fe88eeb showed seven runtime scripts modified and two new fixture files, no existing tests or Main changes. After isolated pass prepare targeted compatibility, then separate 3B approval.

2026-11-28: Developer confirmed final C5P-B2b-2 compatibility Wave 4 all 2/2 F6 scenes passed locally in Godot against 23 expected sections. B2b-2 CLOSED / ACCEPTED within scoped isolated and targeted gate: 47/47 compatibility suites / 657/657 expected sections (15/246 + 15/204 + 15/184 + 2/23); isolated 1/15 accepted separately; combined fresh targeted verification 48 suites / 672 expected sections. Historical cumulative unique acceptance remains 77 suites / 1045 expected sections, not fresh full regression. Expected runtime d8835bc with fixture assertions 9cdd970 and documentation checkpoints; local HEAD and logs not independently inspected. [B2b-3 staged custody and powered builder handoff proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B3_PLAN.md) prepared at 2dfb053; proposed 3A custody and actual multi-frame deletion verification, then 3B powered handoff, each gated by separate approval and local tests. Defensive partial unload not force-injected; interactive integration remains gated on actual deletion/custody verification. B2c/B3/C5P-C/C5B pending. Documentation only; Main, gameplay, existing tests and historical manifest unchanged.

2026-11-28: Developer confirmed C5P-B2b-2 compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 184 expected sections. Waves 1 and 2 previously accepted 30/450. Fresh targeted compatibility progress 45/47 suites and 634/657 expected sections; isolated 1 suite / 15 labeled sections accepted separately. Historical cumulative unique acceptance remains 77 suites / 1045 expected sections, not fresh full regression. Expected runtime d8835bc with regression fixture assertions 9cdd970 and documentation checkpoints; local HEAD and individual logs not independently inspected. Final Wave 4 (2 suites / 23 sections) ready. Actual freed-site multi-frame lifecycle remains a separate pre-integration requirement; defensive partial unload not force-injected. No gameplay, previously accepted tests, historical manifest or Main changes; B2b-3 remains gated on compatibility acceptance and separate approval.

2026-11-28: Developer confirmed C5P-B2b-2 compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 204 expected sections. Wave 1 previously accepted 15/246. Fresh targeted compatibility progress 30/47 suites and 450/657 expected sections; isolated 1 suite / 15 labeled sections accepted separately. Historical cumulative unique acceptance remains 77 suites / 1045 expected sections, not fresh full regression. Expected runtime d8835bc with regression fixture assertions 9cdd970 and documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 3 (15/184) ready; Wave 4 (2/23) pending. Actual freed-site multi-frame lifecycle remains a separate pre-integration requirement; defensive partial unload not force-injected. No gameplay, previously accepted tests, historical manifest or Main changes; B2b-3 remains gated on compatibility acceptance and separate approval.

2026-11-28: Developer confirmed C5P-B2b-2 compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 expected sections. Fresh targeted compatibility progress 15/47 suites and 246/657 expected sections; isolated 1 suite / 15 labeled sections accepted separately. Historical cumulative unique acceptance remains 77 suites / 1045 expected sections, not fresh full regression. Expected runtime d8835bc with regression fixture assertions 9cdd970 and documentation checkpoints; local HEAD and individual logs not independently inspected. Wave 2 (15/204) ready, Waves 3 (15/184) and 4 (2/23) pending. Actual freed-site multi-frame lifecycle remains a separate pre-integration requirement; defensive partial unload not force-injected. No gameplay, previously accepted tests, historical manifest or Main changes; B2b-3 remains gated on compatibility acceptance and separate approval.

2026-11-28: Developer confirmed C5P-B2b-2 isolated F6 all 15/15 labeled sections passed locally in Godot following runtime correction d8835bc and additional assertions 9cdd970, expected checkout through e6e9a1f. Local HEAD and individual logs not independently inspected. Historical cumulative unique acceptance 77 suites / 1045 expected sections (76/1030 + 1/15), not fresh full regression. Targeted compatibility PENDING 47 suites / 657 expected sections in four waves (15/246, 15/204, 15/184, 2/23); guide [B2b-2 compatibility](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_COMPATIBILITY.md), commit 0e2cbfe. Actual freed-site multi-frame lifecycle remains a pre-integration verification requirement; defensive partial unload not force-injected. B2b-3/B2c/B3 remain gated on compatibility and separate approvals. Documentation only; Main, runtime, accepted tests and historical manifest unchanged.

2026-11-28: B2b-2 guard follow-up pins exact worker receiver references, requires original terminal proof, checks admitted recovery docks and loaded physical tick ownership; isolated fixture expanded to 15 labeled sections (prerequisite rejection, destroyed hub and arrival cancellation). UNRUN. Defensive partial-unload quarantine is implemented but not force-injected: normal synchronous capacity preflight prevents a short write; no production fault injection hook added. Freed original site remains quarantined rather than inventing lost-site recovery. No gameplay beyond B2b-2; accepted baseline unchanged.

2026-11-28: C5P-B2b-2 implementation candidate: separate default-off loaded suspension, pre-debit receiver pinning, delivery/unload authorization, physical loaded return/parking/resume, terminal C2 recovery during outage. New F6 res://tests/specialized_drone_loaded_suspension_e3d5c6f_c5p_b2b2_test.tscn has 12 labeled sections UNRUN. Partial unload is quarantined, not reconciled. B2b-3, B2c and B3 not implemented. Historical 76/1030 unchanged; Main and existing tests preserved.

2026-11-28: Developer confirmed final C5P-B2b-1 compatibility Wave 4 1/1 F6 scene / 11/11 labeled sections passed locally in Godot. B2b-1 CLOSED / ACCEPTED: targeted 46/46 suites / 645/645 expected sections (15/246 + 15/204 + 15/184 + 1/11); isolated 1 suite / 12/12 sections accepted separately; fresh B2b-1 verification 47 suites / 657 expected sections. Historical cumulative unique acceptance remains 76/1030, not fresh full regression. Expected runtime ba5d179 plus documentation-only checkpoints; local HEAD and individual logs not independently inspected. B2b-2 implementation awaits explicit approval of docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B2_PLAN.md; B2b-3/B2c/B3/C5P-C/C5B/Main integration pending. Documentation only; no gameplay, existing tests, historical manifest or Main changes.

2026-11-28: Developer confirmed C5P-B2b-1 compatibility Wave 3 all 15/15 F6 scenes passed locally in Godot against 184 expected sections. Fresh targeted compatibility progress 45/46 suites and 634/645 expected sections; isolated 1 suite / 12 labeled sections accepted separately. Cumulative historical unique acceptance remains 76 suites / 1030 sections, not fresh full regression. Runtime expected ba5d179 plus documentation-only checkpoints; local HEAD and logs not independently inspected. Final Wave 4 (1 suite / 11 labeled sections, B2a power authorization) pending. No gameplay, existing tests, historical manifest or Main changes; B2b-2/B2b-3/B2c/B3 remain blocked pending acceptance and separate approval.

2026-11-27: Developer confirmed C5P-B2b-1 compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 204 manifest-expected sections. Fresh targeted compatibility progress 30/46 suites and 450/645 expected sections; isolated 1 suite / 12 labeled sections accepted separately. Cumulative historical unique acceptance remains 76 suites / 1030 sections, not fresh full regression. Runtime expected ba5d179 plus documentation-only checkpoints; local HEAD and logs not independently inspected. Wave 3 (15/184) and Wave 4 (1/11) pending. No gameplay, existing tests, historical manifest or Main changes; B2b-2/B2b-3/B2c/B3 remain blocked pending acceptance and separate approval.

2026-11-27: Developer confirmed C5P-B2b-1 compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 manifest-expected sections. Fresh targeted compatibility progress 15/46 suites and 246/645 expected sections; isolated 1 suite / 12 labeled sections accepted separately. Cumulative historical unique acceptance remains 76 suites / 1030 sections, not fresh full regression. Runtime expected ba5d179 plus documentation-only checkpoints; local HEAD and logs not independently inspected. Wave 2 (15/204), Wave 3 (15/184) and Wave 4 (1/11) pending. No gameplay, existing tests, historical manifest or Main changes; B2b-2/B2b-3/B2c/B3 remain blocked pending acceptance and separate approval.

2026-11-27: Developer confirmed C5P-B2b-1 isolated F6 all 12/12 labeled sections passed locally in Godot against expected runtime ba5d179cce1bf01a2580d16036183b29724920df; local HEAD/logs not independently inspected. Cumulative historical unique acceptance 76 suites / 1030 sections, not fresh full regression. Targeted compatibility 46 suites / 645 expected sections pending in 4 waves. B2b-2/B2b-3/B2c/B3 blocked pending acceptance and respective approval. No gameplay, existing tests, historical manifest or Main changes.

2026-11-27: C5P-B2b-1 candidate implements opt-in empty suspension, exact claim release, original lease and physical berth, power-gated reserve/launch/advance/collect, stock retry and cancellation. New isolated F6 res://tests/specialized_drone_empty_suspension_e3d5c6f_c5p_b2b1_test.tscn: 11 labeled sections UNRUN. B2b-2 loaded suspension, B2b-3 handoff, B2c and B3 not implemented. Historical 75/1018 unchanged; Main and accepted tests preserved.

2026-11-27: Developer confirmed final C5P-B2a compatibility Wave 2 10/10 F6 scenes and 121/121 expected sections (including B1 labeled sections). B2a CLOSED / ACCEPTED: targeted 22/22 suites / 296/296 expected sections (12/175 + 10/121); isolated 1 suite / 11/11 labeled sections accepted separately; fresh B2a 23 suites / 307 expected sections. Historical unique coverage 75/1018, not fresh full regression. Expected runtime 967bc44 plus documentation checkpoints; local HEAD and individual logs not independently inspected. B2b implementation awaits explicit approval of docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2B_PLAN.md; B2c/B3/C5P-C/C5B/Main integration pending. Documentation only; no gameplay, existing tests or historical manifest changes.

2026-11-27: Developer confirmed C5P-B2a compatibility Wave 1 all 12/12 F6 scenes passed locally in Godot against 175 manifest-expected sections. Fresh targeted compatibility progress 12/22 suites and 175/296 expected sections; isolated 1 suite / 11 labeled sections accepted separately. Cumulative historical unique acceptance remains 75 suites / 1018 sections, not fresh full regression. Runtime expected 967bc44 plus documentation-only checkpoints; local HEAD and logs not independently inspected. Final Wave 2 (10 suites / 121 expected sections, including B1 labeled sections) pending. No gameplay, existing tests, historical manifest or Main changes. C5P-B2b/B2c/B3 remain blocked pending acceptance and separate approval.

2026-11-27: Developer confirmed C5P-B2a isolated F6 all 11/11 labeled sections passed locally in Godot against candidate runtime 967bc44e9c89d593f1dc7833e5710bec35f7f996; local HEAD/logs not independently inspected. Cumulative historical unique acceptance 75 suites / 1018 sections; not fresh full regression. Targeted compatibility 22 suites / 296 expected sections pending in two waves. B2b/B2c/B3 blocked; no gameplay, existing tests, historical manifest or Main changes.

2026-11-27 — C5P-B2a candidate: isolated opt-in power authorization snapshot and early authentic pole registration/reuse implemented. B2b suspension and B2c work enforcement NOT implemented. New F6 scene res://tests/specialized_drone_power_authorization_e3d5c6f_c5p_b2a_test.tscn has 11 provisional labeled sections, UNRUN. B1 accepted 44/616 fresh targeted including isolated; historical unique 74/1007 unchanged. Main and existing tests unchanged; approval for later stages pending.

2026-11-27: Developer confirmed final C5P-B1 compatibility Wave 3 all 13/13 F6 scenes passed locally against 161 manifest-expected sections. B1 CLOSED / ACCEPTED: targeted compatibility 43/43 suites, 606/606 sections (15/246 + 15/199 + 13/161); isolated 1 suite / 10/10 sections accepted separately; fresh B1 verification 44 suites / 616 sections. Historical cumulative unique coverage 74/1007, not a fresh full regression. Runtime expected 1b3908f plus documentation-only checkpoints; local HEAD and logs not independently inspected. C5P-B2 implementation awaits explicit approval of docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B2_PLAN.md; B3, C5P-C, revised C5B and Main integration remain pending. No gameplay, existing tests, historical manifest or Main changes.

2026-11-27: Developer confirmed C5P-B1 compatibility Wave 2 all 15/15 F6 scenes passed locally in Godot against 199 manifest-expected sections. Targeted fresh compatibility progress 30/43 suites and 445/606 sections; isolated 1/10 remains accepted separately; cumulative historical unique coverage unchanged at 74/1007. Runtime expected 1b3908f plus documentation-only checkpoints; local HEAD and individual logs not independently inspected. Final Wave 3 (13/161) pending. No gameplay, existing tests, manifest or Main changes; C5P-B2/B3 not started.

2026-11-27: Developer confirmed C5P-B1 compatibility Wave 1 all 15/15 F6 scenes passed locally in Godot against 246 manifest-expected sections. Targeted fresh compatibility progress 15/43 suites and 246/606 sections; isolated 1/10 remains accepted separately; cumulative historical unique coverage unchanged at 74/1007. Runtime expected 1b3908f plus documentation-only checkpoints; local HEAD and individual logs not independently inspected. Wave 2 (15/199) and Wave 3 (13/161) pending. No gameplay, existing tests, manifest or Main changes; C5P-B2/B3 not started.

2026-11-27: Developer confirmed all 10/10 isolated C5P-B1 F6 labeled sections passed locally after freed-object guard correction at 1b3908f7e23820cbea8d69c78742c3a30fdc1578 (local HEAD and logs not independently inspected). Isolated acceptance only. Historical 73/997 plus new isolated 1/10 = cumulative unique 74/1007, not fresh full regression. Targeted compatibility gate: 43 existing suites / 606 manifest-expected sections in 3 waves; all pending. No gameplay, existing tests, historical manifest or Main changes. B2/B3 remain blocked pending B1 compatibility acceptance and separate implementation approval.

### 2026-11-27 — C5P-B1 candidate implementation; local F6 pending

Approved isolated battery-independent worker/dock/route mode implemented as candidate; legacy default preserved, B2/B3 follow-on stages not authorized. [B1 test and implementation notes](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_B1.md). New ten-section fixture UNRUN; historical accepted baseline remains 73/997. Main and prior tests preserved. No new acceptance.


### 2026-11-26 — C5P-A simplified drone power design checkpoint

C5A remains developer-confirmed 73/73 suites / 997/997 manifest-expected sections; manifest independently recounted. C5B original battery-dependent sandbox proposal is on hold. Targeted read-only source audit at 36cdef6fab1bd9815986dfe925ce434b57c11a8a identified battery coupling in worker movement, discovery/reservations/recovery, B2/B3, docking and dispatch; pre-delivery power cannot depend on escrow-gated allocation. [C5P-A audit and scoped implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5P_AUDIT.md) awaits explicit implementation approval. Approved direction: automated drones use destination/site power, not individual batteries/charging/path coverage; suspend on outage, preserve original cargo/escrow/progress, physically return and resume. Power extensions need no site power, but must be within valid completed network link range; scoped bootstrap/restoration exception proposed. Future backlog: construction drones repair surviving buildings automatically, free time-limited default with optional material cost; configurable per-world demolition refund 0–100% (recommended custom default 100%), stored inventory recovered separately, unconsumed cancellation materials returned, no enemy-destruction construction refund by default; world difficulty settings and player-controlled exploration batteries later. No gameplay, Main, accepted tests or manifest changes; no new Godot runs or accepted counts. Next: approve staged C5P implementation, isolated tests, compatibility/full regression, revised C5B, then separate Main review.


### 2026-11-26 — C5A FULL FRESH REGRESSION ACCEPTED; C5B proposal ready

2026-11-26: Developer confirmed C5A Wave 4 13/13 F6 scenes passed locally in Godot against 161 manifest-expected sections. Waves 1–3 previously accepted 20/245, 20/333, 20/258. C5A FRESH FULL REGRESSION ACCEPTED: 73/73 unique suites and 997/997 manifest-expected sections (20+20+20+13; 245+333+258+161). Supersedes B4 fresh 68/923; cumulative unique accepted baseline remains 73/997. Runtime revision expected C4B implementation bed2c8dd4189d5fc1c2a9572134e5ef761a1723c plus documentation checkpoints; local HEAD and individual assertion logs not independently inspected. C5B interactive sandbox implementation proposal ready for explicit approval; smoke and manual checks PENDING. Main, existing runtime, accepted scenes/tests, manifest, local edits and draft PR #1 preserved; no merge. [C5B sandbox implementation proposal](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_PLAN.md).


### 2026-11-26 — C5A Wave 3 ACCEPTED; final Wave 4 ready

2026-11-26: Developer confirmed C5A Wave 3 all 20/20 F6 scenes passed locally in Godot against 258 manifest-expected sections. Waves 1 and 2 remain accepted 20/245 and 20/333. Fresh C5A progress 60/73 suites and 836/997 expected sections; cumulative unique accepted baseline 73/997 unchanged. Runtime revision expected to remain C4B implementation bed2c8dd4189d5fc1c2a9572134e5ef761a1723c plus documentation checkpoints; actual local HEAD and assertion logs not independently inspected. Final Wave 4: 13 scenes / 161 expected sections PENDING; on acceptance fresh progress 73/73 and 997/997. C5B manual sandbox implementation/verification pending separate approval. No gameplay, manifest, existing tests or Main changes. Draft PR #1 remains unmerged.


### 2026-11-26 — C5A Wave 2 ACCEPTED; Wave 3 ready

2026-11-26: Developer confirmed C5A Wave 2 all 20/20 F6 scenes passed locally in Godot against 333 manifest-expected sections. Wave 1 remains accepted 20/245. Fresh C5A progress 40/73 suites and 578/997 expected sections; cumulative unique accepted baseline 73/997 unchanged. Runtime revision expected to remain C4B implementation bed2c8dd4189d5fc1c2a9572134e5ef761a1723c plus documentation checkpoints; actual local HEAD and assertion logs not independently inspected. Wave 3: 20 scenes / 258 expected sections PENDING; on acceptance fresh progress 60/73 and 836/997. Wave 4 and C5B manual sandbox implementation/verification pending. No gameplay, manifest, existing tests or Main changes. Draft PR #1 remains unmerged.


### 2026-11-26 — C5A Wave 1 ACCEPTED; Wave 2 ready

2026-11-26: Developer confirmed C5A Wave 1 all 20/20 F6 scenes passed locally in Godot against 245 manifest-expected sections, using C5 manifest prepared at 5f32bd84fa9f973381f22754884649a82753352e. Fresh C5A progress 20/73 suites and 245/997 expected sections; cumulative unique accepted baseline 73/997 unchanged. Runtime revision expected to remain C4B implementation bed2c8dd4189d5fc1c2a9572134e5ef761a1723c plus documentation checkpoints; actual local HEAD and assertion logs not independently inspected. Wave 2: 20 scenes / 333 expected sections PENDING; on acceptance fresh progress 40/73 and 578/997. Waves 3–4 and C5B manual sandbox implementation/verification pending. No gameplay, manifest, existing tests or Main changes. Draft PR #1 remains unmerged.


### 2026-11-25 — C4B FULLY ACCEPTED; C5 verification prepared

Developer confirmed C4B compatibility 53/53 F6 scenes passed locally against 751 manifest-expected sections on 2026-11-25, following isolated 14/14. C4B FULLY ACCEPTED: 54 gate scene runs / 765 associated sections; compatibility overlaps prior accepted coverage. Unique accepted coverage 73 suites / 997 expected sections; last fresh full regression B4 68/923. Assistant did not run Godot or inspect assertion logs. C5A fresh full 73/997 regression PENDING. C5B manual playable verification requires a separately approved isolated harness; existing specialized scene is inert B1 by default, has no player-facing controls or camera, and B2/B3/C stages require explicit fixture setup and manual ticks. No C5 gameplay or harness implementation yet; no manual acceptance. [C5 verification plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5_PLAN.md). Documentation-only checkpoint; Main, existing gameplay, accepted scenes/tests, local edits and draft PR #1 preserved.


### 2026-11-25 — C4B isolated ACCEPTED; compatibility PENDING

Developer confirmed C4B isolated F6 14/14 labeled sections passed locally in Godot against implementation commit bed2c8dd4189d5fc1c2a9572134e5ef761a1723c on 2026-11-25. Cumulative unique accepted coverage 73 suites / 997 expected sections (B4 68/923 + C1 1/12 + C2 1/16 + C3 1/18 + C4A 1/14 + C4B 1/14); last fresh full regression remains B4 68/923. C4B targeted compatibility 53 existing suites / 751 manifest-expected sections PENDING; reruns overlap accepted coverage. Assistant did not run Godot or inspect individual assertion logs. C5 gated on local compatibility acceptance; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. [Compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_COMPATIBILITY.md).


### 2026-11-25 — C4B implementation staged; F6 PENDING

Developer approved C4B. Implemented default-off terminal builder cancellation at C4A flight/work/parking/parked including resume, exact revoked builder-bearing receipt, coordinator cleanup, metered empty right berth retirement without recharge, one B3→B2 token hand-back, original C3 custody ticket/escrow and existing physical recovery/finite charging. New isolated F6 res://tests/specialized_drone_builder_cancel_e3d5c6f_c4b_test.tscn 14 labeled sections A–N PENDING local execution. No assistant Godot run. Explicit controller cancel only; no generalized reroute, dynamic relocation or source destruction; retired builder stays DOCKED and disabled, retains charging registration history but cannot charge. Accepted baseline 72/983; fresh B4 68/923. Main and prior scenes/tests unchanged. C5 gated.


### 2026-11-25 — C4A FULLY ACCEPTED; C4B proposal

Developer confirmed C4A compatibility 40/40 F6 scenes passed locally against 581 manifest-expected sections on 2026-11-25, following isolated 14/14. C4A FULLY ACCEPTED: 41 gate scene runs / 595 associated sections; 40/581 overlap prior accepted coverage. Unique accepted coverage 72 suites / 983 expected sections; last fresh full B4 68/923 remains distinct. Assistant did not run Godot or inspect assertion logs. C4B awaits explicit implementation approval. [C4B implementation plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4B_PLAN.md). Documentation-only checkpoint; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. No C4B gameplay or F6 fixture yet.


### 2026-11-25 — C4A isolated ACCEPTED; compatibility PENDING

Developer confirmed C4A isolated F6 14/14 labeled sections passed locally in Godot against implementation commit 18391041722c4ae2fc4ff4f92645f7930b43f4b0 on 2026-11-25. Cumulative unique accepted coverage 72 suites / 983 expected sections (B4 68/923 + C1 1/12 + C2 1/16 + C3 1/18 + C4A 1/14); last fresh full regression remains B4 68/923. C4A targeted compatibility 40 existing suites / 581 manifest-expected sections PENDING; reruns overlap accepted coverage. Assistant did not run Godot or inspect individual assertion logs. C4B gated on local compatibility acceptance; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. [Compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4A_COMPATIBILITY.md).


### 2026-11-25 — C4A implementation staged; F6 PENDING

Developer approved C4A. Default-off specialized builder admission from C3 docked delivery, exact original custody ticket and one owner transfer, separate right berth finite registration on existing shared allocator, active receipt validation across queued/constructing/paused, physical blackout parking/resume with preserved progress/escrow and existing scheduler binding, normal completion and empty return. New isolated F6 res://tests/specialized_drone_builder_blackout_e3d5c6f_c4a_test.tscn 14 labeled sections A–N PENDING local execution. No assistant Godot run. Terminal cancellation/hand-back deferred C4B; no generalized dynamic site relocation or automatic reroute. Accepted baseline 71/969; fresh B4 68/923. Main and prior scenes/tests unchanged.


### 2026-11-25 — C3 FULLY ACCEPTED; C4 proposal

Developer confirmed C3 compatibility 44/44 F6 scenes passed locally against 623 manifest-expected sections on 2026-11-25, following isolated 18/18. C3 FULLY ACCEPTED: 45 gate scene runs / 641 associated sections; 44/623 overlap prior accepted coverage. Unique accepted coverage 71 suites / 969 expected sections; last fresh full B4 68/923 remains distinct. Assistant did not run Godot or inspect assertion logs. C4 awaits explicit implementation approval. [C4 implementation plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C4_PLAN.md). Documentation-only checkpoint; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. No C4 gameplay or F6 fixtures yet.


### 2026-11-25 — C3 isolated ACCEPTED; compatibility PENDING

Developer confirmed C3 isolated F6 18/18 labeled sections passed locally in Godot against implementation commit 33ddb5288f51b8c3dd45c2d36cf999a8980cd8c1 on 2026-11-25. Cumulative unique accepted coverage 71 suites / 969 expected sections (B4 68/923 + C1 1/12 + C2 1/16 + C3 1/18); last fresh full regression remains B4 68/923. C3 targeted compatibility 44 existing suites / 623 manifest-expected sections PENDING; reruns overlap accepted coverage. Assistant did not run Godot or inspect individual assertion logs. C4 gated on local compatibility acceptance; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. [Compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_COMPATIBILITY.md).


### 2026-11-25 — C3 implementation staged; F6 PENDING

Developer approved C3; implementation staged with default-off exact specialized controller, original custody audit, escrow refund/retry, terminal empty return, existing staged recovery transport without dispatcher, whole-route destination capacity forecast and protected physical pickup/deposit. Invalid destination during staged mission deliberately waits with existing claim and custody; automatic rerouting/deleted destination before deposit not implemented. Home after deposit independent of dock. Explicit controller cancellation captures ticket before job.cancel; external direct job.cancel without capture is not integrated. New isolated F6 res://tests/specialized_drone_staging_recovery_e3d5c6f_c3_test.tscn 18 labeled sections A–R PENDING local execution. No assistant Godot run. Accepted baseline 70/951; fresh B4 68/923. Main and prior scenes/tests unchanged. C4 remains gated.


### 2026-11-25 — C2 FULLY ACCEPTED; C3 proposal

Developer confirmed C2 compatibility 27/27 F6 scenes passed locally against 356 manifest-expected sections on 2026-11-25, following isolated 16/16. C2 FULLY ACCEPTED: 28 gate scene runs / 372 associated sections, 27/356 overlapping accepted coverage. Unique accepted coverage 70 suites / 951 expected sections; last fresh full B4 68/923 remains distinct. Assistant did not run Godot or inspect assertion logs. C3 plan awaits explicit implementation approval. [C3 implementation plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C3_PLAN.md). Documentation-only checkpoint; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. No C3 gameplay or F6 fixture yet.


### 2026-11-25 — C2 isolated ACCEPTED; compatibility PENDING

Developer confirmed C2 isolated F6 16/16 labeled sections passed locally in Godot against implementation commit bb666235f575bad4c83cdde90a7d378c9c25e4ba on 2026-11-25. Cumulative unique accepted coverage 70 suites / 951 expected sections (B4 68/923 + C1 1/12 + C2 1/16); last fresh full regression remains B4 68/923. C2 targeted compatibility 27 existing suites / 356 manifest-expected sections PENDING; reruns overlap accepted coverage. Assistant did not run Godot or inspect assertion logs. C3 gated on local compatibility acceptance; Main, prior scenes/tests, local edits and unmerged draft PR #1 preserved. [Compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_COMPATIBILITY.md).


### 2026-11-25 — E3d5c6f C2 implementation staged; F6 PENDING

Developer approved C2. Default-off C2 extension of existing C1/B2 single owner, explicit physical collection and delivery without unload, original job cancellation and exact revoked lease, original return reservation/discovery service, registered return-only alternate docks, metered home return and finite charging/rearm. New isolated F6 res://tests/specialized_drone_loaded_cancel_e3d5c6f_c2_test.tscn with 16 labeled sections A–P is **PENDING local execution**. C2 tests cover capacity shrink, disabled and moved docks (actual deletion not included in this new fixture; historical x6 covers deletion and should be rerun). No gameplay activation in Main or old scene/test changes. Cumulative accepted baseline remains 69/935; fresh B4 68/923 unchanged. No assistant Godot runtime. C2 targeted compatibility after local acceptance.


### 2026-11-25 — E3d5c6f C1 FULLY ACCEPTED; C2 proposal

Developer confirmed C1 targeted compatibility 22/22 F6 scenes passed locally against 295 manifest-expected sections on 2026-11-25, following isolated 12/12 acceptance. C1 FULLY ACCEPTED: 23 gate scene runs / 307 associated expected sections, of which 22/295 overlap B4. Unique accepted coverage 69 suites / 935 expected sections; last fresh full B4 68/923 remains distinct. Assistant did not run Godot or inspect individual assertion logs. Next C2 scoped plan awaits explicit implementation approval. [C2 implementation plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C2_PLAN.md). Documentation-only checkpoint; Main, all previously accepted scenes/tests, local edits and draft PR #1 preserved. No C2 gameplay code or new F6 fixture yet.


### 2026-11-25 — C1 isolated ACCEPTED; compatibility PENDING

Developer confirmed all 12/12 labeled C1 sections passed locally in Godot against implementation commit acec11e64df4d9987a8156e63bc68f7ff59ad56f. Assistant did not execute Godot. Cumulative unique accepted coverage 69 suites / 935 expected sections (68/923 historical fresh B4 + 1/12 C1); no fresh full 69-suite regression claimed. Targeted compatibility 22 existing scenes / 295 manifest-expected sections PENDING; these overlap B4 and must not inflate unique coverage. C2 remains gated on developer-local compatibility acceptance. Main, accepted scenes/tests, local edits and unmerged draft PR #1 preserved. [Compatibility guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C1_COMPATIBILITY.md).


### 2026-11-25 — E3d5c6f C0 reviewed / C1 isolated implementation staged; F6 PENDING

Developer approved C1 only. [C0 audit and C1 gate](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C0_C1.md). Default-off same-B2-owner pre-pickup cancellation, exact supplier release, physical empty return, finite hub recharge and terminal rearm; no collection in C1 isolated mode. New F6 `res://tests/specialized_drone_pre_pickup_cancel_e3d5c6f_c1_test.tscn` (12 labeled sections) **not yet run**. Accepted B4 remains 68 unique suites / 923 manifest-expected sections. Main, old scenes/tests and local edits untouched; draft PR #1 unmerged. C2–C5 remain pending.


### 2026-11-25 — E3d5c6f B4 FINAL ACCEPTED: 68/68 fresh F6 scenes

Developer confirmed Wave 4 **8/8 locally passed**, completing accepted Waves 1 **20/20 (245 expected)**, 2 **20/20 (333)**, 3 **20/20 (258)** and 4 **8/8 (87)**. **Total fresh unique B4 regression: 68/68 scenes against 923 manifest-expected test sections.** Scene-level developer-local testimony; assistant did not run Godot and 923 are not independently audited individual assertions. This closes E3d5c6f **isolated Stage B (B1–B4)**, not Main integration or comprehensive cancellation recovery. [B4 closeout](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_CLOSEOUT.md) and [manifest](../tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv). **Next proposed gate:** [Stage C0 read-only architecture audit for specialized-drone cancellation and physical materials recovery](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C_PROPOSAL.md). No Stage C gameplay changes authorized yet. Preserve Main, accepted scenes/tests, local resource edits, and unmerged draft PR #1 on `feature/e3d5c6f-stage-a-role-contracts`.


### 2026-11-25 — E3d5c6f B4 Wave 3 ACCEPTED: 20/20 developer-local F6 scenes

Developer explicitly confirmed **all 20/20 Wave 3 F6 scenes passed locally** in Godot, matching the committed unique manifest rows 41–60 from `construction_power_coverage_e3d5c3a_test.tscn` through `cancelled_site_physical_recovery_e3d5c6c_stage_b_test.tscn`. These scenes account for **258 manifest-expected sections**, not independently counted source-level assertions. Accepted waves: **Wave 1 20/20 (245 expected), Wave 2 20/20 (333), Wave 3 20/20 (258)**. Fresh cumulative B4 acceptance is **60/68 unique F6 scenes with 836/923 associated manifest-expected sections**. This is developer-local testimony; assistant has not run Godot.

**NEXT: Wave 4, 8 F6 scenes / 87 expected sections, PENDING** in `tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv`, rows 61–68: historical playable cancelled-site recovery E3d5c6c, unified construction E3d5c6d, power interruption E3d5c6e, then E3d5c6f Stage A role guards, Stage A handoff, B1 single owner, B2 logistics and B3 builder. Prior targeted passes do NOT count as fresh Wave 4 runs. **Do not close out B4 or claim 68/68 until all eight fresh F6 scenes are confirmed.** Preserve accepted source/tests, `main`, local uncommitted `.tres/.tscn` files, feature branch `feature/e3d5c6f-stage-a-role-contracts` and draft PR #1 unmerged. [B4 authoritative guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md).


### 2026-11-24 — E3d5c6f B4 Wave 2 ACCEPTED: 20/20 developer-local F6 scenes

Developer explicitly confirmed **all 20/20 Wave 2 F6 scenes passed locally**, corresponding to the exact scene paths in manifest rows **21–40** of `tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv`, from `drone_return_reservations_e3d5c5x4b_test.tscn` through `drone_cancelled_cargo_recovery_e3d5c5x6_test.tscn`. These scenes carry **333 manifest-expected printed check sections**; this is not an independently audited per-assertion transcript. Local developer confirmation supersedes any unsubmitted UI checkbox progress.

**Fresh B4 cumulative acceptance: 40/68 unique scenes, 578/923 associated manifest-expected sections** (Wave 1 20/20 / 245, Wave 2 20/20 / 333). **NEXT Wave 3 PENDING:** 20 F6 scenes / 258 expected sections, manifest rows 41–60 (power, finite hub charging, drone dispatch/lifecycle, construction expansion, direct-build, canceled-site custody). **Wave 4 PENDING:** 8 scenes / 87. Do not claim all 68 passed yet or treat old targeted reruns as fresh. Historical E3d5c6e 63/63/880 accepted remains distinct. Preserve Main, old accepted scenes/tests and local .tres/.tscn modifications; use branch `feature/e3d5c6f-stage-a-role-contracts`, leave draft PR #1 unmerged. [B4 manifest and protocol](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md).


### 2026-11-24 — E3d5c6f B4 Wave 1 ACCEPTED: 20/20 local F6 scenes

Developer confirmed **ALL 20/20 Wave 1 F6 scenes PASSED** against the freshly committed four-wave [68-unique-suite manifest](../tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv) `tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv`. Wave 1 = manifest rows 1–20 (from `inventory_trasnfer_test.tscn` through `destruction_cargo_recovery_test.tscn`), **245 manifest-expected test/check sections**, not an independently verified assertion-by-assertion tally. Local developer report; Godot not run by assistant. **B4 progress: 20/68 unique scenes reported freshly passed, 245/923 manifest-expected sections associated with passed scenes.** **Wave 2 NEXT/PENDING: 20 scenes / 333 expected sections**, manifest rows 21–40. Waves 3 (20/258) and 4 (8/87) PENDING. Do not claim full B4 68/68 or reuse prior targeted reruns as this fresh regression. Preserve Main, previously accepted fixtures, developer local resource edits, feature branch `feature/e3d5c6f-stage-a-role-contracts` and unmerged PR #1. [B4 guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md).


### 2026-11-24 — E3d5c6f Stage B4 regression manifest AUDITED; fresh run PENDING

Developer requested B4 after **Stage B3 targeted 8/8 local F6** acceptance. Audited existing authoritative `tools/drone_power_interruption_e3d5c6e_final_63_suite_regression.csv` (63 unique scene names, historical manifest total 880); verified every original `tests/*.tscn` path exists on feature branch. Appended all five committed E3d5c6f A/B1/B2/B3 fixture scenes exactly once (6+7+9+9+12 = 43 source-derived labeled printed PASS sections) to new **`tools/specialized_drones_e3d5c6f_stage_b4_68_suite_regression.csv`**: **68 unique F6 scenes, 923 manifest-expected check groups**, no duplicates, all scene paths verified. Historical expected groups + new printed sections are manifest bookkeeping, **not** independently audited 923 assertions. Four ordered waves: **Wave 1 20 scenes/245 expected, Wave 2 20/333, Wave 3 20/258, Wave 4 8/87**. **NO fresh B4 Godot suite has yet been reported run**; next is **Wave 1** one-at-a-time interactive Copy scene path F6 navigator. [B4 regression guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B4_REGRESSION.md). Stop on first failing suite; count completed waves only on developer confirmation, not prior B3 targeted reruns.

No changes to gameplay sources or accepted legacy scenes/tests in this B4 manifest checkpoint. Keep `feature/e3d5c6f-stage-a-role-contracts`, draft PR #1 unmerged, `main` untouched, and preserve developer's uncommitted local `.tres/.tscn` modifications. Historical accepted E3d5c6e 63/63/880 remains distinct from current pending fresh 68/923.


### 2026-11-24 — E3d5c6f Stage B3 TARGETED ACCEPTED: 8/8 F6 scenes developer-local PASSED

Developer reports **all eight requested Godot F6 scenes passed**, including NEW `res://tests/specialized_drone_builder_e3d5c6f_b3_test.tscn` (12 labeled PASS sections) and seven targeted compatibility reruns:
- `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` (9 labeled sections)
- `res://tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` (9)
- `res://tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` (6)
- `res://tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` (7)
- `res://tests/drone_physical_pickup_e3d5c5x5a_test.tscn` (12)
- `res://tests/drone_physical_delivery_e3d5c5x5b_test.tscn` (13)
- `res://tests/drone_post_delivery_cancellation_e3d5c5x7c2_test.tscn` (13)

**Counting:** 8/8 F6 scene runs at this gate = **1 new B3 fixture and 7 already accepted regression reruns**, with 81 labeled PASS sections across source, **not 81 independent assertion/check counts or 81 new unique checks**. Developer-local verification; assistant did not execute Godot. The scoped end-to-end two-role vertical slice is accepted: original logistics physical collection of five ingots and handoff/return, separate construction drone battery-metered arrival and one worker-slot admission through original coordinator, real power outage/pause/restart, original 18-second Ammunition Press build completion and escrow commitment, metered construction drone return. **B4 combined unique-suite regression is NOT yet run.** Historical E3d5c6e baseline **63 unique suites / 880 manifest-expected checks** remains accepted from earlier stage but has **NOT** been freshly rerun against B3; do not invent new combined counts.

Keep `main` and previously accepted scenes/tests unchanged; preserve developer's uncommitted local `.tres/.tscn` files. Work is on `feature/e3d5c6f-stage-a-role-contracts`, draft PR #1 remains unmerged. Next gate **E3d5c6f Stage B4** — generate an audited unique regression manifest and run developer-local comprehensive compatibility, before deciding merge or future gameplay integration. Stage C cancellations, custody recovery and fleet scheduling remain future gates. [B3 checkpoint](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B3.md).


### 2026-11-24 — E3d5c6f Stage B3 separate physical builder IMPLEMENTED; F6 PENDING

User requested B3 after accepted B2 targeted **6/6 local F6 scene runs**. Code now adds a **default-off** `B3BuilderController` and original `PowerNetwork` in the one E3d5c6f opt-in scene, an **exact B2→B3 single-tick-owner handoff**, and an **additive receipt-backed distinct physically-arrived builder binding** on the existing slot scheduler. The original PowerAllocator, ReadinessCoordinator, site escrow and single scheduler retain all real power/material/worker permission; original ConstructionJob is the **sole** 18-second timer. The new `res://tests/specialized_drone_builder_e3d5c6f_b3_test.tscn` (12 labeled sections) exercises actual B2 material movement, physically separate builder, no permission before physical arrival, real power outage waiting and construction pause/resume, escrow commitment upon real Press activation, and metered return. **UNRUN in Godot**; do not claim passage, acceptance or fresh aggregate regression. After new scene passes, seven targeted accepted suite reruns remain. [B3 scope and one-at-a-time F6 guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B3.md).

Preserve Main and every previously accepted test scene; avoid modifying developer local `.tres/.tscn` changes, keep feature `feature/e3d5c6f-stage-a-role-contracts`, PR #1 draft/unmerged. Older accepted historical baseline E3d5c6e **63 suites / 880 manifest-expected checks** has NOT been freshly rerun. Stage B4 combined regression and Stage C custody are NOT started.


### 2026-11-24 — E3d5c6f Stage B2 TARGETED ACCEPTANCE COMPLETE: 6/6 F6 SCENES PASSED LOCALLY

Developer confirmed **all five requested targeted compatibility F6 scenes passed**, following the separately confirmed new B2 isolated logistics fixture passing after its setup fix. Thus **six scene runs passed at the B2 gate**: (1) new `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` (9 labeled sections); (2) B1 `res://tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` (9); (3) Stage A role guards `res://tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` (6); (4) Stage A material handoff `res://tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` (7); (5) earlier E3d5c5x5a physical pickup `res://tests/drone_physical_pickup_e3d5c5x5a_test.tscn` (12); (6) earlier E3d5c5x5b physical delivery `res://tests/drone_physical_delivery_e3d5c5x5b_test.tscn` (13). These comprise **one new B2 fixture plus five preexisting reruns**, with 56 labeled printed sections across source fixtures, **not an audited individual-assertion/check count or 56 new checks**. Results are **developer-reported local Godot F6**, not independently assistant-run.

**B2 accepted within its scoped physical logistics-only and original-material-provenance boundaries:** original Storage 15→10 Test Ingots, original site escrow 5, physically empty logistics drone returns on battery, construction drone remains idle, original Press stays QUEUED with zero progress and no worker readiness. The historical fully accepted E3d5c6e **63/63 unique suites / 880 manifest-expected checks has NOT been freshly rerun** for E3d5c6f. A combined full regression and Stage B3 physical *distinct-builder* arrival/worker admission remain pending; do not claim complete Stage B or integrated gameplay. Preserve Main, previous scenes/tests, local uncommitted .tres/.tscn changes, feature branch `feature/e3d5c6f-stage-a-role-contracts`, and unmerged draft PR #1. [B2 acceptance record](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B2.md). **Next gate: Stage B3**, which requires a separate guarded physical builder implementation and F6 validation.


### 2026-11-24 — E3d5c6f B2 NEW ISOLATED F6 PASSED; TARGETED COMPATIBILITY PENDING

Developer confirmed the fixed `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` passed locally after an earlier `configure_b2` setup assertion at line 62 was corrected. The B2 fixture has **9 labeled printed PASS sections** in source, not a measured independent assertion count. This is **1 new isolated scene passed**, not yet complete Stage B2 acceptance. Required targeted reruns **PENDING**: B1 single-owner; Stage A role guards and material handoff; E3d5c5x5a physical pickup; E3d5c5x5b physical delivery. Developer-local report only; assistant did not execute Godot. Do not add rerun counts to unique checks. Historical E3d5c6e 63/63 suites / 880 manifest-expected checks remain previously accepted, not rerun. Keep PR #1 draft and Main untouched. Stage B3 not started.


### 2026-11-24 — B2 first local F6 failed at setup; scoped fix committed, RETEST PENDING

Developer screenshot shows `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.gd:62` failed: `assert(b2.configure_b2(site, storage, staging, port, dock))`. The fixture reached this assertion; no successful B2 run or pickup confirmed. Source review identified one definite setup blocker: `PrototypeDroneStorageDiscovery.enable_isolated_discovery` and `PrototypeDroneSupplierReservations.enable_isolated_reservations` both default OFF in the E3d5c6f B1 scene, but the new B2 configurator mistakenly required them ON without enabling them. Updated `configure_b2` to enable both **only after** exact scene, original queued site, real 15-ingot Storage and pinned receiver preflights, then configure/register original services; pre-enabled or replacement authorities fail closed. No older scene/test edits. **B2 F6 must be rerun**; do not claim this fix passes Godot until user verifies. B1 3/3 accepted remains separate; historic 63/880 baseline not rerun.


### 2026-11-24 — E3d5c6f Stage B2 physical logistics IMPLEMENTED, F6 PENDING

User authorized next gated milestone after developer-local B1 **3/3 F6** acceptance. Stage B2 adds a **default-off, exact-scoped** `B2LogisticsController`, genuine existing source discovery + supplier stock claim, physically metered one-load logistics pickup, exact original staging/escrow handoff, and a narrowly guarded nonterminal **empty physical return** using the original drone's return flight. Additive opt-in scene resources and additive methods in existing drone script only; **Main and all previously accepted tests/scenes untouched**. The construction drone stays idle with no worker grant or job timer. Expected material conservation: original Storage 15→10 + five ingots original escrow, zero cargo/queued progress, logistics physically DOCKED. The nonterminal return does NOT fully rearm or charge and retains original provenance; complete multi-role custody/recovery remains future-gated.

**NEW UNRUN F6:** `res://tests/specialized_drone_logistics_e3d5c6f_b2_test.tscn` (9 printed sections, not assertion count). Targeted reruns after it passes: B1, both Stage A scenes, original physical pickup x5a and delivery x5b. See [B2 acceptance/test guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B2.md). No local Godot run by assistant; report first parse/assertion failure. Old **63/63 suites, 880 manifest-expected checks** remains historical accepted, not rerun here. Stage B3 **NOT** started. Work stays on feature `feature/e3d5c6f-stage-a-role-contracts`, PR #1 draft/unmerged, preserve developer local .tres/.tscn modifications.


### 2026-11-24 — E3d5c6f B1 ACCEPTED: 3/3 F6 scenes developer-local PASS

User confirmed **all three** B1 verification F6 scenes ran locally and passed without issues:
- NEW `res://tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` — passed, 9 labeled PASS sections in source.
- Targeted Stage A regression `res://tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` — passed, 6 labeled PASS sections.
- Targeted Stage A regression `res://tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` — passed, 7 labeled PASS sections.

**Counting:** 3/3 scenes tested at this acceptance gate, **1 new B1 fixture** and **2 already-accepted Stage A reruns**. Twenty-two labeled print sections across the three source fixtures, NOT an independently verified per-assertion count or 22 new unique checks. Developer-local pass report, not assistant-run Godot. Previously accepted E3d5c6e baseline stays **63/63 unique suites / 880 manifest-expected checks** (NOT freshly rerun for E3d5c6f). Do not represent this gate as a 66-suite combined regression.

**Scope:** guarded single-owner inert coordinator, real Hub and two distinct identity-only drone nodes; NO physical flight, material pickup/delivery, job progression, charging or Main integration. Stage B1 accepted; **NEXT is Stage B2 logistics pickup/delivery**, which has not been implemented or tested. Preserve all previous scenes/tests and developer local modified .tres/.tscn files. Continue on feature branch `feature/e3d5c6f-stage-a-role-contracts` (PR #1 draft/unmerged) until deliberate integration decision. See [B1 acceptance guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B1.md) and [Stage B plan](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B_PLAN.md).


### 2026-11-24 — E3d5c6f Stage B1 committed; F6 PENDING

Developer authorized B1 only: exact-opt-in single-owner, **identity-only** two-drone scene. Added guarded inert `PlayableSpecializedDronesE3d5c6f` controller, one authentic Hub, separate LogisticsDrone and ConstructionDrone nodes, and one original-resource service set. No movement, cargo, charging, job admission, escrow changes, Main wiring or old gameplay-source edits. The new F6 scene is `res://tests/specialized_drone_single_owner_e3d5c6f_b1_test.tscn` (9 labeled sections, **UNRUN**, not an assertion count). See [B1 implementation/test guide](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_B1.md). Both Stage A F6 scenes remain developer-local accepted; fresh B1 and Stage A compatibility rerun are pending. Historical baseline E3d5c6e 63 suites / 880 manifest-expected checks remains previously accepted, **not rerun**. Feature branch `feature/e3d5c6f-stage-a-role-contracts`, draft PR #1 unmerged; Stage B2 not begun. Preserve local uncommitted resource files and the [F6 Copy navigator](GODOT_F6_COPY_NAVIGATOR.md).


### 2026-11-24 — E3d5c6f Stage A: BOTH ISOLATED F6 SCENES ACCEPTED LOCALLY

Developer confirmed **both newly added Godot F6 scenes passed without issues** on the `feature/e3d5c6f-stage-a-role-contracts` branch:
- `res://tests/specialized_drone_role_guards_e3d5c6f_stage_a_test.tscn` — passed (fixture contains six labeled sections).
- `res://tests/specialized_drone_handoff_e3d5c6f_stage_a_test.tscn` — passed (fixture contains seven labeled sections).

**Evidence boundary:** developer-reported successful local runs; no individual assertion transcript and no independent assistant Godot execution. Two newly accepted isolated fixtures; 13 labeled sections in source, **not** a claimed check/assertion count. Do not silently add 13 to the prior 880 manifest-expected check count or claim that 65-suite combined regression has run. Existing E3d5c6e **63/63 suites and 880 manifest-expected checks** remain the previously accepted historical baseline, **not rerun for E3d5c6f**.

The new stage only introduces exact opt-in bookkeeping and internally stored provenance receipts. **No physical two-drone motion, builder worker admission, shared charging, or Main wiring.** Seven additive files only, no accepted scene/test/source edits. Developer has uncommitted local changes to resource and scene `.tres/.tscn` files; never reset or overwrite them. Stage B **requires new explicit approval**. Keep PR #1 draft/unmerged until user requests merge. [Stage A test manifest and checkpoint](DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_A.md).


## Current design checkpoint — 2026-11-24: E3d5c6f specialized drone roles SOURCE AUDIT COMPLETE (implementation unapproved)

- [x] Read-only Github source audit against accepted E3d5c6e **63/63 unique suites / 880 manifest-expected checks**; [E3d5c6f role specialization audit](DRONE_ROLE_SPECIALIZATION_E3D5C6F_ARCHITECTURE_AUDIT.md). No gameplay/test/Main modification.
- [x] Identified **single-drone dispatcher guard, same-drone cargo→worker handoff, global terminal-rearm and single-drone recovery** as architectural blockers to a naive second drone or legacy E3d5c4w/z fleet.
- [ ] **NEXT: Developer approval needed for E3d5c6f Stage A role-lease/provenance contract and isolated F6 tests**. Proposed exact-scoped new scene and future physical two-drone steps only; **no new E3d5c6f code or tests yet**.
- [ ] Future B: genuine two-drone material delivery and builder work; C: physical recovery/blackout and shared charging; D: manual playable and final fresh combined regression. **All proposal-only.** Keep Main, old scenes and 63-suite baseline intact.

## Prior milestone — 2026-11-24: E3d5c6e FULLY ACCEPTED, next milestone unselected

- [x] Developer approved [read-only source-grounded audit](DRONE_POWER_INTERRUPTION_ARCHITECTURE_AUDIT.md); exact opt-in new scene, **single original adapter/dispatcher/drone** and preserved material custody.
- [x] Stage A code staged: default-off guarded two-second blackout return/Hub parking/real charging/original-site resume, cancellation support, and new isolated 14-group test fixture. **No old scenes/tests or Main changed.**
- [x] **Stage A developer-local 14/14 accepted** on `res://tests/playable_drone_power_interruption_e3d5c6e_stage_a_test.tscn`; [F6 guide](DRONE_POWER_INTERRUPTION_E3D5C6E_STAGE_A.md). User reported passing; assistant did not run Godot.
- [x] **Stage B Wave 1 15/15 suites PASSED locally** (203 manifest-expected checks), developer-reported, no individual Output transcript supplied.
- [x] **Stage B Wave 2 27/27 suites PASSED locally**, 381 manifest-expected checks, developer-reported. Together with Wave 1 15/203, **Stage B FULL 42/42 suites / 584 expected rerun checks ACCEPTED**. [Guide](DRONE_POWER_INTERRUPTION_E3D5C6E_STAGE_B_COMPATIBILITY.md) / [manifest](../tools/drone_power_interruption_e3d5c6e_stage_b_compatibility.csv). Reruns add no unique checks.
- [x] **Stage C 10/10 manual gameplay checks PASSED locally** (A1–A5, B1–B3, C1–C2) in the new exact opt-in playable scene, developer-reported with one partial live-game screenshot. [Manual guide](DRONE_POWER_INTERRUPTION_E3D5C6E_STAGE_C_MANUAL.md).
- [x] **Final fresh combined 63/63 unique F6 suites PASSED locally** with **880 manifest-expected checks** (individual assertions not independently supplied; developer-reported suite pass). [Manifest](../tools/drone_power_interruption_e3d5c6e_final_63_suite_regression.csv) / [guide](DRONE_POWER_INTERRUPTION_E3D5C6E_FINAL_63_SUITE_REGRESSION.md). **E3d5c6e FULLY ACCEPTED** in the new exact opt-in playable scene. Main unchanged. [Milestone closeout](DRONE_POWER_INTERRUPTION_E3D5C6E_CLOSEOUT.md).
- [ ] **NEXT UNSELECTED, no new code approved:** read-only architecture scoping for material logistics drones vs physical construction drones (existing [design](DRONE_POWER_INTERRUPTION_DESIGN.md)), **or** new resource/power production progression (ore, coal/solar/wind); choose and approve separately. Preserve one-driver physical custody and the accepted 63/880 baseline.

## Prior milestone — 2026-11-23: E3d5c6e blackout worker parking audit complete; implementation plan pending approval

- [x] **Read-only source architecture audit complete** after E3d5c6d accepted full 62/62-suite regression; [audit and exact-scoped Stage A proposal](DRONE_POWER_INTERRUPTION_ARCHITECTURE_AUDIT.md). No gameplay changes made.
- [ ] New exact opt-in E3d5c6e scene, single dispatcher-driven Hub parking and worker resume **NOT implemented or accepted**. No research/fleet/main changes until independently gated.
- [ ] Stage A isolated Godot F6, Stage B legacy compatibility, Stage C manual F6 and fresh combined regression: proposed, none run yet.
- [ ] Separate future specialization (material-handling drones vs construction drones), not included in E3d5c6e.

## Prior milestone — 2026-11-23: E3d5c6d FULLY ACCEPTED; new drone power-interruption milestone proposed

- [x] Architecture and authoritative source audit complete. Approved reuse of accepted E3d5c6c Stage C adapter's sole update loop.
- [x] Stage A new experimental opt-in playable scene and a 16-group isolated F6 test staged; preserve original Main, all accepted scenes and tests.
- [x] **Stage A automated F6 16/16 developer-reported locally passed** (checks A–P); [guide](UNIFIED_CONSTRUCTION_E3D5C6D_STAGE_A.md). Unique accepted inventory 62 suites/866 expected checks; no fresh full combined rerun or assistant execution claimed.
- [x] **Stage B Wave 1 developer-local 12/12 suites ACCEPTED**, 155 manifest-expected checks (check-by-check Output not supplied). [Guide](UNIFIED_CONSTRUCTION_E3D5C6D_STAGE_B_COMPATIBILITY.md).
- [x] **Stage B Wave 2 27/27 suites passed locally**, 381 manifest-expected checks. With Wave 1 12/155, **entire Stage B 39/39 suites / 536 expected rerun checks ACCEPTED**, developer-reported; no gameplay changes, no new unique checks. [Stage B guide](UNIFIED_CONSTRUCTION_E3D5C6D_STAGE_B_COMPATIBILITY.md).
- [x] **Stage C manual playable 10/10 ACCEPTED** (A1–A4, B1–B3, C1–C3) on unified opt-in scene from developer-local report; [manual guide](UNIFIED_CONSTRUCTION_E3D5C6D_STAGE_C_MANUAL.md). Developer-reported, not assistant-executed.
- [x] **Final fresh full 62/62 suites PASSED locally** (866 **manifest-expected** checks, check-by-check Output not supplied); [combined guide](UNIFIED_CONSTRUCTION_E3D5C6D_FINAL_62_SUITE_REGRESSION.md), [manifest](../tools/unified_construction_e3d5c6d_final_62_suite_regression.csv). **E3d5c6d FULLY ACCEPTED** in exact opt-in scene with Stage A 16/16, Stage B 39/39 compatibility, Stage C manual 10/10, and this fresh all-62 regression. Main stays unchanged. No new gameplay code in acceptance.
- [ ] **FUTURE, design proposal only (not implementation approved):** construction-worker drone parks at Hub on sustained power interruption while original staged materials and paused job stay physically secured; safe finite-energy return and deterministic resume; [design](DRONE_POWER_INTERRUPTION_DESIGN.md). Later independent material-logistics vs construction-drone roles (no duplicate drivers or multi-drone work in E3d5c6d).

## Prior milestone — 2026-11-22: combined regression accepted; integration planning completed

- [ ] **Future, after E3d5c6d:** expand existing ore→ingot→ammo supply into a factory-defense vertical slice; add iron/copper/coal resources and alternate coal/solar/wind electricity as separately tested later phases, not in next integration scope. See [handoff](HANDOFF.md) for rationale.

- [x] E3d5c6b original Direct Build Stage C **10/10 manual accepted locally**, alongside accepted E3d5c6c Stage C 10/10 manual.
- [x] **Fresh combined 61/61 suites PASSED locally** (manifest comprises **850 expected checks**; individual check-by-check log not supplied); [F6 guide](INDUSTRIAL_WARFARE_COMBINED_61_SUITE_REGRESSION.md), [CSV manifest](../tools/industrial_warfare_combined_61_suite_regression.csv).
- [ ] **E3d5c6d Stage A code is now staged for local F6; unaccepted.** New exact-scope scene; Main and old E3d5c6b/E3d5c6c scenes/tests untouched; see [Stage A guide](UNIFIED_CONSTRUCTION_E3D5C6D_STAGE_A.md).

## Current milestone — 2026-11-21: E3d5c6c

- [x] **E3d5c6c Stage C FULL MILESTONE ACCEPTANCE** in separate opt-in playable scene: new F6 14/14, existing regression 27/27 suites 381/381 checks, manual 10/10. Cumulative unique 61/850; no fresh all-suites rerun.
- [x] Stage A immutable cancelled-site custody: isolated 13/13 and targeted compatibility 15/15 suites, 218/218 existing checks, developer-confirmed.
- [x] Stage B physical cancelled-site recovery: isolated 13/13 and targeted compatibility 26/26 suites, 368/368 existing checks, developer-confirmed.
- [x] **Stage C isolated playable automatic recovery: 14/14 NEW automated checks accepted locally**, developer-confirmed; separate opt-in scene only.
- [x] Unique accepted automated baseline **61 suites / 850 checks** (prior 60/836 + Stage C new 14); no fresh full combined 61/850 regression claimed.
- [x] Stage C **targeted compatibility fully accepted: 27/27 previously accepted suites / 381/381 rerun checks**, user-confirmed locally: [F6 checklist](CANCELLED_SITE_RECOVERY_STAGE_C_COMPATIBILITY.md).
- [x] Stage C **manual player-controlled verification 10/10 accepted locally (A1–A5, B1–B3, C1, C2); Stage C isolated, compatibility and manual fully accepted**: [manual guide](CANCELLED_SITE_RECOVERY_STAGE_C_MANUAL.md). Original Direct Build and Main must remain unaffected.
- [x] Original E3d5c6b Stage C manual **10/10 passed locally** (2026-11-22), distinct from E3d5c6c recovery manual 10/10.

## Current milestone — 2026-11-20

- [x] E3d5c6b Direct Build Stage A **fully accepted** (isolated 11/11, compatibility 28 suites/374 checks).
- [x] E3d5c6b Direct Build Stage B **fully accepted** (isolated 14/14, compatibility 29 suites/395 checks).
- [x] E3d5c6b Stage C playable manual: **10/10 accepted via developer local report**, see [DIRECT_BUILD_STAGE_C_MANUAL.md](DIRECT_BUILD_STAGE_C_MANUAL.md).
- [ ] **Fresh comprehensive 61-suite / 850-check combined F6 regression pending** (supersedes old 58/810 Direct Build-only proposal): [full checklist](INDUSTRIAL_WARFARE_COMBINED_61_SUITE_REGRESSION.md).

## Prior milestone — 2026-11-18

- [x] E3d5c6a automatic construction building expansion fully accepted: 56 suites / 785 checks, manual expansion 9/9.
- [ ] E3d5c6b [Direct Build Authorization](DIRECT_BUILD_AUTHORIZATION.md) — proposed next isolated milestone. No implementation yet.

## Active construction logistics direction — 2026-11-17

The agreed [Drone Construction Logistics](DRONE_CONSTRUCTION_LOGISTICS.md) design takes precedence over historical next-phase construction logistics proposals in this file. Preserve existing completed conveyor and drone baseline implementations.

- [x] Playable direct conveyor material delivery and power accepted; build-only drone automated suites 33/33, manual complete building and return verified.
- [x] E3d5c5x2 manual power pause/resume, completion, 31% cancellation/refund and drone return accepted 2026-11-17; automated 33/33.
- [x] E3d5c5x3 Storage docks, read-only pickup/return discovery and route-energy forecast: 12/12 Godot F6 checks accepted 2026-11-17.
- [x] E3d5c5x4a source stock claims and targeted compatibility accepted (219/219: 12 isolated + 207 across 16 suites).
- [x] E3d5c5x4b return capacity fully accepted (259/259: 14 isolated + 245 across 20 compatibility suites).
- [x] E3d5c5x5a isolated physical pickup accepted (12/12 developer-confirmed Godot checks; 2026-11-17).
- [x] E3d5c5x5a fully accepted 409/409 (12 isolated + 397 across 28 compatibility suites).
- [x] E3d5c5x5b isolated physical delivery accepted (13/13 developer-confirmed Godot checks, 2026-11-17).
- [x] E3d5c5x5b fully accepted 516/516 (13 isolated + 503 across 35 compatibility suites).
- [x] E3d5c5x5c delivered-drone worker/readiness integration isolated accepted (16/16 local Godot screenshot, 2026-11-17, 6652bd0); existing finite worker, power and escrow gates preserved.
- [x] E3d5c5x5c targeted compatibility: 38 suites / 549 groups passed (565/565 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x6 isolated canceled cargo recovery accepted (13/13 A–M, developer Godot screenshot, 6675009): nearest eligible Storage, protected actual-cargo reservation, metered return flight, exact-once unload, safe waiting/rerouting and empty Hub return. No automatic next-job selection until x7; no normal scene wiring.
- [x] E3d5c5x6 compatibility: 39 suites / 565 checks passed (578/578 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7a finite Hub charging isolated accepted (13/13, developer Godot Output screenshot, 61c3d7e): shared spare nameplate budget, construction precedence, token-bound physical home charging, rate/headroom, no boolean bypass; see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7a compatibility: 43 suites / 628 checks passed (641/641 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7b guarded cargo-worker rearm and repeated assignments isolated accepted (16/16 developer-confirmed Godot checks, acdcdf7): explicit terminal cleanup, full finite charge, no unresolved claims, fresh authorized pickup and repeated successful/canceled jobs; see [HANDOFF](HANDOFF.md). Remaining cancellation paths, automatic dispatch, multi-trip and fleet scheduling later.
- [x] E3d5c5x7b compatibility: 44 suites / 641 checks passed (657/657 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7c1 pre-pickup cancellation and guarded empty return/rearm isolated accepted (12/12 developer-confirmed Godot checks, e19cd8a): exact canceled active claim, no physical debit, metered empty return, existing full charge/cleanup gate. Forecast-only cancellation leaves drone idle; see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7c1 compatibility: 45 suites / 657 checks passed (669/669 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7c2 cancellation after delivery before worker admission isolated accepted (13/13 developer-confirmed Godot checks, c53519e): terminal exact successful unload proof, preserved owned buffer/escrow, metered empty return, unresolved refund denies rearm, original registry lock and full finite-charge cleanup gate; see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7c2 compatibility: 46 suites / 669 checks passed (682/682 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x7c3 nonterminal original-site loss isolated accepted (14/14 developer-confirmed Godot checks, 31e2e7c): exact freed original site, pre-pickup/loaded/unloaded/admitted recovery, preserved escrow and staging locks, stale readiness revocation, finite-charge cleanup rearm; see [HANDOFF](HANDOFF.md). Temporary detachment is not reuse authority.
- [x] E3d5c5x7c3 compatibility: 47 suites / 682 checks passed (696/696 overall, developer-confirmed); see [HANDOFF](HANDOFF.md).
- [x] E3d5c5x8a automatic priority dispatch isolated accepted (14/14 developer-confirmed Godot, b1bba4a; compatibility deferred to x8c; see [HANDOFF](HANDOFF.md)). Single-drone authorized priority/FIFO selection, exact receiver and route/stock gates, guarded reserve/launch with exact rollback, full finite home charge, no active preemption or availability mutation; ordinary scenes unchanged.
- [x] E3d5c5x8b automatic lifecycle isolated accepted (15/15 developer-confirmed; see [HANDOFF](HANDOFF.md)); exact pickup/delivery, power/escrow/worker gate, explicit timer, return/recovery, finite charging, guarded rearm and repeated selection. No normal-scene activation.
- [ ] Future specialized Ammo Silos: finite conveyor-fed ammo stock, automatic radius-based compatible turret magazine refills, distinct ammo types, no free ammunition; separate combat milestone after drone construction.
- [x] E3d5c5x8c targeted compatibility accepted (49/49 suites, 710/710 checks; 725/725 total including x8b isolated, developer-confirmed 2026-11-18; [HANDOFF](HANDOFF.md)).
- [ ] Separately gated playable automatic construction drone sandbox: explicit opt-in scene/adapter, authoritative services, existing player authorization and priorities, single tick ownership, automated integration and manual verification; see [HANDOFF](HANDOFF.md). Multi-drone concurrency and multi-trip later.
- [ ] Researchable Storage docking retrofits, silos, construction depots and remote charging; normal factory belts stay dedicated to production.

Detailed acceptance boundaries and proposed sequencing are in the linked design. No production implementation implied.


---

## Active Next Phase — Universal Construction, Blueprint Planning, Power (2026-11-08)

**Playable target:** One persistent zombie-planet demo, advancing the supplied defensive perimeter. Other planets/factions remain future expansion content.

### Acceptance before broader implementation

- [x] Timed Storage foundation, planned conveyor reservation, and delayed physical connection validated previously.
- [x] Planned conveyor finder **7/7** and Build Mode integration **6/6** passed in Godot 4.6.2; user confirmed live ghost hard-snapping to unfinished Storage.
- [x] Planned Storage bidirectional conveyor regression **8/8 passed** in Godot 4.6.2 (user-provided Output screenshot, 2026-11-08). Confirms rotated planned markers, two exclusive reservations, inactive precompletion flow, completion activation, input/output cargo conservation, occupied-belt demolition protection, and safe output disconnection. This is programmatic geometry/transport validation, not manual Build Mode acceptance.
- [x] **Manual planned Storage input/output placement accepted** (2026-11-08): player screenshots show a timed construction site with two correctly directed conveyor placements and, after completion, reciprocal Production Debug HUD evidence of `Input: Building port` and `Output: Building port` on the respective conveyors. This verifies visible bidirectional connection, not a new manual cargo-flow assertion.
- [x] **Manual right-turn preservation accepted** (2026-11-08): screenshot shows completed Storage, a visibly aligned 90-degree outgoing conveyor path, and the selected adjacent belt's Production Debug HUD confirming `Input: Building port` plus `Output: Next conveyor`. This confirms the first outgoing connection survives site completion; does not independently prove corner cargo transport.
- [x] **Manual opposite-direction / left-turn route accepted** (2026-11-08): user confirmed the layout works; screenshot shows a completed Storage, directional conveyor corner routing, and a selected incoming belt with `Input: Previous conveyor`, `Output: Building port`, and `Cargo: Prototype Rounds x1`. This confirms a buffered ammunition item on an attached conveyor, not yet a measured end-to-end inventory delivery or conservation total.
- [x] **Automated conveyor corner cargo regression 8/8 passed** in Godot 4.6.2 (player Output screenshot, 2026-11-08): in-place right corner preserves cargo/timer, right and rotated-left corners forward items, blocked output retains cargo and later resumes, and all three item types are conserved across the scripted test. This is standalone corner logistics validation, not yet a manual complete Storage receipt/accounting check.
- [x] **Conveyor cargo demolition safety 6/6 passed** in Godot 4.6.2 (user Output screenshot, 2026-11-08): empty conveyors allow demolition; occupied conveyors are protected; blocked removal preserves cargo; unloading restores eligibility; malformed cargo buffers fail safely; item-type-independent protection and conservation confirmed.
- [x] **Wreckage selection and cleanup 12/12 passed** in Godot 4.6.2 (user Output screenshot, 2026-11-08): selectable Layer-2 wreckage, live HUD inspection, empty cleanup, protected stocked caches, guarded material transfer, and conservation of ten recovered units all passed.
- [ ] Manual corner-to-completed-Storage receipt and end-to-end item accounting remain acceptance work for the larger sandbox. Avoid interpreting isolated cargo tests as a complete live factory conservation audit.
- [ ] Confirm local Git working tree and sandbox scene changes are reconciled before broad edits.

### Shared architecture design

Design specification drafted in [CONSTRUCTION_AND_POWER_ARCHITECTURE.md](CONSTRUCTION_AND_POWER_ARCHITECTURE.md) (2026-11-08). Review/acceptance and runtime implementation remain separate checkpoints.

- [ ] Review `BuildingDefinition`, `ConstructionLifecycle`, `ConstructionSite`, `WorldInteraction`, `FactoryGrid`, logistics ports, and existing destruction.
- [ ] Specify blueprint intent vs authorized queued work vs constructing vs operational; decide material and power gating, pausing, cancellation, footprint reservation and serialization boundaries.
- [ ] Specify hub power supply, relay connectivity, electrical coverage, and separate defense and drone-support areas *before* finalizing the universal construction model.
- [ ] Specify three candidate power-pole levels, increasing coverage and slow/medium/fast charging (exact numeric balancing deferred).

### Incremental implementation (not yet complete)

- [x] **Gate B — isolated ConstructionJob foundation 14/14 passed** in Godot 4.6.2 (user screenshot, 2026-11-08). Validated blueprint authorization, queued blockers, retained work through pause/resume, safe cancellation, one-time completion, work modifiers and explicit zero-duration test exceptions. No operational power, material delivery or worker service exists yet.
- [x] **Gate C isolated universal construction-site integration 15/15 passed** in Godot 4.6.2 (user screenshot, 2026-11-08). Validated opt-in `ConstructionSite.setup_with_job()` for planned/queued/constructing/paused Storage, non-operational conveyor and multiport merger blueprints, real activation, reserved connection, waiting cargo conservation, and cancelled jobs never spawning entities.
- [x] **Legacy backward compatibility Round 1 passed 10/10** in Godot 4.6.2 (player screenshots, 2026-11-08): `construction_site_test.tscn` 4/4 and `planned_storage_conveyor_test.tscn` 6/6. Existing timed Storage activation, footprint/port behavior, delayed conveyor reservation, conservation, and moved-link rejection remain intact after the opt-in universal site integration.
- [x] **Legacy backward compatibility Round 2 passed 13/13** in Godot 4.6.2 (developer screenshots, 2026-11-08): `planned_conveyor_port_finder_test.tscn` 7/7 and `planned_storage_build_mode_test.tscn` 6/6. Confirms nearest planned input preview, fractional port cursor alignment, reserved-port exclusion, activation after completion, and Main scene opt-in isolation.
- [x] **Legacy backward compatibility gate fully passed 23/23** across construction site 4/4, planned Storage reservation 6/6, planned-port discovery 7/7, and Build Mode integration 6/6 on the opt-in universal-site branch.
- [x] **Gate D1 per-definition construction durations 12/12 passed** in Godot 4.6.2 (player Output screenshot, 2026-11-08). All nine resources have positive provisional build times; power pauses freeze work; blueprints lack live cargo; Storage and belts activate only at completion; legacy manual-timed Storage remains unchanged.
- [x] **Gate D2 sandbox Blueprint Planning Mode scripted regression 12/12 passed** in Godot 4.6.2 (player Output screenshot, 2026-11-08): `WorldInteraction` test opt-in, P mode/HUD toggle, rotated Storage footprint and ports, overlap/off-grid rejection, fail-closed unsupported belts, requirement-blocked queue/pause, deferred Storage activation, cancellation, and explicit sandbox readiness override. Main scene flags remain OFF.
- [x] **Manual Blueprint Mode placement/authorization accepted** (2026-11-09): developer confirmed all seven F6 steps worked: enter Build Mode (B), select Storage (3), toggle Blueprint Mode (P) with correct HUD, place a transparent `PLANNED 0%` Storage through mouse click, aim at site, authorize with E, and observe timed construction to an operational Storage. This is player-facing validation, distinct from scripted 12/12.
- [x] **Manual Blueprint Mode cancellation/occupancy accepted** (2026-11-09): developer confirmed all six sandbox test steps worked, including placing a `PLANNED 0%` Storage, rejecting a second plan on its occupied footprint, hovering and cancelling via X, and successfully placing another plan in the released location. The screenshot shows the translucent `PLANNED 0%` site; cancellation/overlap outcomes are supported by the developer's explicit manual confirmation.
- [x] **Gate D2 building Blueprint Planning Mode accepted (manual + scripted)**: 12/12 scripted checks, seven-step player placement/authorization check, and six-step cancellation/overlap check completed in the Factory Testing Sandbox. This is for non-conveyor building plans only; debug availability override is sandbox-only.
- [x] **Pre-conveyor compatibility gate passed 14/14** (2026-11-09, Godot 4.6.2 user Output screenshots): `res://tests/planned_storage_build_mode_test.tscn` 6/6 and `res://tests/conveyor_corner_cargo_test.tscn` 8/8 passed after Blueprint Mode integration. The original timed Storage belt reservation/cargo flow and straight/left/right corner transport/backpressure conservation remain intact.
- [x] **Conveyor Blueprint Phase E1 scripted regression 14/14 passed** (2026-11-09, developer Godot 4.6.2 Output screenshot): `res://tests/conveyor_blueprint_e1_test.tscn` passed A–N. Verified cardinal, isolated two-second belt plans, direction/endpoints, exclusive tile reservations, inactive cargo/transport before completion, power pause and resume, exact-once real conveyor activation, safe cancellation/reuse, no phantom connections, and Main defaults off.
- [x] **Phase E1 manual interaction passed** (2026-11-09): player confirmed all seven Factory Testing Sandbox F6 steps, with screenshots showing multiple transparent `PLANNED 0%` straight belt sites and completed real directional segments. Verified mouse placement, 2s authorization, cancellation and tile reuse, plus regular conveyor placement after P-mode exit.
- [x] **Blueprint corner limitation identified, not an E1 regression:** perpendicular planned straights remain independent and do not convert to L-shaped corners. The live belt system already supports right/left in-place conversion; E2 must introduce a non-operational planned-route/endpoint contract before making planned corners visible or connectable.
- [x] **E2a planned route geometry passed 12/12** in Godot 4.6.2 (2026-11-09, player Output screenshot): direct and right/left corner intent, rotation, invalid facing/gaps, cancellation and construction eligibility recognized without changing any operational conveyor.
- [x] **E2b exclusive endpoint reservation regression passed 16/16** (developer Godot 4.6.2 Output screenshot, 2026-11-09): exclusive input/output claims; shared middle-belt completion; readiness in either build order; stable references across retired/freed sites; rejected stale geometry; right/left corner intent; cancellation, demolition and explicit release without phantom connections. Two earlier bugs (shared completion observers and freed-object casting) were corrected and now covered by the passing suite.
- [x] **E2c1 physical activation passed 15/15** (user Godot 4.6.2 Output screenshot, 2026-11-09): deferred direct/right/left connections, both build orders, three-belt chain cargo conservation, occupied-port and stale-geometry refusal, cancellation, demolition safety. `PlannedConveyorRouteActivator` remains the isolated validated adapter; operational conveyor code unchanged.
- [x] **E2c2 sandbox connected-belt integration automated 17/17 PASSED** (developer Godot 4.6.2 Output screenshot): `res://tests/connected_conveyor_blueprint_e2c2_test.tscn` passed A–Q, including straight links, rendered right/left planned corner markers, restoration after cancellation, both build orders, three-belt chain and two-hop item conservation, smaller labels, and Main opt-out. The new coordinator is enabled only in Factory Testing Sandbox; no power/material/worker service or standalone save system was added.
- [x] **E2c2 manual player acceptance passed** (2026-11-09, developer confirmation and three screenshots): six manual Factory Testing Sandbox steps succeeded, showing the planned and constructed right/left conveyor corners, authorization and completed routes, cancellation behavior, and normal P-off placement. An additional targeted manual check later confirmed E authorization is independent of selected-preview rotation; correct receiver direction is still required when first placing a valid route. The scripted 17/17 and manual checks remain accepted.
- [x] **E2c2 direction-independent E authorization confirmed manually** (2026-11-09, four screenshots and developer report): authorization and construction of already placed planned conveyor corners succeed regardless of the selected placement preview's current rotation. No targeting fix needed. Receiving-segment facing remains intentional for forming the directed connection during placement. Automatically orienting the next preview is a separate optional usability enhancement, not a current blocker.
- [x] **Post-E2c2 compatibility gate PASSED 45/45** (developer Godot 4.6.2 screenshots, 2026-11-09): E2b reservations **16/16**, E2c1 deferred physical activation **15/15**, planned Storage Build Mode **6/6**, and conveyor corner cargo **8/8**. The existing planned Storage, reservation, corner and cargo conservation behavior remains validated after E2c2 manual acceptance.
- [x] **E3a planned building-port geometry PASSED 15/15 in Godot 4.6.2** (developer Output screenshot, 2026-11-09): unfinished Storage input/output matching, rotation, correct direction, invalid/far endpoints, queued/paused eligibility, cancelled/completed rejection, and no premature operations. `res://tests/planned_building_port_geometry_e3a_test.tscn`. Main and player controller unchanged.
- [x] **E3b Storage-port reservations PASSED 18/18 in Godot 4.6.2** (developer screenshot): independent Storage input/output, duplicate rejection, build-order independence, cancellation and footprint reclaim, stale-endpoint rejection, freed construction-site cleanup, destroyed endpoint release, and legacy live-belt reservation priority. No live ports or cargo were connected.
- [x] **E3c0 shared blueprint claim broker PASSED 18/18** (developer Godot 4.6.2 Output screenshot, 2026-11-09): E2b conveyor routes and E3b Storage-port plans share atomic input/output claims, reject both claimant-order conflicts and invalid partial claims, preserve independent middle-belt sides, and release claims safely on cancellation, destruction and freed construction sites. `res://tests/shared_blueprint_endpoint_ownership_e3c0_test.tscn`. The broker is **not yet installed in the player sandbox**; no physical port link or cargo was created.
- [x] **E3c1 isolated physical Storage-port activation PASSED 18/18** in Godot 4.6.2 (developer Output screenshot): both construction orders, rotated input/output, occupied/invalid/stale connections, cancellation/demolition safety, mixed E2b/E3b broker ownership, end-to-end ore through Storage and blocked-belt backpressure. `res://tests/planned_storage_port_activation_e3c1_test.tscn`. No gameplay controller or Main changes were needed to validate this component.
- [x] **E3c2a sandbox automatic Storage-port discovery PASSED 16/16** (developer Godot 4.6.2 Output and gameplay screenshots, 2026-11-09): Storage-first/belt-first planning, independent ports, single shared E3c0 broker, deferred physical activation, rotated Storage, mixed multi-step ore conservation, backpressure, cancellation, existing conveyor corners and Main opt-out. `res://tests/connected_storage_blueprint_e3c2a_test.tscn`.
- [x] **E3c2b Stage 1 — planned Storage port preview snapping STAGED (not yet Godot validated):** `BlueprintStoragePortSnapPreview` finds the nearest unclaimed planned Storage input/output using raw mouse coordinates, existing planned-port transforms, requested conveyor rotation and strict 0.65-tile attraction. Sandbox-only `WorldInteraction` uses this read-only choice for the straight conveyor ghost and still validates footprint before placement; Main stays opted out. `res://tests/storage_blueprint_preview_snap_e3c2b_test.tscn` has **14 checks, NOT YET RUN** for markers, fractional cursor, direction, radius, input/output, cancellation, rotated Storage and Main opt-out. No new operational or cargo code.
- [ ] **E3c2b Stage 2 — manual visual acceptance after F6:** open Factory Testing Sandbox, use B → conveyor 5 → P, approach the future Storage IN/OUT markers with correct R rotation; verify the green preview hard-snaps to their future belt tiles and both placed belts reserve and complete after E. Test X cancellation, wrong facing, and old P-off snapping. Rerun conveyor and Storage compatibility suites before widening to other buildings, power, or Main.
- [ ] **Next connection scope:** planned belts to unfinished Storage and other building ports, bridge/short-gap path planning, robust multi-turn route editing, and full resource-delivery validation remain separate checkpoints before enabling in Main.
- [ ] After 16/16 passes, E2c must bind reservations to player planning, show real L-shaped blueprint placeholders, and commit existing corner/direct physical connections only when both neighboring conveyor builds complete. Test right/left turns and either build order, cargo conservation, demolition, and cancellation before enabling in Main.
- [ ] **E2/E3 later:** design/test directional graph reservations, Storage port snapping, build-order independence, corner conversion, collision and cargo conservation. These are not included in E1.
- [ ] Design/test directional planned-conveyor geometry, endpoint reservations, corner handling, queued activation order, cancellation and cargo conservation without changing Main until each independent checkpoint passes.
- [ ] Extend universal job/site integration to live, opt-in Build Mode only after regressions; implement per-building construction times and non-operational planned conveyors before enabling any universal feature in Main.
- [ ] Add Blueprint Mode with safe preplanning, port markers, cancellation, authorization and queueing.
- [ ] Implement Main Hub initial power and connected pole/relay coverage, then generation/consumption and tiered drone recharge.
- [ ] Add worker drones, material-consuming construction, physical supply priorities and powered turret/wall expansion.
- [ ] Finish a small playable zombie horde defense-and-expansion demonstration; reserve other worlds, enemy factions, and interplanetary travel for after the first slice.

**Scope guard:** Keep Main scene and validated logistics/combat systems stable. Use opt-in features and Godot F6 regression suites. No disconnected save system.

---

This roadmap tracks the major development stages for Industrial Warfare.

The current goal is to build a small, playable vertical slice before expanding into larger systems.

---

## Blueprint Conveyor Ghost Hard-Snap — Cursor Coordinate Correction (2026-11-07)

- [x] Player verified delayed connection works, but yellow conveyor placement ghost does **not** visibly hard-snap to an unfinished Storage blueprint.
- [x] Trace live WorldInteraction preview: planned finder incorrectly received integer-snapped `mouse_grid_position`, despite fractional building-port placement.
- [x] Pass the raw `hit_position` instead, preserving original building-port direction and hard-snap transform validation.
- [x] Expand `planned_conveyor_port_finder_test.tscn` to **7 checks** including fractional cursor proximity.
- [x] Run updated finder regression **7/7** and Build Mode integration regression **6/6** in Godot 4.6.2 (player-confirmed screenshots, 2026-11-07).
- [x] Recheck hard-snapping in the F6 factory sandbox with a new unfinished Storage blueprint: **player confirmed snapping works** (2026-11-07).
- [ ] If still not snapping, inspect preview precedence and camera-hit targeting before adjusting collision safety or connection logic.

**No modifications to completed building connectivity, cargo transport, or Main scene construction settings.**

---


## Planned Storage — Visible Port Snapping Correction (2026-11-07)

- [x] Manual F6 testing confirmed a reserved conveyor connects once Storage is complete, but the placement ghost does **not reliably snap** when aimed at the unfinished Storage.
- [x] Extend `PlannedConveyorPortFinder` to accept the cursor near either the planned port or the proposed belt origin, retaining direction filtering and original tight search radius.
- [x] Expand `planned_conveyor_port_finder_test.tscn` to six checks, including cursor directly over planned input.
- [ ] Run 6-check finder regression and existing 6-check sandbox Build Mode integration test.
- [ ] Verify actual ghost moves/snaps to unfinished Storage port before click in F6 sandbox, without affecting parallel belts, corners, or R rotation.

**Status:** Discovery adjustment committed; local Godot validation pending.

---


## Planned Storage Conveyor Reservation — Checkpoint 1 (2026-11-07)

- [x] Add non-operational `PlannedInputPort` / `PlannedOutputPort` marker geometry copied from the future building's actual scene.
- [x] Implement optional physical-belt reservation and revalidation of endpoint geometry when construction finishes.
- [x] Add `tests/planned_storage_conveyor_test.tscn` covering six checks: geometry, reservation exclusivity, waiting cargo, completion connection, conserved unloading, and rejection of moved belts.
- [x] Run the six-check Godot regression: **6/6 passed** in Godot 4.6.2 (2026-11-07).
- [ ] Wire Build Mode preview/click handling to planned markers without bypassing existing collision and conveyor corner rules.
- [ ] Validate live blueprint-to-conveyor construction and demolition/salvage behavior.
- [ ] Only then consider enabling planned connections in the normal zombie-planet demo.

**Status:** Reservation logic passed local tests. Preview finder is now committed for separate regression; manual in-game placement around unfinished Storage is not yet available.

### Planned-port discovery checkpoint

- [x] Add `PlannedConveyorPortFinder`, a separate read-only preview finder for planned Storage input/output markers.
- [x] Add `res://tests/planned_conveyor_port_finder_test.tscn`, checking rotated geometry, snap range, requested belt direction, reserved port exclusivity, and completed-site exclusion.
- [x] Run the five-check Godot discovery test: **5/5 passed** (2026-11-07).
- [x] Integrate the finder with an **opt-in sandbox-only** Build Mode preview/click route, keeping existing corner and collision checks.\n- [x] Add `tests/planned_storage_build_mode_test.tscn` with six checks for controller reservation, cargo conservation and Main scene isolation.\n- [x] Run the six-check sandbox Build Mode integration test in Godot 4.6.2: **6/6 passed** (2026-11-07).\n- [ ] Finish manual acceptance for both planned input/output ports, belt direction, completion and cargo transfer; **visual hard-snapping confirmed** in F6 sandbox.

**No player-facing snap changes at this checkpoint.**

 No WorldInteraction placement changes in this checkpoint.

---


## Timed Storage — Conveyor Delivery Compatibility (2026-11-07)

- [x] `construction_footprint_ports_test.tscn`: **4/4 passed locally**; unfinished sites reserve the physics footprint and expose no inventory/port.
- [x] Add `tests/timed_storage_conveyor_delivery_test.tscn` covering site completion, a physically snapped conveyor, one ore delivery, item conservation, and disconnection cleanup.
- [x] Run `timed_storage_conveyor_delivery_test.tscn` in Godot 4.6.2: **6/6 passed** (2026-11-07), including actual cargo delivery and conservation.
- [x] Verify player-built conveyor connection in F6 sandbox to completed timed Storage: user screenshot shows **11 Prototype Rounds / 200** in completed Test Storage, HP **100/100**, with adjacent physical conveyor chain (2026-11-07).
- [ ] Later: design delayed building-to-existing-belt snapping, to avoid premature connections before construction completes.

**This checkpoint adds a regression scene, not new live snapping logic.**

---


## Construction and Conveyor Compatibility — Footprint Checkpoint (2026-11-07)

- [x] Confirm factory testing sandbox accepted (3/3 test checks and manual stationary-zombie verification).
- [x] Inspect ConstructionSite collision reservation and Storage port activation on completion.
- [x] Add `tests/construction_footprint_ports_test.tscn` validating placement layer, actual Godot overlap detection, absent premature inventory/ports, and final inventory/ports.
- [ ] Execute new 4-check physics-world regression in Godot 4.6.2.
- [ ] Test physical conveyor endpoint connection and cargo conservation after timed construction completes; no automatic reconnection is implemented in this checkpoint.
- [ ] Enable timed construction for conveyor-attached buildings only after those logistics checks pass.

**Checkpoint:** Regression scene committed; local execution pending. Main game and sandbox behavior unchanged.

---


## Factory Testing Sandbox — Temporary Developer Convenience

- [x] Add `res://scenes/core/factory_testing_sandbox.tscn` as a separate developer-only copy of the current Main scene, with `PrototypeMovingZombie.process_mode = DISABLED`.
- [x] Enable timed Storage construction only in this sandbox; `main.tscn` keeps the zombie active and its original construction flag unchanged.
- [x] Add `res://tests/factory_testing_sandbox_test.tscn` with three focused settings-isolation checks.
- [x] Run sandbox regression (F6): **3/3 checks passed** in Godot 4.6.2 (2026-11-07). Player confirmed in-game sandbox operates with the green zombie inactive; construction and conveyor compatibility testing can proceed without combat interruptions.
- [ ] Reconcile the temporary sandbox scene if the main prototype scene changes in future checkpoints.

**The sandbox is an isolated development aid, not a permanent combat or zombie AI change.**

---


### Timed Storage Manual F5 Acceptance — Next Step

- [x] Controller integration `tests/timed_storage_placement_test.tscn` **4/4 checks passed locally** (2026-11-06).
- [x] In Godot Main scene, temporarily enable `WorldInteraction.enable_timed_storage_construction` for F5 demonstration (default intentionally remains false for existing regression compatibility).
- [x] Place free-standing Test Storage with shortcut 3: F5 screenshot confirmed blue site at 47%, followed by screenshot of completed Storage with IN/OUT markers (2026-11-06). Actual live cargo flow still pending verification.
- [ ] Verify ordinary conveyor placement is unaffected. Storage directly snapped to an existing belt remains on the old immediate-placement path until a separate delayed port-connection integration is tested.
- [ ] Restore the Inspector flag to disabled after this focused acceptance test to retain the established baseline.


### Timed Storage World Integration — Opt-in Validation

- [x] Local Godot passed all **4/4** isolated ConstructionSite tests on 2026-11-06; combined with lifecycle **6/6**.
- [x] Added an opt-in `WorldInteraction` path for **standalone Test Storage** to place a ConstructionSite instead of an immediate building; ordinary placement defaults remain unchanged.
- [x] Added `tests/timed_storage_placement_test.tscn` with four checks for the controller integration, site footprint, timed activation and rejection of unsupported definitions.
- [x] Run the new regression in Godot 4.6.2 (**4/4 passed**). Main-world timed placement remains deliberately opt-in pending F5 inspection.
- [ ] Integrate the specialized conveyor-attached placement path and confirm no early inventory/port transfer.
- [ ] Enable construction sites in normal F5 gameplay after passing new tests, then manually test progress, location, rotation, collisions and completion.

**Status:** Opt-in world integration committed; new Godot checks pending.

---


## Zombie-Planet Playable Demo — Active Development Focus (2026-11-06)

- [x] Confirm **one zombie-planet demo** as the immediate scope; other factions, worlds, and interplanetary launches are later campaign features.
- [x] Define fortified perimeter expansion, shared ammunition/construction resource economy, RTS command view, optional player drone, and worker construction drones as design directions.
- [x] Add isolated `ConstructionLifecycle` with planned / constructing / complete states, progress, work multiplier, and safe one-time completion event.
- [x] Add `res://tests/construction_lifecycle_test.tscn` with six focused timing and transition checks.
- [x] Execute all six construction lifecycle tests in Godot 4.6.2 (**6/6 passed**, user-confirmed).
- [x] Add isolated `ConstructionSite` prototype that reserves a footprint and replaces itself with a real Test Storage building at completion.
- [x] Add `tests/construction_site_test.tscn` for four storage-activation checks (**awaiting local Godot run**).
- [ ] Integrate construction sites with a **single simple building** before generalizing to all structures and conveyor placement variants.
- [ ] Reserve build footprints while unfinished; prevent production, port transfers, and combat until completion.
- [ ] Add construction progress UI and regression checks for placement, demolition, health, logistics and selection.
- [ ] Create the central hub and worker assistance behavior; then implement material-consuming construction.
- [ ] Add expandable defensive walls, waves and a bounded victory/lose condition for the zombie demo.

**Checkpoint status:** Standalone lifecycle committed; runtime validation and live-world integration pending. No live building placement behavior changed.

---


## Phase 0 — Foundation

**Goal:** Establish a clean and maintainable technical base.

- [x] Create Godot 4.6.2 project
- [x] Establish initial project folders
- [x] Create documentation structure
- [x] Configure Git and GitHub
- [x] Review and finalize `.gitignore`
- [x] Define naming and coding conventions
- [x] Configure essential Godot project settings
- [x] Create initial input mappings
- [x] Create basic main/test scene
- [x] Make initial Git commit

**Status: Complete**

---

## Phase 1 — Core Prototype

**Goal:** Prove the basic factory-and-defense loop in a simple test environment.

Planned major systems:

- camera and world interaction
- building placement
- resource nodes
- resource collection
- inventories
- machine production
- simple storage
- basic conveyor/logistics prototype
- basic power or machine-operation constraints
- simple zombie enemy
- enemy movement toward player structures
- basic defensive structure
- basic health and damage

### 1A — Camera & Player Interaction Foundation

- [x] Create RTS-style CameraRig
- [x] Add WASD camera movement
- [x] Add mouse-wheel zoom
- [x] Add mouse-to-world raycasting
- [x] Add selectable-object system
- [x] Add material selection highlighting
- [x] Establish interaction collision layers
- [x] Add Build Mode
- [x] Add 1-meter grid snapping
- [x] Add placement validity checks
- [x] Add green/red placement ghost
- [x] Add 90-degree placement rotation
- [x] Add rotation-aware collision footprints
- [x] Support multiple prototype building types
- [x] Add prototype Build HUD
- [x] Add `player_built` classification
- [x] Add Demolition Tool
- [x] Restrict demolition to Build Mode
- [x] Add demolition HUD state
- [x] Add demolition hover targeting
- [x] Complete interaction-system refactor
- [x] Complete regression test

**Status: Complete**

### 1B — Factory & Production Foundation

- [x] Create `BuildingDefinition` resource architecture
- [x] Create data-driven prototype building assets
- [x] Refactor Build Mode to use `BuildingDefinition`
- [x] Remove legacy direct buildable-scene collection
- [x] Add `BuildingRuntime`
- [x] Inject building definitions into placed instances
- [x] Create `ItemDefinition`
- [x] Create prototype `Test Ore`
- [x] Create reusable `ItemAmount`
- [x] Create reusable `InventoryComponent`
- [x] Verify add/check/remove inventory operations
- [x] Create `ProductionRecipe`
- [x] Create `Prototype Extraction` recipe
- [x] Create reusable `ProducerComponent`
- [x] Prevent placement ghosts from running gameplay components
- [x] Produce Test Ore automatically every 2 seconds
- [x] Verify independent inventories across multiple producers
- [x] Add Production Debug HUD
- [x] Display selected building, recipe, and live stored output
- [x] Verify non-producer and non-building debug states
- [x] Remove temporary production console spam

**Status: Complete**

> Historical note: Chat 03 validated autonomous ore generation. Chat 04 replaced the small building's free-output recipe with a source-dependent Test Extractor; the reusable producer/recipe code remains for later machines.

### 1C — Resource Nodes & Extraction Foundation (Chat 04)

- [x] Define reusable `ResourceNodeDefinition` data
- [x] Create Test Ore Deposit definition and selectable world scene
- [x] Add `ResourceNodeRuntime` and `extract(amount)`
- [x] Support and test infinite versus finite resource availability
- [x] Add reusable `ExtractorComponent` with nearby-deposit detection
- [x] Transfer extracted resources into individual building inventories
- [x] Require Test Extractor placement within resource range
- [x] Preserve normal placement for non-extractor buildings
- [x] Separate extraction detection shapes from physical placement blockers
- [x] Extend debug HUD for deposits, extraction status, and stored ore
- [x] Rename small prototype to Test Extractor
- [x] Retire the obsolete Prototype Extraction recipe asset
- [x] Complete final camera/build/selection/extraction/demolition regression tests

**Status: Complete**

### 1D — Basic Storage & Logistics (Chat 05)

- [x] Define shared item-count inventory capacity and unlimited-capacity fallback
- [x] Implement partial acceptance and capacity-aware finite-deposit extraction
- [x] Create dedicated Test Storage scene and BuildingDefinition (200 capacity)
- [x] Add Test Storage to building selection (key 3), rotation, selection, and demolition
- [x] Implement safe `InventoryComponent.transfer_to()` item movement
- [x] Validate partial transfers, full destinations, empty sources, invalid/self transfers, and conservation
- [x] Add `LogisticsTransferComponent` and nearest-eligible storage discovery within a configurable radius
- [x] Transfer Test Ore automatically on a timed interval, ignoring disabled placement ghosts
- [x] Display inventory contents/capacity, transfer status, and last successful transfer in the debug HUD
- [x] Regression-test existing camera, building, extraction, selection, and demolition systems
- [x] Complete finite-resource conservation regression: 250 deposit + 50 extractor + 200 storage = 500
- [ ] Build physical conveyors, ports, inserters, and more complex routing (follow-up milestone)
- [x] Add production recipe input availability, consumption, and outputs from actual inputs (**completed in Chat 06**)
- [ ] Explore machine-operation/power constraints (follow-up)

**Chat 05 Status: Complete — Direct proximity-based logistics working; physical conveyors remain planned.**

### 1E — Production Inputs & First Manufacturing Chain (Chat 06)

- [x] Review and preserve existing `ProductionRecipe`, `ItemAmount`, `ProducerComponent`, and `InventoryComponent` architecture
- [x] Choose independent manufacturing input/output inventories to prevent capacity conflicts
- [x] Add recipe input validation and duplicate-input aggregation
- [x] Validate total output-space requirements before manufacturing
- [x] Implement guarded, synchronous input consumption and full-cycle output creation with rollback attempt on unexpected failure
- [x] Connect safe transactions to the timed `ProducerComponent`; report waiting/blocked statuses
- [x] Create permanent `Test Ingot` and `Test Ore Smelting` resources (**2 ore → 1 ingot, 2 seconds**)
- [x] Create Test Smelter scene and BuildingDefinition (**50 input / 100 output**)
- [x] Register smelter with Build Mode as **key 4**; support selection, rotation, overlap blocking, demolition, and Build HUD highlighting
- [x] Implement `LogisticsInputComponent` to pull ore from stocked nearby Test Storage using safe transfers
- [x] Configure input logistics (**up to 5 ore per second**, range **5**, target buffer **10**)
- [x] Expose separate machine input/output quantities and capacity through the Production Debug HUD
- [x] Add shared live production and extraction activity progress bar, with stopped/blocked statuses
- [x] Correct extractor status when inventory is full or deposit depleted
- [x] Verify smelter output-full blocking, retention of ingredients, and 0% progress
- [x] Pass **36/36** Chat 06 manufacturing test assertions and re-run Chat 05 inventory transfer regression
- [x] Verify finite-500 resource conservation with deposit, extractor, storage, smelter input, and manufactured ingots
- [x] Commit and push tested Chat 06 gameplay changes to `main`
- [x] Document gameplay milestone and troubleshooting

**Chat 06 Status: Complete — First automatically supplied Test Smelter produces Test Ingots with separated inventories and live progress.**

#### Future Logistics and Manufacturing Follow-Ups

- [ ] Automate finished-ingot transfer out of the smelter and support downstream destinations
- [ ] Prototype physical conveyor/inserter/port routing beyond proximity transfers
- [ ] Add more production recipes, machine tiers, and configurable downstream processing
- [ ] Introduce power/fuel/machine-operation constraints where they improve gameplay
- [ ] Improve the prototype production debug display into a final player-facing machine interface

### 1E.1 — Recipe Selection & Input Acceptance Foundation (Chat 07, first checkpoint)

- [x] Confirm physical-belt, ammunition-first factory-defense game direction in [GAME_VISION.md](GAME_VISION.md)
- [x] Add per-machine `available_recipes` list while retaining existing active `recipe`
- [x] Implement conservative `select_recipe()` changes without deleting input/output inventory items
- [x] Add read-only `accepts_input_item()` based on the currently selected recipe
- [x] Gate temporary smelter input logistics using the producer's active-recipe acceptance decision
- [x] Update Test Smelter scene with recipe list and ProducerComponent reference
- [x] Pass **10/10** recipe-selection, **6/6** ingredient-acceptance, and **5/5** recipe-aware logistics tests
- [x] Rerun **36/36** Chat 06 manufacturing checks, existing inventory-transfer tests, and active factory gameplay
- [x] Commit and push this checkpoint's tested gameplay and isolated test scenes to `main`
- [x] Document architecture, development log, roadmap, and troubleshooting

**Checkpoint status: Complete.** This is recipe-control infrastructure, not yet a player recipe-selection UI and not yet physical material transport.

### 1E.2 — Machine Input/Output Ports & Logical Item Handoffs (Chat 07, second checkpoint)

- [x] Add reusable `ItemPortComponent extends Marker3D` with `INPUT`/`OUTPUT` roles
- [x] Define recipe-aware and universal-storage admission policies
- [x] Validate full-request free capacity and full source item availability without modifying inventory
- [x] Place and orient `InputPort` and `OutputPort` on the Test Smelter, referencing correct inventories and producer
- [x] Verify port world positions and outward directions after a 90° building rotation
- [x] Add safe manually invoked port-to-port transfers using existing `InventoryComponent.transfer_to()`
- [x] Reject invalid source/destination roles, unsupported items, same-inventory transfers and full destinations
- [x] Validate complete ore → smelter → ingot → storage handoff with blocked export and resource conservation
- [x] Pass **29/29** port checks; rerun **21/21** Chat 07 recipe checks, **36/36** Chat 06 checks, inventory tests and normal factory
- [x] Commit and push tested port scripts, scene changes and four new test scenes to `main`
- [x] Document architecture, dev log, roadmap and port-specific diagnostic expectations

**Checkpoint status: Complete — safe logical handoffs and orientable port markers, not yet an operational physical conveyor network.**

### 1E.3 — Straight Conveyors, Snapping and Build Placement (Chat 07.4)

- [x] Add world-space endpoint geometry and strict connection tolerances
- [x] Create ConveyorStraight scene with visible mesh, directional markers and footprint
- [x] Track at most one previous and one next belt; clean up reciprocal links on deletion
- [x] Implement straight snap-after, read-only snap previews, and snap-before with rotation support
- [x] Register Conveyor Belt as slot **5**, preserving the four original shortcuts
- [x] Make Build Mode ghost snap to the nearest compatible open input/output
- [x] Commit exactly one new conveyor per snapped click, or roll back on a rejected connection
- [x] Provide reliable selection/demolition and distinct Layer 2 / Layer 3 hitbox responsibilities
- [x] Pass **40/40** conveyor regression checks and verify main factory gameplay
- [x] Commit and push the tested conveyor milestone to main
- [x] Document the milestone and remaining work

**Status: Complete — connected straight conveyor geometry and placement, but no inventory transport over belts.**

### 1E.4 — Automatic Corner Conversion and Directional Conveyor Visuals (Chat 07.5, 2026-10-27)

- [x] Add tested right- and left-turn conveyor scene endpoints and world-space alignment.
- [x] Keep **one Conveyor Belt construction tool (key 5)**, with a straight placement ghost; no separate corner build-menu entries.
- [x] Convert an existing straight conveyor **in place** when a new perpendicular, correctly oriented straight is placed adjacent to its available output; retain incoming links and node identity.
- [x] Guard occupied outputs and invalid geometry; roll back unsuccessful conversions without altering the existing line.
- [x] Verify left/right conversion, rotation of connected assemblies and reciprocal-link cleanup on demolition.
- [x] Add visible steel-gray L-shaped placeholder corner meshes, widened to match straight-belt width.
- [x] Add bright directional arrows under `OutputEndpoint` for placed straight belts, converted corners, and placement ghosts.
- [x] Verify actual Build Mode turns and different travel directions, plus selection/demolition and an inspected collision overlay.
- [x] Push corner scripts, scenes and local test assets to GitHub `main`.
- [ ] Replace the committed overlapping-box corner mesh implementation with exact continuous single-surface geometry, if desired; clean up stepped seams and make physics/interaction footprints precise.
- [ ] Complete a single consolidated regression run of all prior and new test scenes, then record its aggregate result.

**Status: Core 90° construction and directional cues working.** Reported individual local passes include 8/8 corner connection, 8/8 left-corner, 6/6 corner-preview, 8/8 turn-intent, 8/8 piece-selection, 8/8 in-place conversion, 8/8 full-chain, and 8/8 visual-geometry checks, in addition to successful main-game construction and demolition. These were observed at different checkpoints; a final single-run total is **not** claimed. Closed-loop final connections and item transportation remain unimplemented/unverified.

#### Remaining Logistics Follow-Ups After Chat 07

- [ ] Verify and implement explicit closure of already placed conveyor loops, without creating an overlapping new belt; guard endpoint availability.
- [ ] Normalize `InteractionHitbox` size/slight rotation and refine corner-shaped collision/selection footprints.
- [ ] Simplify legacy corner ghost selection and remove redundant debug/reset paths when safe.
- [ ] Connect machine and storage input/output ports to conveyor endpoints.
- [ ] Prevent distant or disconnected manual port handoffs from being used by gameplay logistics.
- [x] Implement one-item, generic, connection-validated timed belt-to-belt transport and backpressure with tested conservation (Chat 08 foundation).
- [ ] Finalize throughput tuning, visible travel, machine/belt interface rates and broader end-to-end capacity behavior.
- [ ] Design universal small/medium/large slot-and-stack storage.
- [ ] Add separate placeable splitters and mergers after straight/turn routing works.
- [ ] Replace proximity logistics only after physical belts pass manufacturing regression checks.
- [ ] Build ammunition supply and supply-dependent defense for the First Night slice.

### 1E.5 — Generic Physical Conveyor Transport Foundation (Chat 08, 2026-10-27)

- [x] Add one-item `CargoInventory` and reusable `ConveyorTransportComponent` to `ConveyorStraight`.
- [x] Preserve item definitions generically; no ore-, ingot-, metal- or ammo-specific belt logic.
- [x] Require reciprocal directed segment links and aligned endpoints for belt-to-belt handoffs.
- [x] Add automatic timer, blockage preservation, and resumed transfers.
- [x] Verify right/left corner conversion retains cargo and progress.
- [x] Verify a six-segment chain carries three distinct item definitions without overtaking or loss.
- [x] Block **player-tool demolition** of occupied or invalidly configured belts.
- [x] Pass **44/44** assertions across six separately executed Godot test scenes; rerun integration and gameplay checks.
- [x] Push tested gameplay changes to GitHub `main`.
- [x] Add a generic visible box for occupied straight and in-place left/right corner belts, synchronized with travel progress.
- [ ] Add **distinct item-specific** meshes/materials/models based on `ItemDefinition` (the current box is shared).
- [x] Add Test Extractor OutputPort and reuse Test Smelter input/output ports; implement read-only port-to-belt snap transforms, reciprocal physical connections, guarded loading/unloading and automatic timer-driven transfers.
- [x] Integrate building-port snapping and connection commits into **player-facing Build Mode**; include placement obstruction checks and occupied-port previews (completed after the 08.3F foundation).
- [x] Add universal physical input/output ports to Test Storage (subsequent Chat 08 gameplay integration).
- [x] Pass isolated Extractor → three belts → Smelter → Test Ingot production route (seeded ore, manually advanced timers, without storage).
- [ ] Test full Extractor → Belt → Storage → Belt → Smelter → Belt → Storage in actual gameplay; replace proximity logistics only when safe.
- [ ] Decide a safe item recovery/drop policy for non-player belt destruction and persistence.
- [ ] Refine loop closure, speed/capacity balancing, exact corner collision shapes, and comprehensive test orchestration.

**Historical checkpoint status (08 foundation):** Belt-to-belt cargo transport validated before Build Mode integration. **Superseded:** The normal game now supports physical connections between buildings; legacy proximity components have not yet been formally retired.
### 1E.6 — Building Port Integration & Isolated Production Route (Chat 08, 2026-10-27)

- [x] Add conveyor cargo visuals for straight and left/right corners; preserve generic `ItemDefinition` behavior.
- [x] Add Extractor OutputPort and validate 90-degree building rotation.
- [x] Implement read-only building-port preview transforms and exclusive, persistent belt-to-port connections.
- [x] Enforce reciprocal links, current physical marker alignment, valid producer output ownership and recipe-controlled input acceptance.
- [x] Implement guarded loading and unloading for any valid item type, plus timer-driven building input/output handoffs and full-destination backpressure.
- [x] Pass **86/86** newer checks across ten separate Godot test scenes (total Chat 08 **130/130** across sixteen separate reported suites).
- [x] Validate isolated Extractor → three connected belts → Smelter: two seeded ore produce one ingot with correct accounting.
- [x] Commit and push this code and regression suite to `main`.
- [x] Support normal in-game placement/snap discovery and hookup from player-built belts to buildings via `WorldInteraction` (subsequent Chat 08.3F/08.3G integration).
- [x] Add Test Storage physical ports and player-built routes through Storage; final full-chain isolation from legacy proximity logic remains to be validated.
- [ ] Test deposit-fed extraction, simultaneous item traffic, steady throughput and removal of proximity transfers without breaking the original factory.

**Historical checkpoint status (08.3F-1):** The isolated seeded-ore test passed before normal Build Mode hookups existed. **Superseded by 08.3G:** Building-port links and output export work during player placement. Distinct item visuals, safe cargo recovery, and verified retirement of the parallel proximity flow remain pending.
### 1E.7 — Full Player-Built Conveyor Logistics, Unified Grid & Routing Buildings (Chat 08.3G, 2026-10-30)

- [x] Implement free-end and missing-corner preview/commit, including source/receiver existing-straight conversions.
- [x] Implement exact two-ended bridging, fractional straight connectors and perpendicular variable-leg L connectors with real collision/selection and item transport.
- [x] Normalize physical item velocity over variable connector lengths using `ConveyorPathMotion`.
- [x] Apply `FactoryGrid` origin parity and rotated port alignment to all building definitions.
- [x] Convert Merger to **1×1, 3 IN / 1 OUT**, with three independent bounded input buffers, one output buffer, round-robin fairness and per-lane counters.
- [x] Add **1×1 Splitter, 1 IN / 3 OUT**, with three independently buffered outputs, disconnected/full output skipping and conservation.
- [x] Add the build slots **6** / **7** and real-time Merger/Splitter input/output diagnostics.
- [x] Receive developer-reported passing isolated regressions for grid/merger/splitter after redesign, and live evidence of 13 Splitter transfers (**5/4/4**).
- [x] Verify that small gaps can be physically filled and their item movement appears speed-consistent in live gameplay.
- [x] Confirm live 1×1 Merger with three incoming conveyor routes and successful output-full **backpressure/recovery**. The user confirmed operation; numerical `From A/B/C` HUD counters were not separately captured and remain an optional benchmarking follow-up.
- [x] Complete final 20/20 manual Godot regression scenes (four rounds) and user-confirmed ore-to-ingot factory chain in live gameplay. **Separately verifying physical-only item conservation with legacy proximity scripts disabled/accounted for remains pending.**
- [x] Accept **core Chat 08 physical logistics milestone** and record verification evidence in the devlog/regression checklist (2026-10-30); leave robustness/migration items as follow-up work.
- [ ] Add safe cargo-recovery handling for destructive events and then retire/gate old proximity logistics after conservation tests.

**Status: Core physical logistics milestone accepted (2026-10-30): 20/20 manual regression scenes passed; Merger, Splitter, blocked-output recovery and full ore-to-ingot gameplay confirmed.** Legacy proximity retirement, measured physical-only conservation and destructive-event cargo recovery are explicitly deferred. See [CHAT_08_FINAL_REGRESSION.md](CHAT_08_FINAL_REGRESSION.md). Earlier 08.3F sections are historical checkpoints.

### 1E.8 — Physical-Only Factory and Ammunition Production (2026-10-31)

- [x] Verify finite-deposit conservation through physically connected Extractor → Storage → Smelter → Storage, without legacy proximity movement (**9/9** Godot checks).
- [x] Add `Prototype Rounds` and a reusable `1 Test Ingot → 4 Prototype Rounds` recipe (temporary prototype ratio).
- [x] Add 2×2 Prototype Ammunition Press using existing producer/input/output components, independent inventories and physical conveyor ports (**9/9** isolated checks).
- [x] Register Ammunition Press in Build Mode slot **8**, with rotation, HUD selection and safe demolition (**9/9** integration checks).
- [x] Verify live production and physical delivery of Prototype Rounds to normal Test Storage (**6 rounds visible** in the user's HUD screenshot).
- [ ] Finalize ammunition balance, ammunition-specific cargo graphics and the turret's combat behavior.

**Status: Ammunition production and physical warehouse delivery developer-verified.** The old proximity components remain in source for compatibility, but their extractor/smelter scene nodes are disabled; retain them until the migration is fully documented and broader conservation coverage is complete.

### 1F — Enemy & Defense Prototype

**Defense foundation accepted:** The 1×1 ammunition-fed turret has a physical input port, 40-round magazine, guarded firing transactions, and cooldown. Both the isolated ammo regression (**10/10**) and main-scene Build Mode slot **9** regression (**12/12**) passed locally in Godot 4.6.2. The Debug HUD displays magazine quantity, port connection, readiness, cooldown and shot count. **Live ammunition connection now accepted (2026-11-01):** A normal gameplay screenshot showed the turret's ammunition conveyor connected and its magazine holding **9 / 40 Prototype Rounds** with `Status: Ready`, `Cooldown: 0.00 s`, and `Fired Shots: 0`. Automated turret targeting and instant-hit damage are integrated and were verified with the stationary target in both Godot regression tests and live gameplay. Visible projectiles, line of sight and moving-zombie encounters remain separate improvements.

- [x] Validate turret ammunition-only input, backpressure, firing/cooldown, conservation and demolition (**10/10** isolated regression).
- [x] Validate turret Build Mode slot 9, HUD, port placement, ammo input and connection cleanup (**12/12** local Godot regression).
- [x] Confirm physical delivery of factory-produced Prototype Rounds to a player-placed turret's magazine (**9 / 40 rounds, live HUD screenshot**).
- [x] Pass isolated turret targeting, cooldown, conservation and dummy damage regression (**12/12** in local Godot 4.6.2).
- [x] Validate the main-scene turret/hostile dummy combat integration (**11/11 passed locally in Godot 4.6.2**).
- [x] Validate automatic turret fire and visible target defeat during normal player-controlled gameplay (**TARGET DEFEATED** shown in user screenshot, 2026-11-01).
- [x] Validate main-scene automatic targeting and ammunition-dependent instant-hit damage in the isolated integration test (**11/11**).
- [x] Confirm the first regular-play combat victory against the stationary target (**TARGET DEFEATED** displayed); visible projectile simulation remains a later step.
- [x] Validate isolated moving-zombie approach, structure reacquisition and turret compatibility (**9/9** in local Godot 4.6.2).
- [x] Validate moving zombie integration in the main game (**12/12 local Godot tests passed**, Nov 1, 2026). Static target remains unchanged.
- [x] Manually verify the moving zombie approaches a placed Storage building and stops beside it in the playable main world (2026-11-01 screenshot; precise stop distance previously checked by automated tests).
- [x] Manually verify a physical-ammunition-fed turret defeats the moving zombie in the playable main world (user screenshot shows two separate **TARGET DEFEATED** labels; green zombie approached the newly placed turret).
- [ ] Add navigation toward player structures
- [x] Validate non-destructive BuildingHealthComponent and zombie melee damage (**12/12 local Godot tests passed**).
- [x] Validate 100 HP across eight player-buildable structure scenes, shared durability HUD, preserved stored cargo and zero-HP targeting (**11/11 passed in local Godot 4.6.2**).
- [x] Re-run the adjusted `tests/zombie_building_melee_test.tscn` after scene changes (**12/12 passed locally**).
- [x] Validate live zombie melee in the Main scene with durable factory buildings (**12/12 local Godot integration tests passed**).
- [x] Attach ZombieMeleeComponent to the playable moving zombie using 10 HP per attack and a one-second cooldown; validated in the Main-scene integration regression (**12/12**).
- [x] Confirm in regular gameplay that a moving zombie damages an Extractor to **0 / 100 HP**, with the building still present and **19 Test Ore** visible in its inventory (manual screenshot, 2026-11-01). The earlier 12/12 integration test specifically verified Storage stock and conveyor-link preservation; that was not independently visible in this latest screenshot.
- [x] Validate **actual Main-world building destruction at zero HP** using `res://tests/live_zombie_destruction_test.tscn` (**12/12 passed locally in Godot 4.6.2 on 2026-11-02**). The fatal tenth hit removes only the building, preserves neighboring belts and spawns salvage; failed recovery leaves the 0-HP structure intact for retry.
- [x] Confirm in regular F5 gameplay that a zombie destroys a player-placed structure and leaves visible wreckage while clearing the building HUD (**2026-11-02 screenshot: green zombie beside WRECKAGE**). The screenshot does not show a resource-filled cache; material accounting was established in earlier automated regressions.
- [x] Validate **Step 09.18F1: Independent conveyor durability** across straight, right-corner and left-corner shapes (**50 HP**, one cargo slot). `res://tests/conveyor_durability_foundation_test.tscn` passed **12/12 locally in Godot 4.6.2**.
- [x] Step 09.18F2: Validate zombies selecting, attacking and destroying straight/left/right conveyor segments in Main, with salvage, protected neighboring belts and safe recovery retry. `res://tests/live_zombie_conveyor_destruction_test.tscn` **12/12 passed locally in Godot 4.6.2 on 2026-11-02**, including the corrected diagonal retargeting arrival.
- [x] Step 09.18F3: Confirm in F5 gameplay that the moving zombie destroys placed conveyor sections and leaves visible **WRECKAGE**; screenshot shows two distinct wreckage placeholders near the green zombie (2026-11-02). The screenshot does not directly show independent neighbor-belt survival or recovered cargo; those were verified in the 12/12 automated belt-destruction suite.
- [x] Step 09.18F4: Validate **conveyor HP, cargo and connection display** for intact straight/left/right belts, dynamic damage/cargo updates, and automatic selected-belt HUD cleanup at destruction (`res://tests/conveyor_health_hud_test.tscn`, **12/12 passed in local Godot 4.6.2 on 2026-11-02**).
- [x] Step 09.18F5: Confirm in regular F5 gameplay that selecting a conveyor displays its health and logistics: screenshot shows a yellow-selected belt at **40/50 HP**, Intact, 0/1 cargo, and disconnected input/output, with the moving green zombie nearby (**2026-11-02**). Selected-object clearing on destruction was previously confirmed by the 12/12 HUD regression and F5 wreckage screenshots.
- [ ] Polish the conveyor HUD's automatically generated scene name (e.g. `@Node3D@10`) into a readable belt type/label during the planned UI pass.
- [x] Final regression Round 1 — moving enemy/combat compatibility: `prototype_moving_zombie_test.tscn`, `live_moving_zombie_integration_test.tscn`, `zombie_building_melee_test.tscn`, `live_zombie_melee_integration_test.tscn`. (all four suites passed locally in Godot 4.6.2, 2026-11-02).
- [x] Final regression Round 2 — factory/logistics compatibility: `conveyor_physical_only_conservation_test.tscn` (**9/9**), `ammunition_press_build_mode_test.tscn` (**9/9**), `defensive_turret_build_mode_test.tscn` (**12/12**). **All 30/30 checks passed in local Godot 4.6.2** (confirmed 2026-11-02).
- [x] Final regression Round 3 — destructive recovery/selection: `live_zombie_destruction_test.tscn`, `controlled_destruction_transaction_test.tscn`, `world_salvage_destruction_test.tscn`, and `live_zombie_conveyor_destruction_test.tscn` (**all 4 scenes and all 48/48 checks passed locally in Godot 4.6.2, confirmed 2026-11-02**).
- [x] Validate **lossless destruction cargo recovery** for Storage, multi-inventory manufacturing and cargo-bearing belts (`tests/destruction_cargo_recovery_test.tscn`: **12/12 passed locally in Godot 4.6.2**). Current test escrow uses 100% recovery as a temporary safe default, **not** final salvage balance.
- [x] Validate **controlled source removal after escrow** using `tests/controlled_destruction_transaction_test.tscn` (**12/12 passed locally in Godot 4.6.2**). Confirmed queued deletion, stopped processing, safe reciprocal disconnection, salvage capacity refusal, and unaffected neighboring belts.
- [x] Validate **Main-world surviving salvage placeholders** through `tests/world_salvage_destruction_test.tscn` (**12/12 passed locally in Godot 4.6.2**; 15/15 source items retained in five independent world caches). These caches are runtime-only and not yet player-pickable.
- [ ] Future follow-up: implement player collection and save/load persistence for wreckage salvage, plus resource-loss balancing. Current caches remain runtime-only; the accepted destruction milestone delivers lossless in-world salvage and safe removal, not pickup/persistence.
- [ ] Decide optional repair of damaged surviving structures and rebuilding/salvage for destroyed structures; **0-HP permanent disabled state is not the intended final gameplay**.
- [ ] Add basic defensive structure
- [ ] Add player/factory survival test

**Phase 1 Status: In Progress**

---

### 1G — Unlocked Building Catalog & Player-Customizable Build Hotbar (In Progress)

**Phase entry:** Step 09.18 building/conveyor destruction has passed three final regression rounds and F5 gameplay validation. Custom hotbar work is now underway. Its model and conveyor identity migration have been accepted, with 80/80 targeted conveyor regressions passed. Live number-key routing and dynamic HUD are newly implemented and awaiting the 1G3 Godot test; catalog UI and disk persistence are still future work.

- [x] **Phase 1G1 — Stable-ID hotbar foundation:** `res://tests/build_hotbar_configuration_test.tscn` passed **12/12** locally in Godot 4.6.2 (2026-11-02). Covers defaults, Turret → key 1, Storage → key 9, swaps, empty/locked slots, JSON payloads and catalog reordering.
- [ ] Add a Build Catalog menu listing all unlocked `BuildingDefinition` entries, organized by building category; handle locked entries explicitly.
- [x] **Phase 1G3 — Configurable live number keys and dynamic Build HUD:** `WorldInteraction` resolves 1–9 through stable building IDs and the HUD displays assignments, selection, and empty slots. `res://tests/build_hotbar_keyboard_integration_test.tscn` **12/12 passed locally in Godot 4.6.2 (confirmed 2026-11-04)**: Turret → 1, Storage → 9, Conveyor Belt → 4, empty/locked slots, and legacy defaults. First regression exposed a test-only autogenerated Turret preview node-name assumption, now corrected.
- [x] **Phase 1G3 F5 gameplay acceptance:** The developer confirmed that key **1–9 highlights switch correctly** in normal F5 gameplay (2026-11-04). Actual reassignment remains available in the model/API; player-editable controls are the next Build Catalog milestone.
- [ ] **Step 09.18G — Wreckage inspection and safe cleanup:** A discovered usability gap after F5 testing: world salvage had no selection hitbox, highlight, inventory HUD or cleanup. Implemented selectable Layer-2 wreckage, contents/status display and empty-only demolition; **12-case F6 test pending** at `res://tests/wreckage_selection_cleanup_test.tscn`. Stocked caches remain protected until player salvage collection is designed and tested.
- [ ] **Phase 1G4 — Unlocked Build Catalog menu:** Provide a selectable list of unlocked buildings, assign/swap/clear slots without affecting world placement, and later persist the configuration across sessions.
- [ ] Allow players to assign, swap, remove, and rearrange items in nine initial hotbar slots. Assigned number keys select the corresponding building while Build Mode is active.
- [x] **Phase 1G2 — Stable conveyor identity:** Replaced **22 hard-coded slot-5 comparisons** in `scripts/world_interaction.gd` with `_is_conveyor_selected()` checking `BuildingDefinition.building_id == "conveyor_belt"`. The developer confirmed `res://tests/conveyor_building_identity_test.tscn` **12/12 passed locally in Godot 4.6.2 (2026-11-04)**, including both corner variants with Conveyor Belt moved from definition index 4 to index 0, and negative tests for the former slot.
- [x] **Phase 1G2 regression Round A — Port snapping and corners (37 checks):** `conveyor_building_placement_snap_test.tscn` (8/8), `conveyor_receiver_auto_snap_test.tscn` (11/11), `conveyor_source_corner_auto_snap_test.tscn` (10/10), `conveyor_terminal_building_corner_test.tscn` (8/8). **37/37 passed locally in Godot 4.6.2 (2026-11-04).**
- [x] **Phase 1G2 regression Round B — Gap and bridge connectors (43 checks):** `conveyor_missing_corner_placement_test.tscn` (9/9), `conveyor_dual_ended_bridge_test.tscn` (11/11), `conveyor_fractional_bridge_test.tscn` (12/12), `conveyor_offset_corner_bridge_test.tscn` (11/11). **43/43 checks passed locally in Godot 4.6.2 (2026-11-04)**. Phase 1G2 closes with **80/80** targeted port, corner, snap and bridge regression checks.
- [ ] Complete a focused F5 default-key compatibility check; then make remapping available through the in-game Build Catalog so custom keys can be tested manually. Dynamic Build HUD and remapped corner previews passed the isolated 1G3 regression.
- [ ] Persist slot choices by stable `BuildingDefinition.building_id` and restore them on restart; validate changes against building unlock state.
- [ ] Add Godot regression coverage for slot customization, swaps, locked building refusal, controller/keyboard input, menu focus, saves/reloads, and previously passed conveyor tests.

**Scope:** UI/input and persistence only. The catalog model is not yet wired to the playable game; keep the current fixed shortcut system in place until placement, HUD and saving are individually validated. The accepted destruction milestone remains unchanged.

---

### Phase 1G6 — Building Catalog Expansion (Checkpoint 1)

- [x] Organize unlocked Building Catalog dropdown options by `BuildingDefinition.category` without altering stable-ID assignments.
- [x] Add `tests/build_catalog_category_test.tscn` to check grouped entries, assignment swaps, and Restore Defaults.
- [x] Validate category regression in Godot 4.6.2 (**3/3 checks passed**, 2026-11-06) and confirm the categorized M-menu dropdowns during regular F5 gameplay.
- [ ] Evaluate future building expansion only after reviewing vertical-slice priorities. Splitter and Merger physical routing are already implemented.
- [ ] Keep unlock/research progression and per-save settings with future main save/load architecture.

**Status: Checkpoint 1 complete — automated and manual validation confirmed.**

---

## Phase 2 — Zombie Colony Prototype

**Goal:** Combine factory automation and defense into a playable scenario.

Planned systems:

- small abandoned settlement
- zombie spawning zones
- resource extraction
- production chain
- defensive perimeter
- day/night progression
- increasing enemy pressure
- basic player progression
- factory expansion decisions

---

## Phase 3 — First Night Vertical Slice

**Goal:** Create the first polished, showcase-ready gameplay experience.

The player should be able to:

1. Enter a hostile colony world.
2. Explore the immediate area.
3. Locate useful resources.
4. Establish a small industrial base.
5. Build a basic production chain.
6. Prepare defensive structures.
7. Survive the first major zombie attack.

This milestone should feel like a small but complete version of the larger game concept.

---

## Phase 4 — Expansion

After the First Night vertical slice is stable, evaluate:

- larger factory systems
- more complex logistics
- additional zombie types
- abandoned towns and cities
- vehicle systems
- technology progression
- larger maps
- additional planets
- different enemy factions
- advanced warfare systems
- performance optimization

---

## Current Position

Completed:

- Phase 0 foundation
- Phase 1A camera/player interaction foundation
- Phase 1B factory/production foundation
- Phase 1C resource nodes, deposit-aware extraction, and placement validation
- Phase 1D (Chat 05) capacity-aware inventories, dedicated storage, direct automatic transfers, and storage/logistics debugging
- Phase 1E (Chat 06) guarded recipe-based manufacturing, two-inventory Test Smelter, stocked-storage input logistics, progress/status feedback, and successful conservation/regression testing

**Chat 07 recipe, machine-port and straight-conveyor checkpoints completed:** Recipe controls (**21/21** checks), safe manual machine-port handoffs (**29/29**) and buildable, snapped straight conveyor links (**40/40**) have developer-reported passing regression tests, alongside earlier manufacturing (**36/36**) and inventory/gameplay tests. Tested conveyor code was pushed to main. Details: Phase 1E.1–1E.3 and [ARCHITECTURE.md](ARCHITECTURE.md).

**Chat 07.5 checkpoint:** In-place left/right corner conversion, yellow arrows, visual L-shaped placeholders and tested connection/demolition behavior remain working.

**Accepted milestone (Chat 08.3G-3K, 2026-10-30):** Player-built physical belts, corners, variable-length connectors, uniform cargo pacing, shared grid and 1×1 Merger/Splitter are implemented on GitHub `main`. **All 20 final individual manual Godot test scenes passed**. The Splitter's live HUD recorded **13 routed items (5/4/4)**, the three-input Merger worked in gameplay, and the developer confirmed downstream backpressure/recovery and the complete ore-to-ingot factory chain. Exact live Merger per-lane counters were not captured, and safe retirement of legacy proximity scripts still requires a physical-only conservation test. Details: [CHAT_08_FINAL_REGRESSION.md](CHAT_08_FINAL_REGRESSION.md).

**Current next step (2026-11-01):** The live physical ammo chain into the turret magazine is accepted (**9 / 40 rounds**). Turret ammo-only (**10/10**), Build Mode (**12/12**), and isolated targeting/damage (**12/12**) regressions have passed locally. The player-buildable turret now has the ammo-gated targeting script, and a stationary 30-HP target is in the main world at **(-6, 0, -6)**. The `tests/live_turret_combat_integration_test.tscn` regression has now passed **11/11**, confirming main-scene targeting, belt-fed ammo, hits and defeated-state UI. Player-controlled live combat is accepted: the developer's screenshot shows the stationary dummy's **TARGET DEFEATED** state next to the ammunition-fed turret and factory conveyors. Shot counters were not visible in the screenshot; those were separately verified by the **11/11** main-scene regression. The `res://tests/live_moving_zombie_integration_test.tscn` integration suite passed **12/12** locally after the isolated movement suite passed **9/9**. The developer visually confirmed the moving zombie approaching and stopping beside player-built Storage in regular gameplay. The live moving-enemy encounter is now accepted: the moving zombie approached a newly placed turret, and the user screenshot shows both the original stationary target and the moving zombie defeated. The isolated BuildingHealth/ZombieMelee suite passed **12/12**. Eight player-buildable structure scenes now carry 100 HP and the Production Debug HUD displays it. The `res://tests/building_health_integration_test.tscn` scene passed **11/11** in local Godot 4.6.2, including cargo/port preservation and shared durability HUD. The adjusted isolated melee regression passed **12/12** after universal building health was added. The Main moving-zombie scene now includes ZombieMeleeComponent with 10 damage and a 1-second cooldown; `res://tests/live_zombie_melee_integration_test.tscn` passed **12/12** locally in Godot, validating melee, health, inventory and port preservation, and target reassignment. At zero HP structures currently remain present with cargo and ports intact **only as a testing safeguard**. The confirmed final design is that structures and conveyor sections can be destroyed, with safe local disconnection, cargo resolution and appropriate wreckage. Destroying one component must not remove an entire otherwise-undamaged belt network. Live zombie melee is regression-validated. Manual F5 gameplay acceptance is complete using a Test Extractor: the moving zombie reduced it to **0 / 100 HP**, and its HUD showed **Disabled** without deleting the building. Its production status separately still read **Extracting**, so automatic operational shutdown is the next implementation goal. A separate moving zombie is now placed in Main at **(8, 0, -7)**, and the static dummy remains at **(-6, 0, -6)**. Pathfinding and collision avoidance remain unimplemented; zombie melee has passed the dedicated integration regression and awaits manual gameplay validation. Zombie movement, spawned waves, projectile visuals, building damage, cargo recovery, slotted storage and persistence remain follow-ups.


---

### Phase E3d5a — Blueprint Construction Priorities and Waiting Queue (2026-11-10)

- [x] Add High / Normal / Low priority metadata to authorized construction jobs without changing their completion time, power/material/worker requirements, or physical factory behavior.
- [x] In sandbox Blueprint Selection Mode (Q), press **H**, **N**, or **L** to assign the selected planned sites to High, Normal, or Low priority. E and Ctrl+E keep their existing authorization behavior.
- [x] Add a stable waiting queue: **High → Normal → Low**, FIFO within each priority. Construction jobs enter only if their state is genuinely QUEUED; constructed/started/cancelled sites are pruned.
- [x] Show selection priority counts, pending queue length and next queued job in the Factory Blueprints HUD.
- [x] Retain sandbox's explicit debug requirement override: it still starts test construction immediately. Priority **does not** fabricate workers, reserve materials, create power, or throttle work before the worker system exists.
- [x] **Godot F6 validation:** `res://tests/blueprint_construction_priority_e3d5a_test.tscn` — **15/15 checkpoints passed** (developer screenshot, 2026-11-10).
- [x] Manual sandbox Q → select → H/N/L priority assignment validated (developer screenshot, 2026-11-10): six selected planned Storage blueprints, priority mix **H 2 | N 2 | L 2**, waiting queue 0 as expected before authorization. Selected-only E authorization was already covered by automated regression; a separate manual post-E construction screenshot has not been supplied.
- [ ] Implement actual finite worker-drone dispatch, real availability providers, power/material checks and progression only after isolated tests. Don't enable the new queue in Main until those requirements exist.

**Status: E3d5a priority assignment accepted — 15/15 automated checks and manual six-blueprint H2/N2/L2 assignment verified. Actual finite worker dispatch remains future scope.**



### Phase E3d5b — Finite Construction Worker Slots (Foundation; 2026-11-10)

- [x] Add `BlueprintConstructionSlotScheduler` as an isolated finite-capacity scheduler with explicit slot configuration (1–16).
- [x] Order eligible authorized jobs by **High → Normal → Low**, with stable registration-order ties; allow jobs blocked by power/material availability to remain waiting without consuming slots.
- [x] Keep active jobs non-preemptive when a higher-priority job joins the queue; when readiness is lost, pause while retaining progress and release the worker slot.
- [x] Resume paused work when readiness and a slot are available; completion/cancellation releases the slot and allows the next eligible job to start.
- [x] Add `res://tests/blueprint_construction_slots_e3d5b_test.tscn` (15 checks covering capacity, priority, explicit readiness, no-preemption, pause/resume, completion/cancellation, and isolation).
- [x] **Godot F6 verification passed (15/15)** on 2026-11-10 (developer-provided output screenshot). This is an **isolated test-only service**; not instantiated in Main or the regular Factory Testing Sandbox and has no physical worker drones.
- [ ] Next: real power and delivered-material readiness providers; assign finite physical worker-drone availability only after those services have their own regressions.

**Status:** E3d5b isolated scheduler accepted — **15/15 automated checks passed**. Real readiness providers and physical drone dispatch are future milestones; existing E3d5a UI and normal gameplay are unchanged.


### Phase E3d5c1 — Read-Only Construction Readiness Probe (Staged; 2026-11-10)

- [x] Add an isolated `BlueprintConstructionReadinessProbe` that accepts only authorized live sites; unknown/malformed power reports fail closed.
- [x] Check a caller-provided, nonempty construction bill of materials against a real live `InventoryComponent`; report shortages per `ItemDefinition`, and reject invalid costs.
- [x] Keep inventory, jobs, construction progress, authorization and worker slots untouched. **Sufficient warehouse stock is NOT a material reservation** and must never be forwarded to the E3d5b scheduler as `materials_ready=true`.
- [x] Stage 15 scripted safety checks in `res://tests/blueprint_construction_readiness_e3d5c1_test.tscn`, including shared-stock double-count prevention by refusing dispatch.
- [ ] **Godot 4.6.2 F6 acceptance pending:** developer screenshot/log of all 15 checks with no parser/runtime errors.
- [ ] E3d5c2: define real per-building construction costs and implement atomic material reservation/escrow with release/recovery on cancellation, and conservation tests. A distinct real power-coverage provider must be validated before worker dispatch.
- [ ] E3d5c3: integrate the verified power provider + reservation ownership with E3d5b finite scheduler behind a sandbox-only opt-in. Do not enable this in Main or remove the sandbox debug override until regression-tested.
- [ ] Future construction management UI: clickable priority, authorize, cancel and queue buttons, retaining H/N/L and other shortcuts as optional alternatives.

**Boundary:** This checkpoint is a read-only observation utility, not a source of actionable construction readiness. Factory Testing Sandbox and Main scenes are unchanged.

### E3d5c1 — Accepted (2026-11-11)

- [x] **15/15 Godot 4.6.2 F6 tests passed** (PASS A–O), confirmed by developer screenshot for `res://tests/blueprint_construction_readiness_e3d5c1_test.tscn`. No new errors visible in Output.

### E3d5c2a — Atomic Material Escrow Foundation (Staged; F6 Pending)

- [x] Isolated one-inventory, one-site ledger: valid authorized QUEUED sites can atomically reserve positive integer construction bills, with no debit on invalid or insufficient bills.
- [x] Repeated and competing reservations cannot double-debit physical inventory. Source items are held in escrow, not only inspected.
- [x] Site cancellation or unexpected removal attempts an exact refund. If the original inventory is full/unavailable, a stable ID retains held items for alternative recovery; refund never deliberately drops items.
- [x] Only a job whose real structure has activated can commit/consume its escrow once.
- [x] New isolated `res://tests/blueprint_construction_material_escrow_e3d5c2a_test.tscn` with **16 A–P checks pending developer F6 validation**.
- [ ] E3d5c2b: definition-owned real construction bills, cost balancing and missing-data rejection.
- [ ] E3d5c3: verified power coverage and sandbox-only scheduler integration after independently tested reservation ownership.
- [ ] Clickable priority/authorize/cancel and queue UI in a later phase, retaining keyboard alternatives.

**Safety boundary:** No changes to Main, Factory Testing Sandbox, conveyor logistics, combat, live construction, or the explicit sandbox-only debug readiness override. Physical drones and save/load of escrow are not yet implemented.

### E3d5c2a — Construction Material Escrow Accepted (2026-11-11)

- [x] **Godot 4.6.2 F6: 16/16 tests A–P passed**, confirmed by developer Output screenshot from `res://tests/blueprint_construction_material_escrow_e3d5c2a_test.tscn`. No errors visible in supplied Output.

### E3d5c2b — Definition-Owned Construction Material Costs (Staged; F6 Pending)

- [x] Reuse existing `ItemAmount` data type: `BuildingDefinition.construction_materials: Array[ItemAmount]`.
- [x] Add provisional Test Ore/Test Ingot construction bills to all nine existing `data/buildings/*.tres` resources. Original construction durations and building scenes remain unchanged. These prototype numbers are not final game balance.
- [x] Add read-only `ConstructionMaterialBill.inspect()/get_costs()` for valid, nonempty, positive, unique item bills. Missing/invalid costs fail closed.
- [x] Stage `res://tests/blueprint_construction_costs_e3d5c2b_test.tscn`, **17 tests A–Q**, including escrow ownership, competing jobs, refunds, paused construction, and successful completion.
- [ ] **Local Godot 4.6.2 F6 verification pending.** Do not connect this bill resolver to live construction until accepted and power/material dispatch contracts are tested.
- [ ] Next: validated power coverage, per-site escrow-to-scheduler adapter, and Main Hub initial inventory/bootstrap. Future clickable construction controls will supplement H/N/L keyboard shortcuts.

**Isolation:** Existing WorldInteraction, Main, Factory Testing Sandbox, conveyor logistics, combat, production recipes and sandbox debug readiness override are unchanged. Construction materials are metadata in regular sandbox play; player building authorization does not yet debit them.

### E3d5c2b — Definition Construction Costs Accepted (2026-11-11)

- [x] **All 17/17 Godot 4.6.2 F6 checks passed** (A–Q), confirmed by developer Output screenshot. Nine definition-owned cost bills validate, existing build durations are retained, malformed bills fail closed, escrow refunds cannot double-spend, and construction pause/finish conserves time and materials. No errors visible in supplied Output.

### E3d5c3a — Isolated Explicit Power Network and Footprint Coverage (Staged; F6 Pending)

- [x] Stage `ConstructionPowerNetworkNode` as an opt-in, offline-by-default node for a future completed Main Hub/Power Pole. Explicit `operational`, `is_source`, and `source_online` states are controlled by the test fixture only for now, **not** by a real power provider.
- [x] Stage `ConstructionPowerCoverageNetwork`: links are explicit, range-checked graph edges, never inferred from overlapping construction coverage circles. Energized status requires an operational live source and a valid connected path; disconnected, disabled, moved or deleted relays fail closed.
- [x] A construction site is covered only when **one energized node covers all four actual rotated footprint corners**. This intentionally conservative rule avoids partial-footprint false positives; planned sites can be previewed without authorizing construction.
- [x] Stage `res://tests/construction_power_coverage_e3d5c3a_test.tscn` with **16 A–P isolated checks** for offline sources, link requirements, outage, physical relay loss, multi-relay chains, rotation, and no implicit worker/material/time grants.
- [ ] **Godot 4.6.2 F6 validation pending.** Review developer screenshot/errors before integrating power with materials and scheduling.
- [ ] Future E3d5c3b: actual completed Hub/Power Pole ownership, generator availability, and energy budget/supply-demand rules. E3d5c3c: escrow-backed scheduler integration behind a sandbox-only opt-in, tested with power loss and restoration.
- [ ] UI buttons and Main Hub drone charging remain separate future checkpoints.

**Safety boundary:** This is *topology and construction coverage only*, using synthetic fixture power states. It does not create actual electrical energy, allocate consumer demand, produce charging or authorize jobs. No edits to WorldInteraction, Main, Factory Testing Sandbox, cargo, combat, or debug construction override.

### E3d5c3a — Power Topology Accepted (2026-11-11)

- [x] **All 16/16 Godot 4.6.2 F6 checks A–P passed**, confirmed by developer Output screenshot. Verified explicit links, disconnected/disabled/moved/destroyed relays, generator outage, complete rotated footprint coverage, and no automatic worker/material/time grants. No new errors visible in Output.

### E3d5c3b1 — Completed Power Structure Ownership (Staged; F6 Pending)

- [x] Stage **isolated prototype scenes** for a *prebuilt* Main Hub generator and a player-constructible-but-not-yet-listed Power Pole relay. The pole definition includes a 6-second construction timer and 2 Test Ingot provisional cost.
- [x] Add `PrototypePowerStructure` runtime: completed physical structure health, service enable and generator enable determine its child `ConstructionPowerNetworkNode.operational` and `source_online` state. The Main Hub starts with a **12-unit nameplate generation rating**; the pole generates **zero** and must receive power via an explicit link.
- [x] Planned/queued/half-built poles have NO electrical node; `ConstructionSite` adds the actual physical relay scene only after all construction job gates and its timer complete. Damaged/depleted structures stay offline even when toggled back on.
- [x] Keep topology fail-closed when an existing power structure parent is queued for deletion; no immediate ghost electricity.
- [x] Stage `res://tests/completed_power_structures_e3d5c3b1_test.tscn` with **16 A–P scripted checks**, including construction lifecycle, generator and pole shutdown, health destruction, parent removal, explicit links and no job-readiness bypass.
- [ ] **Godot 4.6.2 F6 acceptance pending.** Also rerun E3d5c3a 16/16 when this checkpoint passes to ensure topology compatibility.
- [ ] Next: capacity-limited **real energy allocation** (generator rating vs consumer demand), outage/recovery, explicit link provenance; then opt-in escrow-backed worker scheduler integration. Starter Hub scene placement in actual gameplay remains future scope.
- [ ] Clickable priority/authorize/queue controls and drone charging remain future work.

**Isolation:** Main and Factory Testing Sandbox remain untouched; neither new scene appears on the build hotbar. The Hub's fixed rating is **not** an energy-demand allocator, and prototype operational flags must NOT be used as verified construction power readiness until allocation, ownership, and coordinator tests pass.

### E3d5c3b1 — Completed Power Structures: Dedicated F6 Passed (2026-11-11)

- [x] Developer Godot 4.6.2 screenshot confirms **all 16/16 A–P checks passed** in `res://tests/completed_power_structures_e3d5c3b1_test.tscn`.
- [x] Verified Hub source online state, physical pole activation only after construction completion, generator/service shutdown, relay health depletion, queued-for-removal protection and unchanged construction job gates.
- [ ] **Compatibility gate remains outstanding:** rerun `res://tests/construction_power_coverage_e3d5c3a_test.tscn` (16 checks) after the new owning-parent deletion guard. Do not proceed to energy demand allocation until compatibility is confirmed.

### E3d5c3b1 — Completed Power Structures: Compatibility Accepted (2026-11-11)

- [x] **Post-implementation E3d5c3a regression: 16/16 A–P PASSED** in developer Godot 4.6.2 screenshot, with no errors visible in Output.
- [x] Together with the separate E3d5c3b1 16/16 acceptance, **32/32 power topology and completed-structure checks passed** on the current implementation.

### E3d5c3b2 — Finite Construction Power Budget Prototype (Staged; F6 Pending)

- [x] Add read-only `ConstructionPowerCoverageNetwork.get_operational_component()`, traversing explicit valid power links without granting permission or assuming sources exist.
- [x] Add isolated `PrototypeConstructionPowerAllocator`: sum **online, intact, completed `PrototypePowerStructure` nameplate ratings** per connected component. Offline, destroyed, disconnected, or bare/synthetic test nodes supply **zero** available generation.
- [x] Require an authorized live `ConstructionSite`, explicit positive integer-like demand in prototype service, and full rotated footprint coverage by an energized relay. Only grant whole demands; total allocations cannot exceed that component's current rating.
- [x] Preserve active `CONSTRUCTING` jobs first (non-preemptive), then High → Normal → Low with stable FIFO ordering for waiting sites. Recompute as generator output, topology, health, and requests change. Power allocations are observations only and do **not** change `ConstructionJob`, actual inventory, escrow, worker slots, or timers.
- [x] Stage `res://tests/finite_construction_power_e3d5c3b2_test.tscn` with **18 checks A–R**, including real completed sources, bounded demand, queued priorities, active-work preference, generator outage, multiple disconnected/connected sources, link loss, fake-source rejection, cancellation, and health depletion.
- [ ] **Godot 4.6.2 F6 validation pending.** Then rerun E3d5c3a (16 checks) and E3d5c3b1 (16 checks) to validate the additive topology API.
- [ ] Next: define production demand and realistic energy accounting (fuel/consumption, charging budgets), then a fail-closed sandbox-only coordinator using **per-site escrow ownership**, verified power allocation, and E3d5b worker slots. No Main integration until all component tests and regressions pass.

**Safety:** This stage allocates prototype *nameplate budget*, NOT measured generated energy; no live supply/fuel model or persistent power reservation exists yet. The new allocator is never instantiated by Main or the Factory Testing Sandbox. No gameplay power, materials, worker service, or existing debug bypass is changed.

### E3d5c3b2 — Test-Q Harness Fix (2026-11-11; Retest Pending)

- [x] Investigate developer F6 debugger error at line 216 of `finite_construction_power_e3d5c3b2_test.gd`: an already-freed `ConstructionSite` was passed into a typed allocator method.
- [x] Replace invalid post-`free()` call with a `WeakRef` validity assertion and before/after count of allocation entries; verify surviving Normal allocation remains five power units. **Only isolated test and documentation changed**.
- [ ] Rerun `res://tests/finite_construction_power_e3d5c3b2_test.tscn` — 18 checks A–R pending. Do not mark E3d5c3b2 accepted based on the failed first run.
- [ ] After successful retest, rerun E3d5c3a and E3d5c3b1 topology/structure tests to protect the current 32/32 compatibility baseline.

### E3d5c3b2 — Finite Power Allocation Dedicated F6 Accepted (2026-11-11)

- [x] **Godot 4.6.2 F6: all 18/18 checks A–R passed**, confirmed in developer-provided Output screenshot after correcting the test-Q use-after-free. No errors visible in the supplied Output.
- [x] Verified 12-unit nameplate budget limits, all-or-nothing construction demands, active job non-preemption, priority queue preference, explicit shared-versus-independent grids, outage and destruction behavior, fake source rejection, and release of cancelled/freed site allocations.
- [ ] **Compatibility regression still required on the current code:** `res://tests/construction_power_coverage_e3d5c3a_test.tscn` (16 checks) and `res://tests/completed_power_structures_e3d5c3b1_test.tscn` (16 checks). Prior passes are not a substitute for rerunning after E3d5c3b2's topology API changes.
- [ ] Only then proceed to the next isolated checkpoint connecting verified power, actual per-site material escrow, and finite worker-slot scheduling. Do not enable the new systems in Main or remove the sandbox debug override until integrated regressions pass.

**Status:** E3d5c3b2 dedicated allocator test accepted **18/18**, but full compatibility milestone pending **32 power regression checks**. Allocation is still a prototype nameplate-demand observation, not measured energy delivery.

### E3d5c3b2 — Full Power Regression Accepted (2026-11-11)

- [x] **E3d5c3a post-change compatibility 16/16 passed**, confirmed by developer Godot 4.6.2 Output screenshot (A–P).
- [x] **E3d5c3b1 post-change compatibility 16/16 passed**, confirmed by separate developer Godot 4.6.2 Output screenshot (A–P).
- [x] With E3d5c3b2's dedicated **18/18**, all **50/50 relevant power checks** passed on the current implementation; no errors visible in either new screenshot.
- [x] E3d5c3b2 accepted as an isolated finite *nameplate-budget* allocator (not measured electrical delivery or live construction authority).

### E3d5c3c1 — Isolated Power/Materials/Workers Readiness Coordinator (Staged; F6 Pending)

- [x] Add an opt-in `BlueprintConstructionReadinessCoordinator` that composes the already-tested `ConstructionMaterialBill`, `BlueprintConstructionMaterialEscrow`, `PrototypeConstructionPowerAllocator`, and finite `BlueprintConstructionSlotScheduler`, without modifying their existing dispatch logic.
- [x] Restrict registration to freshly authorized, fully gated `QUEUED` jobs with valid building material bills and positive finite prototype power demands. Debug/bootstrap-gate bypasses cannot register.
- [x] Reconcile in a deliberate sequence: **High → Normal → Low** material reservation (existing active work protected), then request finite power **only for owned escrow bills**, then pass verified flags to the existing worker scheduler. All-or-nothing material escrow prevents double spending; jobs without materials do not occupy a power allocation.
- [x] Keep active jobs non-preemptive; outages pause and release worker slots, preserve material escrow and construction progress, and allow queued/paused jobs to resume when resources return. Completion commits escrow; cancellation refunds. No automatic timer advancing occurs in the coordinator.
- [x] Stage `res://tests/construction_readiness_coordinator_e3d5c3c1_test.tscn` with **18 A–R F6 checks** spanning scarce materials, priority ordering, worker caps, no preemption, cancellation, power outage/recovery, timed completion and material conservation.
- [ ] **Run the 18-check F6 scene and review errors/screenshots before enabling any integration in Factory Testing Sandbox.**
- [ ] After acceptance, run E3d5b finite-worker (15), E3d5c2a escrow (16), and E3d5c3b2 power allocator (18) regressions. UI buttons, save/load, starter stock and physical drones remain future phases.

**Hard safety boundary:** This coordinator is **not** instantiated in Main or the Factory Testing Sandbox and still relies on prototype generator **nameplate ratings**, not measured generation. It is an isolated integration test, not player-facing construction enforcement. Neither normal sandbox debug readiness nor logistics/combat code is changed.

### E3d5c3c1 — Integrated Readiness Coordinator Accepted (2026-11-11)

- [x] **Godot 4.6.2 F6: 18/18 A–R tests PASSED** in `res://tests/construction_readiness_coordinator_e3d5c3c1_test.tscn`, verified by developer-supplied Output screenshot. No new errors visible in Output.
- [x] Isolated test confirms complete material escrow before power requests, actual power allocation before finite workers, priority ordering, non-preemption, pause/resume, cancellation refund, completed building activation, and conservation of test items.
- [ ] **Compatibility acceptance pending:** rerun `res://tests/blueprint_construction_slots_e3d5b_test.tscn` (15 checks), `res://tests/blueprint_construction_material_escrow_e3d5c2a_test.tscn` (16 checks), and `res://tests/finite_construction_power_e3d5c3b2_test.tscn` (18 checks), for **49 regression checks**. Prior passes predate the isolated coordinator.
- [ ] Do not attach the coordinator to Factory Testing Sandbox/Main or remove the explicit sandbox debug requirement override until compatibility checks and live integration prerequisites (save/load escrow recovery, source validity, Main Hub starter inventory, actual energy/charging, construction UI and world destruction) have been resolved.

**Status:** E3d5c3c1 dedicated integration F6 is **accepted 18/18**, but post-change **49/49 compatibility regression verification remains outstanding**. Finite allocation still derives from prototype nameplate ratings, not metered real power.

### E3d5c3c1 — Construction Readiness Full Compatibility Accepted (2026-11-11)

- [x] **E3d5b bounded worker scheduler post-integration F6: 15/15 passed**, developer screenshot.
- [x] **E3d5c2a material escrow post-integration F6: 16/16 passed**, developer screenshot.
- [x] **E3d5c3b2 finite power allocation post-integration F6: 18/18 passed**, developer screenshot.
- [x] **49/49 compatibility checks passed**, plus the 18/18 dedicated E3d5c3c1 integration checks = **67/67 accepted**. No errors visible in the three compatibility screenshots.
- [x] E3d5c3c1 accepted as **isolated service integration**. Main and Factory Testing Sandbox still use existing gameplay/debug paths.

### E3d5c3c2 — One-Time Main Hub Starter Inventory (Staged; F6 Pending)

- [x] Confirmed the actual Factory Testing Sandbox still has `blueprint_sandbox_debug_requirements = true` and no physical Hub starter inventory/source registered with the coordinator. Turning that override off now would strand normal blueprint jobs.
- [x] Add a finite `InventoryComponent` (capacity 40, **initially empty**) to the existing isolated `prototype_main_hub.tscn`; neither Main nor Factory Testing Sandbox instantiates this Hub yet.
- [x] Add explicit `PrototypeMainHubStarterStock.seed_fresh_hub(hub, items)` service that accepts ONLY a live, intact, operational, actual prototype Main Hub scene with an empty finite inventory. Reject null/detached or damaged Hub, invalid/nonpositive items, duplicate logical IDs, insufficient capacity, and a previously initialized Hub.
- [x] Test-only **provisional starter loadout**: 20 Test Ingots and 8 Test Ore, created exactly once and marked on the specific Hub. Inventory transfer and material escrow handle subsequent item movement/spending, cancellation, and completion without any recurring refill or magical logistics.
- [x] Stage `res://tests/main_hub_starter_inventory_e3d5c3c2_test.tscn` with **16 A–P** checks, covering one-time semantics, failure/capacity, transfers, escrow, no-worker bypass, completion, and disabled/damaged structures.
- [ ] **Local Godot 4.6.2 F6 acceptance pending**, followed by rerun of E3d5c3b1 (16 completed-structure checks) and E3d5c3c1 (18 coordinator checks) for compatibility.
- [ ] Important unsolved before live gameplay: persist the one-time starter marker and escrow across save/load; decide which inventory physically supplies build drones and delivery; implement real supplied electrical energy, construction UI and safe opt-in switch from debug bypass.

**No Factory Testing Sandbox or Main scene/control modifications.** The starter service runs only if explicitly invoked; constructing a Hub scene alone creates no starting resources. The 20/8 item quantities are provisional prototype economy values, not final balancing.

### E3d5c3c2 — Hub Inventory Load Failure: Diagnostic Gate (2026-11-11)

- [ ] **Developer's first F6 run halted at Test B, line 49:** `assert(stock != null and stock.is_inside_tree())`; Godot debugger displayed an assertion failure. Full 16/16 acceptance is NOT established.
- [x] GitHub `prototype_main_hub.tscn` declares a direct child named `InventoryComponent` with script `inventory_component.gd` and finite capacity 40. The separate bootstrap lookup expects exactly this live, typed child.
- [x] Stage a test-only diagnostic before the failed assertion: show the loaded `scene_file_path`, each actual Hub child name/class/script/tree state, and whether the raw InventoryComponent node is typed correctly. Stop safely on failure; **do not fabricate a replacement inventory or bypass the fault**.
- [ ] Rerun `res://tests/main_hub_starter_inventory_e3d5c3c2_test.tscn` and capture **Output diagnostic lines plus both Debugger errors**; compare local Hub scene contents with GitHub if the child is absent.
- [ ] Do not mark E3d5c3c2 accepted until all 16 checks A–P pass. Power-structure/coordinator regression still pending after that.

**Scope:** only the isolated F6 fixture and documentation were changed. Main and Factory Testing Sandbox remain untouched.

### E3d5c3c2 — Main Hub Scene Parser Correction (2026-11-11; F6 Pending)

- [x] Developer confirmed local working copy and Git HEAD both declare `InventoryComponent` with capacity 40, yet fresh Godot 4.6.2 editor and F6 instance show only four Hub children and an absent raw inventory node.
- [x] Found two `#`-prefixed comments immediately before the new Hub inventory child in `prototype_main_hub.tscn`. Godot's documented text-scene comment syntax uses `;`, not `#`. Remove the unsupported lines without altering the InventoryComponent script, node name, capacity, or existing power/health components.
- [ ] Verify in the Godot scene editor that PrototypeMainHub has a fifth direct child, `InventoryComponent`, and that `res://tests/main_hub_starter_inventory_e3d5c3c2_test.tscn` passes A–P (16 checks). Cause is strongly suspected but still requires developer runtime confirmation.
- [ ] After 16/16, rerun E3d5c3b1 completed power structures (16) and E3d5c3c1 integrated readiness (18) before any live construction integration.

**No game behavior or material supply changed:** only scene-file comment formatting and checkpoint documentation were corrected.

### E3d5c3c2 — One-Time Main Hub Starter Inventory Accepted (2026-11-11)

- [x] **Godot 4.6.2 F6: all 16/16 checks A–P passed**, confirmed by developer-provided Output screenshot. No errors visible in Output.
- [x] Developer also confirmed `InventoryComponent` is present as the fifth direct child of `PrototypeMainHub` in the refreshed Godot scene editor. The TSCN comment-syntax fix preceded this recovery; do not reintroduce invalid hash comments into scene resources.
- [x] One-time 20 Test Ingots / 8 Test Ore prototype starter stock, finite capacity 40, duplicate-seeding rejection, invalid input rejection, inventory transfers, escrow holding/cancellation, and completed building consumption all passed.
- [ ] **Post-change compatibility still required:** rerun `res://tests/completed_power_structures_e3d5c3b1_test.tscn` (16) and `res://tests/construction_readiness_coordinator_e3d5c3c1_test.tscn` (18). Target **34/34 regression checks**, beyond this checkpoint's dedicated 16/16.
- [ ] Next development checkpoint only after those regressions: safely plan a sandbox-only feature gate, persisted starter inventory / escrow recovery, material delivery, and real generated energy. Keep existing sandbox debug construction override unchanged until these are verified.

**Acceptance scope:** E3d5c3c2 is accepted **in isolation**, not enabled in Main or the Factory Testing Sandbox. Do not claim live resource delivery or save/load integrity from this test.

### E3d5c3c2 — Post-Change Compatibility Accepted (2026-11-11)

- [x] **E3d5c3b1 completed power structures: 16/16 F6 passed**, developer screenshot on the updated Hub scene.
- [x] **E3d5c3c1 construction readiness coordinator: 18/18 F6 passed**, developer screenshot on the updated Hub scene.
- [x] **34/34 compatibility checks passed** after the E3d5c3c2 inventory addition and TSCN parser correction. With the starter-inventory suite's prior 16/16, the latest focused verification is **50/50 checks accepted**. No new errors visible in the submitted Output.
- [x] Accept E3d5c3c2 as an isolated Hub bootstrap and inventory-ownership checkpoint; live sandbox integration is still OFF.

### E3d5c3d1 — Read-Only Construction Requirements Inspection (Staged; F6 Pending)

- [x] Add isolated `BlueprintConstructionRequirementsInspector.inspect()` for each valid ConstructionSite: show definition-owned material costs, exact stock deficits when a live inventory is supplied, actual per-job escrow ownership, prototype bounded power allocation, limited worker assignment, priority, progress and job state.
- [x] Keep **warehouse sufficiency distinct from escrow** and **coverage distinct from power allocation**. A source outage can be observed even if the worker scheduler has not yet reconciled; inspection never mutates job state or resolves stale worker assignments.
- [x] An all-gates-observed status is explicitly `prototype_gates_observed`. `live_construction_ready` remains **false** until real energy, persistence, delivery and worker-drone services are implemented; the sandbox debug requirements override is not authoritative.
- [x] Stage `res://tests/construction_requirements_inspector_e3d5c3d1_test.tscn` with **18 A–R** automated checks for fail-closed missing providers, costs, shortages, escrow, allocated power, workers, outage, paused time and no side effects.
- [ ] **Godot 4.6.2 F6 pending.** After passing, implement a separately gated, clickable sandbox requirements panel (read-only first); do not replace existing construction controls or debug bypass.
- [ ] Longer-term: persistence, material transport to sites, real power generation/energy metering, physical worker drones, UI authorize/priority/cancel buttons, world destruction and in-game save/load.

**Scope:** The new inspector and F6 scene are isolated: no edits to Main, Factory Testing Sandbox, WorldInteraction, existing construction jobs, the escrow, power network, worker scheduler or cargo/combat.

### E3d5c3d1 — Construction Requirements Inspector Accepted (2026-11-11)

- [x] **Godot 4.6.2 F6: 18/18 checks A–R passed**, confirmed by developer Output screenshot. No errors visible in supplied Output.
- [x] Inspection distinguishes real building bills, warehouse sufficiency, actual escrow ownership, prototype power allocation, worker assignment, and independent job-state snapshots. Read-only operation cannot consume materials, alter jobs, or advance timers.
- [x] Inspector intentionally returns `live_construction_ready = false` even when prototype flags all appear available. The Factory Testing Sandbox still uses its explicit debug-gate override.

### E3d5c3d2a — Clickable Requirements Panel (Isolated UI; F6 Pending)

- [x] Add standalone `BlueprintConstructionRequirementsPanel` CanvasLayer with an actual **clickable open/close button** at the top-right, a scrollable read-only status panel, and weak references to an explicit test target or existing `blueprint_area_selected` group.
- [x] Render bill item names/counts, exact material shortages when inventory exists, separate escrow status, prototype allocation, worker assignment, state/priority/progress and **Live readiness: NOT VERIFIED**. Missing services display **UNKNOWN**, not fake availability.
- [x] UI only calls `BlueprintConstructionRequirementsInspector.inspect()`. No construction authorize, reserve, timer, scheduler dispatch, inventory changes, or power mutation. Only the isolated F6 fixture drives its test services explicitly.
- [x] Stage `res://tests/blueprint_requirements_panel_e3d5c3d2a_test.tscn` with **18 checks A–R**, including programmatic toggle, missing data, stock shortages, escrow, power, workers, generator outage, paused progress, cancellation/refunds, and selection-group fallback.
- [ ] **Godot 4.6.2 F6 acceptance pending** (18/18) AND manual game-window click test: toggle panel closed/open and inspect displayed data.
- [ ] After successful UI verification, add the panel to Factory Testing Sandbox behind a separate read-only feature flag. Keep all debug-construction gates unchanged; do not install a real coordinator or automatically seed a Hub inventory in gameplay.
- [ ] Later: interactive construction management controls for authorize/priority/cancel, after separately proving those actions cannot bypass real material/power/worker gates.

**Isolation:** No edits to `WorldInteraction`, `main.tscn`, `factory_testing_sandbox.tscn`, active HUD, construction jobs, real inventory, cargo/conveyors, or combat. This is an isolated UI-test checkpoint only.

### E3d5c3d2a — Read-Only Clickable Panel: Automated F6 Accepted (2026-11-11)

- [x] Developer's Godot 4.6.2 F6 Output screenshot confirms **18/18 checks A–R passed** in `res://tests/blueprint_requirements_panel_e3d5c3d2a_test.tscn`; no errors visible in the supplied Output.
- [x] Automated checks cover button press signals, initial and missing service states, exact material shortages, real escrow versus free inventory, prototype power/worker status, outages, stale worker reporting, job progress, refunds, and blueprint selection group fallback, without the UI changing gameplay.
- [ ] **Manual game-window visual and mouse-click acceptance remains pending.** Open the running F6 window, visually confirm the top-right Construction Requirements button and readable panel contents, click Close and reopen using the mouse, and provide a screenshot or confirmation.
- [ ] Only after manual acceptance, stage E3d5c3d2b: separately gated, read-only panel in Factory Testing Sandbox. Preserve `blueprint_sandbox_debug_requirements = true`, existing controls, cargo conservation, factory, and combat behavior.

**Status:** E3d5c3d2a **automated tests accepted 18/18**, but the complete UI milestone is NOT yet accepted because human-visible interaction remains unverified.

### E3d5c3d2a — Requirements Panel Visual Check Accepted (2026-11-11)

- [x] Developer-provided two running-window screenshots show the top-right **Close Construction Requirements** button and readable scrollable panel: Test Storage material bill, priority, progress, stock vs reservation, prototype power/workers, and `Live readiness: NOT VERIFIED`.
- [x] Automated A–R passed 18/18 previously. The GUI layout/visual milestone is accepted.
- [ ] Both screenshots show the **open** panel. Actual physical close/reopen mouse clicks have not yet been independently confirmed, although scripted press-signal checks passed.

### E3d5c3d2b — Sandbox UI Feature Gate (Staged; F6 Pending)

- [x] Add `SandboxConstructionRequirementsFeatureGate` Node, with exported `enable_read_only_requirements_panel = false` as the **default**.
- [x] Place one disabled feature-gate node in `scenes/core/factory_testing_sandbox.tscn`. When explicitly enabled, it creates only `BlueprintConstructionRequirementsPanel` and follows `blueprint_area_selected`; no inventory/escrow/power/scheduler provider is invented.
- [x] Stage `res://tests/blueprint_requirements_sandbox_e3d5c3d2b_test.tscn`, **16 checks A–P**: instantiate the real sandbox scene, opt in only the F6 fixture instance, verify selection, button toggles, material bill, UNKNOWN providers, no unauthorized job progress, and preservation of the sandbox debug override and HUD.
- [ ] **Godot 4.6.2 F6 16/16 pending** plus a manual running-window click-close/reopen check and a sandbox plan/area-selection interaction.
- [ ] Only after successful F6/manual acceptance consider enabling the panel by default in Factory Testing Sandbox. Main, WorldInteraction, cargo, combat, scheduling, save/load, and real construction authority are out of scope.

**Safety:** `blueprint_sandbox_debug_requirements = true` remains untouched. The panel is visual-only, displays `Live readiness: NOT VERIFIED`, and has no real source inventory until a separate provider is implemented.

### E3d5c3d2b — Sandbox UI Gate Automated F6 Passed (2026-11-11)

- [x] Developer Godot 4.6.2 Output screenshot confirms **all 16/16 A–P checks passed** in `res://tests/blueprint_requirements_sandbox_e3d5c3d2b_test.tscn`; no errors visible in the supplied Output.
- [x] Verified disabled-by-default gate in the committed Factory Testing Sandbox, opt-in UI for the test instance, existing blueprint/priority/debug flags, single read-only panel, selection tracking, bill/priority/progress labels, UNKNOWN providers, and no UI-driven authorization or timer advancement.
- [x] Existing Factory Testing Sandbox HUD, blueprint route tool and `blueprint_sandbox_debug_requirements = true` remain unchanged in the isolated fixture.
- [ ] **Manual in-game window acceptance pending:** physically click the top-right button to close/reopen, confirm readability/visibility in the actual sandbox environment and that ordinary blueprint selection continues working. The Output's MANUAL lines are instructions, not proof of clicks.
- [ ] Keep the feature flag **off by default** until manual verification. Do not connect real construction materials/power/workers or change Main gameplay.

**E3d5c3d2b status:** 16/16 automated checks accepted; full UI integration acceptance remains contingent on manual evidence.

### E3d5c3d2b — Running Sandbox Visual Review (2026-11-11)

- [x] Developer screenshot shows the real Factory Testing Sandbox with the opt-in Construction Requirements panel, Test Storage bill (3 Test Ingots), High priority, queued progress, UNKNOWN stock/escrow/power/workers, and the Factory Blueprints HUD.
- [!] Visual issue identified: the requirements button/panel **overlaps the existing Production Debug HUD in the top-right**; do not enable the panel by default until layout regression and real mouse interactions pass.
- [ ] Screenshot shows the panel open; physical mouse close/reopen is not yet independently confirmed. Automated E3d5c3d2b remains accepted 16/16.

### E3d5c3d2c — Adaptive Sandbox HUD Dock (Staged; F6 Pending)

- [x] Add `BlueprintConstructionRequirementsPanel.dock_after_production_debug()` to place the toggle button and scrollable panel **below actual ProductionDebugHUD/InfoPanel geometry** rather than hiding the existing debug text and progress bar.
- [x] Update only the opt-in `SandboxConstructionRequirementsFeatureGate` to update placement dynamically as the Production Debug HUD expands or contracts. If insufficient right-side vertical space, dock below the upper-left Factory Blueprints summary instead.
- [x] Keep `enable_read_only_requirements_panel = false` and `blueprint_sandbox_debug_requirements = true` unchanged in the committed Factory Testing Sandbox. No WorldInteraction, inventory, escrow, workers, power service, logistics, combat, or UI authorization code is modified.
- [x] Stage `res://tests/blueprint_requirements_hud_dock_e3d5c3d2c_test.tscn` with **10 A–J** isolated F6 checks: no HUD overlap, button/panel within viewport, real bill data, UNKNOWN services, tall-debug fallback, toggles, and zero construction side effects.
- [ ] **Godot 4.6.2 F6 10/10 pending**, then manual screenshot showing both HUDs simultaneously and confirmation that actual mouse clicks close/reopen the panel.
- [ ] After layout acceptance, rerun E3d5c3d2b (16) plus E3d5c3d2a (18) before considering default-on sandbox UI.

**Do not claim the live sandbox requirements gate is enabled or real construction readiness is verified.** This is a visual, read-only compatibility checkpoint.

### E3d5c3d2c — Adaptive HUD Dock Automated and Visual Verification (2026-11-11)

- [x] **Godot 4.6.2 F6 10/10 A–J passed** in `res://tests/blueprint_requirements_hud_dock_e3d5c3d2c_test.tscn`, confirmed by developer Output screenshot with no visible test failures.
- [x] Developer's running Factory Testing Sandbox screenshot confirms **Production Debug** unobstructed at upper-right, **Construction Requirements** immediately beneath it, and **Factory Blueprints** unobstructed at upper-left. The selected planned Test Storage, three-Test-Ingot bill, Normal priority, zero progress, and UNKNOWN disconnected services display correctly.
- [x] Visual overlap defect addressed in the isolated opt-in sandbox view; no construction, cargo, worker, power or combat behavior was changed.
- [ ] Actual physical close/reopen **mouse clicks are not independently confirmed** by the two screenshots, although F6 PASS I verifies programmed button-signal toggling.
- [ ] Before turning the requirements feature gate on by default, **rerun E3d5c3d2a (18 checks) and E3d5c3d2b (16 checks)** under the current HUD-docking code; confirm normal-area selection in the sandbox window and actual clickable open/close behavior.
- [ ] Do not mistake UNKNOWN services or sandbox debug bypass for real construction readiness. Keep the sandbox feature gate default OFF until this final UI acceptance.

**Checkpoint state:** E3d5c3d2c automated 10/10 and visual nonoverlap accepted; 34 earlier UI regression checks and real mouse-toggle confirmation pending.

### E3d5c3d2b — Post-HUD-Docking UI Regression Accepted (2026-11-11)

- [x] Developer screenshots (two Output views) confirm **E3d5c3d2b all 16/16 checks A–P passed** in Godot 4.6.2 after E3d5c3d2c docking changes.
- [x] Current sandbox visual screenshots show Production Debug above Construction Requirements and Factory Blueprints clear at left. Test fixture reports sandbox still default-off, with original build/debug controls preserved.
- [x] The extra `Hit nothing` Output is the existing WorldInteraction empty-selection raycast log, not a failing assertion. The screenshots do not identify the particular click that caused the log.
- [ ] **E3d5c3d2a standalone panel 18/18 current-code regression still pending.** The provided new Output screenshots show E3d5c3d2b again, not the standalone suite.
- [ ] Physical close/reopen button mouse-interaction confirmation remains pending; open-panel screenshots and automated pressed-signal checks do not alone demonstrate it.
- [ ] Maintain the sandbox requirements feature gate disabled by default until both final checks pass. No live materials, power or workers should be inferred from read-only displays.

**Current UI verification:** E3d5c3d2c 10/10 and updated E3d5c3d2b 16/16 = **26 current-code checks passed**; E3d5c3d2a 18 more required for 44/44.

### E3d5c3d2a/b/c — All Post-Docking Automated UI Regressions Accepted (2026-11-11)

- [x] **E3d5c3d2a standalone panel rerun: 18/18 A–R PASSED** in developer Godot 4.6.2 Output screenshot after the adaptive docking change, with no visible test failures.
- [x] **E3d5c3d2b sandbox UI rerun: 16/16** accepted previously on the current code.
- [x] **E3d5c3d2c adaptive HUD docking: 10/10** accepted previously on the current code.
- [x] **44/44 current-code automated UI checks PASSED**, covering read-only inspection, selection fallback, visual-safe HUD positioning and the sandbox opt-in gate.
- [x] Developer's new standalone screenshot shows legible Test Storage details (3 Test Ingots, warehouse sufficient but not reserved, prototype power/worker waiting and live readiness NOT VERIFIED).
- [ ] **Physical mouse-click close/reopen confirmation remains outstanding.** The screenshots show the panel open and automated pressed signals, but not the real button's closed/reopened states in sequence.
- [ ] Keep `enable_read_only_requirements_panel = false` in Factory Testing Sandbox until user confirms real mouse interaction. Do not enable production resource/power/worker readiness or remove `blueprint_sandbox_debug_requirements = true`.

**Next controlled checkpoint after mouse acceptance:** enable the read-only panel by default ONLY in Factory Testing Sandbox, retain its ability to be closed, and test it in a regular F6 sandbox launch plus one controlled selection/conveyor/combat smoke test. Main and live construction authority remain unchanged.

### E3d5c3d2a/b/c — Manual Close Verified; UI Regression Matrix Complete (2026-11-11)

- [x] Developer-supplied screenshot of the standalone F6 window shows the **closed** Construction Requirements panel and the **Construction Requirements** button. This confirms a physical UI close action was successful, complementing previous open-panel screenshots and automated toggle assertions.
- [x] All current-code E3d5c3d2a/b/c UI suites **44/44 automated checks passed**, and the sandbox HUD-overlap fix passed visual inspection.
- [ ] Physical open-after-close mouse operation has not been explicitly confirmed; test it in the next default-on sandbox smoke run.

### E3d5c3d2d — Requirements Button Enabled for Regular Factory Testing (Staged; F6 Pending)

- [x] Change only the **Factory Testing Sandbox scene** `ConstructionRequirementsFeatureGate.enable_read_only_requirements_panel` from false to **true**. The component class's default remains false for all other scenes. The panel is still **initially closed** and opens only when clicked.
- [x] Retain Production Debug adaptive docking and blueprint selection observation; do not connect nonexistent power/stock/escrow/worker services, and always display UNKNOWN and `Live readiness: NOT VERIFIED`.
- [x] Update E3d5c3d2b (16-check) and E3d5c3d2c (10-check) test fixtures to reflect the intentional scene-default change, preserving their original safety, behavior and HUD assertions.
- [x] Stage `res://tests/sandbox_requirements_default_on_e3d5c3d2d_test.tscn` with **12 A–L** checks: generic gate off vs sandbox scene on; single closed UI; HUD coexistence; toggle states; selected blueprint material bill; UNKNOWN providers; no construction authorization/time changes; unchanged keyboard debug controls; and no new UI in Main.
- [ ] **Godot 4.6.2 F6 12/12 pending**, followed by E3d5c3d2b 16/16 and E3d5c3d2c 10/10 compatibility reruns under the new scene default.
- [ ] Manually run `res://scenes/core/factory_testing_sandbox.tscn` with F6: confirm button shown while panel CLOSED, click open / close / reopen, and check normal blueprint selection, conveyor placement and debug HUD without interference.
- [ ] Next: a separate scoped design/test for clickable selected-blueprint priorities and authorization, forwarding to existing validated commands without bypassing materials/power/worker gates.

**Safe boundary:** `main.tscn`, `WorldInteraction`, gameplay scheduling, power allocation, inventory/escrow, logistics, and combat remain unchanged; `blueprint_sandbox_debug_requirements = true` stays enabled in the Factory Testing Sandbox for prototype testing.

### E3d5c3d2d — Default-On Sandbox UI Dedicated F6 Accepted (2026-11-11)

- [x] Developer Godot 4.6.2 screenshot confirms `ALL 12 E3D5C3D2D DEFAULT-ON SANDBOX REQUIREMENTS TESTS PASSED` (PASS A–L); no failed assertions visible.
- [x] Running-window screenshot shows Factory Blueprints, Production Debug and the read-only Construction Requirements panel coexisting without overlap; selected High-priority Test Storage appears with Test Ingot x3 and UNKNOWN unconnected services.
- [x] Confirmed committed Factory Testing Sandbox enables the requirements **button** by default and leaves the debug construction override intact. The panel starts closed and does not grant real power, materials or workers.
- [ ] Current-code post-enable regressions still pending: `res://tests/blueprint_requirements_sandbox_e3d5c3d2b_test.tscn` (16) and `res://tests/blueprint_requirements_hud_dock_e3d5c3d2c_test.tscn` (10).
- [ ] Manual regular sandbox F6 smoke: physically open, close and reopen the button; select/deselect blueprints; test a small conveyor route and existing HUD/placement without errors. This is separate from programmatic button signal checks.
- [ ] Only after these checks accept E3d5c3d2d in full. Next: isolated clickable priority controls using existing validated blueprint commands, with no construction-readiness bypass.

**Status:** Dedicated 12/12 accepted; **26 compatibility checks and manual F6 smoke remain**. Production Main, gameplay power, material escrow, worker scheduling, conveyors and combat are unchanged.

### E3d5c3d2d — Post-Enable Sandbox UI Regression Passed 16/16 (2026-11-11)

- [x] Developer submitted four screenshots showing the updated E3d5c3d2b Factory Sandbox Requirements UI test passing **all 16/16 A–P** checks after the default-on change, with no failing assertions visible.
- [x] Paired running-window screenshots show Production Debug, Factory Blueprints and Construction Requirements without visible overlap. The read-only panel displays queued High-priority Test Storage with 3 Test Ingots and UNKNOWN stock/escrow/power/workers.
- [x] Together with previously accepted E3d5c3d2d dedicated **12/12**, the current default-on checkpoint has **28/38 verified checks**.
- [ ] Run `res://tests/blueprint_requirements_hud_dock_e3d5c3d2c_test.tscn` in Godot F6 and verify **10/10 A–J** on default-on sandbox.
- [ ] Perform manual physical mouse OPEN/CLOSE/REOPEN in regular `res://scenes/core/factory_testing_sandbox.tscn`; verify normal blueprint selection and conveyor placement still work. Open-panel screenshots do not independently verify the entire toggle sequence.
- [ ] Retain real-readiness UNKNOWN/NOT VERIFIED disclosures and sandbox debug-gate bypass; physical drones, real power and resource delivery are still separate work.

**E3d5c3d2d status:** dedicated suite 12/12 + sandbox regression 16/16 passed, final HUD dock 10 and manual smoke pending. This evidence update makes no gameplay changes.

### E3d5c3d2d — Full Automated Default-On UI Matrix Accepted (2026-11-11)

- [x] Developer Godot 4.6.2 F6 screenshot confirms **E3d5c3d2c Adaptive HUD Dock 10/10 A–J PASSED** after default-on enablement, with no errors visible in the Output.
- [x] Previously accepted E3d5c3d2d dedicated **12/12** and updated E3d5c3d2b sandbox **16/16** plus E3d5c3d2c **10/10** = **38/38 current-code automated checks**.
- [x] Production Debug HUD, Factory Blueprints, and Construction Requirements coexist without layout overlap in the provided visual tests. Read-only UNKNOWN services and `Live readiness: NOT VERIFIED` remain truthful.
- [ ] **Final manual regular-sandbox smoke remains:** run `res://scenes/core/factory_testing_sandbox.tscn` using F6 (not just an automated test scene); physically click Construction Requirements OPEN → CLOSED → OPEN; create, select, deselect a blueprint; place a short straight/corner conveyor route; ensure existing HUD, selection, deletion and debug behavior still work.
- [ ] After the manual gameplay smoke, accept E3d5c3d2d completely and start **E3d5c3e1 — Clickable Construction Priorities**, beginning with a safe isolated test layer and forwarding to existing validated priority/selection commands only. Keep H/N/L alternatives.

**Scope:** All **38/38 automated checks accepted**; regular sandbox manual gameplay smoke still pending. This is evidence only, with no live construction-services integration.

### E3d5c3d2d — Manual Sandbox Click-Selection Gap Found (2026-11-11)

- [x] Developer supplied normal Factory Testing Sandbox screenshots showing Construction Requirements physically **closed**, then **opened**, and a placed Storage / conveyor blueprint.
- [!] **Manual smoke NOT ACCEPTED:** user reports that they cannot click the placed blueprint to select/inspect it. Factory Blueprints continues showing `Selected: 0` with the read-only requirements panel showing no selected site.
- [x] Code review identifies the cause: WorldInteraction uses Q+DRAG to create `blueprint_area_selected` membership. Ordinary left-click in Blueprint Mode instead enters placement; ConstructionSite is not in normal selectable-object group, and the requirements panel only observes existing group membership. It was not a confirmed power, worker, or inventory issue.
- [ ] Accept E3d5c3d2d completely only after a new click-inspection smoke and basic conveyor/blueprint placement confirmation. Previous **38/38 automated UI checks remain accepted** but do not establish direct mouse inspection.

### E3d5c3d2e — Direct Blueprint Click Inspection (Staged; F6 Pending)

- [x] Add sandbox-only `enable_blueprint_click_inspection = true` while leaving this opt-in false in WorldInteraction default and the production Main scene.
- [x] In the ordinary left-click path (before Blueprint Mode attempts another placement), detect an existing managed ConstructionSite by its existing layer-2 reserved-footprint ray hitbox. Only when a read-only listener exists, emit `blueprint_inspection_requested(site)` and consume that click instead of placing another object. Empty-ground placement and Shift-route clicks continue through established paths; Q-area drag still owns input independently.
- [x] Connect the existing requirements feature gate to the new inspection signal; clicking a blueprint sets the panel's informational target and opens it, **without** changing `blueprint_area_selected`, job priority, authorization, reservations, power, workers or timers.
- [x] When entering Q selection mode, clear the pinned inspection target so the existing `blueprint_area_selected` group can drive the read-only panel again.
- [x] Stage `res://tests/blueprint_click_inspection_e3d5c3d2e_test.tscn`, **16 checks A–P**, including actual layer-2 physics hit testing, direct input handling, valid/invalid site guards, Q selection, priority independence, UNKNOWN providers, and Main unchanged.
- [ ] **Godot 4.6.2 F6 pending**. Then manually click an existing Storage or conveyor blueprint in the normal Factory Testing Sandbox while in Blueprint Mode. Confirm the requirements panel opens for that blueprint, Q+drag selection and placement still work, and no duplicate site is created.
- [ ] After passing, rerun E3d5c3d2d default-on 12, E3d5c3d2b sandbox 16, E3d5c3d2c dock 10 and E3d4a/b area-selection regressions before further UI work.

**Safety:** This is only inspection input and presentation. Main, production power/material/worker requirements, conveyor cargo logistics and combat remain unchanged. Sandbox debug construction override remains enabled for testing.

### E3d5c3d2e — Direct Blueprint Click Inspection Automated F6 Accepted (2026-11-11)

- [x] Developer's Godot 4.6.2 Output screenshot reports **ALL 16 E3D5C3D2E DIRECT BLUEPRINT CLICK INSPECTION TESTS PASSED**, checks A–P, with no visible assertion failure.
- [x] Actual site collision raycast, direct-click inspection dispatch, second-click reopening, invalid-site guards, preservation of Q-area selection and priority commands, and Main opt-out all passed in the isolated fixture.
- [x] Accompanying F6 game-window screenshot shows Construction Requirements displaying a planned Test Storage (3 Test Ingots, Normal priority, 0% progress, stock/power/workers UNKNOWN), while Factory Blueprints reports **Selected: 0**. This difference is intentional: inspection is not Q-batch selection.
- [ ] **Manual regular-sandbox validation remains:** F6 `res://scenes/core/factory_testing_sandbox.tscn`; place Storage in Blueprint Mode, left-click its existing footprint and confirm panel opens without placing a duplicate; then Q+drag a planned Storage to confirm the green highlight, selection count and read-only requirements update; verify a short conveyor placement/turn.
- [ ] Post-change targeted regressions: E3d5c3d2d default-on UI (12), E3d5c3d2b sandbox UI (16), E3d5c3d2c HUD docking (10), E3d4a area selection (10), and E3d4b advanced area selection (13). Run them in small batches after manual inspection confirmation.
- [ ] E3d5c3d2d complete gameplay acceptance and E3d5c3e1 clickable priority buttons remain gated on normal sandbox input verification.
- [!] `Footprint blocked or preview invalid` and `Hit nothing` appeared after test completion. They are non-fatal debug diagnostics, but investigate if reproducible on intended valid placements.

**E3d5c3d2e status: 16/16 isolated automated tests accepted; live sandbox physical interaction and post-change regressions pending.** Real construction readiness remains unverified.

### E3d5c3d2d/e — Normal Sandbox Blueprint Interaction Accepted (2026-11-11)

- [x] Developer provided five screenshots from regular Godot 4.6.2 Factory Testing Sandbox: clicked Storage inspection appears in Construction Requirements while `Selected: 0` remains correct for the separate Q-area selection workflow.
- [x] Q+Drag successfully selects one Storage blueprint (green outline, `Selected: 1`, Test Storage bill and Normal priority shown).
- [x] Conveyor blueprint inspection reports `Conveyor Belt` with **1 Test Ingot**; a multi-turn conveyor loop with correct directional arrows and corners is visible.
- [x] Area selection of **22 planned blueprints** shows priority distribution **7 High / 7 Normal / 8 Low**, confirming multi-selection and existing priority controls remain usable.
- [x] Requirements panel open/close and the existing Factory Blueprints / Production Debug HUDs have been visually verified across regular sandbox tests; construction readiness remains explicitly `NOT VERIFIED`.
- [x] **E3d5c3d2d default-on read-only UI** and **E3d5c3d2e direct click inspection** accepted for manual sandbox functionality, alongside their previously accepted **38/38** and **16/16** dedicated automated checks.
- [ ] Post-E3d5c3d2e regression batch remains: E3d4a Q-area selection, E3d4b Shift/Alt area selection, and updated E3d5c3d2b/c/d UI compatibility. These must pass before the next live UI integration or gameplay construction changes.

### E3d5c3e1a — Clickable Construction Priority Request Buttons (Isolated; F6 Pending)

- [x] Add standalone `BlueprintConstructionPriorityButtons` component (HBoxContainer) with physically clickable High, Normal, Low controls and `priority_requested(priority)` signal.
- [x] Fail-closed default: disabled unless an external caller explicitly sets selection availability, reject invalid priorities, mouse interactions stop at the UI, and absolutely **no ConstructionJob, priority queue, resource, power, scheduler or blueprint mutation** occurs within the component.
- [x] Stage `res://tests/construction_priority_buttons_e3d5c3e1a_test.tscn` with **12 A–L** tests: labels/order, disabled state, signal requests, invalid IDs, non-mutation of a planned job, and a standalone game-window manual click check.
- [ ] **Godot 4.6.2 F6 acceptance pending** (12/12) and actual mouse High/Normal/Low click visibility. This initial module is NOT inserted into Factory Testing Sandbox or Main.
- [ ] E3d5c3e1b (later): connect signals to existing `WorldInteraction._set_selected_blueprint_priority()` via a guarded sandbox adapter only when Q-area selection has eligible planned blueprints; preserve H/N/L keyboard shortcuts and the direct-click inspection distinction.
- [ ] Authorization buttons, worker drones, physical power delivery and resource logistics remain separate later checkpoints.

**Checkpoint isolation:** The only new code here is an independently testable priority-button view and its F6 test. No existing gameplay or sandbox UI scene is edited.

### E3d5c3e1b — Compact L/N/H Stack Beside Build Hotbar (Staged; F6 Pending)

- [x] User chose **small vertical priority buttons marked L / N / H**, beside the **left edge of the existing nine-slot build hotbar**, instead of three wide horizontal High/Normal/Low buttons. Requested top-to-bottom order: L, N, H.
- [x] Refactor `BlueprintConstructionPriorityButtons` into a narrow **48×30 px per-button VBox** with 2 px gaps and Low/Normal/High tooltips. Retain its existing `priority_requested` signal and fail-closed disabled behavior.
- [x] Add **sandbox-only** `SandboxConstructionPriorityDock` CanvasLayer that follows `BuildHUD/VisualHotbar` screen geometry (8 px to the left, vertically centered), stays hidden outside Blueprint Mode, and enables buttons only while Q-area mode contains at least one eligible selected PLANNED job.
- [x] Clicking L/N/H calls existing guarded `WorldInteraction._set_selected_blueprint_priority()`; the dock does not call `ConstructionJob.set_priority`, authorize jobs, alter resource escrow, power allocation, worker slots or timers. Single-click inspection remains independent; H/N/L keyboard alternatives remain.
- [x] Opt in only `scenes/core/factory_testing_sandbox.tscn` to the new dock; Main and shared BuildHUD scene unchanged. Existing `blueprint_sandbox_debug_requirements = true` and all construction logistics remain unchanged.
- [x] Update the still-pending isolated E3d5c3e1a test assertions for compact labels and dimensions while retaining its original **12 A–L** checks.
- [x] Stage `res://tests/sandbox_vertical_priority_dock_e3d5c3e1b_test.tscn` with **16 A–P** checks for disabled behavior, vertical order, left-of-hotbar positioning, Q selection, Low/Normal/High requests through existing controller, unselected blueprint preservation, keyboard compatibility, and non-authorizing safety.
- [ ] **Godot 4.6.2 F6 pending:** E3d5c3e1b 16/16 and updated standalone E3d5c3e1a 12/12. Then manually F6 Factory Testing Sandbox: Blueprint Mode → Q+drag blueprints → click L, N, H stack beside hotbar → verify HUD priority counts; verify button disabled on Q exit and single-click inspection unchanged.
- [ ] Earlier post-inspection regressions E3d4a/b blueprint selection and E3d5c3d2b/c/d UI remain for a follow-up targeted batch before further gameplay construction integration.

**This is still sandbox prototype UI**: no genuine materials/power/worker providers have been attached; `Live readiness: NOT VERIFIED` continues to apply.

**2026-11-11 E3d5c3e1b test follow-up (F6 retest pending):** Test M initially failed because the synthetic H key event set `keycode` but not `physical_keycode` (the property read by `WorldInteraction`). The isolated test fixture now supplies both and cycles H → N → L → H, checking the unselected plan is unchanged. Gameplay input handling and the L/N/H dock were not modified. Re-pull `main` and rerun the 16-check F6 fixture, then the separate 12-check button fixture and manual mouse tests. Preserve construction readiness/worker/power safety gating.

**2026-11-11 developer F6 evidence:** [x] E3d5c3e1b vertical priority dock **16/16 checks PASSED** after physical-key fixture correction. [x] Visual alignment beside hotbar confirmed, with zero-selection disable behavior visible in regular sandbox. [ ] E3d5c3e1a standalone 12-check F6 suite. [ ] Manual Q+drag select blueprint(s) and click L/N/H; verify selected priority counters update, unselected remain unchanged, and disable on Q exit. [ ] Earlier E3d4a/b and E3d5c3d2b/c/d regression suites. These follow-up notes supersede the earlier pending status for the 16-check dock test only.

**2026-11-11 manual acceptance:** [x] Developer reports compact L/N/H click checks passed during normal sandbox gameplay. Output demonstrates High/Normal/Low selected-site priority changes, Q toggle/off/re-entry, and 2 selected green-highlighted planned blueprints with H0/N1/L1. [x] Zero progress and independent read-only requirements preserved. [ ] Separate 12/12 E3d5c3e1a isolated fixture remains unverified in evidence. [ ] E3d4a/b selection and E3d5c3d2b/c/d requirements UI targeted regression suites. No change to Main or to actual readiness material/power/worker providers.

### 2026-11-11 — E3d5c3e1b + Dependent UI Regression Acceptance

- [x] E3d5c3e1b vertical L/N/H sandbox dock: **16/16** automated F6, prior screenshots; actual layout and manual selected-blueprint priority interactions accepted.
- [x] E3d5c3e1a isolated L/N/H request-only buttons: **12/12** F6, newly submitted screenshot.
- [x] E3d4a basic Q area-selection: **10/10** F6.
- [x] E3d4b advanced Shift/Alt area-selection: **13/13** F6.
- [x] E3d5c3d2b sandbox requirements read-only UI: **16/16** F6.
- [x] E3d5c3d2c adaptive requirements HUD dock: **10/10** F6.
- [x] E3d5c3d2d default-on sandbox requirements panel: **12/12** F6.
- **Acceptance totals: 73/73 new regression checks and 89/89 including the prior dock suite.** All previously listed pending UI/selection regression suites are now evidenced. This dated acceptance supersedes earlier checklist items marked F6 pending.
- [ ] Next milestone: separately stage the intentional blueprint authorization UI/workflow without conflating priority with permission to build. Existing E and Ctrl+E paths should remain intact. **No production dispatch or live readiness claim** until material escrow, delivered power, finite workers, resource recovery and save/load paths are integrated and validated.

### E3d5c4a — Explicit Sandbox Blueprint Authorization Dock (Staged; F6 Pending)

- [x] Keep the validated Q+drag, L/N/H, E = selected, Ctrl+E = all and single-click inspection boundaries. **Changing priority never authorizes work.**
- [x] Introduce a signal-only `BlueprintConstructionAuthorizationButtons` view with distinct **Authorize Selected** and **Authorize All** actions, stop-filtered mouse clicks, live candidate counts and disabled defaults.
- [x] Introduce an opt-in `SandboxConstructionAuthorizationDock` above the existing nine-slot hotbar, without moving or replacing the vertical L/N/H dock. Only `factory_testing_sandbox.tscn` enables it; Main is unchanged.
- [x] Route Selected through `WorldInteraction._authorize_selected_blueprint_sites()` and All through `_authorize_all_blueprint_sites()`. All requires a **second explicit Confirm All click**; changing the candidate set or leaving Blueprint Mode invalidates confirmation. Ctrl+E continues to work directly.
- [x] Revalidate currently managed PLANNED blueprints at action time, never merely trust a UI signal, and clear Q-selection after successful authorization in the same way as E/Ctrl+E.
- [x] Add `res://tests/sandbox_blueprint_authorization_test.tscn` with **18 A–R isolated checks**, including priority/inspection isolation, confirmation invalidation, keyboard compatibility and a debug-bypass-OFF assertion that authorized jobs remain QUEUED with three missing requirements and zero time advancement.
- [ ] **Developer Godot 4.6.2 F6 pending:** Run the 18-case scene and manually verify both UI actions in normal Factory Testing Sandbox. Then rerun the E3d5c3e1b priority dock (16), E3d4b advanced selection (13) and E3d1 batch authorization (7) fixtures as the targeted regression gate.
- [ ] Integrate *genuine* item-delivery escrow, delivered power, finite worker capacity, cancellation/destruction recovery and save/load **before** any non-debug production readiness adapter or automatic construction dispatch.

**Safety boundary:** This UI uses the existing sandbox `blueprint_sandbox_debug_requirements = true` override only when the player explicitly authorizes a plan. The 18-case fixture turns that override **off** and expects QUEUED, not CONSTRUCTING. The isolated `BlueprintConstructionReadinessCoordinator` is not installed in Main or the playable sandbox. Prototype nameplate power is not delivered electricity, and unconnected requirements remain UNKNOWN / Live readiness NOT VERIFIED. Prior 89/89 acceptance is unchanged; the new 18/18 is **not yet verified**.

### E3d5c4a — Automated Authorization Acceptance (2026-11-11)

- [x] Developer-supplied Godot 4.6.2 Output screenshot verifies **18/18 A–R tests PASS** for `res://tests/sandbox_blueprint_authorization_test.tscn`.
- [x] The test leaves **six authorized jobs QUEUED, zero CONSTRUCTING, zero progress**, using its deliberate sandbox-debug-requirements-OFF fixture. Existing requirements inspection correctly reports **UNKNOWN** material stock/reservations, power and workers and **Live readiness NOT VERIFIED**.
- [x] Selected-only authorization, two-click All confirmation and candidate-set invalidation, L/N/H nonauthorization, direct-click inspection isolation and physical-key E/Ctrl+E fallbacks passed their isolated assertions.
- [ ] **Still pending:** actual normal-sandbox physical mouse clicks on Authorize Selected and Authorize All / Confirm All, placement/conveyor smoke, and three targeted post-change F6 regressions: `sandbox_vertical_priority_dock_e3d5c3e1b_test.tscn` **16**, `blueprint_area_selection_e3d4b_test.tscn` **13**, `batch_blueprint_authorization_e3d1_test.tscn` **7** (36 total).
- [ ] Do not treat the sandbox bypass or isolated coordinator as live construction readiness. Genuine material delivery/escrow, delivered power, finite worker capacity, recovery and save/load remain unverified.

**Note:** The automated test Output also logs `Placement blocked` **after** its final PASS line. The source of this residual message is not established; investigate only if reproducible during an intentional normal-sandbox placement attempt. This acceptance supersedes the earlier E3d5c4a automated F6-pending note, not its separate manual/regression gates.

### E3d5c4a — Targeted Post-Authorization Regression Gate Passed (2026-11-11)

- [x] Godot 4.6.2 F6: `sandbox_vertical_priority_dock_e3d5c3e1b_test.tscn` **16/16 PASS**. Confirms compact L/N/H geometry, valid selected-priority changes, physical H/N/L alternatives, no automatic job authorization, Main opt-out and preserved timers.
- [x] Godot 4.6.2 F6: `blueprint_area_selection_e3d4b_test.tscn` **13/13 PASS**. Confirms Q selection, Shift-add, Alt-remove, E selected-only, Ctrl+E all, unchanged progress, default Main opt-out.
- [x] Godot 4.6.2 F6: `batch_blueprint_authorization_e3d1_test.tscn` **7/7 PASS**. Confirms batch filtering, idempotence, active Blueprint Mode requirement and QUEUED/no-readiness-bypass when sandbox debug flags are disabled.
- **36/36 targeted regressions accepted; E3d5c4a authorization dedicated 18/18 + targeted 36/36 = 54/54 verified checks** on current implementation (separate F6 runs, not consolidated CI). The previous 89/89 UI milestone remains historically accepted; overlapping suites must not be counted as distinct new tests.
- [ ] **Remaining player-facing acceptance:** physical mouse Authorize Selected and two-click Authorize All / Confirm All in normal Factory Testing Sandbox; verify timers, cancel/selection behavior and a short conveyor turn/placement smoke. Three F6 screenshots verify automated fixtures, not these manual UI actions.
- [ ] No production connection to `BlueprintConstructionReadinessCoordinator` until actual material escrow/delivery, delivered power, worker capacity, recovery and save/load are proven. Main retains feature opt-out.

These results supersede the earlier E3d5c4a pending-regression checklist, but **not** the still-pending manual sandbox interaction gate.

### E3d5c4a — Player-Facing Sandbox Authorization Accepted (2026-11-11)

- [x] Developer reports the entire regular Factory Testing Sandbox manual authorization and conveyor smoke sequence passed. The supplied game screenshot independently shows Blueprint Mode with **four Q-selected planned blueprints**, selected priority composition **H1 / N2 / L1**, green selected-site highlights, compact **L/N/H** dock beside the hotbar and **Authorize Selected (4)** / **Authorize All (4)** buttons above it.
- [x] Acceptance evidence: developer-reported manual use of Selected and two-click All authorization, preserved timers and conveyor behavior; new authorization fixture **18/18** and targeted priority/selection/batch regressions **36/36** previously verified by Godot F6 screenshots.
- [x] **E3d5c4a accepted for Factory Testing Sandbox user-facing authorization only.** The screenshot is a pre-authorization selection state; the post-click behavior is accepted on the developer's report, not independently demonstrated by this image.
- [ ] Next: *isolated, fail-closed* authorization-to-readiness admission design/tests. Do not connect prototype nameplate power or test stock to production; actual delivered power, logistics, atomic escrow/recovery, bounded workers and save/load remain hard launch gates.

### E3d5c4b — Isolated Authorization-to-Readiness Admission (Staged; F6 Pending)

- [x] Introduce `BlueprintConstructionReadinessAdmission`, an explicit test-only handoff that defaults **OFF** and requires the Factory Testing Sandbox controller, enabled authorization dock, and sandbox debug readiness bypass **OFF**.
- [x] Allow admission only for **already-authorized, managed, live QUEUED** ConstructionSites with unfulfilled **power / materials / workers** gates, valid positive power demand and an external configured `BlueprintConstructionReadinessCoordinator`. Priority alone and PLANNED sites are rejected.
- [x] Delegate only to the existing coordinator's `track_site()` and provide explicit `admit_waiting()` discovery from WorldInteraction's authorized waiting priority queue. Neither method grants job flags, runs `reconcile()`, advances time, invents cargo/power, or dispatches worker drones.
- [x] Stage `res://tests/blueprint_readiness_admission_e3d5c4b_test.tscn` with **16 A–P checks** for feature-gate isolation, queued-only permission, invalid power demand, duplicate rejection, E selected-only / Ctrl+E-style All handoff, empty-stock fail closed, a test-only atomic-escrow supply with no generator, and Main/playable-scene opt-out.
- [ ] **Godot 4.6.2 F6 pending**: run 16-check isolated scene before any normal-sandbox wiring. Optional follow-up regression: `construction_readiness_coordinator_e3d5c3c1_test.tscn` 18 checks plus `sandbox_blueprint_authorization_test.tscn` 18 checks.
- [ ] True delivered inventory, electrical energy, finite physical worker drones, cancelled-job escrow recovery under full/absent stock, and robust save/load still block real dispatch. This admission foundation is **not installed** in either playable scene.

**Safety:** Existing prototype power allocator reports nameplate capacity, not electrical delivery. The isolated fixture may inject ingots into a test inventory, but the actual factory has not connected conveyor-delivered construction stock to escrow. Treat Live readiness as NOT VERIFIED.

### E3d5c4b — Isolated Readiness Admission F6 Acceptance (2026-11-11)

- [x] Developer screenshot confirms **ALL 16 E3D5C4B READINESS ADMISSION TESTS PASSED** in Godot 4.6.2, including default-off/test-only gating, already-authorized QUEUED-only admission, invalid demand rejection, priority-independent authorization, duplicate refusal, and no admission while sandbox debug bypass is active.
- [x] The fixture's controlled 3-ingot transfer into test stock gives one High-priority escrow without generators or workers; jobs remain QUEUED with no progress.
- [ ] Gameplay readiness remains unverified. This success does **not** test conveyor-delivered construction cargo, metered/delivered electricity, real worker drones, lossless persistence, or full recovery behavior in playable worlds.
- [ ] Next isolated material-supply step: a bounded input/staging inventory that transfers real item units instead of directly granting test stock, then proves escrow conservation, blocked refunds, and rerouting recovery under missing power. It is **not** proof of conveyor connectivity and must not be wired into production.

### E3d5c4c — Bounded Construction Material Staging and Recovery (Staged; F6 Pending)

- [x] Add test-only `BlueprintConstructionMaterialStaging`, disabled by default and absent from Main/Factory Testing Sandbox. Its own bounded `InventoryComponent` begins empty, accepts only definition-bill item types and validates inventory source ownership, capacity, and positive quantities.
- [x] Receive items only through existing `InventoryComponent.transfer_to()`, conserving physically accounted inventory units. This tests inventory transfers, **not** conveyor path, port, movement-time or delivery provenance.
- [x] Let the isolated readiness coordinator escrow **only from the staging buffer**, after both jobs are explicitly authorized. With no generators and no workers it remains QUEUED, even when a complete 3-ingot bill is held.
- [x] Cover partial delivery, priority-ordered reservation, duplicate prevention, cancellation when staging is too full to accept an escrow refund, fallback recovery to a separate inventory, and re-staging so the next job can reserve its own exact bill.
- [x] Stage `res://tests/blueprint_material_staging_e3d5c4c_test.tscn` with **16 A–P assertions**; no existing scenes or gameplay controllers were edited.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4C MATERIAL STAGING AND RECOVERY TESTS PASSED`. If successful, recheck earlier E3d5c2a escrow (16) and E3d5c3c1 readiness coordinator (18) if integration changes follow.
- [ ] Future physical connection must validate real conveyor endpoints, actual completed cargo movement, transfer ownership and refusal of disconnected/ghost sources. Metered delivered electrical power, worker drones, job recovery persistence/save-load remain separate production gates.

**Do not enable this test staging model as a playable provider.** It only proves a bounded inventory transfer path into escrow under isolated conditions; it cannot prove cargo came from a conveyor or that a real worker received building supplies.

### E3d5c4c — Developer F6 Acceptance (2026-11-11)

- [x] Developer's Godot 4.6.2 Output screenshot confirms **ALL 16 E3D5C4C MATERIAL STAGING AND RECOVERY TESTS PASSED**, A–P.
- [x] Test proves a bounded empty staging buffer, item filtering, partial transfer, High-priority escrow only after a complete three-ingot bill, conservation of all five ingots, blocked refund to a full buffer, alternate-source recovery and reuse by the second job. With no generated power/worker authority, the jobs remain QUEUED.
- [ ] This confirms only **inventory-to-inventory** staging, not physically connected conveyor unloading, delivered electrical power, drones, save/load or production readiness.
- [ ] Next isolated gate: validate a **real connected belt output endpoint and timed cargo** against a bill-filtering construction staging INPUT port, then escrow only what physically reaches that port. Keep playable scenes unchanged and do not claim live readiness.

### E3d5c4d — Physically Connected Conveyor-to-Staging Input (Staged; Godot F6 Pending)

- [x] Extend disabled-by-default `BlueprintConstructionMaterialStaging` with read-only `accepts_delivered_item()`, checking definition bill membership, live source and buffer, quantity and available capacity without moving items.
- [x] Add `BlueprintConstructionStagingInputPort`, a separate disabled-by-default subclass of `ItemPortComponent`. It binds only to an explicitly enabled staging inventory, requires `INPUT` direction / `ANY_ITEM` base policy, and overrides `can_accept_item()` to reject any item not on the construction bill or beyond staging capacity.
- [x] Exercise the **existing** `ConveyorBuildingSnap`, `ConveyorSegment.try_connect_building_port`, `ConveyorBuildingTransfer` and `ConveyorTransportTimer` rather than bypassing a connected belt. Direction, reciprocal port ownership, aligned physical endpoints, cargo travel interval and full-capacity backpressure must be respected.
- [x] Stage `res://tests/blueprint_physical_staging_e3d5c4d_test.tscn`, **16 A–P checks**. Supply starts with a test ore, which the bill-filtered port rejects and the test safely recovers; it then carries **four ingots** over an aligned, connected timed conveyor. Three enter staging and are atomically escrowed for one authorized job; a fourth waits during backpressure, is rejected when disconnected/misaligned, and completes only once a valid opening exists. All four ingots and the rejected ore must remain conserved.
- [x] The test leaves the construction job **QUEUED with zero progress and no workers**, because it has no generator. Main and regular Factory Testing Sandbox do not instantiate the input port or staging.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4D PHYSICAL CONVEYOR STAGING TESTS PASSED`. If successful, rerun `blueprint_material_staging_e3d5c4c_test.tscn` (16) and a representative `conveyor_automatic_unloading_test.tscn` (9) before further gameplay wiring.
- [ ] **Still required:** attachment to actual built/authorized sites and footprint ownership, end-to-end generated cargo across a complete factory, material provenance/recovery under demolition, metered delivered electricity, finite real worker drones, save/load and robust transactional recovery. Do not route into Main or disable the sandbox debug gates.

**Boundary:** This isolated synthetic output node and the physically connected belt prove the existing timed port-transfer mechanism can deliver to a construction-bill-filtered staging buffer. They do not prove that the player can construct or connect a receiver, that the origin is a real producing building, or that a complete game's construction readiness is verified.

### E3d5c4d — Godot Physical-Conveyor Staging Acceptance (2026-11-11)

- [x] Developer screenshot confirms **ALL 16 E3D5C4D PHYSICAL CONVEYOR STAGING TESTS PASSED**, A–P, in Godot 4.6.2.
- [x] The isolated real conveyor segment validated reciprocal source/receiver ports, endpoint alignment, timed delivery, bill-filtering (ore rejected), three-ingot bounded staging, fourth-ingot backpressure, misalignment rejection and recovery, and escrow of physically received material. The job remained QUEUED with no energy/worker authority.
- [ ] This does not yet test items genuinely manufactured by a real factory building nor the full source-building-to-smelter-to-staging path. Main and regular Factory Testing Sandbox are unchanged; production readiness remains NOT VERIFIED.
- [ ] Next: isolate a real `TestStorage` → conveyor → `TestSmelter` recipe → multiple conveyors → bill-filtered staging → escrow chain in one F6 suite, with explicit inventory provenance and no production dispatch.

### E3d5c4e — Real Smelter Manufacturing Chain to Construction Staging (Staged; F6 Pending)

- [x] Add an **isolated F6 test fixture only**: `res://tests/blueprint_factory_construction_chain_e3d5c4e_test.tscn`. Main, Factory Testing Sandbox, and gameplay controllers are unchanged.
- [x] Use the actual `TestStorage` inventory as a starting store for **eight explicitly seeded Test Ore**, an aligned connected conveyor to the **real TestSmelter INPUT**, and the Smelter's existing **2 ore → 1 ingot** timed manufacturing recipe.
- [x] Connect the real Smelter OUTPUT to **two reciprocal ConveyorSegment belts** leading to a separate construction-bill-filtered staging INPUT port. The existing `ConveyorBuildingSnap`, `ConveyorSegment.snap_after`, `ConveyorTransportTimer`, `ConveyorBuildingTransfer`, and `ProducerComponent._process` must perform the actual movement and manufacturing; no ingots are seeded.
- [x] Stage **16 A–P checks** for empty-factory fail-closed behavior, port geometry, recipe supply and timing, two-belt transportation, three-unit staging capacity/backpressure, four ingots from eight consumed ore, isolated coordinator escrow, QUEUED/no-power/no-worker readiness, misalignment recovery, cancellation and lossless refund to an alternative existing inventory.
- [ ] **Godot 4.6.2 F6 PENDING**. Expect `ALL 16 E3D5C4E FACTORY-TO-CONSTRUCTION LOGISTICS TESTS PASSED` only if the actual fixture validates successfully. If not, use the failing PASS boundary to fix the smallest isolated issue and re-run.
- [ ] When accepted, re-run E3d5c4d physical input (16), E3d5c4c staging escrow (16), and representative smelter/conveyor regressions before wiring any live providers.

**Limitations:** This proves a manufactured product can traverse a real multi-segment factory chain into construction material escrow; raw ore is still seeded into real Storage rather than mined from a real Extractor/resource node. The construction receiver is test-only, not player-buildable. Real delivered electricity, construction workers, dismantling recovery and save/load are not integrated; no automatic dispatch may be enabled.

### E3d5c4e — Assertion Correction After Initial F6 Run (2026-11-11)

- [x] Developer screenshot shows the first E3d5c4e F6 execution stopped at **line 286 / PASS M**, where the test incorrectly expected **three** missing readiness requirements *after* the isolated coordinator had successfully escrowed the full three-ingot material bill.
- [x] Corrected the **test only**: `get_wait_reasons()` must contain precisely `power` and `workers` (2), **not** `materials`, once real escrow is held. The job must still be **QUEUED**, with zero active workers and zero timer progress.
- [ ] **Rerun the updated E3d5c4e F6 fixture**. Do not count the first halted run as 16/16 and do not modify the coordinator to preserve an artificially missing materials flag. Construction readiness is still NOT VERIFIED for live gameplay.

### E3d5c4e — Factory-to-Construction Logistics F6 Accepted (2026-11-11)

- [x] Developer-supplied Godot 4.6.2 screenshot confirms **ALL 16 E3D5C4E FACTORY-TO-CONSTRUCTION LOGISTICS TESTS PASSED** (A–P) following correction of the PASS M wait-reasons assertion.
- [x] Actual TestSmelter recipe produced **4 ingots from 8 seeded ore**, transported them through connected timed belts, escrowed three into an authorized construction job and buffered the fourth under backpressure. Cancellation recovered the full bill with no loss. The job remained QUEUED: real power and workers absent.
- [ ] No claim of extractor-mined ore, production-delivered electrical power, physical construction workers, persistent recovery, or production scene readiness.
- [ ] Next isolated source verification: actual Test Ore Deposit + TestExtractor → timed connected conveyor → Storage INPUT with backpressure and resource conservation, before expanding into a complete extractor→smelter→construction fixture.

### E3d5c4f — Real Finite Ore Extraction to Storage by Conveyor (Staged; F6 Pending)

- [x] Introduce **isolated test scene only** `res://tests/blueprint_extraction_storage_e3d5c4f_test.tscn`; production Main, regular Factory Testing Sandbox, blueprint authorization, conveyor and resource components are unchanged.
- [x] Instantiate the actual `TestOreDeposit` finite node (starting **500 ore**) and `TestExtractor` scene. Require the existing `ExtractionArea` physics overlap scan to discover the actual deposit, then advance `ExtractorComponent._process()` to mine ore from its resource ledger; **no test ore is directly inserted into any inventory**.
- [x] Connect actual Extractor OUTPUT → existing `ConveyorSegment` INPUT and its OUTPUT → actual `TestStorage` INPUT using reciprocal port ownership and `ConveyorBuildingSnap` endpoint geometry, then use the existing conveyor timer and cargo inventory to transport real mined ore.
- [x] Stage **12 A–L F6 checks** for empty-deposit fail-closed behavior, finite depletion and mining time, reciprocal physical port connections, non-instant belt transit, three-item bounded Storage capacity, fourth-item backpressure, disconnection, clearance and reconnection recovery, and exact **500-unit conservation** across deposit remainder, extractor, belt, Storage and a drain inventory.
- [ ] **Godot 4.6.2 F6 PENDING:** expect `ALL 12 E3D5C4F FINITE EXTRACTION AND STORAGE LOGISTICS TESTS PASSED` only after the developer's Godot run. Fix any isolated geometry/physics assertion that fails before combining with the Smelter chain.
- [ ] After acceptance, build an extractor→storage→smelter→construction-staging *combined* test and re-run E3d5c4e, while keeping delivered electricity, finite real workers, cancellation recovery and save/load as separate production launch gates.

**Boundary:** The new test intentionally isolates **extraction-to-storage**, rather than claiming one verified combined production chain. It does not install a playable receiver, readiness provider, worker drone or resource-power shortcut.

### E3d5c4f — Finite Extraction and Storage Logistics F6 Accepted (2026-11-11)

- [x] Godot 4.6.2 developer Output screenshot confirms **ALL 12 E3D5C4F FINITE EXTRACTION AND STORAGE LOGISTICS TESTS PASSED** (A–L), including physics deposit discovery, timed mining, actual Extractor OUTPUT and Storage INPUT reciprocal conveyor connections, travel timing, three-unit capacity, fourth-item backpressure, physical disconnection and reconnection.
- [x] Initial finite Test Ore Deposit **500** units conserved across **496** remaining deposit ore and **4** extracted units distributed between Storage and a drain inventory; no ore directly inserted into inventory in this isolated source fixture.
- [ ] This is not a combined deposit→smelter→construction test, nor evidence of production-delivered power, physical worker capacity or save/load. Next: an isolated combined chain with mined ore and a real Smelter recipe; keep gameplay scenes unchanged.

### E3d5c4g — Complete Mined-Ore Factory-to-Construction Chain (Staged; F6 Pending)

- [x] Stage the **isolated F6-only** scene `res://tests/blueprint_mined_ore_construction_chain_e3d5c4g_test.tscn`, extending the already accepted E3d5c4e Smelter-to-staging and E3d5c4f Extractor-to-Storage foundations, without modifying playable scenes or construction code.
- [x] Use actual finite `TestOreDeposit` (500 starting ore), physical `TestExtractor` overlap discovery and eight 1-second mining cycles; ore then travels over a **physically connected mining belt** into real `TestStorage`. **No inventory receives seeded ore or ingots.**
- [x] Preserve downstream `TestStorage OUTPUT → belt → TestSmelter INPUT`, authentic **2 ore → 1 ingot** recipe timing, `TestSmelter OUTPUT → two belts → bill-filtered construction staging INPUT`, and exactly **three ingots escrowed + one buffered**. Total four conveyors.
- [x] Stage **18 A–R checks** for all real endpoint connections, finite deposit physics discovery, empty-factory refusal, ore mining and transfer, genuine Smelter input consumption, timed two-belt ingot delivery, full staging backpressure, misalignment/recovery, escrow and cancellation refund into an alternate real Storage inventory.
- [x] Conservation assertion: **492 ore remaining in finite deposit + (4 real ingots × 2 ore each) = 500 original ore-equivalent units**, both before and after cancellation. This is a manufacturing mass-balance check, not literal item-count equality between ore and ingots.
- [ ] **Developer Godot 4.6.2 F6 PENDING**: expect `ALL 18 E3D5C4G MINED-ORE FACTORY-TO-CONSTRUCTION TESTS PASSED`. Do not infer this from correct file syntax or GitHub commit. If stopped at an assertion, correct the isolated test or confirmed logic defect only and rerun.
- [ ] Recheck E3d5c4f 12/12 and E3d5c4e 16/16 if any shared logistics behavior changes.
- [ ] Production gating still requires player-buildable material receipt/ownership, real delivered electricity, bounded actual worker drones, destruction recovery, persisted escrow and save/load. Keep priority-only selection unable to authorize, and do not wire the coordinator into Main or Factory Testing Sandbox.

**Scope:** This is the first staged *combined fixture* for actual finite mining → Storage → actual recipe → timed belts → staging → escrow. The fixture manually steps existing production methods for determinism; it does not prove autonomous player-placed infrastructure, real delivered electricity, worker construction, or recovery/persistence in a normal saved world.

### E3d5c4g — Godot F6 Integrated Mining-to-Construction Acceptance (2026-11-11)

- [x] Developer screenshot confirms **ALL 18 E3D5C4G MINED-ORE FACTORY-TO-CONSTRUCTION TESTS PASSED** (A–R) in Godot 4.6.2.
- [x] Starting from a real finite 500-unit TestOreDeposit, the Extractor mined eight ore and existing reciprocal conveyor links delivered them to Storage, Smelter and construction staging as four recipe-produced ingots. Three ingots were escrowed; the fourth remained buffered after backpressure recovery.
- [x] Confirmed 500-unit **ore-equivalent** balance (492 remaining ore + 4 ingots × 2 ore) and refund-on-cancel without duplication. Authorized work stayed QUEUED with no power/workers and zero construction progress.
- [ ] This is verified **only as an isolated manually-stepped F6 factory fixture**, not as player-placed, saved construction logistics. Next stage: bind staging and input-port ownership to a particular authorized ConstructionSite without allowing cross-site reuse or automatically authorizing/dispatching jobs.

### E3d5c4h — Per-Site Construction Material Staging Ownership (Staged; F6 Pending)

- [x] Add disabled-by-default isolated `BlueprintConstructionSiteStagingRegistry`, which permits an **already-authorized QUEUED** `ConstructionSite` to claim exactly one bill-matching `BlueprintConstructionMaterialStaging` inventory and exactly one matching bound `BlueprintConstructionStagingInputPort`.
- [x] Introduce read-only `matches_definition()` on test staging and `get_bound_staging()` on the test-only input port. These identity checks do not change inventory, connections or construction readiness.
- [x] Explicit `reserve_for_site(site, escrow)` derives the **complete** bill from the registered ConstructionSite's `BuildingDefinition` and obtains stock **only** from that site's claimed staging buffer, delegating transactional debits/refunds to existing `BlueprintConstructionMaterialEscrow`.
- [x] Reject PLANNED/unapproved jobs, High-priority-only metadata, mismatched building material bills, mixed port/buffer pairs, duplicate site/port/staging claims, partial supply, repeated escrow and disabled feature gates. The registry neither starts construction nor interacts with power/worker providers.
- [x] Deliberately retain cancelled/stale ownership claims. A stocked or cancelled site's staging receiver cannot be silently reused; release/retarget policy requires future inventory/escrow recovery and save-load design.
- [x] Stage `res://tests/blueprint_site_staging_ownership_e3d5c4h_test.tscn` with **16 A–P checks**: two independent sites, two separately supplied three-ingot bills, cross-site isolation, full-buffer cancellation/refund to alternate stock, and exact nine-ingot conservation.
- [ ] **Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4H PER-SITE CONSTRUCTION STAGING OWNERSHIP TESTS PASSED`. No local execution or pass claimed yet.
- [ ] Next acceptance after F6: regress the previously accepted E3d5c4c (16) and E3d5c4d (16) isolated staging and physical-input tests; then develop player-buildable receiver/site attachment and explicit recovery/persistence, before any production readiness.
- [ ] Real per-site physically delivered material, building/destruction recovery, metered electricity, physical worker drones, escrow persistence and save/load are **not verified**. Production Main and normal Factory Testing Sandbox remain untouched.

**Scope distinction:** E3d5c4g has independently verified the complete mined factory chain. E3d5c4h verifies **ownership/escrow identity** using explicit test-supplied ingots rather than replaying that production chain. The service is test-only and is NOT yet installed as an authoritative provider in either game scene.

### E3d5c4i — Isolated ConstructionSite-Aligned Material Receiver (Staged; F6 Pending)

- [x] Build a **separate, opt-in** `BlueprintConstructionAnchoredStagingPort` subclass of the tested bill-filtered physical input. It aligns to an actual `ConstructionSite.get_planned_port_named("InputPort")` marker, but **is never parented under the site**, because cancelling the site queues that node for deletion while materials/escrow may remain outstanding.
- [x] Permit attachment only for an explicitly authorized **QUEUED** site with a valid planned INPUT marker, bill-matching staging inventory, and a successful unique claim in the existing E3d5c4h staging ownership registry. PLANNED/priority-only sites and competing sites fail closed. A failed ownership claim disables the new port.
- [x] Keep the site's planned marker as **geometry only**, not an active `ItemPortComponent`. A separate receiver Node3D hosts the real port; the existing `ConveyorBuildingSnap`, reciprocal conveyor building-port connection, and `ConveyorTransportTimer` continue to enforce physical timed cargo transfer.
- [x] Refuse input if the blueprint moves away from the anchored port, if ownership/buffer identity changes, or if the job stops being QUEUED. Cancellation or site removal disables incoming cargo; escrow and buffered items are retained for explicit recovery. Do not release stale ownership automatically.
- [x] Stage `res://tests/blueprint_anchored_receiver_e3d5c4i_test.tscn` with **16 A–P Godot checks**: authorization and priority isolation, site planned marker geometry, exclusive port/buffer claim, correct and incorrect cargo, timed delivery, staged escrow, movement/misalignment blocking, full-buffer backpressure, cancellation intake cutoff, alternate refund and conservation of seven ingots plus one rejected ore.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4I ANCHORED CONSTRUCTION RECEIVER TESTS PASSED`; rerun E3d5c4h 16/16 and E3d5c4d 16/16 if issues occur or runtime behavior changes.
- [ ] **Not integrated into Main or Factory Testing Sandbox.** A production receiver still needs real player placement, site demolition/cancellation ownership release, live delivered electricity, actual bounded worker drones, persisted escrow/receiver/cargo, and save/load recovery. No real construction readiness/dispatch may use this test adapter.

**Safety:** This is *alignment to an actual planned site's port*, not a player-buildable receiver implementation. Test supplies come from an isolated synthetic source; E3d5c4g separately verified full mined/factory provenance.

### E3d5c4i — Site-Aligned Receiver F6 Acceptance (2026-11-11)

- [x] Developer Godot 4.6.2 Output screenshot confirms **ALL 16 E3D5C4I ANCHORED CONSTRUCTION RECEIVER TESTS PASSED** (A–P).
- [x] Isolated real planned-port geometry, authorization-only attachment, exclusive staging ownership, connected belt travel, wrong cargo refusal, backpressure, shifted-site alignment rejection, cancellation cutoff and alternative material recovery all passed.
- [x] Exact quantity conservation established for **7 ingots and 1 rejected ore** in the isolated source/receiver test. Missing production power and workers never permit construction.
- [ ] Receiver cleanup remains **unverified after the ConstructionSite is actually freed**; E3d5c4i only guards intake and retains claimed/held stock. Next implement a fail-closed, read-only decommission/recovery audit that refuses site/receiver reuse until belt cargo, buffer and escrow are explicitly cleared. Do not release ownership merely because the site was cancelled.
- [ ] Still no playable scene integration, production-delivered electricity, finite worker drones, or save/load.

### E3d5c4j — Cancelled Receiver Recovery Audit (Staged; F6 Pending)

- [x] Add disabled-by-default `BlueprintConstructionReceiverRecoveryAudit` as an **isolated read-only** service. It may configure once only while a real, already-authorized QUEUED ConstructionSite has an exact registered staging/port claim, a reciprocally connected physical belt and a genuine escrow reservation ID.
- [x] A receiver cancellation/tree-exit lifecycle latch remains true after its ConstructionSite is freed; the E3d5c4h registry provides read-only verification that the original port/staging/inventory claim is still locked after the site disappears. These helpers **never release ownership**.
- [x] Explicit `inspect()` reports known/unknown status and checks ended site, disabled intake, remaining belt link, held cargo, staging buffer and captured escrow. Unavailable services or feature opt-out fail closed. `drained_observed` becomes true only once all known blockers are absent, but **`safe_to_release` always remains false**.
- [x] Add `res://tests/blueprint_receiver_recovery_audit_e3d5c4j_test.tscn` with **12 A–L checks**: default-off, PLANNED refusal, authorized port identity, real belt reciprocity, escrow prerequisite, one outstanding ingot retained on the belt, site cancellation cutoff, blocked refund to full staging, alternative escrow recovery, belt disconnection, staged and in-flight cargo recovery, conservation of seven ingots and claim lock surviving a freed site.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 12 E3D5C4J RECEIVER RECOVERY AUDIT TESTS PASSED` only after local execution. Regression candidates: E3d5c4i 16/16 site attachment, E3d5c4h 16/16 ownership.
- [ ] No player-usable decommissioning or receiver reuse exists yet. Real release needs atomic cleanup, transferred/recoverable belt cargo, persistence/save-load, owner UUIDs, and reliable failure rollback. Do **not** grant power, workers or construction dispatch from an audit.

**Safety:** This audit does not mine, produce or deliver cargo from a full factory; E3d5c4g already verified mined factory supply. No Main or normal Factory Testing Sandbox scene changes. Drained observation is a diagnostic, **not** proof of safe deletion/reallocation across saved games.

### E3d5c4j — Receiver Recovery Audit F6 Accepted (2026-11-12)

- [x] Developer Godot 4.6.2 Output screenshot confirms **ALL 12 E3D5C4J RECEIVER RECOVERY AUDIT TESTS PASSED** (A–L).
- [x] Audit refuses missing escrow and defaults OFF, tracks the site's cancellation and exact receiver/buffer ownership, and detects in-flight belt cargo, connected belt, staging stock and outstanding escrow independently.
- [x] After explicit escrow refund, belt disconnect and separately returning all seven ingots, `drained_observed` becomes true **without** ever setting `safe_to_release`. The claim remains locked even after the site node is freed.
- [ ] No production claim release, recovery persistence or automatic reuse is allowed. Next stage a **read-only, versioned recovery manifest contract** to describe these observed states without claiming actual save/load or authorization.

### E3d5c4k — Versioned Read-Only Recovery Observations (Staged; F6 Pending)

- [x] Add `BlueprintConstructionRecoveryObservation`, a **disabled-by-default** test-only Node consuming the accepted E3d5c4j read-only audit. It binds once to a live audit using a caller-provided `site_...` correlation label; the label is not yet a trusted, globally unique or persistent construction-site ID.
- [x] Produce a **version 1 JSON-compatible observation**, containing only primitive schema fields: owner label, ended-site flag, staged-unit count, in-flight belt count, outstanding escrow, physical belt connection, locked ownership, observed drainage and explicit `safe_to_release=false`, plus blocker names. No Node, Resource, WeakRef, instance ID, item movement or save/restore capability is serialized.
- [x] Refuse to produce new observations when the audit or feature gate is unavailable, or when live ownership can no longer be verified; no cached snapshot is promoted into authority. Validate schema version, exact fields/types, nonnegative counts, expected blockers, internal drainage consistency and `safe_to_release=false` when decoding.
- [x] Stage `res://tests/blueprint_recovery_observation_e3d5c4k_test.tscn` with **18 A–R checks**: previous 12 read-only receiver recovery assertions, plus observation default opt-out, correlation-label refusal, JSON round-trip, disabled audit, active/cancelled/drained snapshots, malformed/forged release/escrow/ownership snapshots, and claim still locked after site deletion.
- [ ] **Godot 4.6.2 F6 pending:** expect `ALL 18 E3D5C4K RECOVERY OBSERVATION TESTS PASSED` only after developer execution; the previously accepted E3d5c4j 12/12 remains historical evidence.
- [ ] Actual save/load, durable UUID generation and uniqueness, inventory-item serialization, reconstructible escrow, crash-safe material recovery, lifecycle cleanup and checked claim release are **not implemented**. Do not treat JSON observation as safe-to-release evidence or as permission to authorize, dispatch, or restore work. Production Main and Factory Testing Sandbox remain unchanged.

**Scope:** Observation records are diagnostics intended to help design later persistence. They are not authoritative saved game state, nor a replacement for complete resource ownership and recovery transactions.

### E3d5c4k — Recovery Observation Godot F6 Accepted (2026-11-12)

- [x] Developer Godot 4.6.2 screenshot confirms **ALL 18 E3D5C4K RECOVERY OBSERVATION TESTS PASSED** (A–R), including JSON round-tripping, invalid owner-label rejection, disabled audit refusal, active/cancelled/drained observations, and rejection of forged recovery/release flags.
- [x] A drained observation remains **descriptive only**; `safe_to_release=false` and the original material/receiver ownership lock remain intact after site deletion.
- [ ] The caller-provided `site_...` string is NOT an authenticated or persisted identity. Next isolated checkpoint: runtime-issued, non-recycled per-site identity with tombstone records surviving the original site's destruction. Real save/load remains a later, separate milestone.

### E3d5c4l — Isolated Session-Stable Site IDs and Tombstones (Staged; F6 Pending)

- [x] Add disabled-by-default `BlueprintConstructionSiteIdentityLedger`, issuing **OS-random 128-bit UUIDv4-style `site_<32 hex>` IDs** for real, live, configured ConstructionSites in PLANNED or QUEUED states. It never authorizes a job or adjusts priority/readiness.
- [x] Repeated issuance to the same live site is idempotent. A site's ID stays unchanged when moved, renamed, reprioritized or explicitly authorized; distinct sites cannot share the same ID within a ledger even when their name/position match.
- [x] Keep each ID **non-recyclable for this ledger's lifetime**. ConstructionJob cancellation and ConstructionSite tree exit mark a tombstone while the site can still be referenced; an immutable descriptive `observe_id()` response remains available after the site node is destroyed. No escrow, receiver, conveyor or staging claims can be restored or released through the ledger.
- [x] Stage `res://tests/blueprint_session_site_identity_e3d5c4l_test.tscn` with **16 A–P F6 checks** for default opt-out, invalid format/version, detached-site refusal, true planned-site issuance, UUID syntax, idempotence, priority/authorization independence, same-name/position uniqueness, cancelled and externally freed tombstones, no reuse, opt-out and inert JSON observation round-trip.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4L SESSION SITE IDENTITY TESTS PASSED` only after local execution. No new F6 pass is claimed by GitHub's static file verification.
- [ ] These IDs are **session-stable, NOT durable across game restarts**. Persisted owner uniqueness/identity restoration, complete material ledger, escrow and in-flight cargo serialization, crash-safe recovery and controlled receiver release are still unimplemented. No live production readiness integration.

**Hard boundary:** This preparatory identity ledger is not attached to Main or Factory Testing Sandbox, has no ID import or storage API, and cannot reconstruct claims or authorize work. A saved game must eventually validate durable site IDs and complete ownership transactions, rather than infer release permission from a tombstone or a drained observation.

### E3d5c4l — Session Site Identity F6 Accepted (2026-11-12)

- [x] Developer Godot 4.6.2 screenshot confirms **ALL 16 E3D5C4L SESSION SITE IDENTITY TESTS PASSED**, A–P.
- [x] Runtime-issued v4-style IDs remain stable across name, position, priority and explicit authorization; different sites with identical names/locations get separate IDs. Cancellation and direct tree exit retain separate non-recycled tombstones after site deletion.
- [x] Default-off and Main/sandbox opt-out remain intact; no identity triggers construction, resource transfers, or claim release.
- [ ] These IDs are session-only. Next isolated test must require the real identity ledger and recovery audit to refer to the **same live site** before binding the E3d5c4k observation, then continue to report the retained tombstone after deletion without granting release. No save/load yet.

### E3d5c4m — Verified Session UUID to Same-Site Recovery Audit (Staged; Godot F6 Pending)

- [x] Add **read-only** `BlueprintConstructionReceiverRecoveryAudit.matches_queued_site()` proof that an existing audit is bound to the actual live, QUEUED ConstructionSite sharing the exact E3d5c4h receiver/staging/registry ownership. This never authorizes, releases or transfers anything.
- [x] Add disabled-by-default `BlueprintConstructionRecoveryIdentityBinding` which requires an **already-issued E3d5c4l UUID**, a live audit that proves it belongs to that same site, and an unconfigured E3d5c4k observation. It does NOT generate an ID or accept an arbitrary supplied owner label.
- [x] The binding is once-only; `observe_verified()` re-reads the live observation and in-memory ledger/tombstone, checks matching site identity and site-ended flags, and fails closed if audit, ledger, observer or feature gates disappear. It returns only E3d5c4k descriptive data with `safe_to_release=false` and a retained ownership lock.
- [x] Stage `res://tests/blueprint_recovery_identity_binding_e3d5c4m_test.tscn` with **16 A–P F6 checks**: unique same-name/location UUIDs, no planning/priority authorization, exclusive receiver ownership, real belt and escrow prerequisites, rejection of another site's UUID, rejection of preconfigured arbitrary-label observations, valid one-time same-site binding, JSON round-trip, cancellation/deletion tombstone continuity, disabled-service opt-out, post-recovery drained-but-locked state and Main/sandbox opt-out.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4M RECOVERY IDENTITY BINDING TESTS PASSED` only after local execution. If needed, rerun E3d5c4j (12), E3d5c4k (18) and E3d5c4l (16) fixtures for focused regression.
- [ ] Session-issued UUID binding is **NOT persistence**. There is no trusted restart-time import, site/claim/escrow restoration, inventory or cargo serialization, crash-safe rollback, receiver release or player-game integration. The JSON record remains observational only. Delivered power and actual worker capacity remain fail-closed gates.

**Safety:** E3d5c4m never creates, deletes, reassigns or advances construction work. Main, regular Factory Testing Sandbox, authorization hotbar, conveyors and logistics runtime remain unchanged. Earlier E3d5c4l 16/16 screenshot acceptance remains historical evidence; the new suite is pending.

**E3d5c4m fixture detail:** The pending 16-check test seeds **six** isolated ingots: three enter escrow and three refill staging before cancellation. Because staging is full, automatic escrow refund cannot succeed; the test must explicitly drain staging into supply and then recover the original escrow into supply. All six ingots must be conserved before the audit can report drained. This verifies existing recovery behavior without changing production code.

### E3d5c4m — Developer F6 Acceptance (2026-11-12)

- [x] Developer's Godot 4.6.2 screenshot confirms **ALL 16 E3D5C4M RECOVERY IDENTITY BINDING TESTS PASSED**, A–P.
- [x] Only the ledger-issued ID of the same authorized site can bind to its recovery audit. Other-site identifiers or caller-labelled observers are rejected. The verified UUID, retained tombstone, and permanent receiver claim remain consistent after site cancellation/deletion.
- [x] The tested six-ingot full-buffer escrow recovery succeeds without advancing construction, granting workers/power, or allowing receiver release.
- [ ] No persistent save/load, release/restore permission, real worker capacity or delivered power is established.

### E3d5c4n — Quarantined Material Ownership Checkpoint (Staged; F6 Pending)

- [x] Add disabled-by-default `BlueprintConstructionRecoveryCheckpoint` capturing a versioned, itemized **read-only** record of exact staging inventory, physical belt cargo and outstanding escrow **only** when they match the E3d5c4j audit's original source references and an E3d5c4m verified session UUID.
- [x] Record `ItemDefinition.item_id` and exact quantity separately for each location, plus E3d5c4k recovery status, retained claim and invariant `safe_to_release=false`. Parsing checks strict exact field sets, UUID/version format, nonnegative whole-number counts, duplicate/unsorted item rows and totals matching audited staging/cargo/escrow flags. Missing/disabled sources fail closed.
- [x] Stage `res://tests/blueprint_recovery_checkpoint_e3d5c4n_test.tscn` **20 A–T checks** using seven test ingots distributed across escrow (3), staging (3), and belt cargo (1). Tests cover actual site cancellation/deletion, disabled-service refusal, full recovery to source with all seven units accounted for, drained-but-locked ownership and rejection of inconsistent/forged JSON.
- [x] In the **isolated F6 test only**, write one descriptive JSON file to `user://industrial_warfare_e3d5c4n_test_only.json`, read/validate it and remove it. This is **not** playable-world saving/loading; there is no Node restoration, transaction log, item-id remapping or claim release.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 20 E3D5C4N MATERIAL OWNERSHIP CHECKPOINT TESTS PASSED`. A passing file round-trip is not crash-safe persistence.
- [ ] Before production save/load: verify item identifiers across definitions, full-source and outbound-cargo accounting, owned receiver/port transforms, electrical/worker state, atomic write/rollback, concurrent recovery and restart/corruption tests. Main and normal Factory Testing Sandbox remain unchanged.

**Scope:** E3d5c4n produces only *descriptive quarantined test data*. Even a correctly parsed record cannot restore a saved site, issue a new ID, grant job readiness, refund escrow, or release a receiver. The snapshot contains only audited staging/belt/escrow, not the entire factory or arbitrary external recovery inventories.

### E3d5c4n — Quarantined Material Checkpoint F6 Accepted (2026-11-13)

- [x] Developer's Godot 4.6.2 screenshot confirms **ALL 20 E3D5C4N MATERIAL OWNERSHIP CHECKPOINT TESTS PASSED** (A–T).
- [x] JSON test-file round-trip preserves a same-site session UUID and exact **3 escrowed + 3 staged + 1 belt ingot**, with tampered item counts, source swaps, schema and release flags rejected. Following explicit recovery all seven ingots were conserved, and receiver ownership remained locked.
- [ ] This is **not** a restart-proof save/load transaction; files are descriptions only and do not restore items or claims.
- [ ] Next isolated checkpoint: immutable two-generation test files, checked publish/readback, corrupt-newer detection and older snapshot fallback **for inspection only**. A fallback must never be treated as current game authority.

### E3d5c4o — Two-Generation Quarantined Checkpoint File Fallback (Staged; F6 Pending)

- [x] Add opt-in, isolated `BlueprintConstructionCheckpointFileQuarantine` with exactly two fixed `user://industrial_warfare_e3d5c4o_test_slot_{1,2}.json` locations; no player save path, import, claim release or world reconstruction.
- [x] A write refuses disabled services, invalid E3d5c4n schema, existing destination or unfinished `.part`. A new slot's `.part` is written, read back, schema/digest validated, then renamed to the previously absent immutable target; slot 2 additionally requires a valid slot 1 with the **same site ID**.
- [x] Read both generations for **inspection only**, prefer a valid second, label an older fallback **`stale_fallback_for_inspection`** if the newer file exists but fails integrity/schema checks. Corrupt both and return no record. All read results unconditionally set `safe_to_release=false` and `can_restore=false`.
- [x] A SHA-256 digest detects accidental byte corruption but is **not a keyed signature, authentication, trust anchor, or durable commit protocol**. A forged record with recomputed digest is still untrusted and cannot restore any object.
- [x] Stage `res://tests/blueprint_checkpoint_file_quarantine_e3d5c4o_test.tscn` with **12 A–L F6 checks** using two **synthetic but schema-valid descriptive** E3d5c4n records for the same test UUID (7 items in escrow/staging/belt versus empty drained state). Test default OFF, schema refusal, immutable slot writes, wrong-site second generation rejection, newer precedence, altered digest, stale fallback, both files corrupted, stranded `.part` refusal, exact namespaced cleanup and playable scene opt-out.
- [ ] **Developer Godot 4.6.2 F6 pending:** expect `ALL 12 E3D5C4O CHECKPOINT FILE QUARANTINE TESTS PASSED`; this scene has not run in the developer's Godot.
- [ ] Not yet crash-safe save/load: no multi-object atomicity, fsync guarantees, authenticated manifest, real restart simulation, full item/world identifiers, concurrency, transactional rollback or restoration. Production readiness, claim release, power and workers remain disabled/unverified.

**Boundary:** E3d5c4n already verifies capture of real live audited inventories (20/20). E3d5c4o isolates file publication/error selection with consistent fabricated descriptions; passing it must not be misreported as actual construction state being saved, restored or crash-recovered.

### E3d5c4o — Developer F6 Accepted (2026-11-13)

- [x] Godot 4.6.2 screenshot confirms **ALL 12 E3D5C4O CHECKPOINT FILE QUARANTINE TESTS PASSED** (A–L). Verified immutable two-slot test files, same-site generation checks, digest corruption rejection, explicit stale older fallback, incomplete `.part` rejection and namespaced cleanup.
- [ ] This is an isolated **synthetic** checkpoint file-I/O test; it does not reconstruct world state, durably commit across crashes, or permit release/recovery. Next verify a fresh reader instance never treats an orphaned newer slot, inconsistent parent owner, or interrupted newer `.part` as an unambiguous current history.

### E3d5c4p — Cold-Reader Checkpoint Lineage Quarantine (Staged; F6 Pending)

- [x] Harden **read-only** `BlueprintConstructionCheckpointFileQuarantine.read_for_inspection()`: valid generation 2 is exposed for inspection only if a valid generation 1 exists with the exact same site UUID. Missing/invalid parent yields `unverified_history_for_inspection` with **no record**; valid mismatched IDs yield `owner_conflict_for_inspection` with **no record**, even if both checksums were recomputed successfully.
- [x] If a `.part` exists despite two otherwise valid generations, return `pending_file_conflict_for_inspection` without promoting either record. With only an older valid file and a stranded newer `.part`, label the older observation `stale_fallback_for_inspection`, never a clean current snapshot. Pending-only/no-valid-file preserves the previous `none`/empty-record contract.
- [x] Stage `res://tests/blueprint_checkpoint_lineage_e3d5c4p_test.tscn` with **16 A–P checks**: original E3d5c4o 12-file regression assertions plus four cold-reader lineage checks (new service reads two coherent generations; recomputed-digest foreign-site newer file quarantined; orphaned newer valid file quarantined; interrupted newer `.part` marks older stale). Fixed, namespaced test files are cleaned before exit.
- [ ] **Godot 4.6.2 F6 pending:** expect `ALL 16 E3D5C4P COLD-READER LINEAGE TESTS PASSED` only when developer runs the new scene; rerun E3d5c4o 12/12 afterward if changes to its inspection contract require confirmation.
- [ ] This creates a **fresh in-process test Node**, not a restarted Godot application. SHA-256 remains an unkeyed corruption detector rather than authenticated saved-state proof. No game state, inventory, receiver, site UUID or escrow is restored; no worker/power/claim release authority is granted. Production Main and Factory Testing Sandbox remain unchanged.

**Next persistence prerequisites:** crash/restart tests using a separate process, durable versioned site identity and inventory provenance, atomic multi-entity commit/rollback, lost/duplicated item recovery, and true world save/load. None is implied by a valid quarantined diagnostic history.

### E3d5c4p — Cold-Reader Lineage F6 Accepted (2026-11-12)

- [x] Developer Godot 4.6.2 output confirms **ALL 16 E3D5C4P COLD-READER LINEAGE TESTS PASSED** (A–P).
- [x] Fresh in-process reader validates matching two-generation records, quarantines a newer file with a recomputed checksum but conflicting owner UUID, rejects newer-without-parent history, and marks older data STALE when a newer `.part` was interrupted.
- [x] Earlier E3d5c4o 12-file checks also reran successfully inside E3d5c4p, and fixed test files were cleaned.
- [ ] This does **not** test a fresh Godot OS process, durable gameplay state, recovery after power loss, or rehydration. Next isolated experiment: **two separate F6 scenes with a full Godot editor restart between writer and inspection reader**; records remain descriptive and no data may be imported into gameplay.

### E3d5c4q — Two-Run Godot Process-Boundary Checkpoint Inspection (Staged; F6 Pending)

- [x] Stage **two independent F6 scenes** rather than claim a new in-process Node is an application restart. Phase 1 `res://tests/blueprint_checkpoint_restart_writer_e3d5c4q_test.tscn` publishes two immutable existing E3d5c4o namespaced diagnostic test files (8 A–H checks) and deliberately leaves them in `user://`. It refuses to overwrite any existing target or pending `.part`.
- [x] Phase 2 `res://tests/blueprint_checkpoint_restart_reader_e3d5c4q_test.tscn` (10 A–J checks) must run **after stopping the debugger, fully exiting Godot, and reopening the same project**. It has no writer instance or saved-game restorer; the fresh process validates both stored generations, unchanged bytes, same site UUID, 3 staged + 1 belt + 3 escrowed unit description, later drained inspection state, and permanent `safe_to_release=false` / `can_restore=false`.
- [x] Phase 2 deletes only those two fixed E3d5c4o test JSON files **after** all successful assertions. Phase 1 intentionally never cleans them. Both phases assert Main and the regular sandbox remain opted out. No runtime code change to the quarantine/codec, no world snapshot or material claim integration.
- [ ] **Developer F6 phase 1 pending:** expect `ALL 8 E3D5C4Q PHASE 1 CHECKPOINT WRITER TESTS PASSED`. Do **not** run the E3d5c4o/p cleanup tests between phases, because they use the same namespaced two test slots.
- [ ] **Then full Godot editor restart and phase 2 F6 pending:** expect `ALL 10 E3D5C4Q PHASE 2 RESTART INSPECTION TESTS PASSED`. Do not claim cross-process verification until separate-phase execution is shown.
- [ ] A normal clean restart with preserved `user://` files is **not** a crash/power-loss durability test, complete world save/load, persistent real site UUID, escrow/belt rehydration or recovery authorization. Receivers remain locked, workers/power fail closed and construction time/authorization remain unchanged.

**Procedure:** Check `git status`, `git pull origin main`; run Phase 1 F6 once, STOP the debugging process, EXIT the entire Godot editor, reopen the *same* Industrial Warfare project, then run Phase 2 F6. Phase 1 must refuse pre-existing test files to avoid silently overwriting unresolved experimental data; if files are already there, do not manually erase production/game files. Phase 2 is the only automatic test cleanup.

### Automatic construction drone acceptance — 2026-11-18

Developer explicitly confirmed all 49/49 compatibility suites and 710/710 checks passed in local Godot on 2026-11-18. Every reported suite name and count was compared against the pending checklist and matches exactly. Combined with x8b isolated 15/15, E3d5c5x8 targeted automatic dispatch/lifecycle acceptance is 725/725 (50 suites including isolated). Tested lifecycle implementation eadaf27, test b651f48, scene 477b3fb; compatibility gate documentation 3f2e5aa. No independent assistant runtime execution; targeted acceptance, not a full-project regression or playable integration. Ordinary scenes remain opt-out.

## Completed milestone — E3d5c5x8 playable automatic construction drone sandbox (separate gate)

**Stages A/B accepted 8/8 each (A rerun also 8/8); Stage C automated accepted 13/13 and manual accepted 9/9. Final compatibility accepted 52/52 suites and 741/741 checks; combined **754/754**.** This milestone is closed; see the new checkpoint above for the recommended follow-on. Inspect current main HEAD, the actual existing playable construction controllers/bridges and scenes, and the accepted dispatcher and lifecycle source before choosing interfaces. Prefer a separately named, explicit opt-in playable sandbox scene/adapter over modifying Main or existing accepted ordinary scenes.

Proposed sequencing (subject to actual source inspection):
- Stage A: establish one authoritative same-scope Hub, one finite-charged drone, real completed Storage supplier/dock, discovery and exact supplier/return ledgers, staging registry, escrow, power, queue, scheduler and coordinator. Pin exact service identity; verify startup and default-off/ordinary-scene opt-out. No duplicate legacy drone controller, construction driver or charging loop.
- Stage B: connect existing player blueprint placement, Q+drag selection, High/Normal/Low priority and E/Ctrl+E authorization to the real tracked sites and owned staging. Do not silently authorize or fabricate stock/power/worker readiness. Use the accepted single-item whole-load bill initially (Storage is a suitable fixture if source confirms). Explicitly transfer timer ownership only for eligible experimental sites; preserve existing timer behavior for every other site. One lifecycle tick driver; no double step or leftover delta replay.
- Stage C: automated integration F6 fixture plus manually playable demonstration: multiple planned blueprints, visible drone pickup/delivery and return, High/FIFO order, no preemption, power pause/resume, finite charging/reuse, exact stock conservation, cancellation before pickup/with cargo/after delivery/during work and lost-site protection where supported. Show observable blocked/working/recharging status using existing UI where feasible. Preserve conveyor logistics, placement/snapping, combat and normal scene opt-out. Record actual developer results before compatibility acceptance; rerun the 725-check baseline plus new affected checks as appropriate.
- Keep one drone/one outstanding assignment, full finite charge and whole-scope cleanup gates. Unresolved escrow, unsafe receiver or source failures can quarantine; no silent rescue, unlock, teleport or inventory creation. Multi-drone/multi-trip, general gameplay activation, destruction/persistence and specialized Ammo Silos remain separate future milestones. No code changes during this documentation handoff.

### 2026-11-18 — Playable automatic construction drone sandbox Stage A (staged; local F6 pending)

Stage A composes the accepted x8 services in a new explicit scene `res://scenes/core/playable_automatic_construction_drone_sandbox.tscn`, inheriting the existing factory sandbox; default-off adapter refuses other scene paths. No existing scenes or accepted component scripts modified. The adapter adopts the *exact existing WorldInteraction priority queue* by reparenting it to the sandbox scope without replacing the player's reference; no second queue. One real completed Hub at (2,0,-3), 12-unit prototype nameplate, one real initialized Storage at (-2,0,-3) with 15 counted starter ingots / capacity 20, explicit pickup/return dock, one drone at Hub + 2m with 40 initial energy, 1 energy/m, 4 units/s finite charge and 5-item whole-load capacity. Exact discovery/reservation, site registry, escrow, finite allocator, scheduler (one slot), owned coordinator, Hub charging and x8 lifecycle services; legacy bridge remains disabled, no old fleet or driver, no second charge/timer loop. One frame callback delegates at most once to accepted dispatch.tick with delta capped at 0.1 seconds; invalid delta, disabled gate or foreign direct scope authority block. Instance-only debug readiness disabled, original placement/planning/snap/priority/authorization flags otherwise preserved. Stage A intentionally does NOT enroll any sites, attach staging, transfer timer ownership or enable real construction yet. Existing authorized but untracked sites wait; no transfer/claim/auto-authorization. Scene-only prototype fixture choices, not production balancing; no relay or additional suppliers yet.

**Pending F6:** `res://tests/playable_automatic_construction_drone_stage_a_test.tscn` — expected 8/8 A–H: ordinary/default-off; separate scene flag off; actual scene startup and exact player queue/owned services; Hub power and finite registered full battery; real Storage stock/return forecast; bounded single lifecycle call and invalid delta; actual player plan/authorization without enrollment or timer takeover; disabled/legacy/duplicate authority fail closed with unchanged custody. Final line `ALL 8 PLAYABLE AUTOMATIC CONSTRUCTION DRONE STAGE A TESTS PASSED`. Developer confirmed all 8 checks locally in Godot after implementation commit 010e8f0. No independent assistant runtime execution. Previous 725/725 remains historical; 733/733 cumulative. Stage B staging and explicit timer handoff now pending F6; Stage C playable behavior and compatibility remain separate. Specialized Ammo Silos stay future combat logistics.

### 2026-11-18 — Playable Stage A accepted (8/8); Stage B staged (F6 pending)

Developer explicitly confirmed all 8 Stage A tests passed locally in Godot. Tested main [010e8f0](https://github.com/ChrisGiggleman/industrial-warfare/commit/010e8f0110df414acfdf92a9d49625504d94fc34). Historical accepted x8 baseline 725/725 plus Stage A 8/8 = cumulative 733/733; not a new regression run. No independent assistant runtime execution.

Stage B adds a separately opted-in scene `res://scenes/core/playable_automatic_construction_drone_stage_b.tscn`. Stage A scene remains enrollment-off. Shared adapter connects only Stage B's existing WorldInteraction blueprint_site_authorized signal after original player queue registration. Supports only exact Test Storage definition and whole 3-ingot bill, 7-unit construction demand, empty unique per-site staging/hover receiver and exact owned coordinator; no fabricated readiness/authorization, remote stage transfer or conveyor intake through drone-only receiver. Original planned port/snapping and ordinary conveyor systems remain unchanged. Ownership is independent of site lifetime; only successfully tracked sites transfer site process clock to accepted x8 frame driver. Unsupported sites retain original timers and missing readiness; failed claimed pairs retained disabled, no retry or unlock. Refresh visual progress separately, never call site._process. No duplicate charging or job driver, Main/ordinary sandbox and legacy scenes unchanged. No new power topology or production balance decisions.

**Pending F6:** `res://tests/playable_automatic_construction_drone_stage_b_test.tscn` — expected 8/8 A–H: plans remain unauthorized; selected priority and authorization/FIFO; batch authorization and unsupported site clock preservation; unique empty buffers with belt/remote staging denial; one exact reservation; metered physical collection/delivery; power and single capped construction step; player cancellation refunds original owned buffer. Final line `ALL 8 PLAYABLE AUTOMATIC CONSTRUCTION DRONE STAGE B TESTS PASSED`. Developer confirmed Stage B 8/8 and Stage A rerun 8/8 locally in Godot against 0b8956b. No independent assistant execution. Stage C automated/manual and full compatibility remain separately pending. Preserve specialized Ammo Silos as future combat logistics.

### 2026-11-18 — Playable Stage B accepted (8/8), Stage A rerun (8/8); Stage C staged (later automated accepted 13/13; manual pending)

Developer explicitly confirmed Stage B 8/8 and Stage A compatibility rerun 8/8 in local Godot against main [0b8956b](https://github.com/ChrisGiggleman/industrial-warfare/commit/0b8956b15749b37fa53fc82f37754110df70579f). Historical cumulative accepted 741/741 (725 + 8 + 8; Stage A rerun not double-counted). No independent assistant compile/runtime or post-B full compatibility run.

Stage C adds `res://scenes/core/playable_automatic_construction_drone_stage_c.tscn`, explicit opt-in for existing Stage B site enrollment plus presentation. Uses same original queue, x8 dispatcher and one bounded frame owner. HUD observes actual phase/action, cargo, battery, physical starter stock/reservations, finite Hub nameplate/spare budget, worker count, priority counts, progress/wait reasons and rearm count. Real Hub generator toggle exercises actual allocation and charging; never sets job readiness. Drone and starter stock labels reflect live values. Non-colliding optional guides for default-rotation Storage at (4,0,-3) and (0,0,-3), both inside existing Hub coverage; no new generator, relay, or stock. No ordinary, legacy or Stage A/B scene changes, no accepted core component change, no new clock. Only Storage supported; out-of-coverage authorized sites can receive cargo but wait for power. Q+drag and E/Ctrl+E remain original code.

**Accepted F6 (developer-confirmed 13/13 at 78c8d87):** `res://tests/playable_automatic_construction_drone_stage_c_test.tscn`; 13/13 A–M: read-only status/unplanned protection; Normal before older Low; late High no preemption and power pause/resume; real building completion/escrow commit; meter return and finite charge outage/rearm; equal High FIFO and second completion; pre-pickup cancel; loaded cancel with denied/approved return dock; detach versus freed-site recovery; post-delivery cancel; during-work escrow refund; seven rearms and 15 ingots conserved (3 source + 6 locked staged + 6 committed); ordinary scene opt-out and A/B feedback-off. Final line `ALL 13 PLAYABLE AUTOMATIC CONSTRUCTION DRONE STAGE C TESTS PASSED`. Automated test drives real WorldInteraction placement/authorization/cancellation handlers and same frame callback; no actual mouse/key injection. Local manual F6: stage C playable scene; place two guided plans, select/assign priorities, authorize, observe actual pickup/dropoff, construction, return/recharge and next job; generator off during work then on; optionally cancel another while loaded or working, verify status/stock. Stage A/B reruns needed (shared adapter). Stage C acceptance requires local automated/manual evidence; then rerun historical 50 suites/725 checks plus Stage A/B (52 suites/741 compatibility checks); plus 13 Stage C isolated = 754 checks across 53 suites, if all pass. Do not claim acceptance pre-results. Ammo Silos, wider coverage, multi-item/multi-trip/fleet and production activation remain later gates.

### 2026-11-18 — Stage C automated playable integration accepted (13/13); manual subsequently accepted (9/9)

Developer explicitly confirmed all 13/13 Stage C automated tests passed in local Godot against implementation [78c8d87](https://github.com/ChrisGiggleman/industrial-warfare/commit/78c8d872b04eb525d66416a84ef0b4ad7951f71b). Cumulative accepted automated checks: 754/754 (historical x8 725/725 + Stage A 8/8 + Stage B 8/8 + Stage C 13/13; prior Stage A rerun not double-counted). This is not a fresh combined compatibility run. No independent assistant runtime execution. Stage C manual and final targeted compatibility gates remain open.

**Next: manual F6 in `res://scenes/core/playable_automatic_construction_drone_stage_c.tscn` (not the test scene).** Fresh fixture: 15 ingots, full 40-unit battery, one Hub, one drone and zero assignments. Place default-rotation Test Storage ghost blueprints on guides A (4,0,-3) and B (0,0,-3). Confirm they stay planned; use Q+drag and L/N/H with B High and A Low, then E/Ctrl+E using actual controls. Observe first eligible High job, physical pickup (15 -> 12 stock; cargo 3), delivery (cargo 0), actual work progress, generator off during active work freezes progress, restore generator and confirm same job resumes; first building completes, drone travels to Hub, charge rises finitely to 40 before next assignment, then Low job completes (9 ingots remain, 2 rearms, zero reservations/cargo/active slots). Verify HUD and world labels match physical behavior and do not obstruct controls. Optional separate fresh run: cancel loaded or active site using existing controls; verify physical return of carried items or protected original staging refund, never duplication. No new implementation changes in this acceptance commit. Record manual evidence before closing Stage C; then run 52 compatibility suites/741 checks (prior 50 x8 suites + Stage A/B), alongside accepted Stage C 13/13 for combined 53 suites/754 checks. No normal-scene activation, wider coverage, persistence, multi-drone/multi-item or Ammo Silo work before playable gate acceptance.

### 2026-11-18 — Stage C manual playable verification accepted (9/9); final compatibility subsequently accepted

Developer explicitly confirmed all nine manual gameplay checks passed in local Godot after Stage C automated 13/13 against implementation [78c8d87](https://github.com/ChrisGiggleman/industrial-warfare/commit/78c8d872b04eb525d66416a84ef0b4ad7951f71b) and documentation checkpoint bbad4d3: initial inspection, blueprint placement, priority selection, automatic dispatch, physical delivery, power interruption/restoration, completed building and finite charging, automatic next assignment. No independent assistant manual or runtime execution; no screenshot-based visual assessment. Optional additional manual cancellation run not claimed. Manual checks are not added to automated counts.

**Final targeted gate:** 52 suites / 741 checks (exact 49 x8c suites / 710 + x8b 15 + Stage A 8 + Stage B 8). All 52 scene paths verified on main and counts checked against the accepted manifest. Subsequent developer report confirmed 52/52 and 741/741; combined with already accepted Stage C 13/13, 53 suites / 754 checks accepted. See `docs/PLAYABLE_DRONE_FINAL_REGRESSION.md` and `tools/playable_drone_final_regression.csv` for the full accepted checklist. Optional PowerShell launcher `tools/run_playable_drone_final_regression.ps1` runs independent Godot headless processes and captures per-scene logs; it is unexecuted by assistant, treats uncertain output/errors as REVIEW and does not replace developer F6 acceptance. No game or test code changed. Keep all live gameplay and future combat/logistics extensions deferred until this targeted gate closes.

### 2026-11-18 — Playable automatic construction drone sandbox FULLY ACCEPTED

Developer explicitly reported all 52/52 final compatibility suites and 741/741 checks passed locally in Godot; every supplied suite name and count was compared with `tools/playable_drone_final_regression.csv` at [fee58a9](https://github.com/ChrisGiggleman/industrial-warfare/commit/fee58a9b7b9baf7d55b099bf54585234af7906a7), exact ordered match, 52 unique entries, no missing/extra/mismatched counts. Combined with previously developer-confirmed Stage C isolated 13/13 at [78c8d87](https://github.com/ChrisGiggleman/industrial-warfare/commit/78c8d872b04eb525d66416a84ef0b4ad7951f71b), **53/53 targeted automated suites and 754/754 checks accepted**. Stage C manual gameplay 9/9 accepted separately. This is targeted milestone acceptance, not a full-project regression. See `docs/PLAYABLE_DRONE_FINAL_REGRESSION.md` for all 52 accepted results. No independent assistant execution, no claim that the optional PowerShell runner was used or validated. No screenshot-based visual assessment or optional extra manual cancellation run claimed.

Accepted playable scene: `res://scenes/core/playable_automatic_construction_drone_stage_c.tscn`. One Hub with finite power, one drone with finite battery, one completed docked Starter Storage, real player authorization and priority queue, exact owned staging/escrow, one active assignment and single bounded construction/movement/charging driver. Manual checks establish planning, priority and explicit authorization, physical collection/delivery, actual power pause/resume, building completion, return/recharge and automatic next assignment; automated checks cover non-preemption, equal-priority FIFO, cancellation before pickup/loaded/after delivery/during work, detachment versus freed original, protected canceled-site staging and exact conservation. Main/ordinary sandbox/legacy scenes remain opted out; only Test Storage with its 3-ingot whole-load bill is enrolled. Accepted fixture choices are not production balance. No gameplay, test, or runner code changed in this acceptance commit.

**Recommended next gated milestone (design first, not implemented or authorized by this closeout):** expand automatic construction eligibility beyond Test Storage. Inspect actual BuildingDefinition bills, completed scene/runtime initialization, existing dispatch candidate/receiver/escrow/worker constraints, power coverage, and planned conveyor activation before choosing the first additional building. Prefer explicit opt-in tests for a supported whole single-item bill first where available; if all candidates require multi-item/multi-trip, design an exact staged-delivery and ownership contract before making any change. Preserve the full 754-check accepted baseline and 9 manual checks, original Q+drag, L/N/H FIFO and explicit E/Ctrl+E, no auto-authorization/preemption, real transport, exact reservations, finite power/charge, and conservative recovery on uncertainty. Never change actual resource bills to make tests pass. Keep wider power coverage, canceled staged-resource recovery, multi-drone concurrency and per-assignment cleanup, general gameplay activation, destruction/save/load integration and specialized Ammo Silos separate until explicitly planned and gated. Start a new development chat with the current main HEAD and these documents as source of truth. No next-milestone implementation in this closeout.


### 2026-11-18 — E3d5c6a Stage A isolated accepted (8/8); compatibility pending

Developer explicitly confirmed all eight isolated test groups passed in local Godot 4.6.2 against implementation [db08153](https://github.com/ChrisGiggleman/industrial-warfare/commit/db0815322930252b5388921dd159732a527cd5ae). Historical 53 suites / 754 checks plus 1 new suite / 8 checks = cumulative 54 suites / 762 checks. No independent assistant runtime execution and no fresh 762-check regression claim. Previous manual 9/9 remains historical and separate.

Next targeted compatibility gate: run each scene separately with F6:
- `res://tests/playable_automatic_construction_drone_stage_a_test.tscn` — 8 checks.
- `res://tests/playable_automatic_construction_drone_stage_b_test.tscn` — 8 checks.
- `res://tests/playable_automatic_construction_drone_stage_c_test.tscn` — 13 checks.

Expected 3 suites / 29 checks, reruns only (do not double-count). After developer confirmation, proceed to E3d5c6a Stage B: real five-ingot Press delivery, exact escrow, finite coverage/power and battery, 18-second construction, actual completed scene/runtime and empty production inventories, return/recharge, cancellation/recovery. Mixed queues and manual playable gate remain later. Direct Build Authorization remains separately gated: placement click authorizes a Normal-priority job, Blueprint mode still requires E/Ctrl+E, same lifecycle, no free build. Build mode remains legacy in this commit; Main and ordinary scenes unchanged. Documentation only.


### 2026-11-18 — E3d5c6a Stage A fully accepted (37/37); Stage B test staged

Developer explicitly confirmed all 3/3 targeted Stage A/B/C compatibility suites and 29/29 checks passed in local Godot, in addition to 8/8 isolated expansion. Stage A gate 4 suites/37 checks. Cumulative unique 54 suites/762 checks; reruns not double-counted. Historical manual 9/9 remains separate.

Stage B adds only an isolated end-to-end test, reusing existing expansion scene and all production/runtime code unchanged. F6 `res://tests/playable_construction_building_expansion_e3d5c6a_stage_b_test.tscn`, expected 12 groups A–L. Five-ingot reservation, physical pickup/delivery, exact escrow, finite power, capped 18-second job and actual Press activation, empty production inventories, separate counted one-ingot fixture loaded onto a real connected conveyor (not a full upstream source route), timed 1-to-4 ammunition production, finite recharge and four cancellation phases. Final 15 construction ingots accounted for: 5 consumed by completed Press, 5 locked in delivered-cancelled buffer, 5 refunded to working-cancelled buffer, zero stock/cargo. Separate one-ingot production fixture accounted independently. No new local execution or acceptance yet. Expected banner `ALL 12 PLAYABLE CONSTRUCTION BUILDING EXPANSION E3D5C6A STAGE B TESTS PASSED`. If passed, record then proceed to targeted compatibility and Stage C mixed queue. No Main/ordinary activation, direct Build authorization still separately planned; no automatic conveyor construction or staged-cargo unlocking.


### 2026-11-18 — E3d5c6a Stage B isolated accepted (12/12); targeted compatibility pending

Developer explicitly confirmed all 12 Stage B test groups passed locally in Godot 4.6.2 against [1f94c50](https://github.com/ChrisGiggleman/industrial-warfare/commit/1f94c503c1c20251189abb06a6363f8d3958cf9c). The real Press construction, finite power/battery, independent manufacturing inventories, connected conveyor receiving one separately counted production ingot and four ammo output, five assignments, and four cancellation phases are accepted by developer report. All 15 construction ingots accounted for. Cumulative unique 55 suites / 774 checks; historical manual 9/9 separate. No independent assistant execution or new full regression claimed. Stage B added tests only; no gameplay code changed.

Targeted compatibility gate: 16 existing suites / 198 checks, each F6 under res://tests/. Counts from accepted final regression manifest plus accepted Stage C (13) and expansion Stage A (8). Reruns only, no double-count.

| Scene | Expected checks |
|---|---:|
| `playable_construction_building_expansion_e3d5c6a_test.tscn` | 8 |
| `playable_automatic_construction_drone_stage_c_test.tscn` | 13 |
| `item_port_transfer_test.tscn` | 7 |
| `manufacturing_transaction_test.tscn` | 9 |
| `recipe_output_capacity_test.tscn` | 11 |
| `conveyor_automatic_unloading_test.tscn` | 9 |
| `blueprint_construction_material_escrow_e3d5c2a_test.tscn` | 16 |
| `drone_physical_pickup_e3d5c5x5a_test.tscn` | 12 |
| `drone_physical_delivery_e3d5c5x5b_test.tscn` | 13 |
| `drone_delivered_worker_e3d5c5x5c_test.tscn` | 16 |
| `finite_construction_power_e3d5c3b2_test.tscn` | 18 |
| `drone_finite_hub_charging_e3d5c5x7a_test.tscn` | 13 |
| `drone_pre_pickup_cancellation_e3d5c5x7c1_test.tscn` | 12 |
| `drone_cancelled_cargo_recovery_e3d5c5x6_test.tscn` | 13 |
| `drone_post_delivery_cancellation_e3d5c5x7c2_test.tscn` | 13 |
| `drone_automatic_lifecycle_e3d5c5x8b_test.tscn` | 15 |
| Total | 198 |

After confirmation, record Stage B full acceptance (12 + 198 = 210 milestone checks), then Stage C mixed Storage/Press queue and manual playable expansion checks. Direct Build Authorization remains separate after expansion; regular Build mode is still legacy. No Main/ordinary activation, automatic conveyor construction, multi-drone, persistence, or staged-cargo unlock.


### 2026-11-18 — E3d5c6a Stage B fully accepted (210/210); Stage C mixed queues staged

Developer explicitly confirmed the 16/16 targeted compatibility suites and 198/198 checks locally, naming every suite and count; exact match with prior documented gate, plus 12/12 isolated physical Press checks. Stage B milestone 17 suites / 210 checks. Cumulative unique 55 suites / 774 checks (reruns not double-counted); historical manual 9/9 remains separate. No assistant runtime execution.

Stage C adds test only, no gameplay changes. F6 `res://tests/playable_construction_building_expansion_e3d5c6a_stage_c_test.tscn` — 11 expected groups A–K. Actual selected authorization path with mixed canonical definitions, Normal/High/Low queue metadata (High FIFO over older Low), distinct exact buffers, physical Press five-ingot delivery, pause/resume and active job ownership, real Press then High Storage then Low Storage, 15 initial stock minus 5+3+3 = 4, same drone recharged after each. Later High Press with cost 5 and High Storage cost 3 enter during Low active work (no preemption); after Low completion stock 4, dispatcher skips unaffordable Press and reserves affordable Storage. Cancel before pickup, rearm and leave 4 stock with Press queued. No partial delivery or fabricated input. Final expected banner `ALL 11 PLAYABLE CONSTRUCTION BUILDING EXPANSION E3D5C6A STAGE C TESTS PASSED`. Local testing pending. After success, record isolated result, run final combined automated compatibility and manual playable expansion; Direct Build Authorization remains separately gated after expansion. No Main/ordinary scene changes, automatic conveyor construction, fleet concurrency, persistence or staged cargo unlocking.


### 2026-11-18 — E3d5c6a Stage C isolated accepted (11/11); final gates pending

Developer explicitly confirmed all 11 mixed-building test groups passed locally in Godot against [d604d37](https://github.com/ChrisGiggleman/industrial-warfare/commit/d604d3710bb20572425aa65ab22a0174f7bb0d70). Three completed mixed buildings in intended order, 15 -> 4 construction stock, same drone, nonpreemption, unaffordable Press skipped for affordable Storage, cancellation before pickup and conservation. Cumulative unique 56 suites / 785 checks, no fresh combined run claimed yet. Stage A/B fully accepted. New [BUILDING_EXPANSION_FINAL_REGRESSION.md](BUILDING_EXPANSION_FINAL_REGRESSION.md) records 56-suite/785-check complete combined rerun manifest, optional copied local runner and 9 manual checks in existing expansion playable scene. Original runner/manifest unchanged. No gameplay or test code changed. New runner not executed by assistant. Final combined and new manual gates pending; after both pass, Direct Build Authorization next. Build mode remains legacy for current gate, use Blueprint mode. No Main/ordinary activation.


### 2026-11-18 — E3d5c6a final manual playable expansion accepted (9/9); final combined regression pending

Developer explicitly confirmed all nine manual playable expansion checks passed locally in Godot against the expansion sandbox and checklist checkpoint [e2da66b](https://github.com/ChrisGiggleman/industrial-warfare/commit/e2da66b4378ac371eccb55721083b9391599c904): initial HUD, unauthorized mixed plans, batch authorization and physical Press dispatch, generator pause/resume, actual Press completion and recharge, High/Low Storage completion and four remaining ingots, unaffordable Press waiting, loaded cancellation physical return, and during-work cancellation with protected staged materials. Aggregate developer confirmation, no independent assistant runtime/manual execution or screenshot review. Exact retained staging contents were verified by earlier accepted automated Stage B, not directly enumerated by HUD. New manual 9/9 is separate from historic Storage manual 9/9 and automated counts. Cumulative accepted 56 suites / 785 unique checks; fresh final combined 56/785 rerun is still pending. Use [BUILDING_EXPANSION_FINAL_REGRESSION.md](BUILDING_EXPANSION_FINAL_REGRESSION.md) and `tools/building_expansion_final_regression.csv`. Do not claim full expansion closeout or begin Direct Build Authorization until developer confirms final automated results. No gameplay/test/runner changes; Main and ordinary scenes remain untouched. Build mode remains legacy.


### 2026-11-18 — E3d5c6a automatic construction building expansion FULLY ACCEPTED

Developer explicitly confirmed the final combined local Godot regression: **56/56 suites, 785/785 checks passed**, after manual expansion 9/9 previously accepted at [fdb059b](https://github.com/ChrisGiggleman/industrial-warfare/commit/fdb059b83cf0bced24b02cc86541813425eb2040). The committed `tools/building_expansion_final_regression.csv` was independently checked for 56 unique entries totaling 785; developer supplied aggregate pass confirmation, not individual output logs in this turn. No independent assistant runtime execution or runner-use claim. The fresh accepted targeted combined regression supersedes the prior cumulative-only baseline. Historical 53 suites/754 checks plus expansion A/B/C 8/12/11 = 56/785; do not add targeted reruns or manual checks to automated totals. Manual expansion 9/9 and original Storage manual 9/9 are separately accepted. Not a full-project regression.

Accepted experimental capability: canonical Test Storage (3 ingots / 10 seconds) and Prototype Ammunition Press (5 ingots / 18 seconds), exact per-site staging, one shared priority/FIFO queue, explicit E/Ctrl+E authorization, physical pickup/delivery and exact escrow, exclusive worker, finite power/energy/recharge, actual completed building and operational manufacturing, mixed queues, nonpreemption, insufficient-stock skip, physical loaded cancellation recovery and locked staged/escrow refunds. One separately counted conveyor-fed production ingredient yielded four ammunition; no claim of full upstream route. Main and ordinary scenes unchanged; existing Build mode still legacy. No gameplay, test or runner code changes in closeout. Keep manifest as accepted baseline.

Next proposed milestone **E3d5c6b — Direct Build Authorization**, staged separately; no implementation yet. Read [DIRECT_BUILD_AUTHORIZATION.md](DIRECT_BUILD_AUTHORIZATION.md) before modifying code. New chat should verify main HEAD and actual source before deciding implementation. Direct click authorizes Normal-priority construction through existing lifecycle; Blueprint mode retains E/Ctrl+E. No silent legacy fallback for unsupported definitions in new opt-in scope. Automatic belts/corners, splitter/merger, pole, multi-item/trip, fleet, persistence, destruction expansion, specialized Ammo Silos and staged-material unlocking remain separately gated.


### 2026-11-18 — E3d5c6b Direct Build Authorization Stage A staged; local F6 pending

Preserved accepted starting checkpoint [217ef366](https://github.com/ChrisGiggleman/industrial-warfare/commit/217ef366cc65b57ab00e0dc36d558231f1790b7c): **56/56 targeted suites / 785/785 checks**, expansion manual 9/9 separate. Stage A adds one exact-scope scene `res://scenes/core/playable_direct_build_authorization_e3d5c6b.tscn` with default-off adapter switch. WorldInteraction intercepts clicks before legacy placement even when the new adapter fails or is disabled; supported canonical Storage and Press only. Unsupported Blueprint placement also refused in this new scene, route tools/connected plan registration disabled here only; no changes to Main, prior scene files, accepted tests or regression manifest. A click refreshes the existing ground/ghost validation, rejects stale/blocked/port-linked placement, then creates an ordinary reserved-footprint site and invokes the original authorization handler (Normal job). The Blueprint click remains PLANNED; Q/L/N/H does not authorize; E and Ctrl+E use the same handler. The exact original queue and adapter services are reused; successful synchronous enrollment owns staging and transfers site timer to the existing lifecycle. A failed synchronous enrollment cancels the original job, preserving any quarantined claims; no legacy fallback, debug readiness, new driver or inventory transfer. The unsupported/unavailable ghost is red in the new scope. No changes to canonical bills (3/5 ingots, 10/18 seconds).
 
**Pending isolated F6:** `res://tests/playable_direct_build_authorization_e3d5c6b_test.tscn` — expected **11/11 A–K**. Actual WorldInteraction placement handler with narrow orthographic camera fixture aimed at known grid coordinates (not OS cursor injection); verified service composition and original queue; default-off and accepted-scene opt-out even if new switch is set; disabled exact scene cannot fall back; immutable canonical allowlist; unsupported, off-ground stale and occupied clicks refuse; direct Storage Normal once and duplicate rejection; Press Normal FIFO, exact bills and distinct empty staging; explicit selected and batch Blueprint authorization; forced enrollment listener failure cancels original job and prunes queue; post-start disabled admission blocks; shared dispatcher reserves exactly 3 ingots without pickup, escrow or time advancement. Expected banner: `ALL 11 PLAYABLE DIRECT BUILD AUTHORIZATION E3D5C6B STAGE A TESTS PASSED`. Implementation/fixture staged at [f6f2bc9](https://github.com/ChrisGiggleman/industrial-warfare/commit/f6f2bc9ca14e4eab1d5f5298db507b941b6566dc). No independent Godot execution or parse verification; camera/physics behavior is pending local F6. Report red errors and all PASS groups; acceptance stays pending until developer confirms. After isolated acceptance, document targeted compatibility gate before Stage B (full physical Direct lifecycle); Stage C manual and final combined 56 baseline + unique added suites. No added counts yet. No automatic belts/corners, splitter/merger, new pole integration, multi-load/fleet, persistence, destruction expansion or staged lock release.



### 2026-11-18 — E3d5c6b Stage A isolated accepted (11/11); targeted compatibility pending

Developer explicitly confirmed all 11/11 isolated Direct Build Authorization groups A–K passed locally in Godot against the staged checkpoint [673f249](https://github.com/ChrisGiggleman/industrial-warfare/commit/673f24952834cdeb676690b6ac2bed41b993b1ff). Aggregate developer confirmation, not independent assistant execution or screenshot review. Accepted: exact scene gating/default-off, original queue and canonical Storage/Press, actual refreshed placement path including unsupported/off-ground/blocked/duplicate rejection, Normal FIFO, distinct empty owned staging and original bill/time, explicit selected and batch Blueprint authorization, cancellation on forced synchronous enrollment failure, disabled admission and exact reservation without stock/time bypass. The prior final combined 56 suites / 785 checks remain accepted; cumulative unique milestone baseline is **57 suites / 796 checks** (not a fresh combined rerun). Manual expansion 9/9 remains separate.

Next gate: F6 the **28 targeted compatibility suites / 374 checks** listed in [DIRECT_BUILD_AUTHORIZATION.md](DIRECT_BUILD_AUTHORIZATION.md). They include 10 historical placement/authorization suites (125 checks, outside the 56-suite baseline) and 18 baseline overlap suites (249 checks). These are reruns, not new milestone tests; do not add 374 to the 796 unique milestone checks. No compatibility execution or result claimed yet. No gameplay, tests, accepted scene, or existing regression manifest changed. After developer confirms compatibility, record Stage A full acceptance and proceed to Stage B real physical Direct Build lifecycle; retain full 56-suite baseline for final combined regression. Stage C manual gameplay remains pending. Main/ordinary scenes and separately gated systems remain unchanged.


### 2026-11-18 — E3d5c6b Stage A fully accepted (385/385); Stage B physical Direct Build lifecycle staged

Developer explicitly confirmed all **28/28 targeted compatibility suites and 374/374 checks** passed locally in Godot, naming every suite and count. Exact ordered match against the committed Stage A compatibility tables at [c93f2f81](https://github.com/ChrisGiggleman/industrial-warfare/commit/c93f2f81249a4fde8babad97d23c7c273a2c2873); 28 unique entries, no missing/extra/mismatched counts. Includes 10 historical supplemental suites / 125 checks and 18 existing expansion baseline suites / 249 checks. Together with previously accepted 11/11 isolated checks, Stage A full gate evidence is **29 suites / 385 checks**. Cumulative unique milestone baseline remains **57 suites / 796 checks** (56/785 + new isolated 11); historical supplemental checks are separate, reruns not additive; manual expansion 9/9 separate. No fresh full combined regression, runtime execution by assistant, or screenshot review claimed.

Stage B adds a new isolated test only, using the existing exact-scope Direct Build scene and the Stage A accepted camera/ground-ray click entry point. No gameplay, node scene, existing test, runner or manifest changes. Explicit test tick calls replace the adapter frame callback; no duplicate driver, fabricated readiness, transfer shortcut, or direct job authorization. First fresh instance: 15 counted ingots, Direct Press and Direct Storage queued Normal FIFO, High Blueprint remains planned until batch authorization during active Press work; one physical drone picks up 5, then 3, then 3; original source/hover delivery, escrow, finite power pause/resume, exclusive worker and bounded clock, exact canonical 18/10-second completion, real Press with empty production inventories/ports and real Storage, same drone returns and metered recharge, High Blueprint before waiting Normal Storage without preemption. Direct Press at WAIT_POS remains queued with four ingots, no partial loads or work. Second fresh instance: original 15 counted stock, four Direct Press cancellations before pickup, while loaded with return dock disabled/re-enabled, after delivery, and during work. No in-scenario restock or claim unlock; first two leave 15 stock, last two leave 5 each in distinct protected original buffers and 5 in starter Storage; four rearms, no completed cancelled building. New fixture is not physical mouse/manual input and does not prove new production conveyor construction.

**Pending F6:** `res://tests/playable_direct_build_authorization_e3d5c6b_stage_b_test.tscn` — expected **14/14 A–N**. Test implementation [3c4a8b6](https://github.com/ChrisGiggleman/industrial-warfare/commit/3c4a8b66938243b69400f31bf9c2fe16fa16123c). Expected banner: `ALL 14 PLAYABLE DIRECT BUILD AUTHORIZATION E3D5C6B STAGE B TESTS PASSED`. No assistant runtime or parse execution; local Godot verification pending. After isolated pass, record acceptance and stage targeted compatibility gate for physical lifecycle, then Stage C manual workflow and final regression (preserve 56/785 and unique added milestone tests; supplemental historical suite evidence separate unless deliberately included in expanded manifest). No Main or ordinary-scene activation, automatic conveyor construction, splitter/merger construction, new pole, multi-item/trip, multiple drones, persistence, expanded destruction or staged-material unlocking.


### 2026-11-20 — E3d5c6b Stage B local F6 failed at WAIT_POS; test-only fixture correction staged

Developer supplied a Godot 4.6.2 screenshot from F6 `res://tests/playable_direct_build_authorization_e3d5c6b_stage_b_test.tscn`: debugger shows `Assertion failed: Placement failed at (2.5, 0, -0.5)` in `_place`, at the fourth insufficient-stock Direct Ammunition Press placement, with subsequent error cascade. This is **not** Stage B acceptance or evidence of previous PASS groups (Output banners not supplied). No other cause verified by screenshot. Inspection of source: completed Normal Direct Storage at (4, 0, -1), footprint 1x3, and attempted Press at (2.5, 0, -0.5), footprint 2x2, touch at x=3.5. The Direct Build path refreshes a full-size physics collision preview before the inset blueprint footprint preflight; exact edge contact can legitimately refuse placement. Diagnostic inference: fixture position likely conflicts with physical placement validation, not a reason to weaken normal collision handling or claim a drone-lifecycle failure.

**Narrow test-only fix:** Move `WAIT_POS` to `(-5, 0, 0)`, an open position previously used for Storage by accepted expansion Stage C; it is away from the three completed buildings. Assert actual Hub coverage to keep insufficient materials as the relevant wait condition. Make `_place` report a clear error and return null if no site was created, and safely stop the fixture at the eight call sites rather than cascading through null references. The test still invokes `WorldInteraction._try_place_object` with a fresh camera ray, uses canonical bills, exact queue/services, no inventory injection, no material bypass, original finite power/worker, same scene and lifecycle. No gameplay, other tests, scene, manifest or accepted code changes. Correction commit [ce429537](https://github.com/ChrisGiggleman/industrial-warfare/commit/ce429537992a2ae5064d5ae94ef4c25b7dfe918b).

**Local rerun pending:** Pull updated main and F6 the same Stage B test scene, expected 14 groups A–N and `ALL 14 PLAYABLE DIRECT BUILD AUTHORIZATION E3D5C6B STAGE B TESTS PASSED`. No Godot runtime/parse execution by assistant; if failures recur capture first actual error and Output PASS lines, stop and fix before compatibility. Stage A remains fully accepted (11 isolated + 374 targeted compatibility reruns, 29 suites/385 gate evidence); unique milestone baseline remains 57 suites/796 checks. Stage B adds no accepted checks yet. No Stage B compatibility/manual/final regression claims.


### 2026-11-20 — E3d5c6b Stage B isolated physical lifecycle ACCEPTED (14/14); targeted compatibility pending

Developer explicitly reports **14/14 Stage B isolated checks A–N passed in local Godot 4.6.2**, after the test-only fourth-Press position correction at [11f2595](https://github.com/ChrisGiggleman/industrial-warfare/commit/11f2595c5be139faedc6208ddb443e359843bd40). The prior screenshot established a placement assertion at former WAIT_POS, not a gameplay failure; the new successful F6 result supersedes that pending state. The test uses the real Direct placement click handler and accepted lifecycle services: Direct Press and Storage Normal FIFO; High explicitly authorized Blueprint inserted without preemption; physical five-/three-ingot pickup/delivery, exact per-site custody/escrow, finite power and battery, one worker/one authoritative clock, real 18-second Press and 10-second Storage completions and operational building activation; same drone return/recharge; 15 -> 4 ingot conservation and unaffordable waiting Press. Fresh separate fixture checks cancellation before pickup, loaded with temporarily unavailable return dock, after delivery, and during work: exact reservation release, physical return, protected original staging, escrow refund and four rearms; zero canceled completed buildings and no fabricated stock. This is developer aggregate confirmation, **not assistant-executed Godot testing**, and no new screenshot/output logs were provided for this successful run.

**Accepted unique automated baseline now 58 suites / 810 checks**: E3d5c6a accepted 56/785 + Direct Build Stage A isolated 11 + Stage B isolated 14. Stage A compatibility 28/374 remains separately accepted (reruns, 125 historical supplemental checks outside the 56-suite baseline). Prior manual expansion 9/9 accepted separately. No fresh combined 58-suite regression claimed. Stage B is **isolated accepted**, not fully closed.

**Next Stage B targeted compatibility gate: 29/29 suites, 395/395 checks pending local F6**, selected exclusively from the accepted 56-suite expansion manifest; see [DIRECT_BUILD_AUTHORIZATION.md](DIRECT_BUILD_AUTHORIZATION.md), section “Stage B targeted compatibility gate”. Covers material flow, production, owned staging/escrow, dispatch, charging, cancellation, worker/finite power and prior playable scenes. Reruns **do not add** to 810 cumulative unique checks. Do not claim 395 passed until developer reports. After confirmation, record full Stage B acceptance, then stage Stage C real physical mouse/keyboard manual verification and final targeted combined regression. No gameplay, ordinary/Main scenes, other tests, existing regression runner or manifest changed in this documentation-only acceptance commit. Automatic conveyor, splitter/merger, new pole construction, multi-item/trip, multi-drone, persistence, destruction expansion and locked-staging unlock remain separately gated.


### 2026-11-20 — E3d5c6b Stage B FULLY ACCEPTED; Stage C manual verification staged (10 pending)

Developer explicitly confirmed **29/29 targeted Stage B compatibility suites and 395/395 checks passed in local Godot** and provided per-suite counts, each matching `tools/building_expansion_final_regression.csv` and the committed Stage B gate (29 unique names, 395 total). These are reruns of accepted expansion suites, not additive. Combined with developer-confirmed **14/14 isolated Stage B physical Direct Build checks**, full Stage B acceptance gate evidence is **30 suite executions / 409 checks** (14 isolated new + 395 overlap reruns), without inventing a fresh full combined regression. Stage A previously fully accepted (11/11 isolated + 28/28, 374/374 compatibility reruns). **Unique milestone baseline remains 58 suites / 810 checks**: 56/785 original expansion, 11 new Stage A, 14 new Stage B. Prior manual expansion 9/9 remains separately accepted. All confirmations are developer-reported local Godot results, not assistant runtime executions.

**Stage C next — manual playable verification:** see [DIRECT_BUILD_STAGE_C_MANUAL.md](DIRECT_BUILD_STAGE_C_MANUAL.md). Run only `res://scenes/core/playable_direct_build_authorization_e3d5c6b.tscn` with **F6**, three independent fresh-play sessions, **10 proposed manual checks A1–A6, B1–B3, C1**. Session A covers Direct Build mode click auto-N Storage/Press, unsupported/duplicate refusal, physical drone transport, generator power pause/resume, actual operational buildings, 15→7 material conservation and recharge. Session B covers Blueprint P planning, Q+drag H priority with no auto-authorization, E selected/single and Ctrl+E batch, mixed priority shared queue, physical completion and 15→4 conservation. Session C verifies a physical loaded cancellation by hovering site and pressing X after collecting five ingots, return storage restores 15 and no Press activates. Manual checks **not run or accepted yet**; no automatic/manual counts added. These sessions use the existing opt-in scene without changing gameplay scripts or prior scenes. **After developer-confirmed Stage C 10/10**, stage fresh final combined regression **58 unique suites / 810 checks** with actual F6 evidence; not yet run. Keep separately gated features untouched: automatic conveyor routing/builds, splitter/merger, poles, multi-trip/fleet, persistence and destruction expansion. No milestone closeout yet.



### 2026-11-20 — Stage C generator-OFF pause verified; cancelled delivered Storage material recovery gap reproduced

Developer supplied two local playable screenshots and reports: `power off work but if you cancel the building the ingots do not get returned`. During powered-site third Test Storage construction, the live HUD shows **job progress 10% / PAUSED 1**, **Hub output 0 / Spare 0**, **Worker slots 0/1**, drone **AT SITE / Cargo 0**, Starter Storage **4 ingots**. Generator button says **Turn generator ON (test)**. After pressing X, Output shows **BLUEPRINT CANCELLED**; queue and pause count drop to 0, drone returns empty and is **DOCKED / DOCK WAIT** with **Battery 28.4/40**, no return reservation, **Rearms 2** unchanged, still **4** ingots and generator still OFF. Thus **power OFF pausing is observed and the cancellation/refund-to-Starter-Storage gap is confirmed in gameplay**. Power-ON resume of this particular job has NOT been demonstrated; generator OFF means charging is unavailable and explains DOCK WAIT, but would not automatically recover the empty drone's former delivery.

Source-backed distinction: if the third Storage had actually completed, its 3-ingot bill would be consumed; here the job was cancelled while 10% complete. The accepted escrow/cancellation code returns the uncommitted bill to the **pinned protected original site staging buffer**, not Starter Storage. The screenshot does not display or independently prove the staged buffer amount; staged custody is supported by original source behavior and accepted automated cancellation checks. Existing physical return logic only handles material still aboard the drone. Returning physically delivered and then cancelled materials is a **deliberately unimplemented gameplay capability** and needs strict provenance, token-bound pickup, destination capacity, finite flight/charge and conservative ownership. No claim that stock was irretrievably destroyed.

New proposed design [CANCELLED_SITE_PHYSICAL_RECOVERY.md](CANCELLED_SITE_PHYSICAL_RECOVERY.md) labels this next separate **E3d5c6c** gate (design only): A terminal provenance/escrow audit, B physical single-load pickup and return, C opt-in playable automatic recovery, D compatibility/closeout. No gameplay/test code changed, no implementation/test result claimed. Do not alter Main/ordinary scenes, remove protected registry locks, teleport refund or weaken power coverage. E3d5c6b Stage C original manual 10-check gate still open; its *loaded-cargo* C1 recovery remains distinct from the new *post-delivery* gap. Unique automated accepted **58/810**, Stage A/B accepted, final fresh 58/810 not run.

- [ ] **E3d5c6c** (proposed, no code): cancelled post-delivery site staging physical pickup/return. [Design](CANCELLED_SITE_PHYSICAL_RECOVERY.md).


### 2026-11-20 — E3d5c6c Stage A READ-ONLY CANCELLED CUSTODY AUDIT STAGED (13 isolated checks pending)

Implemented one **default-OFF**, read-only `PrototypeCancelledSiteCustodyAudit` component for the **exact** opt-in Direct Build scene when explicitly added by an isolated test. The existing playable scene **does not instantiate it**, and all prior scenes / Main, adapters, escrow, drone lifecycle, tests and manifests remain unchanged. The component has no `_process`, cargo pickup, inventory debit, escrow transaction, power/worker/job authorization, receiver unlock, or resource refund. `configure()` verifies original same-scope owned Registry and Escrow services. `capture_site()` is called before cancellation/freed-site deletion and validates an original QUEUED/CONSTRUCTING/PAUSED job, canonical Storage 3-ingot or Press 5-ingot material bill, original registry locked pair, exact staging/port/buffer, site identity and hover coordinate; rejects foreign, reused or duplicate tickets. A job-cancelled signal freezes terminal status and the original escrow record ID where present; `observe()` remains read-only and after terminal escrow refund reports `ready_read_only` with exact quantity, `empty_no_pickup`, or conservatively `quarantined`/`escrow_unsettled`. Completed jobs explicitly return `complete_not_recoverable`. Source inventory/port objects are never handed to callers by the observation API; original pinned lock survives site free. Disabling the opt-in fails closed.

New F6 scene: **`res://tests/cancelled_site_custody_e3d5c6c_stage_a_test.tscn`**, expected **13/13 checks A–M**, final banner `ALL 13 CANCELLED SITE CUSTODY E3D5C6C STAGE A TESTS PASSED`. The script uses the accepted real Direct WorldInteraction click/camera ground ray and the original one-drone physical automatic adapter. Checks: A strict gate and defaults; B distinct original claims and impostor pairs refused; C duplicate tickets no authorization/debit; D physical 3-unit pickup/delivery; E delivered cancellation 3 protected; F freed-site retained provenance; G moved receiver quarantine; H independent 5-unit Press; I escrow refund on during-work cancellation; J exact **7 source + 3 locked Storage + 5 locked Press = 15** and two rearmed trips; K pre-pickup cancellation zero recoverable stock; L toggled OFF fails closed; M completed Storage consumes 3 and cannot be recovered. No new test results are **claimed**; compile and local F6 runtime verification are **pending**. After 13/13 developer verification, perform a small targeted compatibility rerun of existing registry/escrow/delivered-cancel/Direct Build suites. Reruns are not cumulative unique tests.

E3d5c6b Stage C manual 10/10 remains **pending**; two completed buildings 15→7 and generator OFF pause at 10% observed, cancellation after delivery left stock 4 until future recovery. This Stage A is **only provenance audit** and does **not return three ingots to Storage yet**. Stage B physical pickup/transport, capacity reservations and finite charge remains for subsequent separate acceptance; do not claim ability to recover materials. The prior unique accepted baseline remains **58 suites / 810 checks**, and no combined 58/810 rerun is claimed.


### 2026-11-20 — E3d5c6c Stage A isolated custody audit ACCEPTED 13/13; compatibility 15/218 pending

Developer explicitly confirmed **all 13/13 isolated Stage A custody test checks passed locally in Godot** after the isolated hover-Y assertion correction at commit [0ef6947d](https://github.com/ChrisGiggleman/industrial-warfare/commit/0ef6947d1b215da05a606b78ae2725d8f089c03f). This is user-reported local Godot execution, not assistant execution. Checks cover original site+job+receiver identity; canonical 3/5 bill; duplicate and foreign-ownership refusal; physical delivery; protected storage after post-delivery cancellation; survival after site free; moved receiver quarantine; during-work escrow refund into original locked Press staging; exact **7 source + 3 Storage staging + 5 Press staging = 15** conservation; zero-stock cancelled sites; strict default-off and terminal completed buildings never recoverable. The first pre-fix Check E assertion was test-only; successful rerun supersedes it.

**Unique accepted automated milestone baseline: 59 suites / 823 checks** = previously accepted E3d5c6a + E3d5c6b **58/810** plus this isolated 1/13. No fresh full 59/823 combined run claimed. E3d5c6b Stage C manual 10 checks still pending and physical post-delivery recovery **NOT implemented**.

Next acceptance gate is **15 existing suites / 218 rerun checks** with named exact F6 scenes and counts in [CANCELLED_SITE_PHYSICAL_RECOVERY.md](CANCELLED_SITE_PHYSICAL_RECOVERY.md) and new `tools/cancelled_site_custody_stage_a_compatibility.csv`. 13 are in original 56-suite manifest (193 checks); 2 Direct Build suites account for 25; **all overlap previously accepted checks**. Compatibility is **not yet executed**. No gameplay or existing accepted scenes/tests/manifests changed by this acceptance bookkeeping.


### 2026-11-20 — E3d5c6c Stage A FULLY ACCEPTED; Stage B isolated physical recovery starts

Developer confirmed the corrected final `playable_direct_build_authorization_e3d5c6b_stage_b_test.tscn` **all 14/14 A–N passed locally in Godot**, resolving the half-grid WAIT_POS silent exit. The other 14 suites in the sequential E3d5c6c Stage A compatibility gate had been completed previously; together **15/15 compatibility suites / 218/218 checks are accepted** with manifest `tools/cancelled_site_custody_stage_a_compatibility.csv`. The **13/13 isolated cancelled-site custody audit checks** were already locally accepted. Full Stage A gate: 16 suite runs / **231/231** checks; the 218 reruns overlap previously accepted suites and must **not** inflate the unique baseline. Current cumulative unique automated milestone baseline: **59 suites / 823 checks** (E3d5c6a 56/785; E3d5c6b 11+14; E3d5c6c Stage A 13). No new fresh full 59/823 combined run claimed. E3d5c6b Stage C 10 manual checks remain pending.

**Stage B goal:** default-OFF, exact-scoped terminal-site physical recovery using the original ONE charged drone after previous assignment rearms. Source is the Stage A immutable cancelled-site ticket, original staging/port and actual inventory after escrow refund. Reserve exact destination storage capacity before any source debit. A guarded drone flight must first reach the original site hover before removing 3 or 5 actual ingots, then visibly carry them to a real registered Storage dock and unload with the reserved capacity token, respecting battery/finite recharge and never touching complete-building bills. Preserve original staging locks. No asynchronous separate process/worker/timer, no power/free inventory, no silent fallback or automatic installation in Main/accepted scenes. Stage B implementation and tests require isolated F6 and compatibility gates; **no new acceptance claimed** by this Stage A documentation checkpoint.


### 2026-11-20 — E3d5c6c Stage B physical recovery implementation STAGED (13 isolated checks pending F6)

Stage A full local acceptance **13/13 isolated + 15/15 targeted compatibility suites / 218/218 rerun checks** was recorded immediately before this stage, against last suite's corrected PASS A–N. Cumulative unique accepted milestone baseline remains **59 suites / 823 checks**. Stage B runtime is **NOT yet Godot-executed or accepted**.

A separately gated transport implementation now exists at `scripts/components/prototype_cancelled_site_recovery_transport.gd`. It has **no `_process` and no automatic registration in scenes**. It is instantiated manually only in the isolated F6 test. Default-off method additions in `PrototypeConstructionWorkerDrone` append unique `STAGED_*` flight states without renumbering existing states, and meter battery distance on home→original site hover→real Storage dock→home legs. The Stage A custody audit remains read-only in its accepted default configuration; a **second default-off** companion-only `_recovery_source_for` API exposes the original escrow-settled locked buffer only to the exact configured recovery controller.

Terminal ticket source identity, original site/job/port/buffer and hover are verified before each pre-pickup tick. The idle, fully charged, finite-battery original drone must be free of the prior construction assignment, and the original adapter must have `set_process(false)` in this isolated fixture: no simultaneous drone driving, job authorization, worker or timer. A real registered Storage dock reserves an exact incoming capacity token before pickup. Physical debit of canonical **3 Storage or 5 Press Test Ingots** happens only after the drone arrives at the original site hover. The drone carries actual cargo to a dock and deposits only on verified physical arrival via `InventoryComponent.consume_drone_return_claim(token)`. The original staging claim stays locked after recovery. A failed or full return dock leaves custody protected; mid-flight invalid destinations hold cargo until valid. The drone flies home, recharges with real finite Hub generation, then re-arms. No instant refund, staging unlock, silos or other construction types.

New isolated F6 scene `res://tests/cancelled_site_physical_recovery_e3d5c6c_stage_b_test.tscn` has **13 proposed checks A–M**: A source cancelled 3-ingot delivery and original custody; B wrong IDs/default off; C capacity reserve before debit; D real outbound battery flight; E actual site pickup and locked staging; F blocked dock wait with cargo held; G real return and blocked unload; H 12→15 exact reserved physical deposit; I return home and generator-OFF charging block; J same drone finite recharge and one-time ticket; K full escrow refund of cancelled Press 5; L full Storage capacity and moved original receiver fail closed; M true physical 5-ingot return, finite recharge, conserved 15 and duplicate refusal. Expected banner: `ALL 13 CANCELLED SITE PHYSICAL RECOVERY E3D5C6C STAGE B TESTS PASSED`.

**No local parse/F6 checks have run yet.** If the fixture fails, record first error and PASS groups and fix before targeted compatibility. After developer confirms all 13, record isolated acceptance, perform focused regression of existing custody, return, charging and Direct Build physical lifecycle suites, then separately gate Stage C playable automatic recovery. The accepted `playable_direct_build_authorization_e3d5c6b.tscn`, Main, ordinary scenes, existing tests and E3d5c6a 56/785 manifest remain unchanged. Do not claim restored cancellation materials in gameplay yet. E3d5c6b Stage C manual 10-check gate is still open; final fresh combined regression also pending.

- [ ] **E3d5c6c Stage B physical recovery isolated F6:** 13 checks A–M; no new acceptance yet.


### 2026-11-21 — E3d5c6c Stage B isolated 13/13 ACCEPTED; targeted compatibility 26/368 PENDING

Developer explicitly confirmed **all 13/13** `cancelled_site_physical_recovery_e3d5c6c_stage_b_test.tscn` checks A–M passed locally in Godot. This verifies the **isolated, default-off** physical recovery implementation: a real cancelled-site custody ticket, actual 3/5-ingot original locked staging debit only when the drone reaches the original hover, one real charged drone, exact reserved return capacity at registered Storage, finite flights and battery, safe wait on unavailable dock, actual unloading at dock, return/recharge/rearm and no duplicate material or mission. These are **developer-reported local Godot results, not assistant-executed tests**. E3d5c6c Stage A was already fully accepted (13 isolated + 15/218 compatibility reruns).

Unique automated baseline advances from **59/823** to **60 suites / 836 checks** (+ one new 13-check Stage B suite); no full fresh combined 60/836 regression has been executed. New Stage B compatibility guide: [CANCELLED_SITE_RECOVERY_STAGE_B_COMPATIBILITY.md](CANCELLED_SITE_RECOVERY_STAGE_B_COMPATIBILITY.md), manifest `tools/cancelled_site_physical_recovery_stage_b_compatibility.csv`: **26 existing suites / 368 existing checks**, all scene paths verified on main. Covers original drone flight/battery, staging/port provenance, escrow, registered Storage capacity, supplier and return claims, physical pickup/delivery, finite charging and worker reuse, all cancellation phases, automatic dispatch/lifecycle, Direct Build isolated A/B and Stage A custody audit. These checks **have not been rerun for Stage B**, so Stage B is **isolated accepted but compatibility PENDING**. Their 368 checks overlap accepted suites; do NOT add to unique 836.

No gameplay source changes in this acceptance-documentation gate. Main and old Direct Build playable scene do NOT yet auto-dispatch a staged-material recovery flight. After explicit 26/368 developer acceptance, progress to **E3d5c6c Stage C** in a separate opt-in playable recovery scene, reusing original single-drone dispatch ownership without a parallel driver. E3d5c6b Stage C manual gate 10/10 remains independently pending. Keep research silo/docking expansion, auto conveyor/merger, multi-item/trip/fleet, persistence and destruction separately gated.


## 2026-12-06 — I2B2-A reported isolated success; checkpoint confirmation required
Developer reports 18/18 labeled sections and associated subtrials passed, citing 33ee36f. That exact checkpoint previously produced a developer-local parser error at authority line 1219; f19ae5fd546dd6c177c9098d431b8d4b80dbebe1 fixes that line. Do not silently substitute a runtime checkpoint or claim an engine result for the corrected commit. Pending developer confirmation of the actual checked-out and tested commit (git rev-parse HEAD), record the reported result separately and retain formal distinct accepted inventory 107/1397. On confirmation of f19ae5f (or other verified matching corrected source), accept isolated A and update inventory to 108/1415. Proposed full fresh regression 108/1415 derived from immutable I2B1 manifest plus A, awaiting checkpoint confirmation and regression execution approval. See DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2B2_A_REGRESSION_PROPOSAL.md. No runtime changes, existing test changes, Main changes, PR or merge.


## I2B2-A isolated acceptance and approved fresh regression — 2026-12-06
Developer explicitly confirms corrected runtime checkpoint `f19ae5fd546dd6c177c9098d431b8d4b80dbebe1`: all 18/18 labeled sections A–R and associated subtrials passed locally in Godot. This resolves and supersedes the earlier 33ee36f checkpoint discrepancy. I2B2-A isolated coverage accepted; distinct accepted automated inventory is now **108 suites / 1415 expected sections** (prior 107/1397 plus one new suite/18 sections). The 3/50 partial compatibility at f88dd31 remains separate. Developer approved full fresh regression at pinned runtime f19ae5f. Approved immutable execution manifest: `tools/industrial_warfare_c5b_i2b2a_approved_regression.csv`, derived from the proposed manifest with the first row's prior coverage updated to isolated_accepted; all 108 scenes verified present in the pinned tree, 108 unique paths and 1415 expected sections. Waves: 1 15/250; 2 15/270; 3 15/210; 4 15/168; 5 15/175; 6 15/158; 7 15/151; 8 3/33. Fresh regression progress 0/108 suites, 0/1415 sections; Wave 1 ready, not run. No assistant engine execution. Main remains 7763828; existing tests and historical manifests preserved. I2B2-B runtime work, completion, recovery, Main activation and merge not authorized by this regression approval. Stop for developer-local Wave 1 result.
