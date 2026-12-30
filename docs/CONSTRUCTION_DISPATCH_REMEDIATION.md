# Construction dispatch remediation | Provisional

## Genuine Logistics-F5 results

- Test A — Bulk authorization: PASS.
- Test B — Overlapping material delivery: PASS.
- Test C — Multiple supplied waiting sites: PASS.
- Test D — Independent cancellation: PASS.
- Test E — Physical material recovery: PASS.
- Test F — Final construction and material balance: PASS.
- Test G — Gameplay responsiveness: PASS.
- Final Hub ingots: 0.
- Logistics drone behavior: Improved, but unnecessary idle time remains.
- Blueprint status and construction feedback: Clear and understandable.

> Noticed that the material drone still waits till atleast the construction drone starts building before heading to the next blueprint.

Developer decision **Further remediation required.** Test F remains reported PASS. The reported zero conflicts with the expected seven. The original inventory discrepancy remains **unresolved**. The fresh automated observations below do not establish what happened in the developer's run. Material custody, recovery and logistics remain provisional.

## Dependency and physical evidence

The ordinary driver's independent dispatch predicate explicitly required a working builder whenever a job existed. Published1 reproduced it. Four ingots were already reserved for the waiting belts, the Press delivery had been accepted, the carrier was home and the five ingots were sealed. Yet the carrier remained idle through builder assignment and travel. The next flight began on the first 0.1 s driver step after work started. It did not need consumption, completion or retirement.

The runtime change replaces that condition with the existing guarded handoff proof for the current authority, token and escrow receipt. The same carrier first physically returns home. Its next departure can occur while construction allocation is pending. The check also applies during travel, work, power recovery and builder return. The idle authority path is unchanged. Cancellation and recovery retain priority at dispatch boundaries, valid flights finish first and live power, coverage, dock, cargo and identity checks still apply. No extra job, drone or authority. No direct builder reassignment, range changes, balancing, HUD changes, scene changes or serialized configuration changes.

Observed physics frames from authorization, 60 Hz. The sequential baseline used the accepted Corner-Retest-F5 inputs. Published1 used the verified Logistics-F5 inputs. All three used the same disposable observer and normal P5C entry.

|Event|Sequential2|Published1|Remedy1|
|---|---:|---:|---:|
|Press arrival / successful staging|239 / 245|240 / 246|240 / 246|
|Carrier home / verified handoff|461 / 467|462 / 468|462 / 468|
|Next assignment / physical departure|1961 / 1967|666 / 666|474 / 474|
|Builder assignment / departure|479 / 485|480 / 486|480 / 486|
|Builder arrival / construction start|653 / 659|654 / 660|654 / 660|
|First additional deposit|2093|762|570|
|Press completion|1745|1746|1746|
|Last building completion|3791|2940|2934|
|Handoff to next assignment, seconds|24.90|3.30|0.10|
|Staging to next assignment, seconds|28.60|7.00|3.80|

The sequential route canceled the western belt before any supply, so its next destination was x=−3. Both independent runs first flew to x=−4. The 3.70 s from staging to handoff includes real return travel and acknowledgment. The fix saves 3.20 s of unnecessary waiting at that first handoff. On Remedy1, the first belt was supplied 1.40 s before builder arrival and 1.50 s before work. Further deposits occurred at frames 768, 1002 and 1284. The last delivery was already airborne at cancellation. Idle time after all deposits and recoveries finish is legitimate.

## Inventory investigation

The original and revised rendered reproductions each showed the visible construction panel at (1510,22) in the test window. The line after Site/Mission reads **Hub ingots: 7 | Reserved: 0 | Free: 7** after retirement. Physical stock and unreserved stock both measured seven. The separate Commander display reads physical Hub ore and ingots plus free ingots. The crafting display reports unreserved **ore**. A zero there, on Storage, in cargo or under Reserved is not a physical Hub ingot measurement. No evidence identifies which field the developer saw. No stale final label or missing credit was reproduced.

