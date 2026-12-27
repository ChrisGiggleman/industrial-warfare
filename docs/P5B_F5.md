# P5B controlled F5 review

Open the following disposable project in Godot 4.6.2 stable. Wait for import and press F5.

`E:\GameDev\Industrial-Warfare-P01-Staging\C48-73335dea0c344f16800632c887a003b4\P5B-F5\project\project.godot`

The two hostile prototypes are disabled. Electrical coverage is 12 and generation is 12. The Silo supply radius is independently 6. Slot 9 replaces the inactive turret entry only in P5B. The controlled scene includes a finite receiver for testing J. No ammunition is supplied at startup. Allow time for the physical queue. The longer automated two-Press scenario took about 22 minutes on this machine.

## 1. Make construction stock

Use arrows to move and WASD for the camera. From home go west to the protected lane at X = −8.4, then north to Z = −2. Hold F for four ore and return by the same lane. Press G at the Hub. You should have 4 ore and 15 ingots.

B toggles Build. P switches between Direct and Blueprint. Use Blueprint for this review. Select the listed key, then press R three times for 270° or leave at 0°. Left-click the centers below. Use the preview X and Z. Keep Shift released. Before planning the line, place just one Silo at (4, 1) with 9. Hover and press E, then X during powered work. Wait for returns. Confirm 4 ore and 15 ingots. This is the only cancellation check needed.

Now place both tables of plans in order **before** authorizing anything. Use E over each of the first three plans only. B exits Build while the queue runs. If an adjacent placement is rejected, verify its center and orientation and report the positions of neighboring plans.

| Key and piece | X, Z | Angle | Ore and ingots spent | Hub ore / ingots after settlement |
|---|---|---|---|---|
| 1 Extractor | −6.5, 1 | 270° | 2 and 3 | 2 / 12 |
| 4 Smelter | −3.5, 1.5 | 0° | 2 and 4 | 0 / 8 |
| 5 Belt | −5, 1 | 270° | 0 and 1 | 0 / 7 |

After placing both tables and authorizing only these three, wait for eight Smelter ingots. Exit Build. From the west lane follow Z = 0 east to (−3.5, 0) on the north side of the Smelter. Press U to take eight ingots. Retrace the lane to home and press G. The Hub should now show 0 / 15. If you collected fewer, repeat for the difference. Keep the Smelter output disconnected until this deposit is complete.

## 2. Build and feed the Silo

These are the remaining plans to place up front. After depositing the eight ingots, re-enter Build and press Ctrl+E to start the remaining jobs. The two Silo plans can coexist. The second Silo is deliberately unfed so you can check fallback without a second factory.

| Key and piece | X, Z | Angle | Ingots spent | Hub ingots remaining |
|---|---|---|---:|---:|
| 8 Press | 1.5, 1.5 | 0° | 5 | 10 |
| 9 Silo A | 4, 1 | 0° | 3 | 7 |
| 9 Silo B | 4, 5 | 0° | 3 | 4 |
| 5 Ammo belt | 3, 1 | 270° | 1 | 3 |
| 5 Ingot belts | −2, 1 then −1, 1 then 0, 1 | 270° | 3 | 0 |

- Each Silo starts at 0/16 and requires ten powered seconds, plus physical delivery and travel. The Hub ends at 0 ore and 0 ingots.
- The Press uses two power while working and makes four rounds per ingot. Watch the eastbound belt fill A to 16/16. B stays empty. Excess stock waits upstream. Both Silos draw zero operating power.
- Toggle generation off. Press progress should stop. Stored rounds remain available and passive belts can still move rounds already made.

## 3. Inspect regional delivery

The cursor points to a ground location. The supply display identifies the nearest stocked Silo and the number of eligible stocked sources. With A stocked, hover near B. A should still serve that location because the centers are four units apart. Hover near (−3, 1) and press J. Expect unavailable and no receiver increase. Hover back over B and press J once. Expect a transfer from A and a receiver increase of exactly one. A may refill quickly from its belt. Restore generation and check that the line replenishes A.

J moves one physical round per discrete press to a test inventory that holds 64 rounds for the session. It neither fires nor returns stock. Use a fresh session if full. The normal scene does not include this receiver. Exact ties, partial quantities, replay, stale requests and destruction are exercised separately by the rendered fixture.

Report Silo cancellation, construction, manufacturing, storage, full-line behavior, outage, regional selection and receiver accounting. Include any unexpected behavior and whether you accept P5B. No repeat of the full P5A.1 checklist is required.
