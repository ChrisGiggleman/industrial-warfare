# U1B genuine F5 checklist

**Pending developer playthrough.** Candidate `edbb440cdb6b2cf397dc439eff8a81f6d325647d`. Open the U1B project in Godot 4.6.2 and press **F5** (Run Project). Confirm the U1B entry scene, 15 Hub ingots, capacity 40 and both drones home. Leave the enemy, simulation speed and inventory untouched. F6 and fixture results are separate.

Hotbar selections are **2 Large**, **3 Storage**, **5 belt**, **6 merger**, **7 splitter** and **8 Ammunition Press**.

Start a fresh F5 world per row. Use **WASD** and the wheel for the camera. Positions below are approximate **(X, Z)** ground targets relative to the same world origin. The Hub is at (−4.5, 3.5). Reselect a number to reset rotation. **R** turns 90°, **R×3** faces east for a belt. **B** opens placement, **P** toggles Blueprint, **left-click** places, **right-click** exits. Hover the site for **E** or **X**. **Ctrl+E** authorizes the single plan. Wait for retirement and both drones to return before placing the next job. Powered seconds exclude flights and outages.

| Check | Steps and expected observations |
| --- | --- |
| 1. Direct and planned | P off, **5** at (−4, 1). One automatic request, no instant belt. P on, **6** R at (−4, 6). Wait, confirm zero debit and zero work, then E. P off, **7** R×2 at (−2, 1). P on, **2** at (−2, 4), Ctrl+E. Bills in order are 1/2s, 2/5s, 2/5s, 8/20s. Each needs 7 power. Hub totals 14, 12, 10, 2. Try **2** at (−7, 3). Insufficient stock, no debit. X cancels. |
| 2. Cancellation and power | **2** over the Hub must be blocked. Plan at (−4, 1). X before authorization, then repeat with E and X while carrying eight. Confirm 15 after physical return. Rebuild and click **Turn generator OFF** while working. Expect grant zero, frozen progress and builder parking. **Turn generator ON** resumes the same job. Finish with 7 in Hub and one Large. |
| 3. Existing versus new | **5** at (−4, 1), then **5** R×3 holding Shift through the click at (−3, 1). Release Shift and click the first belt's conversion preview. Expect reciprocal links, same two belts, Hub 13. Repeat in a fresh world without Shift for automatic conversion. Only the new belt costs one. |
| 4. Bridge and junctions | **5** R×3 at (−4, 1) and (−2, 1). Plan the midpoint (−3, 1). No connection until authorized and built. Expect Hub 12. In a fresh world build **6** at (−6, 1), **5** R×3 at (−5, 1), **7** at (−4, 1), **5** R×3 at (−3, 1). Check merger output, splitter input and east output. Hub 9. |
| 5. Coverage and factory | Plan **5** R×3 at (−1, 1), authorize and expect coverage denial. X. Build **5** R×3 at (−5, 2) and (−1, 2). **8** direct must be denied. Plan **8** at (−6.5, 2.5) and **3** R×3 at (−3, 2), authorizing each separately. Press 5/18s, Storage 3/10s. Confirm Press → belt → Storage → belt without movement. Hub 5. |
| 6. Loss and rebuild | Build **5** at (−4, 1). In placement press **Delete**, left-click the belt. Hub stays 14. Empty wreckage blocks replacement until clicked in demolition mode. Exit demolition, rebuild, expect 13. Separately allow a normal hostile attack after preparation. Record damage, salvage and absence of a refund if destruction occurs. |

Record pass, fail or unobserved per subtrial with HUD, actual positions and debugger evidence. If the enemy intervenes, restart rather than changing its timer. Check cargo continuity only with genuinely produced items. The junction and factory layouts demonstrate connections and do not supply their own input. Never inject cargo or claim unobserved transfer, combat or fractional geometry as a manual pass.
