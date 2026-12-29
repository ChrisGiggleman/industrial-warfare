# Conveyor receiver corners | Provisional remediation

Genuine Belt-F5 material transport **FAIL**. The developer reported a corner that did not adjust and product stuck there. No other developer tests graded. Acceptance withheld. The written description mentions two screenshots. Only the text was available in this continuation, so the exact original poses and runtime state remain unknown. The parked logistics drone while the builder works is expected sequential scheduling.

Base 8a5fddea8bd47a29a2afd4674387669359c066d9 tree 1ef592e116437503fa0e1270b2b74aada2eed5a7. Camera v0.1 accepted at 0c85c012cf52133e831a36d354034d681cb01290.
Runtime 313626fab5f20d4bb01b3e435c9b6bbc6710073e tree 1e9206cc0803680113cb7c95b2fea0d217d8885a
Tests 1aacbcd99da3231580ca78dab6641812f71ff227 tree f2c8ae3123db8f91a621a0ede622f7d694ea3585

## Reproduction

Repro1 used fresh normal P5C worlds with two harvested ore, the same east-facing Extractor (−6.5,1), four east belts (−5 through −2,1), south at (−2,2), pivot (−2,3), east at (−1,3). Both runs used actual queued building, bulk authorization, production and downstream cargo inspection. Only pivot rotation differed.

|Pivot|Predicted at pivot|Physical result|
|---|---|---|
|180° south|↓→ Turn|Source conversion. All seven buffers filled, including one receipt at the terminal. Normal backpressure.|
|270° east|→ Straight|Receiver conversion missed. Five upstream buffers full, two downstream empty. No successor or successful forward transfer at (−2,2).|

In the failure, output (−2,0.5,2.5) missed input (−2.5,0.5,3). The endpoint finder returned convert_receiver. The prior planner selected only convert_source, so the turn was never requested. The earlier J16 two-turn case used incoming headings and J19 ended at the first turn. Their success did not cover this failure. The archived baseline and previous comparison scripts also used incoming headings. This reproduces the symptom without claiming the original screenshot identifies a particular segment.

## Corrections and limits

- scripts/components/conveyor_plan_links.gd retains straight priority and source turns. An outgoing-facing pivot needs one unopposed side feed, an upstream run and a matching continuation. A lone perpendicular pair is insufficient for this additional interpretation. Complete the outgoing run to show the inferred two-arrow marker. Conflicting offers stay disconnected, with question marks for competing feeds. No automatic receiver conversion across an unfinished support. After insertion, check the pivot and up to eight cells on its axes. Both supporting links must be live before the existing candidate checker and conversion helper change the input in place. No new scene search, per-frame graph rebuild, stock reservation or authorization path.
- scripts/components/conveyor_direction_arrow.gd adds an incoming arm to the physical arrow on successful automatic turns. It keeps the normal output direction. scripts/components/conveyor_path_motion.gd follows the local input axis to the bend for a rotated receiver. The previous interpolation assumed a local Z input, which misplaced the visual bend for a local X input. The real transfer still depends on reciprocal validated physical endpoints and an available destination.
- No serialized resources, settings, camera, electrical, combat, costs, drone scheduling or material accounting changes. Normal P5C Hub radius 9, generation 12, full footprint checks, 120 s preparation, 13.5 tether, one logistics drone, one builder, one active job. Controlled 12 and historical 4.5 untouched. CL01–CL06, Plant1 and HUD overlap remain separate. Rollback unit is the remediation runtime and its dependent tests and documentation. No rollback performed.

## Evidence and inventory

Rendered Windows Godot 4.6.2 stable 71f334935, D3D12 Forward+, Jolt, RTX 2080 Ti. NativeGodotCollector used disposable copies. Credited runs required observed windows, natural engine and console exits 0, clean diagnostics, matching stdout and engine logs, ordered labels, terminal markers and verified log digests. No genuine F5 inferred. No complete inventory rerun.

- Corners2, tests/corner_checks.gd and .tscn. T01–08 each fund four belts, compare visible planned arrows, inspect both input/output world positions and directions, physical arrow extent and orientation, midpoint and reciprocal links. Each starts with one test ore in a paid buffer. The timer must physically deliver it across the first bend and the opposite receiver bend to the last buffer, with the upstream three empty. Reverse placement alternates and authorization covers individual and bulk.
- T01 east→south, T02 east→north, T03 west→south, T04 west→north, T05 south→east, T06 south→west, T07 north→east and T08 north→west. Each also tests the swapped headings at its second pivot.
- T09 adjacent opposite turns, unfinished gap and middle paid last. T10 outgoing pivot first, cancellation, replacement and continuation last. T11 repeats Repro1's failing orientation with actual normal harvested funding, Extractor output and receipt, leaving five ingots. T12 checks terminal backpressure and no duplicate forward transfer.
- Legacy1 passed all 19 prior provisional sections including ambiguity, explicit opposing rotation, mixed pending/paid orders, loss cleanup, settlement and backpressure. Keep tools/industrial_warfare_belt_provisional.csv unchanged at 915b92e91168f795e92ff9eb35e42c1edab01d6b. Add tools/industrial_warfare_corner_provisional.csv separately. Total provisional 2 suites / 31 expected sections. Edge1 10 and Guard1 8 are accepted compatibility coverage. Total selected 4 / 49. No repeat, diagnostic or benchmark credit. Accepted remains 161 / 1,762.
- Corners1 reached T12 and exited 0 but was rejected for an ObjectDB leak warning. Removed the suspended test watchdog, leaving the overall timeout and all assertions in place. Corners2 repeated the full suite. Initial Corner-F5 is retained only as evidence. The retest copy changes only tests/corner_checks.gd from that copy. All candidate runs use identical runtime files.

