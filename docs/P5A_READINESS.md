# P5A operational electricity decision

**Recommendation for approval only.** Static assessment of [accepted P4](P4_ACCEPTANCE.md) at `6182c87577870c85bb9db273c61fe9d02719e6aa`, tree `1bc4e6165d21715ce6ce840f9e6f473c588f6030`. See [design status](00_SERIES_RECONCILIATION.md) and [roadmap](ROADMAP.md). No engine launch, new performance results or P5A gameplay verification.

## Effect of the updated 00-series decisions

[Master v0.4 §21](Industrial_Warfare_Game_Design_Master_v0.4.md) and [Drone v0.8 §10](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md) preserve this approval gate. DR01–54 are confirmed architecture. DR16 retains complete construction funding, DR25 does not increase the current worker count and DR31–36 support fairness without setting an industrial quantum. DR08–14 remain future energy dependencies. Do not reserve hypothetical charging power. DR44 communications loss alone must not revoke a valid local electrical grant.

The 12-unit comparison below still applies. New approved directions add no P5A consumers. Reassess measured load when active charging, powered labs, Hub modules or firing enter an approved implementation. The 2/2/2 trial and rotation interval still require explicit approval.

## Decisions to authorize together

1. **Eligibility and trial loads.** Recommend only completed, intact Extractors, Smelters and Blueprint Presses requesting two units each while ready to work. Zero idle demand. The Press shares the manufacturing path and provides a real competing load. Deferring it to P5B narrows initial testing but leaves an unpowered manufacturing exception. These are trial numbers and scope choices.
2. **Shortage rule.** After preserving construction and attended craft, use equal industrial priority, full grants and stable rotation at one powered simulation second of service while contested. A higher class may interrupt immediately. Resume exact earned progress, no catch-up. Compare alternatives below.
3. **Implementation permission.** Approve the bounded successor, feedback and verification scope below with those policies or specify changes. No further decision about the established free transport, crafting recipe, Hub supply or drone design is needed. No implementation is authorized by this report.

## Budget at the P4 landing

Hub output 12, radius 4.5, one seven-unit construction grant, one one-unit attended craft grant. Initial Hub 0 ore / 15 ingots, capacity 40. Let E, S and P be active mine, mill and Press demand. The trial uses E=S=P=2. Each row is an instantaneous load case. A negative margin indicates unmet demand before shedding. Actual grants must never exceed online supply.

| Situation | Requested units | Free or deficit | Expected effect under proposal |
| --- | ---: | ---: | --- |
| 1. Fresh landing | 0 | +12 | No implicit upkeep |
| 2. Manual harvesting, carrying, deposit | 0 | +12 | Also works with source off |
| 3. Attended crafting alone | 1 | +11 | Six granted seconds per batch |
| 4. Extractor construction | 7 | +5 | 12 powered work seconds after delivery |
| 5. Extractor operating | 2 | +10 | One-second cycle when storage permits |
| 6. Smelter construction plus mine | 9 | +3 | 16 powered work seconds |
| 7. Extraction and smelting | 4 | +8 | Two ore per ingot, two-second recipe |
| 8. Same pair with conveyor | 4 | +8 | Belt adds zero, even moving |
| 9. Pair and another construction | 11 | +1 | Includes powered belt build if both machines ready |
| 10. Pair, construction and craft | 12 | 0 | All four served with sufficient independent materials |
| 11. Mine and two fed mills | 6 | +6 | With another build 13 (−1), with craft too 14 (−2). One two-unit load waits in either case |
| 12. Pair and fed Press | 6 | +6 | Same contention during a build. Press alone 2, leaving 10 |
| 13. Generator interrupted then restored | 0 granted offline | 0 available | Pair plus build and craft can request 12, all 12 unmet offline. Revalidate before resuming |
| 14. Zero-stock recovery | 0 → 1 → 7 → 2 | +12 → +11 → +5 → +10 | Harvest, craft, build, extract sequentially |

Arithmetic assumes ready machines. The accepted expansion mill lacks a dedicated feed and requests **zero** until supplied. One nominal mine at one ore per second sustains at most one continuous 2:1 mill at two seconds per ingot before transport overhead. A second mill needs buffered ore or more throughput. P4’s second mill proves funding, not doubled throughput. Likewise crafting beside construction needs two unclaimed Hub ore beyond the bill. The normal 0/7 post-build balance cannot start crafting on its own.

### Minimums and alternatives

