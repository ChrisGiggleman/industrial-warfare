# CL03 | Direct construction drone reassignment, provisional

## Scope and evidence boundary

Independent custody, recovery, logistics and dispatch [formally accepted](INDEPENDENT_LOGISTICS_ACCEPTANCE.md) at c8b916c05f37488dce6649dff75a9db17369e242 (tree f21716c73f8c8dd1be6923422d8af7ee1f133333). The prior 166 distinct suites and 1,824 expected sections remain accepted. The CL03 CSV is separate. One suite, nine provisional sections, no acceptance or compatibility credit.

Master v0.6, Drone Infrastructure v0.8 and the CL01–CL06 decisions retain one ordinary construction authority, one builder, one carrier and one active job. The prior home check combined a useful proof of mission retirement with an unnecessary round trip. In normal P5C, a verified physical arrival at an eligible deposit can now supply the position proof. No changes to serialized runtime resources, scene configuration, rates, bills, speed, population, enemy timing, power allocation, recovery priorities or progression. Historical configurations retain home retirement. No battery or separate distance cap.

## Assignment and return

- After paid activation, power/slot release and site exit proof, the same guarded controller clocks movement at 2 units/s in 0.1 s quanta. The existing internal returning phase denotes post-completion movement. The construction panel distinguishes direct travel by order number. The completed job remains as evidence until retirement and cannot receive work.
- The queue chooses the lowest authorization order among eligible deposited lots. Recheck authorization, marker and immutable order identity, definition, pose, route, bill, custody, geometry, coverage, available generation and dock service. Keep a valid destination locked. Skip temporary obstacles, then reconsider older orders on the next selection. A canceled or invalid target redirects from the current position. With no target, fly to the real Hub. Each powered return step can intercept a newly eligible destination. Outage freezes post-completion movement. Existing active-work parking, cancellation and mandatory recovery still use the real home.
- Only the current one-shot mission permit can advance the controller and its predicted transform. Complete handoff at the physical target after any in-flight carrier finishes. Preserve the immutable arrival identity separately from a home receipt. Existing rearm audits still reconcile the prior job, inventory, generation, building and services. Bind the next supplied plan through normal admission, escrow, grant and arrival. No new job during direct travel. Losing the plan between retirement and launch requires physical recovery of the unassigned worker. The carrier can deliver and recover throughout travel. New trips wait at the short handoff while the shared carrier is needed for deposit adoption and resume after sealing.
- Reversal would require separate approval to revert documentation, tests and runtime in reverse order while preserving independent logistics acceptance. No save migration or metadata changes.

## Rendered verification

Runtime 361fa9d3d598da4b93e2c0db4af5920762b5c515 tree 2e5a6f8103c891341b645d8f2e60ac7617c2d207. Tests b7a1441195f7360b7126ec5bbe800738df5bf6b3 tree 30bf3d779b3231c758799007009c4edd1454b2e1. Candidate files tested before commit. Godot 4.6.2 stable 71f334935, Windows D3D12 Forward+, Jolt, RTX 2080 Ti. Disposable imports and rendered scene runs via NativeGodotCollector. Natural exits, both codes zero, empty stderr, no reported engine errors or warnings, matching streams, ordered labels and final markers.

- Flight1 Y01–Y09 passed. Physical steps capped at 0.2 units, four direct arrivals and one dock. A blocked footprint restored priority after bypass. Outage resumed the same mission. Carrier flew loaded during direct travel. Canceled and invalid markers diverted to a third order with both lots recovered, nine free. Cancellation at retirement recovered both the worker and deposit, ten free. Rejected stale step and duplicate retirement. Inherited per-frame checks cover power, custody and the one-site limit.
- Selected prior suites passed. Custody1 9, Log1 14, Dispatch1 8, Camera1 12, Edge1 10, Guard1 8, Corner1 12 including actual flow. Total 73 compatibility sections plus nine new. No full baseline rerun. Direct1 and SpreadDirect1 are retained preliminary runs before the busy-carrier wait correction. The final comparisons use Direct2 and SpreadDirect2. No failed Godot runs in this batch.
- Guide1 separately replayed the timed fifth order below. Loaded carrier observed during direct #2. One home arrival, 26.11 units, 56.80 seconds from authorization to settlement, six physical and free. A roughly four-second hold over #2 while the carrier returns is expected here. This is automated evidence only.
- Evidence `E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-c06d1f341be64ef694749427c7d22bf3`. See verification.txt, frames.txt, per-case journals and logs, projects.sha256 and evidence.sha256 (15D5A8BAFED1D98F7035B546C123FA61193DBAF84DE5B630EF4B20BBA4F1ADDE). Rechecked 671 entries. Probe sources and raw samples remain in matching staging directories.
- Direct-F5.sha256 5FFEF2E1BCD550BE18AFDD5BDF24AE3A6381D22B04BACF0EBD5B89D75D9121EA covers 1,333 inputs. Direct-vs-Dispatch.txt identifies five changed scripts (authority, driver, builder controller, worker and plan queue) and two new dormant direct_checks files. Project SHA-256 63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F matches Dispatch-F5. The copy selects main_gameplay_p5c instead of the tracked U1B default. Controlled radius 12 and historical radius 4.5 were untouched and untested here.

