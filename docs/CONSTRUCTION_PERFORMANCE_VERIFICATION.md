# Post-P5C construction performance | Provisional verification

Rendered automation met the typical throughput goal on the measured computer. Developer F5 responsiveness, debugger observations and formal acceptance remain open. No new milestone. Preserve 158 accepted suites / 1,732 expected sections.

## Checkpoints

|Stage|Commit|Tree|
|---|---|---|
|Accepted P5C baseline|7e3b47e7effebc11d8686f2f6a2c4234a1b7270d|94ccd1cfdd688bdab3831cc08defcf75a7cb4f02|
|Authorized documentation fast-forward|71165977f0e17750a0d341a732c2d25fd3763dd4|d631f1660df792fb4fc7c4e96ff9cffee45cdcd1|
|Provisional runtime|39777c500a3f83f4b68048ccf05b5eb501d2a046|3cae9df226fc262ce8c1e7ddb649e65c8f2e5ae0|
|Runtime and tests|b227098dce500cd7dacb2a602620fe19172cf2c0|a546cf4118a2414ef12f6d6323144e647f6acdee|

The fast-forward added Master v0.6 and Resource Processing v1.0 only. Source and test identities remained unchanged across synchronization. No configuration, resource serialization, duration, stock, power, attack timing or drone policy changes.

## Scope and safety

- In scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd repeated recursive descendant counts dominated CPU time. Reuse only a successful count for the same world instance, production mode and physics tick. Populate during physics after readiness. Tree changes, watched descendant script changes and exit invalidate it. Failure to establish watches prevents reuse. Other context checks still run on each call, including paths, direct ownership, enabled flags, order, current scene and the originally bound driver. No cached authorization, ledger, grant, geometry, generation, history validity or quarantine decision.
- In scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd presentation reads current retirement amounts and loss count without copying and revalidating all history. Build the status string locally and write when changed. Authoritative mission advancement still verifies custody and history.
- In scripts/p5a1_plans.gd an existing job rules out admission, even after the physical site disappears during builder return. Short-circuit that negative case before requesting a full snapshot for each waiting plan. Keep Hub busy and require fresh preflight for possible admission.
- Rollback would require an authorized revert of the provisional changes together. No save format migration. Keep existing OP05, corner intent, independent logistics/DR24, builder reassignment, opening progression and P6 work separate.

## Rendered comparisons

Intel Core i7-9700K, 34,294,956,032 physical bytes, GeForce RTX 2080 Ti driver 32.0.16.3020, Godot 4.6.2 stable official 71f334935, Forward+ D3D12 1920×1080, standalone debug build without attached debugger. NativeGodotCollector Import then Test, sequential disposable copies. Natural dual zero exits, observed windows, stream hashes, matching engine and stdout, empty stderr, no logged errors or warnings and ordered markers checked. No headless, release or editor F5 equivalence assumed.

Profile1 → Perf2 used the same retained automated 300-second timing diagnostic and observer without injected function timers. Frame intervals at frame_post_draw, FPS from total sampled time, nearest-rank percentiles in ms. The 300 setting is confined to diagnostic copies. Belts2 repeats Live1 with normal 120 seconds. Scripted movement and screenshot readbacks can affect timing.

|State|Prior FPS|Final FPS|Mean ms|p50|p95|p99|Viewport CPU/GPU ms|
|---|---:|---:|---:|---:|---:|---:|---:|
|Initial|114.77|112.26|8.91|8.33|8.74|37.29|0.23/0.38|
|Movement|119.91|119.91|8.34|8.35|8.76|8.82|0.22/0.38|
|Build entry|74.17|80.39|12.44|8.39|8.87|286.30|0.27/0.40|
|Moving preview|94.59|120.03|8.33|8.34|8.66|8.70|0.27/0.40|
|Nine pending|121.90|120.00|8.33|8.33|8.78|8.82|0.29/0.41|
|Active construction|4.73|113.99|8.77|8.30|29.39|36.27|0.24/0.40|
|Extraction and smelting under construction|2.40|118.76|8.42|8.16|30.79|31.64|0.25/0.40|
|Conveyors|2.35|114.52|8.73|8.28|26.51|35.27|0.26/0.40|
|Silo, feed and turret|1.69|107.08|9.34|8.26|33.54|41.98|0.26/0.40|
|Completed factory|2.78|119.92|8.34|8.35|11.80|12.36|0.26/0.39|
|Automatic hostile|2.72|109.58|9.13|8.35|11.85|23.55|0.27/0.39|
|Three straight belts|5.61|118.80|8.42|8.33|17.41|27.27|0.21/0.39|

Perf1 improved average performance but still hit 11 frames in a trailing sampled second during Silo retirement. After the negative admission shortcut, Perf2 recorded 36,276 intervals and a minimum 64 frames in a full second ending at a sampled frame. No such window below 30. This calculation concatenates measured intervals, omitting warm-up. Individual hitches remain, including 286.30 ms during first Build and 200.27 ms during final construction. Do not assume every frame meets 16.67 ms. The final automated opening committed 6 ore and 25 ingots, loaded the turret at 172.967 game seconds, observed movement at 300.033 and killed at 304.883 after three paid shots. Final held rounds 121, ledger valid and authority idle. These events do not replace human checks.