## OP05

The original Overlay1 captured 3/4 rejection before admitting a plan, but logged no final click pose. Overlay2 missed its target during power recovery. Overlay3 failed a combined hidden overlay and placement assertion. Trace1 and Overlay4 then passed. These records remain in C48-38cab84bc16b4896acbc317faf4a37dc.

Motion1 reproduced the original target assertion failure on the pre-fix conveyor runtime. Motion2 logged requested (3,−1) at screen (1278.947,434.283), actual cursor (1330,453), ghost (4,0). A request for (3,0) also landed at (3,−2). Motion2 failed its stability bound. The historical helper warps once and waits four physics frames. Click handling reads the current pointer again. Motion3 separately confirmed ten repeated inside/outside pairs and deliberately moved between confirmed cells. Only (3,0) was admitted after the edge preview. Motion to (3,−1) while hidden denied placement, and movement during restoration returned mask 14. Unmodified Edge1 passed all ten sections. Target drift is reproduced and sufficient to cause these symptoms. Exact input histories for the three original failures remain unknown. No confirmed acceptance outside coverage. No changes to historical assertions, overlay or power eligibility.

## Matched post-draw measurements

Identical opening_probe script, scene and project configuration, including six plans with two turns, four cancellations/replacements and the first pivot paid last. Previous archived Before2 and After2 logs rechecked. Only the accepted camera baseline needed two physical repairs before timed transport. Each transport sample requires receipt of one injected probe ore. The new receiver case was verified separately in the normal production exercises.

|Phase|Camera FPS|Previous FPS|Render1 FPS|Render1 p95 ms|Render1 peak ms|
|---|---:|---:|---:|---:|---:|
|idle|116.72|117.98|120.14|8.60|24.90|
|entry|92.29|91.06|98.78|8.69|234.38|
|rotate|119.92|120.01|119.92|8.71|9.45|
|placing|119.93|120.02|119.93|9.49|20.83|
|pending|119.93|120.00|119.93|8.67|8.81|
|replace|104.46|106.07|105.47|8.82|161.61|
|active|115.26|114.56|117.78|20.16|151.31|
|transport|120.49|120.48|120.35|8.68|9.18|
|repeat|120.00|120.00|119.93|9.78|16.65|

Pending mean draws 123 / 135 / 135. Isolated stalls persist, especially on entry, replacement and paid work. No sustained drop in these samples. Different session times, one machine and a short route limit inference. No claims of a speedup, release performance or larger factory scalability.

## Targeted normal developer retest

Use E:\GameDev\Industrial-Warfare-P01-Staging\C48-974e662edb1a4abcb51af2dd1cee38c4\Corner-Retest-F5\project\project.godot with F5. No automated input or observers in the gameplay entry. Short1 used the same runtime. No controlled enemy or resource changes.

1. Go west from the Hub to (−8.4,3.5), north to (−8.4,−2), hold F for two ore (about six seconds), retrace to the Hub and press G. Use B, then P if needed for Blueprint. Reselect the hotbar number to reset rotation. Three R turns = 270° east. Two = 180° south. Left-click without Shift.
2. Plan Extractor 1 at (−6.5,1) east. Belt 5 east at (−5,1), (−4,1), (−3,1). South at (−3,2). East at (−3,3) and (−2,3). After planning the continuation, look for →↓ at (−3,1) and ↓→ at (−3,3). Move the pointer away from the plan. Zoom in if the drones obscure the first pivot.
3. Ctrl+E authorizes all. B returns to follow. Extractor 3 ingots + 2 ore, six belts 1 ingot and 2 seconds work each plus transport and travel. Six ingots remain. Watch for ore crossing both turns and reaching (−2,3). A full final buffer should back up normally. Short1 recorded one transfer through the last turn and one ore at the end with 33 s preparation shown. The pre-placement capture precedes the last display refresh. The paid capture shows the result. Report receipt, arrow clarity or first blocked coordinate. Treat interruption as incomplete.

Belt-F5 manifest 1FDC3F775F09AAAD4DB7DF43CE3594E837B175F022E0426D515A3F18C268A17C. Original developer directory untouched. Corner-Retest-F5.sha256 1633F99451B2CBF7D49A4B5DB3577011AF018D07D4E2D03D606147B5B6E79C17 with 1,324 inputs. Only the three component scripts and two added test files differ. Normal project.godot unchanged at SHA-256 63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F. The repository entry stays U1B. Only disposable projects select main_gameplay_p5c.

Evidence E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-974e662edb1a4abcb51af2dd1cee38c4 includes verification.txt, frames.txt, input comparisons, logs and projects.sha256. evidence.sha256 digest 83C8F2D9FCDEA9114EC5765EF979684C05C982C1024E433C7EC724DA56064F2E. Rechecked 396 hashes. Repro1 used the published source with one fewer trailing LF in the helper, verified by reconstructing the old manifest digest in memory. Corners2 matched the retest manifest except for 40 generated UID files outside .godot. Only diagnostic and timing copies included external probes. Preserve all attempts. Stop pending successful genuine retest and explicit acceptance.