## Matched schedules

Seq copies use Corner-Retest-F5 (manifest 1633F99451B2CBF7D49A4B5DB3577011AF018D07D4E2D03D606147B5B6E79C17). Hub copies use Dispatch-F5 (851CBA19FA8AF81DEBEF8E9E9D0A4AAB0432C309CCA483453146E2F7688CCA88). Direct copies use CL03. Matching probe and scene per layout. Rendered, one run per final condition. All begin with 15 ingots, one builder and one carrier. Same underlying configuration, bills and timings. No combat intervention observed.

First layout repeats the prior five orders. Press (1.5,1.5), belts at X −4 through −1 on Z 1, cancel the first belt after ten seconds of Press work, verify flow through three survivors. Spread uses the five positions below authorized together, no cancellation. For both layouts the Press costs five ingots and each belt one. Only the final return is needed for these supplied queues.

Elapsed wall seconds run from authorization to settled idle including final return. Distance sums measured builder displacement. Travel seconds count positive movement quanta at 0.1 s each including partial steps. Idle seconds count sampled idle/docked states at 60 Hz. Holding in a flight state is outside idle. Shorter elapsed schedules also reduce idle opportunity. Peak counts fully supplied pending sites. Stock is physical/free ingots at rest.

| Run | Elapsed s | Units | Moving s | Returns | Builder idle s | Carrier idle s | Peak | Stock |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Seq1 | 65.49 | 30.51 | 15.6 | 4 | 24.57 | 43.77 | 0 | 7/7 |
| Hub1 | 51.31 | 30.51 | 15.6 | 4 | 10.40 | 25.10 | 3 | 7/7 |
| Direct2 | 44.11 | 16.03 | 8.1 | 1 | 9.78 | 17.88 | 3 | 7/7 |
| SpreadSeq1 | 81.18 | 41.54 | 21.2 | 5 | 32.37 | 52.27 | 0 | 6/6 |
| SpreadHub1 | 59.91 | 41.54 | 21.2 | 5 | 11.08 | 32.98 | 4 | 6/6 |
| SpreadDirect2 | 52.28 | 26.11 | 13.2 | 1 | 10.27 | 25.37 | 4 | 6/6 |

Compared with accepted independent logistics, the cancellation run saved 7.20 seconds and 14.48 units. Spread saved 7.63 seconds and 15.44 units using unrounded data. Physical re-deposit in Direct2 increased stock from six to seven at tick 1596. Both direct runs ended with no outstanding claims.

Start–completion seconds by paid site from physics samples. Press observations include the existing terminal boundary, with 18 s paid work unchanged.

| Run | Press | Belt 1 | Belt 2 | Belt 3 | Belt 4 |
|---|---|---|---|---|---|
| Seq1 | 10.98–29.08 | 38.48–40.48 | 49.18–51.18 | 61.18–63.18 | — |
| Hub1 | 11.02–29.12 | 34.52–36.52 | 40.52–42.52 | 47.02–49.02 | — |
| Direct2 | 11.00–29.10 | 32.60–34.60 | 36.20–38.20 | 39.80–41.80 | — |
| SpreadSeq1 | 10.98–29.08 | 37.78–39.78 | 49.48–51.48 | 60.58–62.58 | 75.78–77.78 |
| SpreadHub1 | 11.00–29.10 | 34.40–36.40 | 40.60–42.60 | 47.00–49.00 | 54.50–56.50 |
| SpreadDirect2 | 10.98–29.08 | 33.08–35.08 | 37.68–39.68 | 42.28–44.28 | 46.88–48.88 |