For a functional source with unchanged coverage, sequential zero-stock recovery needs max(1, 7, E) and sequential processing also needs S. With the proposed loads that lower bound is seven, **not** a proposal to reduce generation. Existing authority assumes 12. Continuous simultaneous construction and crafting need eight, the pair plus construction needs 7 + E + S and the pair plus both protected loads needs 8 + E + S. At 12 the pair must fit four units for uninterrupted operation in the last case. Below seven actual supply, construction cannot progress. With no source, manual supply remains possible but powered recovery requires restoration.

| Trial E/S/P | Pair alone | Pair + build + craft | Pair + Press + build + craft | Trade-off |
| --- | ---: | ---: | ---: | --- |
| 1/1/1 | 2 | 10 | 11 | Simple, little contention even with three consumers |
| **2/2/2** | 4 | 12 | 14 | First pair fits, expansion exposes shortage, equal grants simplify fairness |
| 2/3/2 | 5 | 13 | 15 | Pair fits alongside construction only. Craft can interrupt the first line and unequal loads require fit-aware fairness |

A 14-unit source would avoid the three-machine peak in the middle case. That is unnecessary for progress. An extra pole would add no generation. P2C remains unnecessary. Reopen electrical expansion only for measured sustained starvation, a requirement for simultaneous service beyond 12 or a required footprint outside coverage.

### Geography and economic escape paths

Use world X/Z centers from [the accepted layout](P4_GENUINE_F5.md). From Hub (−4.5, 3.5), the farthest corners are approximately 4.243 for the rotated 1×2 mine (−6.5, 1), 3.606 for the 2×2 mill (−3.5, 1.5), 3.162 for the belt (−5, 1) and 4.123 for the second mill (−4.5, 6.5). Each fits one live 4.5 circle. The belt needs construction coverage only. Keep the protected walking corridor.

The normal 4/15 → 2/12 → 0/8 → 0/7 sequence and incremental 2/4 expansion bill remain affordable. On depletion with a functional Hub, harvest eight over 24 uninterrupted seconds, deposit and run three attended batches over 18 powered seconds. Spend 2/3 on the mine. These times exclude walking, deliveries and construction. Even with pressures elsewhere the proposed protected grants allow this path. Manual work can supply ore when machines stall. Use net-reducing craft for available ore, legal spending for ingots and physical removal for full buffers. Never free space promised to returns. No general guarantee for permanently destroyed sources, exhausted building space, inaccessible stock or every future warehouse policy. Do not make restoration depend on manufacturing while the grid is down.

## Engineering plan

### Preserve one authority

- [Hub](../scenes/buildings/prototype_main_hub.tscn) and [power structure](../scripts/components/prototype_power_structure.gd) provide the real source. Tree membership, health and service determine operation, generator state gates source availability. Reuse the existing generator toggle. Registration alone does not imply supply.
- [Network](../scripts/components/construction_power_coverage_network.gd) uses registered nodes and explicit valid links, with mutual link distance limits. Require one energized node covering all four transformed footprint corners. Never sum disconnected islands or combine partial circles. The [pole prototype](../scenes/buildings/prototype_power_pole.tscn) has link range 8, radius 3.5 and generation zero. Hub link range is 8. Overlap alone makes no edge. Later automatic pole placement should create validated edges without manual wiring or throughput limits. Keep coverage, communications, station reach and material routes independent.
- [Construction authority](../scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd) checks exactly one Hub node and no edges, empty site requests at retirement and spare values **12 idle / 5 granted**. [Allocator](../scripts/components/prototype_construction_power_allocator.gd) handles real sites by component, active work first then queued or paused priority and admission order. Keep its construction-only queries and guarantees intact. Do not insert fake sites, change the expected spare or subtract the same seven twice.
- [Craft](../scripts/p2b_hub_craft.gd) independently tests spare supply during physics. That read is not a reservation against other readers. The separate prototype drone charger also reads spare. Do not enable it. Extend the same allocator with a successor-only residual calculation and publish a separate net-free display. Avoid a second source registry or job scheduler.

### Proposed tick and ownership contract

