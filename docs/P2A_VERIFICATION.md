# P2A • Starter ore delivery

**Accepted at `fcd3419f44d381c32389bf46654d07716f154d8d`**, tree `82c11f253d4cbfd256e8fb393ef11ac5c6ed4cd5`. The developer reports all required genuine F5 checks passed, including movement, independent camera, collision, harvesting, physical cargo, explicit and partial deposits, construction, cancellation and route protection. The initial movement issue was operator error. No runtime correction is required. Overlapping construction and production debug panels are deferred UI work.

The original pre-acceptance automation record and checklist follow. The new [P2A inventory](../tools/industrial_warfare_p2a_isolated_accepted.csv) counts one scene, `tests/p2a_supply_test.tscn`, and ten expected sections. Its script declares A01–A10 and requires ten passes. The preserved P2A03 run contains those ten labels in order and the completion marker. The marker and developer F5 are not extra sections. Historical production 112/1475 + legacy 4/61 + U1A 4/28 + U1B 5/18 = 125/1582. Adding P2A gives **126 distinct accepted suites / 1,592 expected sections**. Focused reruns add no inventory.

[Master Game Design v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md) is the consolidated reference. [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) governs this slice. [P1](P1_OPENING_ECONOMY_FEASIBILITY.md) is accepted.

## Runtime and isolation

Development started at `192005fa2b420e453d9aa7acd50fc86eb1bdcd40` and advanced by fast-forward to `b5a157ca9064986e5c8eebcfa8ce0c648727da4b` (tree `a8c5a1915058c44ad07872362a9b2a8be39ed5cb`). The accepted runtime is the commit introducing this report. Identify its exact commit and tree in the external handoff.

- The new inherited scene `res://scenes/core/main_gameplay_p2a.tscn` adds a ground commander, HUD and the relocated deposit. Its runtime duplicates the resource definition locally, enables infinite extraction and uses existing Test Ore. The finite node, item resources and U1B scene are unchanged.
- The disposable P2A configuration changes only `run/main_scene` to that scene (blob `fab694c29c1bc5be5e80708aed8d3f8ef34c4758`). The branch retains the U1B configuration. For a fresh reproduction, copy the candidate's tracked files into a new isolated project and apply that entry only there. No generated metadata, global input settings or historical manifests change.
- The actor moves at 4 units/s. Reach requires the first unobstructed surface within 1.5 units. The protected west lane reserves the P1 walk, approach rays and capsule clearance. Placement also checks the commander position. This conservative rule can reject a footprint even if a detour exists.
- Scene guards admit P2A to the existing authority, driver, construction jobs, interaction, destruction and drone paths. A local hold issues one ore every three uninterrupted simulation seconds, capped at eight. Only actual yield counts. The actor checks issued ore against cargo plus authorized receipts. No grid or battery dependency.
- The existing reservation helper validates the real Hub revision, exact per-item balances, total and claims. A synchronous deposit debits only the accepted amount. Space covers both pending pickup returns and explicit claims without double counting. Ingot-only conservation and custody snapshots exclude authorized ore and its revision increments. Stale or rejected input retains cargo.
- No ore spending, crafting, mixed construction, new logistics or power systems. Roll back for play by opening a fresh copy of the accepted U1B runtime `edbb440cdb6b2cf397dc439eff8a81f6d325647d` with its original configuration. No save migration.

## Rendered automated evidence

External staging and evidence batch `C48-32b22bef81344c63be3a10ae5982cdeb`. Godot 4.6.2 Stable, D3D12 Forward+, normal timing. Fresh copies, redirected application and temporary storage, C4.8 native observation with the previously used bounded module lookup retry. Historical runs used the prior focused observer where needed for generated connection names and quiet-window closure. The collector and manifests in Git are unchanged.

