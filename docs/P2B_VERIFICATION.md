# P2B • Attended Hub crafting

**Formally accepted at `d76ff890d52aea159edd379b2ccb8db1c3eec268`**, tree `9811d2528ddfbb6d9e9a4cc18cedfa0aefa0f35c`. The developer accepted the published implementation, automation and all six genuine F5 checks. Physical supply, attended cancellation, interruption and restoration, full-Hub crafting, concurrent construction and recovery from zero all passed. This is developer-reported gameplay evidence.

The [accepted P2B inventory](../tools/industrial_warfare_p2b_isolated_accepted.csv) records H01–H08 and R01–R03. Historical production 112/1475 + legacy 4/61 + U1A 4/28 + U1B 5/18 + P2A 1/10 + P2B 2/11 = **128 distinct suites / 1,603 expected sections**. F5 and focused reruns do not add suites.

[Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) governs this implementation under [Master Design v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md).

## Scope and accounting

Base `8d87cac19dec9ac81a789c2eaa0d46f78dfb5021` records [P2A acceptance](P2A_VERIFICATION.md) at `fcd3419f44d381c32389bf46654d07716f154d8d`. The P2B runtime is the commit introducing this report. See the external handoff for its commit and tree.

- `main_gameplay_p2b.tscn` inherits P2A. Its Hub inventory specializes the existing InventoryComponent. The craft controller and HUD are local to this scene. No editor metadata, historical resource, accepted test, manifest or branch launch configuration changed.
- Press **C** at an unobstructed Hub face. A single batch holds two unclaimed Hub ore in place. The same physical inventory reports the reservation separately from drone claims. Carried ore cannot fund the recipe. **V**, focus loss or lost proximity releases the claim and resets progress.
- One secondary consumer uses one unit of remaining generation from the existing allocator after construction. With 12 available, seven construction units and one crafting unit leave four. The existing construction allocator reports spare generation before this secondary use. A missing grant pauses the clock while retaining the claim. Restore the generator from the construction panel.
- After six powered simulation seconds a synchronous transaction checks attendance, token, ledger, revision, grant and net capacity. It replaces two ore with one ingot and increments the inventory revision once. A full Hub becomes 39/40. Outstanding physical returns remain protected. With one ore and no room, spend ingots on valid construction to free space.
- The ledger retains cumulative ore receipts for commander conservation. Hub ore equals receipts less twice the completed batches. Initial ingots plus completed batches fund stock, physical construction custody and expenditure. Immutable retirement entries retain the crafted count at settlement. No new starting grant, mixed spending or Extractor activation.
- Roll back for gameplay by selecting an isolated copy of the accepted P2A checkpoint and its documented launch configuration. No save migration. The overlapping production and construction debug panels remain deferred.

## Automated verification

Rendered Godot 4.6.2 Stable, D3D12 Forward+, normal timing. External evidence and staging batch `C48-8c931e8b1af347209228ce927343ccdb`. The disposable P2B configuration changes only `run/main_scene` to `res://scenes/core/main_gameplay_p2b.tscn` (configuration blob `348c04145e525d170b4cb76477f9a7a0d0ddeb38`). Each run used a fresh tracked-input copy plus the candidate files, isolated application data, temporary paths and import cache. The C4.8 observers checked engine identity, window, exits and streams. Per-attempt files retain raw transcripts, expected lines, input hashes and observer journals.

| Accepted P2B suite | Expected and observed | Evidence |
| --- | --- | --- |
| `tests/p2b_craft_test.tscn` | H01–H08, 8/8 | Natural exit in 52.707 s. One ore, duplicate starts, stale requests, unauthorized writes, remote and early completion denial, late cancellation, power interruption, replay, second batch, full capacity, simultaneous cancellation returns, 7+1 grants and history. |
| `tests/p2b_recovery_test.tscn` | R01–R03, 3/3 | Natural exit in 171.564 s. Three completed Press jobs spent all 15 initial ingots. The commander walked to ore, harvested eight, returned and deposited. Three separately initiated batches left two ore and three ingots. |

Both fixtures disable the enemy after real startup. H uses deterministic harvesting for setup, real physics ticks for crafting and a deliberate equal-total inventory corruption to verify rejection. R starts recovery at zero Hub materials and empty cargo through real spending. Its 24 seconds of harvesting plus 18 seconds of crafting exclude travel, construction and input. No resources are injected into recovery. This establishes the future bill only.

### Focused compatibility

| Profile | Selection | Suites / sections |
| --- | --- | --- |
| P2A | A01–A10, historical successor configuration | 1 / 10 |
| U1B | B01–B10, core, recovery and factory | 3 / 10 |
| U1A | P05, physical capacity and return | 1 / 2 |
| Production | P02 escrow and allocation, P08 recovery | 2 / 42 |

All nine counted suites produced ordered markers and completion lines, empty stderr, matching normalized engine and console logs, and zero engine and wrapper exit codes. Input and evidence hashes were rechecked. P2A and B1–B3 exited naturally. P02, P05 and P08retry matched the strict historical transcript rules and used verified controlled closure. The first P08 import exited with Windows code `0xC0000374` before testing, without script diagnostics. Cause unresolved. That attempt remains preserved and excluded. P08retry used identical inputs and passed all 24 sections including 29 subtrials.

This selection exercises shared scene admission, custody, power, retirement, demolition and recovery. It reuses the historical configuration blobs documented in [P2A verification](P2A_VERIFICATION.md) and the approved pilot sequences. No full historical rerun. The 7 suites / 64 sections are part of the accepted 126 suites / 1,592 expected sections. P2B adds only the two isolated suites above.

## Genuine developer F5

Open the isolated P2B project listed in the handoff and press **F5**. Leave the enemy enabled, speed normal and inventory untouched. Use fresh starts for independent checks. Record discrepancies or unobserved steps.

1. **Supply.** Use arrow keys to walk west then north to ore. Hold **F** for 24 seconds. Return south then east and press **G**. Expect 8 Hub ore and 15 ingots. **C** away from the Hub or with insufficient ore must fail.
2. **Attend.** At the Hub press **C** twice. Expect one reservation of two ore. Press **V** just before six seconds, then repeat and walk away. Both attempts must retain 8/15 with zero saved progress.
3. **Power.** Start again. Click **Turn generator OFF** during work. Progress freezes and the claim stays. Click **Turn generator ON** and stay nearby. Expect 6 ore and 16 ingots, with no automatic repeat. A second **C** batch yields 4/17.
4. **Capacity.** In a fresh world deliver 25 ore to reach 40/40. Start one batch. Expect 23 ore and 16 ingots, total 39. Deposit one carried ore to refill.
5. **Concurrency.** With Hub ore available, **B**, **3**, **P**, left-click a covered Storage site near (−4, 1), **Ctrl+E**, right-click out. Start **C** while construction is working. Check 7/7 construction and 1/1 crafting. Verify one output and normal retirement. Repeat and cancel the site with **X** while loaded. Confirm the exact ingot return.
6. **Recovery.** In a fresh world use **B**, **8**, **P**, left-click and **Ctrl+E** to complete three Press jobs at (−4.5, 0.5), (−1.5, 3.5) and (−4.5, 6.5). Keep Blueprint mode for subsequent plans and wait for retirement each time. Right-click out. Confirm empty stock, then deliver eight manually harvested ore. Complete three **C** batches and expect **2 ore / 3 ingots**.

Developer review is complete. P3 accounting is separately authorized in isolation.
