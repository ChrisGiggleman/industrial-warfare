# Industrial Warfare | Opening economy decision package v0.2

18 December 2026 · Addendum to Design Handoff v0.1 · P1, P2A and P2B

**Use after U1B acceptance and explicit scope authorization.** This is a design recommendation, not evidence of acceptance or permission to change the repository. Start with P2A only. Keep P2B a separate reviewable change. No mixed construction activation, operational poles or balance migration in either slice.

## P1 · Prove the start

**Design rule.** A commander with empty pockets, no ingots and a surviving functional Hub can walk to ore, gather it, carry it home and manually rebuild stock. No powered equipment, functioning factory, free refills or remote collection required. Automation should make hand work unnecessary once production is established.

| Codex decision | Selected implementation direction |
|---|---|
| D01 Landing | One authored successor scene inheriting U1B. Keep Hub fixed for this proof. Later allow player placement within a validated landing area. |
| D02 Starting stock | One finite initial allocation. Start with 15 ingots, zero ore, 40 total Hub capacity, empty player cargo and the existing two drones. No automatic replenishment on depletion or interaction. |
| D03 Deposit | One infinite common ore source in the successor. Both hand and machine extraction use actual successful yield events. Keep finite behavior for historical resources. |
| D04 Harvest | Hold a local action. Slow, one item per completed cycle. No battery or grid requirement. |
| D05 Deposit | Explicit nearby quick-transfer from physical cargo to the existing Hub construction supply. No automatic proximity transfer. |
| D06 Craft | Hub-integrated, attended, one ore-to-ingot recipe. No separate station, inventory crafting or unattended queue. |
| D07 Power | Low fixed demand from existing Hub generation. Pause on shortage. Player can restore generation and pause competing work. |
| D08 Commander | Minimal visible, collision-aware ground actor with movement, facing, interaction and one cargo slot. Preserve camera and placement controls. No full chassis system. |
| D09 Identities | Reuse canonical Test Ore and Test Ingot identifiers. Iron is the design meaning. No duplicate iron items or historical resource edits. |
| D10 Coverage | Relocate only the successor deposit. Validate machine reach, coverage, collision and walking route before adding poles. |

**Candidate X/Z layout from the Codex reconciliation.** Hub (−4.5, 3.5), ore (−6, −2), future Extractor (−6.5, 1) rotated three quarter-turns, belt (−5, 1) same rotation, Smelter (−3.5, 1.5). The deposit itself may extend beyond coverage. Validate the full machine footprint and actual extraction reach. Walk both ways before and after reserving future footprints. Keep an accessible harvest face and Hub interaction point. Reject blocking the last recovery route in the starter proof. These coordinates are unverified candidates. Adjust the authored layout first. Escalate to P2C only if coverage remains a blocker.

## Prototype tuning only

| Parameter | First test value |
|---|---|
| Hub stock, capacity, generation, radius | 15 ingots + 0 ore, 40 total, 12 power, 4.5 world units |
| Walking speed and interaction reach | 4 units/s, 1.5 units from actor to nearest accessible target surface on the ground plane, unobstructed |
| Cargo | One temporary slot, 8 ore, no weight. Full general inventory is deferred. |
| Harvest | 3 uninterrupted simulation seconds per ore. Hold to repeat. Four ore take 12 seconds. |
| Hub recipe | 2 ore → 1 ingot in 6 powered seconds at 1 power. Existing automated reference is 2 seconds. |
| First major wave | Compare 10 and 15 minutes later. Neither is a P2 timer change. |

Only these settings and the authored geography are trial values. Keep them independently tunable in successor data. Verify hand extraction is slower than the actual Miner before balancing. Preserve common infinite deposits, finite starter stock, slow manual work and limited continuous Hub generation as design rules.

## P2A · Harvest, carry and deposit

1. Use context prompts for Harvest and Deposit ore. Bind through existing input conventions without stealing placement, authorization or camera controls. Ignore interaction while UI or placement owns input. Camera proximity never qualifies.
2. Start a harvest only within reach of valid ore with cargo space. Recheck on completion. Release, obstruction, leaving range or changing target cancels the incomplete cycle. Stop at capacity. No yield from interrupted work or double credit on repeated input.
3. Deposit on one explicit press. Transfer the lesser of carried ore and available Hub capacity. Respect reserved return space. Commit debit and credit together through the existing inventory authority, update its revision and preserve claims. On stale state revalidate or reject without loss. A rejected transfer leaves cargo untouched.
4. Display carried quantity, capacity, Hub ore and ingots, usable stock, progress and clear rejection reasons. Keep any remainder with the player. No crafting, drone pickup from the actor, mixed bills or automatic collection from Storage in P2A.

