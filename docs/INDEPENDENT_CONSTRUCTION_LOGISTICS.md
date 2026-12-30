# Independent construction materials and logistics

Provisional CL01–06 implementation. CL03 direct builder reassignment remains deferred. The developer accepted conveyors at 12d1c6e742b8948e99ade833dde96294199e0be2, tree 327aff2757977bcf364c26d69a58f0208467e83c. Accepted history stays at 163 distinct suites and 1,793 expected sections.

## What changed

Previously, one material claim, one staging buffer and a parked carrier were prerequisites for finishing any job. The reservation service now keeps separate records for waiting plans. Only the ordinary driver advances motion. The original authority still admits and settles the only construction job. The first eligible plan uses the original guarded route. Later complete bills can be reserved once that job has its own claim. Waiting orders do not create additional active ConstructionSite nodes or power requests.

Each plan has a generation key and immutable reservation identity with blueprint number, authorization sequence, weak marker, definition, pose, saved route, destination and bill. Each material lot has its own Hub stock token. Its state changes from claim to physical cargo to deposit. Delivery records the pickup revision and arrival identity. The stored position stays in the world ledger after marker loss. A replacement gets a different key even in the same cell. The carrier belongs to one mission at a time. Canceling an outbound flight invalidates its token. Only the driver can advance the next physical step, with no external delivery callback.

Reservations reduce spendable stock without increasing physical quantities. Independent debits and returns advance the real inventory revision. The historical construction balance includes independent uncommitted ingots whether in transit or staged, while the Hub inventory and free quantity remain physical. Ore also accounts for crafting and mixed commitments. Return liabilities reduce unloading space. At a full or unavailable dock cargo stays on the carrier until a real return claim can be consumed.

The active job receives a staged bill only at its matching pose with the exact generation and job. The launch permit binds the worker and transfers the existing onsite material into the guarded receiver and mixed buffer locally. Escrow, builder assignment, power, cancellation and paid retirement retain their existing guards. No second withdrawal, synthetic refund or shortened build. The prior job's accounting can close while a verified unrelated flight is moving. A pending active cancellation stops new dispatch and waits for any unrelated trip to finish before using the same carrier.

Individual E orders take their first authorization sequence. Ctrl+E assigns remaining numbers in placement order. Valid in-flight missions finish first. At the next departure recover the oldest canceled deposit before serving the oldest eligible bill, ore first on mixed orders. Invalid destinations and temporarily ineligible plans do not consume a builder slot. A waiting supplied plan does not prevent more freight while the builder works. Promotion needs the original builder home and a free carrier for the guarded handoff. Coverage still gates delivery. There is no independent range, new drone, battery, storage upgrade or destroyed-building reconstruction.

## Verification scope

|Checkpoint|Commit|Tree|
|---|---|---|
|Custody runtime|979fc89a675ab7a2d75b8659802b9ed1480c9f91|9179e66ee28aed64b12da0d1359647ab9be07b47|
|Custody tests|8df0bb42b7a8ab22ec7bf46b5194817f295e9657|e79058f1bb81d46fd77c4cd10f899ac6bd2b6f3c|
|Integrated runtime|9765a03608904766a98ce885a5dbcab0ff6c9c54|2b2dc54808c439925d28b324c4a206cdff992c1d|
|Integrated tests|ad2ddaab23ef7e9b91f5376bdd1e27bd11483dc6|20160ee8574785a23b4b5ec42e9d7e932c7abf40|

Rendered Godot 4.6.2 stable 71f334935, Windows Forward+ D3D12, Jolt, existing NativeGodotCollector with separate fresh import and test projects per run. Normal P5C scene selection in disposable copies only. Both streams, ordered expected markers, exit status, window and logs were checked. No tracked project or gameplay resource serialization changed.

