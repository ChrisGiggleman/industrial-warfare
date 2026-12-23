# P4A and P4B formal acceptance

The developer accepted both implementations, automated and focused results and all three genuine [F5 runs](P4_GENUINE_F5.md). This records developer results separately from the prior rendered collector runs. No new gameplay execution.

| Accepted runtime | Commit | Tree | Gameplay | Focused reruns |
| --- | --- | --- | ---: | ---: |
| [P4A](P4A_VERIFICATION.md) | `ac42d01a762f300385da9f0af8cf2066ebcca0f7` | `d0e8684ac3a2927e55f6aa8776cba06c09eb71f2` | 17/17 | 125/125 |
| [P4B combined](P4B_VERIFICATION.md) | `6182c87577870c85bb9db273c61fe9d02719e6aa` | `1bc4e6165d21715ce6ce840f9e6f473c588f6030` | 27/27 | 256/256 |

1. **Factory and expansion passed.** Four manual ore plus the starter 15 ingots funded the two machines and belt, leaving 0/7 ore/ingots. Two newly extracted ore and four newly smelted ingots returned physically and paid for another mill, leaving 0/7 again. The automated snapshot balanced 94 yields against 46 raw units, 23 ingots and two raw units collected.
2. **Cancellation and restoration passed.** Mixed loads physically recovered and powered work resumed after interruption.
3. **Zero-stock recovery passed.** Three paid Press jobs exhausted starter stock. Eight manual ore and three attended batches provided the exact 2/3 bill for a working Extractor.

## Accepted suite accounting

Configuration `p4` uses the listed runtime's tracked project.godot blob `548f946658b64b966a4001e3fefbad9a650ef0a0`. In disposable copies only, replace main_gameplay_u1b.tscn with main_gameplay_p4.tscn in the main scene path. Verified resulting blob `f664bf339e611ba70ec57eecc4e6cbe99b84a674` across all nine runs. The repository default remains U1B.

| New inventory | Test scene under tests/ | Saved run | Expected sections |
| --- | --- | --- | ---: |
| [P4A](../tools/industrial_warfare_p4a_isolated_accepted.csv) | p4_live.tscn | L08 | 3 |
| P4A | p4_alternate.tscn | J03 | 2 |
| P4A | p4_cancel.tscn | K02 | 8 |
| P4A | p4_zero.tscn | W01 | 4 |
| [P4B](../tools/industrial_warfare_p4b_isolated_accepted.csv) | p4_factory.tscn | S01retry | 9 |
| P4B | p4_pickup.tscn | N02retry | 4 |

Count each distinct scene once with its required transcript. J04, K03retry and W03 replay alternate, cancel and zero (2 + 8 + 4). Thus 44 executed sections contribute 30 inventory sections. Factory requires L01–L03 again before S01–S06. Live remains a separate three-section root at the P4A checkpoint. The six scenes contain 27 distinct P4 marker labels, a different measure from manifest workload. Shared inherited assertions do not create additional suites. Exclude custody and finite compatibility hosts and all focused reruns.

The seven original inventories sum to 131 / 1,621 (production 112/1,475, legacy 4/61, U1A 4/28, U1B 5/18, P2A 1/10, P2B 2/11, P3 3/18). Adding 4/17 and 2/13 gives **137 distinct suites / 1,651 expected sections**.

Checked retained expected transcripts, stdout hashes, completion, scene and configuration identities in batch `C48-b9084faf5a45f0e0d4d0c6a8294baa4e`. Both linked reports preserve failed attempts including imports, placement and route variability and the historical timeout. Four U1A informational labels differ. Controlled enemies in automation, panel overlap, provisional balance and the absence of machine power remain relevant. Acceptance does not settle future operating policy.