### Separate function-timed comparison

Scale1 → Costs2. Same observation windows through about 190 game seconds. Sample durations vary. Scan time includes watch checks in the successor. CPU counters are inclusive elapsed times and overlap. No summation or guaranteed release speedup.

|Window|Prior walks / ticks|Final walks / ticks|Prior → final walk ms/tick|Prior → final elapsed share|
|---|---:|---:|---:|---:|
|Initial jobs|1,018,861 / 3,786|3,765 / 3,746|34.74 → 0.345|76.2% → 2.1%|
|Smelting|376,421 / 1,321|1,165 / 1,164|41.15 → 0.382|78.2% → 2.3%|
|Belts|315,858 / 1,197|1,332 / 1,304|41.81 → 0.417|78.8% → 2.5%|
|Final jobs|1,199,644 / 3,513|3,491 / 3,475|60.50 → 0.452|81.4% → 2.7%|
|Factory|151,979 / 759|896 / 897|36.61 → 0.478|79.9% → 2.9%|

Completed-factory driver physics averaged 30.78 → 1.81 ms/tick, HUD refresh 22.07 → 0.56 and status snapshot 21.34 → 0.42. Early Costs2 walks were 46 for 46 idle ticks, 224 for 223 walking ticks, 25 for 25 preview ticks and 37 for 37 pending ticks. Raw coarse process monitors span phase changes. Use the method timers for attribution.

## Verification inventory

[Provisional inventory](../tools/industrial_warfare_construction_performance_provisional.csv) adds one distinct scene with eight expected sections, rendered twice. Checks2 verified R01–R08 including repeated reads, script swaps, duplicate identities, removal, replacement, reparenting, current scene, caller and driver checks, loaded cancellation, stale token denial, paid retirement, HUD totals and quarantine. The collector terminal marker is PERFORMANCE VERIFIED 8.

Six selected existing suites passed 23 expected sections. No accepted manifest changes. Legacy1 used the authority and driver changes before the plans-only shortcut. U1B does not instantiate that plan layer. The other listed cases used final runtime inputs.

|Case|Scene|Sections|Coverage|
|---|---|---:|---|
|Legacy1|u1b_recovery_test.tscn|2|Legacy cancellation stages and physical return capacity|
|Normal2|p5c_normal.tscn|1|Normal coverage and hostile startup|
|Queue2|p5a1_line.tscn|4|Paid sequential queue, individual and bulk authorization, outage, line operation|
|Return2|p5a1_returns.tscn|5|Late funding, returns, power recovery, conservation and reuse|
|Gun2|p5c_build.tscn|6|Mixed cancellation, timed construction, grants and turret consumption|
|Defense1|p5c_defended.tscn|5|End-to-end controlled production, firing and replenishment|

Queue2 and Return2 used the controlled P5A.1 entry. Gun2 and Defense1 used controlled P5C. Controlled fixtures retained the approved suppressed prototypes and expanded coverage. Earlier Normal1, Queue1, Return1, Gun1 and Checks1 also completed. Repeats do not increase inventory. No claim for unselected suites.

External evidence and staging batch C48-7dd351fe791e44e8967e2da5c1fc6851. Retain both iterations, expected markers, projects, screenshots, observer journals, logs, verification.txt, frames.txt, windows.txt, timers.txt, runtime-inputs.txt and SHA-256 lists. Prior measurements remain in C48-b5c09f6ff158483ba78a6dcca9043295.

## One short developer F5

Import Performance-F5/project/project.godot from this staging batch. Normal P5C, 120 seconds, radius 4.5, generation 12, two drones, 15 ingots, zero ore, no injected timers or observer. Of 1,309 retained normal inputs only the three runtime scripts changed. Two new isolated test files bring the list to 1,311. Performance-F5.sha256 digest 63CCDB635E766CD0AE6D7C3C9A01A0AED841B968336121E6C8B2615ADF8B4157.

1. Press F5 once. If available, enable the editor Debugger’s Monitors FPS graph. Record approximate FPS separately from perceived responsiveness. Walk west and back using the arrow keys.
2. B enters Build. Select 5 and move the belt preview. Note first-entry hitch separately. Use P if needed for Blueprint. Select 5 and rotate with R to 270° from zero. Left-click three eastbound centers at X −4, −3 and −2, all Z 1. Reselect and reset orientation as needed. Ctrl+E authorizes all. B exits.
3. Walk while materials move and construction proceeds. Briefly reopen Build and move the preview without placing anything else. Exit and check movement after all three finish. Expect 12 Hub ingots. Report FPS, pauses, input lag, HUD correctness and debugger messages. Stop with F8 after this or at a blocker. No corner, crafting or combat exercise needed.

Pending genuine developer F5 and explicit acceptance. No approval for other remediation packages is implied.