- Pilot1 and Gate2 passed K01–K09 on prerequisite inputs before automatic scheduling. Guard3 passed eight unchanged safeguards. The committed fixture scene trims one trailing blank line. Gate3 reran all nine on the final candidate. The fixture freezes only plan selection for isolation. K02–K05 observed an active five-ingot Press, canceled one delivered ingot with nine at the Hub and one of those nine still reserved for C, physically recovered B to ten, then built C, ending at nine with six committed. K07 recovers ore after marker removal. K09 adds 24 fixture-only ingots to fill all 40 slots, observes cargo waiting and crafts two ore into one ingot to create space.
- Logistics1 passed the initial 13 checks. Logistics2 passed L01–L14 including delivery during construction, a live cargo token across retirement, replacement safety, authorization priority, later funding, outage, cancellation during active construction and the promotion boundary. This version checks the saved route on arrival and recovers a promoted deposit canceled before queue admission.
- Final targeted accepted reruns were Guard4 (8), Camera1 (12), Edge1 (10) and Corners2 (12). They include duplicate and invalid binding safeguards, camera, OP05, all eight turn orientations, reverse insertion, Extractor flow and backpressure. Four suites / 42 sections, no new credit. No full historical rerun or new genuine F5 result.
- tools/industrial_warfare_custody_provisional.csv is one suite / nine sections. tools/industrial_warfare_logistics_provisional.csv is one suite / fourteen sections. Total two distinct provisional suites / 23 expected sections. Repeats, probes and earlier revisions add no credit. The accepted manifests remain unchanged.

Retained unsuccessful attempts include the Guard1 placement miss and failed follow-on assertions, Gate1 and Guard2 import errors from inherited fixture names (corrected), Before1 placement miss, and Corners1 failing T03 on an individual order after a blocked preview, despite exit zero. The unchanged corner rerun passed. Input targeting can be intermittent. No exact cause established for the misses. Both successful timing probes request window focus.

Evidence directory `E:\GameDev\Industrial-Warfare-Regression-Evidence\C48-0f9877d789614b779c90da3ec7b34510`. See verification.txt, frames.txt, per-case Import and Test logs, projects.sha256 and evidence.sha256. The latter hashes to 1F507202031A2E3053F2D5FF7F87EE003AEE3013DA0E7017BE7AA8D4D88710CE. Inputs, expected markers and raw samples are retained under `E:\GameDev\Industrial-Warfare-P01-Staging\C48-0f9877d789614b779c90da3ec7b34510`.

## Matched rendered comparison

Before2 and After1 used identical observer, scene, normal P5C project configuration and five placements. The sequential copy came from the 1,324 accepted Corner-Retest-F5 inputs, verified before adding the observer. The candidate changes only construction scripts and two new test pairs. Both used 15 ingots, one carrier, one builder, unchanged costs and work times, and canceled the westernmost belt at ten seconds of Press work. The baseline canceled a pending plan. The candidate canceled a physical deposit. After retirement the observer put one probe ore into the first completed belt and required downstream receipt. This measures completed conveyor operation, not sustained production or combat.

|Observed measure|Sequential|Independent|
|---|---:|---:|
|Authorize through final rearm, wall seconds|65.551|51.293|
|Physics frames at 60 Hz|3,933|3,077|
|Carrier idle or docked, seconds|43.85|25.08|
|Builder idle or parked, seconds|24.65|10.38|
|Peak waiting deposits|0|3|
|End Hub / committed ingots|7 / 8|7 / 8|

The observed route finished 14.26 seconds earlier (21.8%). Idle totals sample flight and controller state, excluding travel. Times below are observed physics frames after authorization divided by 60, rounded to hundredths. Arrival means a loaded carrier became empty at the target, start is first observed CONSTRUCTING, end is first observed completed building. The last row includes the final builder return only in the overall duration.

|Site (x,z)|Sequential arrival / start / end|Independent arrival / start / end|
|---|---|---|
|Press (1.5,1.5)|4.17 / 11.07 / 29.17|4.10 / 11.00 / 29.10|
|Belt (−4,1)|Canceled before delivery|12.70 / canceled before work|
|Belt (−3,1)|34.97 / 38.57 / 40.57|16.00 / 34.50 / 36.50|
|Belt (−2,1)|45.07 / 49.27 / 51.27|19.90 / 40.50 / 42.50|
|Belt (−1,1)|56.37 / 61.27 / 63.27|27.70 / 47.00 / 49.00|

Each cell below gives mean FPS / p95 frame ms / worst frame ms. Sampling used frame_post_draw on one Windows machine. The reserved bucket covers non-working frames with outstanding ingot claims. The cancellation window covers three seconds after X, including recovery activity in the candidate. Other recovery frames can fall in the loaded or multiple-supplied buckets. The two transition frames after exiting Build are retained in frames.txt but excluded below.

