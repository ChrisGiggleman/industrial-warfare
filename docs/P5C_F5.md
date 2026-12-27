# P5C controlled developer F5 review

Import this fresh project in Godot 4.6.2 stable, allow import to finish and press **F5**.

`E:\GameDev\Industrial-Warfare-P01-Staging\C48-b66ab117afd2455e8701926bd99d8989\P5C-F5\project\project.godot`

Use a fresh session. Keep the game focused. Coordinates below are ground centers (X, Z). The controlled project selects P5C, uses the same disabled opening prototypes as the controlled P5A project and enables the approved 12-unit testing radius. Generation stays 12. The normal P5C profile keeps 4.5 coverage, ordinary opening timing and no J or Y. All costs, harvesting, crafting, drones, construction, machine timing, storage, power failures and combat remain in force. No starter ammo. No need to repeat the accepted P5A.1 or P5B lists.

## 1. Prepare a paid factory

**A1**. Use arrow keys to move, WASD for the camera. Walk from home (−6.6, 3.5) west to (−8.4, 3.5), north to (−8.4, −2). Hold F for six ore. Return by that lane and press G at the Hub. Expect 6 ore / 15 ingots.

**A2**. B toggles Build. P switches Direct and Blueprint. Use Blueprint. Select each listed number, press R three times for 270° from zero, then left-click the preview center. For consecutive belts keep the orientation. Keep Shift released. Silo stays on 9. The top-row 0 selects the added turret in Build, preserving slots 1–9.

Place **all ten** plans in this order before authorizing. Only the first three will be authorized individually. The balance column shows physical Hub stock after each job settles, including the two collection trips after job 3.

| Job | Key and piece | X, Z | Rotation | Cost ore / ingots | Hub ore / ingots |
|---|---|---|---|---|---|
| 1 | 1 Extractor | −6.5, 1 | 270° | 2 / 3 | 4 / 12 |
| 2 | 4 Smelter | −3.5, 1.5 | 0° | 2 / 4 | 2 / 8 |
| 3 | 5 Ore belt | −5, 1 | 270° | 0 / 1 | 2 / 7 |
| 4 | 8 Press | 1.5, 1.5 | 0° | 0 / 5 | 2 / 13 |
| 5 | 9 Silo | 4, 1 | 0° | 0 / 3 | 2 / 10 |
| 6 | 5 Ammo belt | 3, 1 | 270° | 0 / 1 | 2 / 9 |
| 7 | 5 Ingot belt | −2, 1 | 270° | 0 / 1 | 2 / 8 |
| 8 | 5 Ingot belt | −1, 1 | 270° | 0 / 1 | 2 / 7 |
| 9 | 5 Ingot belt | 0, 1 | 270° | 0 / 1 | 2 / 6 |
| 10 | 0 Turret | 4, −1 | 0° | 2 / 6 | 0 / 0 |

Hover jobs 1, 2 and 3 in order and tap E once over each. Exit Build with B. Wait for those three to complete and the Hub to show 2 / 7. Leave the remaining seven pending. If a preview fails, record the exact center, angle, rejection text and neighboring built versus planned pieces. Preserve the session details, particularly for (3, 1). The P5B placement interruption after early funding remains unresolved.

**A3**. With Build off, wait for eight Smelter output ingots. Walk west from home to (−8.4, 3.5), north to (−8.4, 0), east to (−3.5, 0). Press U for eight. Retrace the route, press G and confirm 2 / 15. Repeat for three more, using **Shift+U three separate times** and G at home. Confirm 2 / 18. If a load was short, collect only the difference. Keep the Press disconnected until both deposits.

**A4**. B to Build, Ctrl+E to authorize the remaining seven, B to leave. Watch one active job at a time. Expect physical delivery of both turret materials, then 15 powered construction seconds plus travel and retirement. No magazine or firing while planned or unfinished. Final Hub 0 / 0. The ten jobs use 6 ore and 26 ingots. The next manufactured ingot makes four rounds. Wait for 16/16 in the Silo and 4/4 in the turret. The new magazine starts empty but the first draw may occur before the first visible completed frame. Check idle Fire 0 and Shots 0. No Y yet.

## 2. Release one genuine hostile

**B1**. With power on and the magazine full, leave Build and tap Y. A single moving zombie starts at (8, −7), just beyond the seven-unit firing radius. It selects real structures, advances at two units/s and can deal ten melee damage each second. Another Y while alive must not add a second enemy. It can destroy infrastructure if left unopposed.

**B2**. Expect a living, clear target at or inside seven to lose 30 → 20 → 10 → 0 HP. One shot consumes one round and two electrical units on its firing tick. Expect three shots about one second apart, one kill and automatic refill from the Silo. The brief Fire value and magazine dips can be hard to see. Use persistent Shots and Kills as the primary evidence. Refill can mask a debit. Expect 4/4 again, zero idle demand and eventual 16/16. Record HUD readability.

## 3. Interrupt and recover

**C1**. Start full. Click **Turn generator OFF**, then tap Y again. Once the enemy is in range confirm No power, unchanged shot count and 30 HP. Promptly click **Turn generator ON**. Expect a single immediate eligible shot, then normal intervals. Check total Shots 6 and Kills 2 after the second kill. If possible switch off right after a shot and watch a missing round refill during the outage. Restore promptly. A missed one-frame observation can be reported as unseen.

**C2**. For two active guns, use the same session. With Build off, harvest two more loads of eight and six via the A1 route, depositing each. At home press C once per finished six-powered-second batch, six batches total. Stay near the Hub and keep focus. From 14 / 0 this gives 2 / 6. Plan 0 at (5, −1), 0°, E over that plan, then leave Build. Expect 0 / 0 and two magazines replenished from one finite Silo. Wait for both 4/4. Tap Y once more. Expect both guns to participate as range permits, only three additional hits total, and both to reload. The nearer gun may fire first. Check totals 9 shots and 3 kills if the earlier encounters succeeded.

**C3**. Last, use a fresh F5 session for a short dry start. Gather two ore, deposit and plan only jobs 5 and 10 in that order. Ctrl+E and exit Build. Expect 0 / 6, empty Silo and empty magazine. Tap Y. Even inside range the turret must remain empty with zero fire and no shots, while the living enemy closes and deals damage. Stop this disposable run after observing the attack. No need to rebuild the line. The separate rendered checks cover live resupply after a dry attack, alternate stocked Silo fallback, equal-priority contention and salvage. The single-line player setup cannot demonstrate switching between two stocked Silos. J transfers one real round at the cursor into a finite 64-round receiver and is unnecessary here.

Report A1–A4, B1–B2 and C1–C3 as observed, failed or interrupted, plus any unexpected placements, debugger diagnostics, losses or unclear indicators. Include shot and kill counts. Do not count an interrupted encounter as a pass or a confirmed defect. Explicit developer acceptance is still required. No permanent opening schedule, normal-radius layout or Hub defense expansion is being accepted here.