### Rendered frame samples

Average FPS from frame-post-draw intervals. Idle is a short quiet opening. Work pools constructing, multiple waiting and overlap phases outside the dedicated cancellation window. Cancel covers the first three seconds after X. The 6.5 s window beginning at X includes physical recovery and deposit in Hub1 and Direct2. Seq1 only releases an unpicked plan. Direct covers post-completion travel toward a staged order. Peak is the longest work interval in ms.

| Run | Idle | Work | Direct | Cancel | 6.5 s window | Peak ms |
|---|---:|---:|---:|---:|---:|---:|
| Seq1 | 117.43 | 113.68 | — | 115.95 | 117.76 | 157.25 |
| Hub1 | 118.38 | 113.63 | — | 114.23 | 116.89 | 131.16 |
| Direct2 | 117.98 | 117.78 | 118.83 | 119.84 | 120.00 | 129.35 |
| SpreadSeq1 | 117.99 | 117.90 | — | — | — | 130.18 |
| SpreadHub1 | 118.39 | 116.22 | — | — | — | 133.55 |
| SpreadDirect2 | 117.61 | 117.84 | 118.91 | — | — | 133.83 |

Direct travel p99 was 28.86 and 28.94 ms. Build entry peaks were 214.26 and 204.26 ms. These observations support schedule savings only. Isolated frame spikes remain, including historical Build and construction spikes. No general FPS improvement, release-build or large-factory guarantee. Preserve historical failed attempts, the unresolved individual conveyor authorization timeout, OP05 targeting limits, Plant1 and HUD overlap limitations.

## Genuine developer exercise A–G

Open `E:\GameDev\Industrial-Warfare-P01-Staging\C48-c06d1f341be64ef694749427c7d22bf3\Direct-F5\project\project.godot` in Godot 4.6.2 and press F5. This copy uses the normal P5C scene, electrical radius 9, generation 12, 120 seconds of hostile preparation, 15 ingots and no ore. Leave the generator on. Use a fresh run without other orders, crafting or combat. No observer, automatic input or cheats are loaded.

Use ground X,Z. Press B for Build, P if needed for Blueprint. Select 8 fresh at 0° for the Press. Select 5 fresh and press R three times for 270° east. Use individual clicks without Shift. Positions were exercised through rendered placement. Each job needs a 7-unit grant.

| Order | Blueprint | X,Z | Ingots | Work |
|---|---|---|---:|---:|
| 1 | Press | 1.5, 1.5 | 5 | 18 s |
| 2 | Belt | −4, 1 | 1 | 2 s |
| 3 | Belt | −1, 1 | 1 | 2 s |
| 4 | Belt | −1, 4 | 1 | 2 s |
| 5 | Belt | 2, 4 | 1 | 2 s |

1. **A** Place orders 1–4 as blueprints in order and press Ctrl+E once. At about six seconds of Press work, place #5 in Blueprint mode and leave it unauthorized. Watch the carrier independently supply the waiting belts. By late Press work the first three belts should be staged. Aim at #5.
2. **B and D** When the Press finishes and the builder heads west toward #2, press E over #5. The first direct leg lasts about 2.8 seconds. The upper-right construction panel should show Builder direct #2. Watch the carrier depart while the builder flies and keep working independently. If #5 is late, record which overlap you actually saw. Authorizing all five at once also verifies the route but lets the carrier finish before the first direct leg.
3. **C** Follow the builder from #2 east to #3, then south to #4 and east to #5. Check that each build starts only at arrival. A brief wait for a carrier already in flight is possible. No intermediate return to the Hub near (−4.5, 3.5) is expected with supplies ready.
4. **E and F** After #5 the empty builder should fly home. Wait for both drones to settle. Check one Press, four belts and zero plans. Read the upper-right construction panel, especially the line below Site/Mission. Expect **Hub ingots 6, Reserved 0, Free 6**. Cargo, Stage and Sealed should each be 0, Committed 9, Accounted 15/15, Presses 1, Power 0/7, Logistics and Builder idle, Cancel and Completion idle, Paused false. Compare Commander HUB ingots and free stock with six. Capture both panels if they disagree.
5. **G** Report responsiveness and any hitches, A–G outcomes and the three inventory readings. Keep interrupted observations incomplete. The automated suite covers cancellation during travel and at retirement. No separate cancellation run or defended factory exercise requested.

Genuine developer results and explicit acceptance remain pending. No later package is approved by this report.