**P2A acceptance.** Walk the round trip with camera elsewhere. At 2.9 s receive nothing. At 3 s receive one. Hold to eight and stop. Verify blocked and out-of-range interactions, repeat input, finite-source compatibility and a full Hub. At 39/40 with eight carried and no protected space, transfer one and retain seven. Verify reregistered input cannot duplicate the transfer. Confirm a fresh four-ore deposit gives 4 ore / 15 ingots.

## P2B · Attended Hub crafting

- Press Start at the Hub for one batch and remain in range. Reserve two unclaimed Hub ore atomically. Keep inputs in the Hub until completion. Check net capacity after consuming inputs, so a 40/40 Hub containing two available ore can craft down to 39/40. Protect construction reservations and incoming returns. No new inventory ledger.
- Advance only with the full power grant. Use the existing allocator. Preserve a running construction grant. At the reference values 7 construction + 1 crafting fits within 12. Show why work paused and how to restore power. Switching generation on must cost no materials. Loss of power pauses progress, restoration resumes once.
- Leaving range or canceling releases the craft claim, discards partial progress and consumes nothing. Completion atomically debits two ore, credits one ingot, releases the claim and updates the revision once. Ignore stale callbacks. No craft from drone cargo, staging or escrow.
- If cargo or Hub is full, report the actual blocker. Allow crafting from full ore stock. For awkward stock such as 39 ingots + 1 ore, spend an ingot on valid construction or free space through an authorized transfer. Do not silently delete stock. If a later mixed bill needs raw ore with no valid space-making action, require withdrawal before enabling that bill in P3.

**P2B acceptance.** Test one ore, two reserved ore, a full Hub, cancel just before completion, range loss, competing construction, generator off/on, repeat completion and a second batch. From zero stock collect eight ore and deposit. Craft three times to reach 2 ore / 3 ingots, the exact future Extractor bill. This takes 42 seconds of work plus travel and interaction. Demonstrate recovery without spawning resources. No actual timed Extractor is required yet.

## Ledger checks and subsequent gates

| Scenario | Harvest | Craft | Result before construction |
|---|---:|---:|---|
| Normal start, future pair plus one belt | 4 ore | 0 | 4 ore / 15 ingots. Future spend 4 / 8 leaves 0 / 7. |
| Empty start, same pair and belt | 20 ore in three trips | 8 batches | 4 ore / 8 ingots. 108 seconds of work plus travel. |
| Normal start, older four-belt example including Press and Storage | 12 ore in two trips | 4 batches | 4 ore / 19 ingots. 60 seconds of work plus travel. |

These are inventory proofs only. Do not confuse them with a playable verified factory. Track each material across actor, Hub, cargo, stage, escrow and output. Claims are subsets, never extra items. Count extraction, transformations and final expenditure exactly once.

**Sequence.** P0 confirm genuine U1B F5 and formal acceptance. P1 validate the layout and decisions. P2A prove physical deposits. P2B prove recovery. P2C only if required. P3 reserve complete mixed bills, use sequential deliveries and prove exact cancellation and full-return handling. P4 build Extractor and Smelter, bring actual output and raw ore back through authorized transfers and fund another build. Plan player pickup of factory output before distributed Storage supply. Never credit production remotely.

**Engineering boundaries.** Recheck AGENTS.md, current HEAD and current handoff. Reference runtime edbb440 and docs b8ec0fb. Inspect world_interaction.gd, resource_node_runtime.gd, extractor_component.gd, main_construction_reservations_c5b_i2b.gd and existing authority, allocator and recipe components. Preserve U1B entry behavior, historical fixtures, manifests and evidence. Report separate tests, actual timings and unresolved failures per slice. Do not infer acceptance from this design.

## Continuing backlog

Keep v0.1 for all unchanged systems. Next settle distributed Storage authorization, fallback withdrawals, landing-region selection, early recipes for copper, stone and coal, and first-wave readiness. Then resume powered defense and Ammo Silos, full commander and recovery, research and production, regional logistics and siege, planet variation and campaign archives. Carry forward open decisions on vehicle complexity, optional research, deployment budgets and endgame balance. No downstream work is included in P2.
