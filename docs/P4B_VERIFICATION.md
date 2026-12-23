# P4B — Automated production and physical reinvestment

**[Formally accepted](P4_ACCEPTANCE.md).** Parent [P4A](P4A_VERIFICATION.md) `ac42d01a762f300385da9f0af8cf2066ebcca0f7`, tree `d0e8684ac3a2927e55f6aa8776cba06c09eb71f2`. Both passed [combined developer F5](P4_GENUINE_F5.md). [P3 acceptance](P3_VERIFICATION.md) was published separately at `a08ed1178df7bcbd74d3e5e63e801bc77f99800f`. Combined accepted inventory now totals 137 distinct suites / 1,651 expected sections.

## Runtime boundary

Only the successor scene installs the extended commander. Its one physical stack holds eight of either canonical material. U requests available output, Shift+U one. Holding beside an empty mine attends one successful stored yield before the belt can take it. Movement out of reach, release or a stale request invalidates pickup. Committed machine identity, health, sight, port ownership, unreserved stock, revision and cargo are checked at transfer. G credits only accepted cargo at the Hub. The existing Hub history distinguishes external ingots from attended batches and subtracts construction consumption. Construction return space stays protected.

The Extractor reports successful storage. Existing resource definitions, physical ports, belt, recipe, timings and allocator remain in service. No remote pool, operating electricity, auto-delivery, stock injection or additional construction source. The approved design references remain [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) and [Master v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md).

## Economic evidence

Fresh disposable projects, rendered Godot 4.6.2 stable D3D12 Forward+, C4.8 batch `C48-b9084faf5a45f0e0d4d0c6a8294baa4e`. See the external regression evidence root for each run's inputs, expected markers, import and run logs and observer journals. Gameplay automation drives the actual actions and authority with controlled enemies. It does not establish human usability.

- **S01retry, 9/9** including the three starter checks. Manual 4 and G gave Hub ore/ingots 4/15. Rotated Direct mine, authorized planned mill and one paid eastbound belt settled at 2/12, 0/8 and 0/7. Initial spend 4/8. One-second infinite yields and two-second 2:1 production used real physical stock. Two ore and four ingots carried home separately gave 2/7 then 2/11. The second authorized mill spent 2/4, leaving 0/7. Total construction spend 6/12. No attended crafting here. The incremental supply alone covered the expansion.
- The expansion log records `[94, 46, 19, 4, 2, 7]`. Of 94 stored yields, 46 remained raw in the mine, belt and mill input, 19 ingots remained in output, four were collected and two raw were collected. **46 + 2 × (19 + 4) + 2 = 94**. Four collected ingots represent eight processed ore. The seven remaining starter ingots are excluded. The physics-frame audit tracks cumulative collection once through deposit and consumption. Separate cargo and Hub assertions reconcile manual supply, claims within stock, drone loads, staging, escrow, returns and committed spend. Destruction uses the existing salvage and loss contract.
- The same run filled all buffers naturally (mine 50, belt 1, input 50, output 100). Yield and downstream revisions held steady for 160 physics frames. Taking eight restarted the line. Repeated trips filled the Hub to 40 with seven still carried. A loaded five-ingot Press cancellation preserved return space and restored 40. Completing a Press freed five. G restored 40 with two retained.
- **N02retry, 4/4** covered reserved output, misbound inventory, stale revision, released request, single-yield ownership and blocked belt competition. Only this negative fixture limits the receiver to one unit. The main run also rejected remote, duplicate, wrong-item and stale actions.
- **W03, 4/4** spent all 15 ingots on three Press builds. Eight manual ore and three attended batches gave 8/0 → 6/1 → 4/2 → 2/3. Smelter funding failed. The recovered live Extractor spent the full bill and began yielding at 0/0.
- **K03retry, 8/8** and **J04, 2/2** repeated both trips, partial and full cancellation, escrow, power, concurrent crafting, reverse placement modes and combat salvage. Total **27 checks across five runs**, including repeated assertions. Only factory and pickup are new suite entries.

No material deadlock appeared in these demonstrations. Full stores require a legal spend or conversion. The second mill has no new feed. These tests do not establish recovery after every spatial blockage or loss. Values remain provisional. Panel overlap is deferred. Operational electricity and future design decisions remain open for separate P5 planning.

## Focused compatibility

The shared extractor, Hub history and construction safeguards prompted the following historical coverage. Original configuration sources and test scripts were preserved. The two host scenes run the original cases and verify their individual markers. Counts below are reruns only.

| Evidence | Suites | Sections |
| --- | ---: | ---: |
| Finite (physical factory, Extractor port, conservation), Ports, Recipe, Make, Link | 7 | 59 |
| M03, D02, Z02 — all P3 | 3 | 18 |
| H01, R02retry, P2A — all P2B and P2A | 3 | 21 |
| UB1–3, UD4–5 — all U1B | 5 | 18 |
| UP01retry2, UP02–04, VP05retry, VP06, VP08 — inventory transfer, escrow, all U1A, recovery | 7 | 74 |
| timed, worldretry — timed conveyor delivery and destruction salvage | 2 | 18 |
| CustodyB — reservation, physical logistics and return | 3 | 48 |
| Total | 30 | 256 |

Finite conservation closed at 498 remaining ore plus one ingot from the original 500. UP03 and VP06 retain the [four known generated connection labels](U1B_FOCUSED_COMPATIBILITY.md). Strict historical transcript equality remains unclaimed. VP08 included 29 subtrials. All credited runs were checked for ordered markers, multiplicities, terminal output, renderer, zero exits, empty stderr, matching engine output and recorded hashes. S01retry preceded only four additional test files for pickup and finite verification. No runtime drift.

## Retained attempts

S01 and N02 had import failures. N01 passed the first three negative checks but a belt preview without its second endpoint failed. N02retry used a real paid two-endpoint layout. W02 passed the three manual recovery markers then failed the final preview. W03 passed unchanged. UB4 reported an automatic route on the fractional straight bridge. UD4 passed all four routes unchanged. The test samples the desktop pointer after six frames. The cause of the inconsistent result remains unconfirmed. Other failed imports were K03, R01, R01retry, R02, UC4, UP01, UP01retry, UP05, UP05retry, UP05retry2, VP05 and world. Diagnostics across attempts include CSV reimport errors, exit −1073740940 and internal Godot index errors (−1073741795). These attempts, raw diagnostics and [P4A attempts](P4A_VERIFICATION.md) remain in the same batch. No failed attempt received credit.