|Remedy1 observation|Hub|Reserved subset|Free|Cargo|World stage|Sealed|Committed|
|---|---:|---:|---:|---:|---:|---:|---:|
|All bills locked|15|9|6|0|0|0|0|
|Press sealed|10|4|6|0|0|5|0|
|First belt supplied|9|3|6|0|1|5|0|
|Last belt airborne, cancellation pending|6|0|6|1|3|5|0|
|Canceled deposit collected, frame 1518|6|0|6|1|3|5|0|
|Returned at dock, frame 1596|7|0|7|0|3|5|0|
|After final retirement|7|0|7|0|0|0|8|

The pending return was a subset of deposits, then cargo, then credited to physical stock exactly once. No extra unit is added for a reservation or a historical return. In Published1 recovery instead raised stock from seven to eight at frame 1482 before the last pickup reduced it to seven. No crafting, external deposits, losses, salvage or other consumption were needed to reconcile either observed route. One Press and three belts consumed eight. The transport probe added one ore to a completed belt only after measuring final balances.

## Matched rendered performance

Godot 4.6.2 stable 71f334935, Windows Forward+ D3D12, Jolt. One matched run each with 15 ingots, identical normal layout, materials, work durations, one builder and one carrier. Counts sample flight and controller state at 60 Hz. Wall time ends after rearm. Active FPS combines work, overlap and multiple supplied frames outside the three-second cancellation window. The latter samples early recovery activity and does not cover every return step.

|Metric|Sequential2|Published1|Remedy1|
|---|---:|---:|---:|
|Total seconds|65.489|51.295|51.203|
|Carrier idle or docked seconds|43.77|25.08|24.98|
|Builder idle or parked seconds|24.57|10.38|10.28|
|Peak supplied waiting orders|0|3|3|
|Final physical / free|7 / 7|7 / 7|7 / 7|
|Normal idle FPS|119.80|117.97|120.00|
|Active construction FPS|117.74|112.43|114.56|
|Cancellation window FPS|119.92|113.03|117.29|
|Worst cancellation frame ms|32.52|38.07|37.42|
|Worst Build entry frame ms|254.55|249.41|249.01|
|Worst active frame ms|135.39|140.10|148.33|

The observed wall-time difference versus Published1 was only 0.091 s. Earlier delivery left more time waiting for remaining work. No reliable total-time or rendering speedup is established. The previous 398.85 ms entry stall remains part of the record. Individual long frames persisted. This is one short route on one machine.

## Verification and provenance

|Checkpoint|Commit|Tree|
|---|---|---|
|Published|b4e7279f37b48dd968f6cd8e2b42560cfa42c75e|52b4cba5b0785692123488354a179bfc38c245ce|
|Driver|de26148409c03de4478e1912932efa9b61082fbf|c0be8368bd81e7fbcc128a7c8cda26b7fd298b78|
|Tests|301a05510b6da693bd4e3d4dadc242bc642c10bc|0aacb6737a374511592950cc2ab0aa6a8cac54b0|

Rendered disposable copies via NativeGodotCollector. Verified natural exits, window, matching streams, expected ordered labels and completion markers. CustodyR 9, LogisticsR 14 and Dispatch2 8 passed. L02's in-work pickup and arrival assertions now observe the next belt because the first is already supplied before work. The revised provisional logistics row replaces its earlier revision. The new dispatch suite adds eight sections. Distinct provisional total **3 suites / 31 sections**. No credit for retries or comparisons. Accepted inventory remains **163 / 1,793**. Unchanged targeted compatibility reruns passed GuardR 8, CameraR 12, EdgeR 10 and CornerR 12. No complete historical rerun.

Dispatch2 also observed the carrier waiting without eligible cargo, no dispatch on generator loss, delivery during the restored-power pause before the builder resumed work, and a fresh pickup while the builder returned. P5C gives construction priority when generation is live. The test does not simulate indefinite independent power starvation. The primary departure already occurred before the builder received its work assignment.

