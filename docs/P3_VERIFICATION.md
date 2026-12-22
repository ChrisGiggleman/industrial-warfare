# P3 | Mixed construction accounting in isolation

**Formally accepted at `a37d9581c3bee4077a3ddc7bd7df7f4ba66609fd`, tree `c89f0b5a0d34ffe2b56dc7cb25f1129963feb3ac`.** The developer accepted the implementation, automated verification and focused reruns. All four genuine F5 compatibility checks passed, covering physical supply, attended crafting and power restoration, simultaneous construction and crafting, and physical cancellation recovery. Base and rollback reference [P2B acceptance](P2B_VERIFICATION.md) `18a8a575b75fcd7af1644e4aa930dc7d1f1efd75`, tree `c7cff21afbc975ca3fded9e41e6f1f3f294511e6`. [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) governs under [Master Design v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md).

## What runs

Only the three named debug test roots with the accounting script and their own P2B world admit mixed plans. The default U1B project, playable P2A and P2B configurations, original prices and real activation routes are unchanged. The guarded terminal step instantiates an inert receipt with footprint, health and an empty inventory for the existing destruction transaction. It has no extraction, smelting or combat behavior. P4 needs separate approval and live activation verification. Turret activation remains outside scope.

The ordinary authority pins the definition, material lines, quantities and duration. The reservation helper checks the complete map against unreserved Hub inventory and acquires both claims synchronously before queueing. Failure releases any first claim. Claims remain inside physical stock. A craft batch can reserve two other ore. Possession of an observed token alone cannot debit or release stock.

The existing driver moves the same logistics drone in two single-item trips. The extra load record binds the ore to the source, site, job, generation and worker. The drone picks up two ore at the Hub dock, delivers them to a protected site inventory and returns home. Ingots stay reserved until their normal pickup. The ordinary final load and the ore buffer must both be present for escrow. Only then can the existing seven-unit allocation and builder clock proceed. Both receipts commit once.

Before pickup, cancellation releases claims. Loaded or staged ore travels physically back to the source. With the second trip underway the existing ingot recovery runs first, then the same drone retrieves the ore before retirement. Deposits deduct outstanding return liabilities without double-counting actual space claims. Each ore pickup and return advances the real inventory revision once. Historical ingot snapshots exclude authorized ore movements and crafts. Hub ore equals receipts less twice completed batches, committed ore and the current load outside the Hub. Destruction recovers actual cargo only.

This implementation covers the canonical two-line bills with one load per line. It makes no claim about arbitrary splitting, other sources or concurrent construction missions.

## Rendered evidence

Batch `C48-5d0a66c71db7447726508ceea69f280a` under `E:\GameDev\Industrial-Warfare-Regression-Evidence` and `E:\GameDev\Industrial-Warfare-P01-Staging`. Godot 4.6.2 Stable, D3D12 Forward+, normal simulation timing and the native C4.8 observer. Each attempt used a fresh project, application data, temporary paths and import cache. The final 22 runs shared 1,164 inputs apart from the approved project configuration substitutions. Input hashes, output order and multiplicities, matching engine and console logs, observer hashes, zero exits and empty stderr verified. P3, P2 and U1B closed naturally. The historical observer closed the remaining suites after their completion markers.

| P3 scene | Run | Checks | Result |
| --- | --- | ---: | --- |
| p3_bills | M06 | 4/4 | Extractor 2+3, Smelter 2+4 with outage and resume, Turret 2+6, then real health depletion and no refund. Invalid definition, repeated authorization, unauthorized writes, stale callbacks and duplicate commitment denied. |
| p3_cancel | K02 | 8/8 | Ore shortage, pre-pickup, both flights, partial and full staging, powered cancellation, full Hub, partial deposit and simultaneous disjoint craft claims. |
| p3_recovery | Z02 | 6/6 | Three Press completions exhaust 15 ingots. Walk, harvest eight, deposit and craft three times. Smelter denied, exact Extractor bill spent once, both items empty and another request denied. No injection. |

The fixture checks physical totals, claims, staging, escrow and consumption on physics frames. R01–R03 replay P2B recovery. The [accepted P3 inventory](../tools/industrial_warfare_p3_isolated_accepted.csv) adds three distinct suites and 18 expected sections to 128 / 1,603. The new total is **131 suites / 1,621 sections**. Focused reruns add nothing.

## Focused compatibility

| Shared contracts | Suites | Sections |
| --- | ---: | ---: |
| P2A supply and P2B craft and recovery | 3 | 21 |
| U1B B1–B5 including routes, recovery and loss | 5 | 18 |
| U1A P03–P06 including clock, capacity and factory | 4 | 28 |
| Production P02 escrow, P07 power, P08 recovery, P09 integration | 4 | 64 |
| Legacy P10 production readiness | 1 | 16 |
| Timed Storage delivery and main-world salvage | 2 | 18 |
| Total reruns | 19 | 165 |

P08 included 29 subtrials. P03 and P06 retained the [known four informational connection label differences](U1B_FOCUSED_COMPATIBILITY.md). Section markers passed. Strict historical transcript identity remains unclaimed. The salvage contract includes two identical separators. This was focused coverage only.

Retained earlier attempts include M01 (type inference on import), M02 (assertion before driver dispatch), K01 (import crash with CSV diagnostics), and M05 (receipt lacked an inventory, causing quarantine and exit diagnostics). M03, M04, K01retry and Z01 were successful interim runs. Only final candidate results count above.

## Developer review

Use a fresh disposable [P2B configuration](P2B_VERIFICATION.md) for F5. Keep the original project unchanged.

1. Walk west then north with the arrow keys, hold **F** for 24 seconds, return south then east and press **G** at the Hub. Expect 8 ore and 15 ingots.
2. Press **C**, then **V** before six seconds. Expect unchanged totals. Restart with **C**, switch the generator off and on, and remain nearby. Progress pauses, resumes and ends at 6 ore and 16 ingots.
3. Use **B**, **3**, **P**, left-click a covered Storage site near (−4, 1), **Ctrl+E**, then right-click out. Press **C** during work. Check grants of 7 and 1 and one completion each. Repeat on a clear site and press **X** while loaded. Confirm the three ingots physically return.
4. Review the isolated reports for the mixed cases. F5 offers no new timed mixed route. P4 live activation is separately authorized.
