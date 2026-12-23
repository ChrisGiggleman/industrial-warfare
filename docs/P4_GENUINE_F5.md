# Combined P4A and P4B developer F5

The developer passed all three runs and [accepted both milestones](P4_ACCEPTANCE.md). These are the original reproduction steps. Use Godot 4.6.2 stable, Forward+ on Windows. Import this disposable project in Project Manager, wait for import, open the editor and press **F5**. Confirm the main scene is `res://scenes/core/main_gameplay_p4.tscn`. The tracked project still starts U1B.

```text
E:\GameDev\Industrial-Warfare-P01-Staging\C48-b9084faf5a45f0e0d4d0c6a8294baa4e\P4-F5\project\project.godot
```

Use **F8** then **F5** for a fresh run. Record each result, any interference and the first unexpected balance. The controlled automated worlds disable the moving test enemy. Live play retains prototype threats and overlapping debug panels.

## Controls for these checks

- Focus the game. **Arrow keys** walk the cyan commander. **WASD** moves the camera independently. Leave placement and clear UI focus for physical actions. Stand within 1.5 units of a clear face.
- Hold **F** at the deposit for three uninterrupted simulation seconds per ore. Releasing early loses unfinished progress. **G** at the Hub transfers what fits. Check cargo and press again after a conflicting inventory change.
- **C** at the Hub starts one attended batch. Stay there for six powered seconds. **V** cancels and releases both ore. Walking away also cancels. Use **Turn generator OFF / ON** on the construction panel to test power.
- **U** takes available output from the nearest eligible completed machine up to eight total. **Shift+U** takes one. If the belt empties the Extractor, hold the key until the next yield, then release and press again. Release early to withdraw the request. One ore or ingot stack only. Deposit before changing material.
- **B** toggles build mode. Default slots **1** Extractor, **3** Storage, **4** Smelter, **5** conveyor belt, **8** Press. **R** adds 90° per press. Check the actual preview angle. **P** toggles Direct and Blueprint. **Left-click** a valid preview. Direct requests work immediately. A blueprint waits for **E** over the site or **Ctrl+E** for all. In build mode point at an unfinished site and press **X** to cancel. **Right-click** exits placement. Wait for each mission to retire before the next.

## Run 1 — Start, automate and expand

Positions are world (X, Z) centers. East adds X, north subtracts Z. Use the Hub at (−4.5, 3.5) as the grid reference. Start at (−6.6, 3.5), cargo empty. Walk west to (−8.4, 3.5), then north to (−8.4, −2) beside the ore. Harvest four, retrace south and east to home and deposit.

| Action | Placement and expected result | Settled Hub ore / ingots |
| --- | --- | ---: |
| Start and harvest | Four in cargo after 12 seconds | 0 / 15 |
| G | Empty cargo | 4 / 15 |
| 1 Direct | (−6.5, 1), 270°, three R from zero. Output faces east. 12 powered seconds | 2 / 12 |
| 4 Blueprint | (−3.5, 1.5), 0°. Check dormancy, then authorize. 16 powered seconds | 0 / 8 |
| 5 Direct | (−5, 1), 270°, east from mine to mill. Two powered seconds | 0 / 7 |
| Return two factory ore | Shift+U twice at west face, G at home | 2 / 7 |
| Return four factory ingots | Shift+U four times at north face, G at home | 2 / 11 |
| 4 Blueprint and authorize | (−4.5, 6.5), 0°. Second Smelter completes | 0 / 7 |

Each machine needs two separate physical deliveries before work. Observe ore appearing about once per second, crossing the single belt and entering the mill. Each pair yields one ingot after two processing seconds. Wait for at least four ingots. The Hub stays unchanged until G. Approach the mine via the west bend at (−8.4, 1). For the mill continue north to (−8.4, 0), then east to (−3.5, 0). Reverse each walk home. Check that the commander cannot take ingots while carrying ore. The second mill proves affordability and has no dedicated feed.

For a longer check, let the line fill. Expect 100 output, 50 input, one belt ore and 50 mine ore, then no new yield. Take eight ingots and check restart. Five eight-unit trips with G move the Hub from 7 through 15, 23, 31, 39 to 40, leaving seven carried. At (−1.5, 4.5) authorize a Press, cancel while loaded and try G. The return space stays protected. Expect 40 and seven carried after return. Complete the Press instead and G accepts five, leaving two.

## Run 2 — Interrupt and recover

Repeat the four-ore supply. Place the Extractor as a blueprint. Cancel once before funding, then repeat and cancel during the first flight, after ore delivery and during powered work on separate attempts. Wait for returns each time. Expect 4 / 15, no usable machine and no extra refund. Try E twice on a single site. Confirm only one mission. Finish the Extractor, then try the Smelter in Direct mode and interrupt power during work. Expect a frozen clock and one completion after restoration. Construction takes seven of twelve units. Attended crafting uses one spare unit when funded. Existing completed production has no operational power bill.

## Run 3 — Recover from zero

On a fresh start build three authorized Press blueprints in order at (−4.5, 0.5), (−1.5, 3.5), (−4.5, 6.5). Each spends five ingots. Check 0 / 10, 0 / 5, 0 / 0. Return eight manual ore (24 seconds) and G for 8 / 0. Try C then V for unchanged stock. Complete three separate C batches for 6 / 1, 4 / 2, 2 / 3. Check that a Smelter cannot be funded. Clear any unfunded plan. Authorize the first Extractor at the Run 1 pose. Confirm 0 / 0 and real ore appearing in the machine.

Report each run separately. See [automated evidence and limits](P4B_VERIFICATION.md). No P5 change is part of these checks.