| Attempt or profile | Checks observed | Project configuration blob | Closure |
| --- | --- | --- | --- |
| P2A03 | A01–A10, 1 subsequently accepted suite | `fab694c29c1bc5be5e80708aed8d3f8ef34c4758` | Natural, 34.696 s |
| B1–B5 | 5 U1B suites, 18 sections | `548f946658b64b966a4001e3fefbad9a650ef0a0` | Natural |
| P03, P04, P05, P06retryretry | 4 U1A suites, 28 sections | `38fe5557a3fe88f7c60bb2343386b3509bf057a3` | Controlled |
| P02, P08, P09 | 3 production suites, 54 sections | `8cddcd7737b7c7a1240ec6104892ec01c561f700` | Controlled |
| P10 | 1 legacy suite, 16 sections | `448ebf3578229d3d030289f825157060b0128681` | Controlled |

The focused 13 suites / 116 sections are a subset of the prior **125 suites / 1,582 expected sections**. No full historical rerun. Timings, process identities, transcript hashes and closure events are in each attempt's observer journal. Counted runs have ordered completion markers, matching normalized engine and console logs, empty stderr and both exit codes zero.

- A01–A05 cover starter stock, finite and infinite yield, camera-independent physical traversal, collision, facing, range, 2.9/3 seconds, interruption, duplicate input, four ore plus 15 ingots, eight carried, stale requests, 39/40 partial credit and a full Hub.
- A06–A08 cover placement exclusion, route rejection, concurrent sealed work, completion, rearm and loaded cancellation with three protected return spaces. A09–A10 cover changed targets, invalid items, focus loss, foreign cargo, unauthorized stock, unpowered harvest, feedback and Extractor preview.
- The fixture disables the enemy after startup, uses deterministic deltas for boundaries, drives physical motion and repositions for transaction setup. A10 runs through the physics loop. Input methods are exercised programmatically. Genuine keyboard feel and F5 remain developer checks.
- P2A01 import rejected an unsupported Rect2 method. An intervening shell preparation error launched no engine. P2A02 passed eight sections. Before P2A03, the commander and test alone gained additional validation and coverage. B1–B5, P02 and P05 ran before those successor-only additions. Shared code was identical.
- P06 and P06retry imports exited with Windows code `0xC0000374` and no script diagnostics. Cause unresolved. Both are excluded. The third fresh import used identical inputs and its run passed. P03 and P06 failed strict transcript matching on the previously reviewed one and three generated node labels respectively. The prior focused observer recognized those labels and all ordered sections passed. No label earned section credit.

## Genuine developer F5 checklist

Use the isolated P2A project from the handoff in Godot 4.6.2. Press **F5**, leave the enemy enabled, use normal speed and start fresh per row. Record PASS, FAIL or unobserved with the first discrepancy. Do not edit inventory.

1. **Travel.** Confirm cyan commander west of Hub, two drones, 0/8 cargo, 0 ore and 15 ingots in 40 spaces. Use **WASD** and wheel to move and zoom the camera. **Arrow keys** move and face the commander independently. Walk left to X ≈ −8.4, then up to Z ≈ −2. Confirm collision and no remote harvest from moving the camera.
2. **Hold and transfer.** Hold **F** at ore. Release before three seconds for no yield, then hold 12 seconds for four. Walk down and right to the Hub. Proximity alone gives nothing. Tap **G** for 4 ore, 15 ingots and empty cargo. Holding G cannot repeat. Switch the generator off with the HUD button and confirm another harvest still works.
3. **Capacity.** Hold **F** for 24 seconds to fill eight and confirm it stops. Deliver three full loads in a fresh world for 39/40. Bring eight more and press **G**. Expect one accepted, seven retained. Press again and confirm full-Hub feedback with no loss.
4. **Construction.** Carry ore to the Hub. **B**, **3**, **P**, left-click a clear covered Storage site near (−4, 1), **Ctrl+E**, then right-click out of placement. Press **G** during work. Confirm one deposit, two returning drones, 12 ingots after completion and no accounting fault. Repeat on a fresh run and hover the loaded mission's site, then press **X** to cancel. Confirm 15 ingots after return.
5. **Access.** With **B**, **3**, aim across the west lane near (−8, 1). Expect invalid placement and no site or debit. **1**, **R** three times should allow an Extractor preview at (−6.5, 1). Right-click out and repeat the walk. Confirm interactions are suppressed during placement.

The developer completed this checklist. P2B is authorized separately and remains outside P2A acceptance.