Prior Corners1 T03 timed out on an individual E order with the authority ready, 13 stock, two committed, no reservations or cargo, no quarantine and an invalid preview logged. T03 authorizes one belt at a time after retirement, with no concurrent freight required. The interaction handler and corner fixture hashes matched across sequential, failed, retried and remediated copies. Both Corners2 and CornerR passed T03 and all physical flow checks. No scheduling cause demonstrated. The original missed input remains unexplained.

Unsuccessful attempts retained. Sequential1 had a collector module identification fault and is excluded. Dispatch1 passed the first six checks, then failed fixture placement using Direct Press. Dispatch2 uses supported Blueprint authorization. Remedy1 and LogisticsR contain the earlier dormant dispatch test script. All final runtime inputs match. A stale folder name interrupted the initial evidence catalog step. The corrected check completed with 442 entries verified.

Evidence `E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-13fb6624514b4199894dcb28602a6fcb` includes verification.txt, frames.txt, per-case logs, projects.sha256 and evidence.sha256 (C346068EAC90DFCE01A69560960F1A6AC1E4CF9E55940EAF3F590959EB544A94). The matched observer, timing samples and expected markers remain under the corresponding staging batch.

- Dispatch-F5.sha256 — 851CBA19FA8AF81DEBEF8E9E9D0A4AAB0432C309CCA483453146E2F7688CCA88, 1,331 inputs.
- Prior Logistics-F5.sha256 — 4A5AAF03212F9BD2C4F0371EA301D5AFBAFA56B047ABA271851B470EDD973D26, 1,329 inputs.
- project.godot — 63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F unchanged.
- Dispatch-vs-Logistics.txt lists the driver, revised provisional logistics script and two new dormant dispatch test files. No benchmark files in the developer project.

## Retest A–F in one normal run

Open `E:\GameDev\Industrial-Warfare-P01-Staging\C48-13fb6624514b4199894dcb28602a6fcb\Dispatch-F5\project\project.godot` and press F5 in Godot 4.6.2. Standard P5C configuration in the copy, radius 9, 12 generation, 120-second enemy preparation, 15 ingots and zero ore. No custom world, added resources, speed changes, observer or automated input. The prior project was left untouched. The tracked default entry is unchanged. Historical radius 4.5 and controlled radius 12 were not used.

1. B opens Build. Use P if necessary for Blueprint. Select 8 fresh for the Press, 0°, center (1.5,1.5), five ingots and 18 s work. Select 5 fresh and press R three times (270° east). Place four belts at (−4,1), (−3,1), (−2,1), (−1,1) in that order, one ingot and two work seconds each. Coordinates are ground X,Z. Do not hold Shift. Press Ctrl+E once.
2. **A and B.** After the Press receives five ingots, allow the carrier to fly home. Watch the carrier leave for the next pickup before the builder starts. The western belt should become supplied while the builder travels to the Press. More supplies arrive during work.
3. **C.** At about ten seconds of Press progress, hover the supplied westernmost belt at (−4,1) and press X once. The carrier finishes its current trip, collects the canceled deposit and returns it to the Hub. Six physical ingots can temporarily remain before the return.
4. **D and E.** Wait for builder return and final settlement. Confirm one Press and three east belts at x=−3 through −1. On the **upper-right construction panel**, read the line immediately below Site/Mission. Expect **Hub ingots: 7 | Reserved: 0 | Free: 7**. Cargo, Stage and Sealed should all be zero, Committed eight and Accounted 15/15. Compare the Commander HUB line, which should also show seven ingots and seven free. If they differ or zero appears, capture both panels and the factory in one screenshot before restarting. Note whether anything was still moving or destroyed.
5. **F.** Report responsiveness, hitches and A–F results. Combat interruption leaves affected checks incomplete. No defended factory run is needed.

Do not promote the inventories or start subsequent work without explicit developer acceptance. Walls and gates remain proposed. Rollback would require separate authorization to revert the three commits in reverse order without rewriting history.