1. Use a successor configuration inheriting P4 with explicit identity validation. Audit the P4 path conditions in construction_job, prototype_construction_worker_drone, world_destruction_service, main_construction_reservations, ordinary authority, driver and interaction, and world_interaction. A scene rename alone can disable mixed routes, returns or deposits. Preserve exact earlier profiles and default project entry. Prefer one narrow shared eligibility check where those guards agree. No blanket path acceptance, new resource schema or price changes.
2. Order the existing physics driver, attended craft and machine step explicitly. Resolve construction first. Record the actual eligible craft grant for this tick, including a batch finishing this tick. Reuse that decision at commit. Compute the powered component’s industrial budget once from spare after construction minus that craft grant. Account for grants used during a terminal tick before release. Never reclaim power in the same tick after a completion. Key the immutable result by world, component, physics tick and consumer identity. Invalidate on source or identity change. New or restored loads enter the next coherent tick.
3. Admit only valid committed buildings through the authority’s completion identity, health, actual ports, recipe and coverage. No ghosts, blueprints, staged sites, unrelated producers or lost machines. Collect readiness before mutating inventories. A mine needs a valid yielding deposit and space. A producer needs available inputs and room for all outputs. Empty or blocked machines request zero. Idle power, storage, junctions, transfers, commander actions, current drone movement and passive Hub functions gain no demand.
4. Stable completion order breaks ties. Retain current winners until the proposed service interval ends, then move served contenders behind waiting peers. Preserve queue position and earned service across outages. Skip ineligible machines, append new contenders and never rotate on render frames. With only full two-unit grants a one-unit remainder stays unused. Fixed order is simpler but can starve later loads. Partial grants require speed scaling and new timing rules. One-second rotation bounds contention without per-frame switching. Later configurable groups (HUB-D24/26) may replace this trial under separate approval.
5. [Extractor](../scripts/components/extractor_component.gd) and [producer](../scripts/components/producer_component.gd) currently use render callbacks. In the successor only, advance once per authorized simulation step and prevent the old callback from also advancing. Recheck identity and grant before yield or recipe completion, including direct completion calls. A power-only pause must bypass timer-resetting stop helpers. No missed-time burst on restoration. Keep ordinary invalidation, starvation, recipe change and blocked-output behavior separate from loss of power. A previously blocked machine must become eligible again when the obstruction clears.
6. Keep ingredients in input until the existing atomic recipe transaction succeeds. There is elapsed work but no second in-process stock. Revalidate ownership, availability, revision and capacity at completion. Preserve rollback. No ore debit or yield signal until successful extraction. Continue independent belts, pickup and deposits under their existing rules. Recompute after legitimate transfers. Power loss creates no inventory revision, refund, new claim, second signal or duplicate completion.
7. Cancellation releases only the relevant request and retains current physical return rules. On destruction revoke eligibility immediately, reject late callbacks and use the existing salvage/loss transaction exactly once. On disconnect grant zero, then re-evaluate coverage, component and identity before returning. Never move raw stock, finished goods, commander cargo, craft claims, reserved subsets, drone loads, staging or escrow as a side effect of reallocation.
8. Display online supply, actual grants by class, unused units, unmet demand and local reason (unpowered, outside coverage, waiting for inputs or output blocked). Keep progress visible. Limit UI work to readable status. Defer configurable priorities, extra generators, emergency automation, passive charging, labs, active Hub modules and defended firing. Emergency coverage shrinks without creating supply. HUB-D23 states are separate. Reserve protected recovery design for later without inventing a battery.

### Future verification and rollback

This is a proposed matrix, **unrun**. Use new isolated successor scenes, validated rendered collection, raw unsuccessful attempts and a separate genuine F5 decision. Keep the accepted 137 suites unchanged.

- Reproduce all three P4 demonstrations and the paid Press recipe (one ingot to four ammunition in two seconds). Check both build modes, no premature demand, exact output, natural saturation and restart. Starter Press construction stays Blueprint-only.
- Measure the table with independent real supplies. Exercise exact fits, one-unit residual, multiple contenders, no oscillation or starvation, source loss just before completion, repeated toggles, stale tickets, same-tick release, differing render rates and no second advance. Sum of all grants must stay within each live component every tick.
- Exercise blocked input/output, finite depletion, competing U and belt pickup, full Hub partial G, simultaneous craft and construction, canceled loads, destroyed machines with cargo, real salvage, disconnected coverage and reconnection. Use isolated network fixtures for multiple islands. Credit only actual stored yields. Reconcile each item across physical owners, recipe conversion, spend and authorized loss without counting claims twice.
- Focus regression on all P4 scenes, P3 custody, P2 supply and crafting, U1A/U1B grants, historical finite production, conveyor/port, destruction and unaffected unpowered fixtures. Check successor generator feedback and human completion under live pressure. If incompatible, retain evidence and return to the pinned P4 configuration and runtime. No save migration or historical manifest edit is required.