|Phase|Sequential|Independent|
|---|---|---|
|Normal idle|118.78 / 8.53 / 24.89|118.40 / 8.43 / 25.00|
|Build entry|84.33 / 8.46 / 465.61|87.96 / 8.43 / 398.85|
|Placement|120.01 / 8.98 / 30.06|120.01 / 8.52 / 26.74|
|Pending|120.00 / 8.43 / 8.75|120.00 / 8.44 / 8.72|
|Authorized other|118.78 / 20.07 / 85.53|116.10 / 29.80 / 84.28|
|Reserved|121.36 / 18.30 / 23.25|120.04 / 18.98 / 32.46|
|Work other|111.88 / 32.23 / 141.96|108.33 / 33.07 / 148.77|
|Loaded during construction|—|108.82 / 36.18 / 42.51|
|Multiple supplied|—|106.88 / 35.96 / 145.39|
|Cancel / recovery window|110.58 / 34.15 / 39.05|108.96 / 37.19 / 42.15|
|Completed transport|120.28 / 8.48 / 9.56|120.53 / 8.54 / 9.46|

The candidate retained substantial entry and work stalls. The samples do not establish a rendering speedup, subjective smoothness or scaling to a large factory. Plant1, HUD overlap and opening hostile pacing remain separate issues.

## Combined genuine F5 exercise, pending developer results

Open the project.godot listed below in Godot 4.6.2 and press F5. Use a fresh run with normal radius 9, generation 12, preparation 120 s, 15 ingots and no ore. The normal enemies remain enabled. No harvesting, crafting, power changes, instant build, test scene or injected input is needed. The dormant tests are not the entry scene.

1. Press B and use P if needed for Blueprint. Select 8 fresh, no rotation, and click the Press center (1.5,1.5), 0°, five ingots, 18 seconds of work. Select 5 fresh and tap R three times (270°, east). Without Shift, place four belts in this order at (−4,1), (−3,1), (−2,1), (−1,1). Each costs one ingot and takes two seconds. Coordinates are world X,Z at ground level. Confirm the Press and all four belts before Ctrl+E. All nine ingots are affordable.
2. Press Ctrl+E once. Stay in Build. Watch the first delivery, then the builder working at the Press as the carrier supplies separate belts. Look for two or more “Supplied” labels. In Logistics2 the first two were supplied about five work seconds into the Press with eight Hub ingots. The benchmark reached three waiting sites.
3. With the Press still working, around ten seconds of Press progress, point at the westernmost supplied belt (−4,1) and press X once. The marker goes away. The carrier may finish its current trip before returning to that cell to collect the ingot and physically take it to the Hub. Check that Press progress continues and there is no instant refund. Other pickups can mask the one-unit increase. The builder must still return home between jobs.
4. Press B to follow if desired. Expect one Press, three consecutive east belts at −3, −2 and −1 on z=1, no belt at −4, no remaining claims or cargo, seven Hub ingots, eight committed and zero Hub ore. Check responsiveness, placement, camera motion and any hitches. Report A–G with the first divergent coordinate or state. If combat interrupts, record the affected checks as incomplete. No defended factory exercise is requested.

A–G cover joint authorization, concurrent physical delivery, multiple waiting deposits, independent cancellation, physical recovery, remaining completions and balances, and responsiveness. Only the developer can grade these genuine F5 observations.

Project `E:\GameDev\Industrial-Warfare-P01-Staging\C48-0f9877d789614b779c90da3ec7b34510\Logistics-F5\project\project.godot`

- Logistics-F5.sha256 — 4A5AAF03212F9BD2C4F0371EA301D5AFBAFA56B047ABA271851B470EDD973D26 (1,329 inputs).
- Corner-Retest-F5.sha256 — 1633F99451B2CBF7D49A4B5DB3577011AF018D07D4E2D03D606147B5B6E79C17 (1,324 inputs).
- project.godot SHA-256 — 63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F.
- Logistics-vs-Corner.txt lists seven changed scripts and five additions (freight script and two dormant test pairs). Final rendered copies matched all candidate inputs. The imports generated 43 extra UID files per copy. After1 additionally had the two observer files, observer UID and sample output. None of those extra files are in the F5 project.

Keep the historical 4.5 and controlled 12 configurations intact. Neither was used for this exercise. Rollback would require separate approval to revert the package in reverse dependency order, preserving prior history and evidence. No new persistent save schema. Await genuine F5 observations and explicit acceptance before any inventory promotion or subsequent implementation.
