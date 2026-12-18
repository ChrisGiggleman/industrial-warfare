# Industrial Warfare | Gameplay design handoff for Codex

Revision 0.1 · 18 December 2026 · Living design snapshot · ChrisGiggleman/industrial-warfare

**Planning only.** Chris’s gameplay choices define the intended game. They do not authorize implementation, balance changes, testing, formal acceptance, repository edits, branch operations, publication or integration. Keep the existing engineering handoff separate. Recheck the branch and newer developer evidence before using this snapshot.

**Immediate recommendation.** Finish the six U1B developer checks and review acceptance separately. In parallel, design a reachable, funded first factory. Prove that its output can pay for another construction job before enforcing all mixed-material costs.

## 1. Evidence and current implementation

| Reference | State at review |
|---|---|
| Gameplay branch | feature/u1b-universal-timed-construction |
| Engineering base | be2bb36a0c53fccd475f953c8c35e2155dd6907b |
| Provisional runtime | edbb440cdb6b2cf397dc439eff8a81f6d325647d |
| Local HEAD and local origin tracking ref | b8ec0fb2b0adb988a3b6920b4808638cbfec1427 |
| Documentation tree | d560dbfc1326cb39a316f157a2244d80747be2ec |
| Runtime environment | Godot 4.6.2 Stable, GDScript, Forward+, Jolt, Windows |
| Entry | scenes/core/main_gameplay_u1b.tscn inherits U1A |
| Historical accepted inventory | 120 suites / 1,564 sections = 116 / 1,536 historical + 4 / 28 U1A. U1A manual F5 6/6 separate. |
| U1B candidate evidence | Five provisional suites / 18 sections. Focused compatibility observed 133 expected sections across 12 suites (U1A 4/28, production 7/89, legacy 1/16). Two U1A suites needed review of four informational labels. Exclude the P07 closure fault attempt and count only its successful retry. No inventory increase inferred. |
| Pending | Genuine developer F5 checks 1–6 and explicit acceptance review. No new tests performed for this document. |

The two files changed between runtime and HEAD are the focused compatibility report and F5 checklist. The older I2C status heading in docs/ROADMAP.md is historical. Use dated U1 documents and actual branch state for this decision.

### Construction catalog today

| Building | Current route | Catalog bill | Powered seconds when timed |
|---|---|---|---|
| Storage | Direct or Blueprint | 3 ingots | 10 |
| Ammunition Press | Blueprint only | 5 ingots | 18 |
| Large | Direct or Blueprint | 8 ingots | 20 |
| Belt | Direct or Blueprint | 1 ingot | 2 |
| Merger and Splitter | Each Direct or Blueprint | 2 ingots each | 5 each |
| Extractor | Legacy instant | 2 ore + 3 ingots | 12 proposed by data |
| Smelter | Legacy instant | 2 ore + 4 ingots | 16 proposed by data |
| Turret | Legacy instant | 2 ore + 6 ingots | 15 proposed by data |

Six of nine timed. Current timed demand is 7. One mission slot including dormant plans, one logistics drone and one builder. Direct placement queues authorization. A plan waits for authorization. New belt placement is paid, pure conversion of existing infrastructure is free. Preserve inert sites, endpoint checks, power pause, custody and physical returns.

### Why the next change cannot simply switch on three timers

- **Stock.** Hub holds 15 ingots, zero ore, capacity 40. Extractor + Smelter alone need 4 ore and 7 ingots. With Press, Storage and four belts the readiness example costs 4 ore and 19 ingots. The deficit is 4 ore and 4 ingots. Adding Turret brings the example to 6 ore and 25 ingots before any future Silo, extension or generator. This is arithmetic, not a recommended starting grant or verified layout.
- **Reach.** Current Hub generation 12 and radius 4.5. The 18 December engineering review reports deposit center about 9.62 units away, with no valid covered Extractor placement. The production authority supports one node and no edges. A separate relay prototype does not solve production coverage. Check footprints, endpoint and deposit collision, not just center distance.
- **Reinvestment.** Construction checks ingots, revisions and claims. A factory item sitting in Storage cannot yet fund the Hub through an authorized transfer. The current finite 500-ore deposit and recipes of two ore per ingot and four ammo per ingot describe the prototype. A sustainable start must provide both raw ore and processed ingots for later bills.
- **Defense.** Current ammunition-only turret input is a reusable compatibility boundary. The future Silo distribution model and powered firing need explicit contracts. A working Press-to-Storage connection alone proves neither replenishment nor turret supply.

## 2. Approved gameplay direction

These are design targets from the owner’s selections. Concrete values and alternatives are separated below. Approval here means gameplay intent only.

### Campaign, world and victory

- A corporate mechanical expedition commander secures resources by force. Use a 3D overhead view with adjustable zoom. Personal combat matters during exploration and expansion. Automated defenses carry the major assaults.
- Present three assignments showing environment and difficulty only before selection. Increase challenge through campaign progression, corporate access, player choice and planetary conditions. Keep the enemy family hidden at selection.
- Generate large finite, conquerable maps. One biome and one enemy family per planet, with multiple variants within the family. Vary geography, deposits, rare creatures, optional events and claimable facilities between runs. Avoid unrelated enemy families on the same world.
- Permit player placement of the Hub within a valid landing area. Whether the player also selects the region is open. Terrain can constrain placement initially. Support later excavation, leveling, foundations, bridges and tunnels. Ordinary factories stay on terrain.
- Unexplored regions are black. Explored but unobserved regions retain grey last-known geography. Current enemy movement requires physical observation by the commander or surveillance-capable infrastructure. Exploration, current visibility and ownership are distinct.
- Vary mission objectives, including shipping processed resources to the command ship or eliminating strongholds and surviving a final assault. Deployment length depends on mission, world size and difficulty. Archive completed worlds as records with no return to play or passive resource contribution.
- Hub destruction loses the deployment. Return to the ship with a financial penalty and a route to another attempt. Preserve achievements and career statistics. Complete a finite campaign through worlds or objectives, then support New Game Plus or endless career progression. Offer a dedicated optional tutorial planet, contextual help, searchable encyclopedia and configurable creative sandbox with technology, resource and enemy options.

### Opening economy and industry

- Finite, non-replenishing starting allocation in the Hub. Limited continuous Hub generation. Basic manual crafting is integrated into the Hub. Inventory crafting stays excluded. Manual harvesting is substantially slower than automated mining. Basic ore processing and cheap ammunition are candidates for the manual recipe list. Advanced products require factories.
- Iron, copper, stone and coal form the first industrial tier. Common deposits are infinite. Vary deposit size, concentration, geology and depth. Rare resources can be finite or rate-limited. Expansion should improve throughput and access.
- Begin with simple materials. Progress through ingots, plates, rods, gears, specialized processing and selectable assembler recipes. Later chains include refining, chemistry, fluids and electronics. Prefer components for advanced construction, with prefabrication under review.
- Direct machine ports with player-selected input then output during placement. Support valid defaults, repeat placement, detection, copying, rotation, mirroring and safe reconfiguration. Use small recipe-dependent buffers. Preserve items across pauses, recipe changes and blocked output.
- Single lane, single material per conveyor line, assigned by first item. Use direct connections. Belts need no electricity. Support splitting, merging and four transport elevations only (−1, 0, +1, +2), with visibility controls. Hiding layers must preserve simulation.
- Quick clear should recover contents in a nearby crate for collection by a logistics drone and delivery to nearest eligible Storage. Keep materials recoverable if capacity or a route is missing. Destruction drops cargo on the ground. Group visual piles without changing quantities.
- Use railways for regional freight and pipelines for fluids and gases. Keep storage physical. Filters, protected reserves and distribution priorities are preferred progression. Preserve throughput, travel, congestion and quantities at any zoom or frame rate. Choose simulation detail by profiling.

### Construction, recovery and the commander

- Keep timed drone construction, Direct Build and Blueprint workflows. Add portable equipment deployment, restricted personal construction and assistance at valid sites. Assistance and manual construction consume personal battery. Avoid bypassing material bills, site checks and completion authority.
- Logistics drones carry construction, repair and recovery materials only. No routine manufacturing freight. Local stations limit range and power. Expand continuously or establish a remote site using carried equipment, a locally assembled drone station or a vehicle deploying local drones. Outposts do not replace the Central Hub.
- Configurable priorities and automatic emergency response. Construction drones repair initially, dedicated repair drones arrive through research, and the player can use repair kits. Enemy destruction leaves wreckage and a reconstruction blueprint for ordinary buildings. Account for recovered materials before charging replacements. No routine mechanical wear.
- Relocation uses dismantling, material movement and reconstruction. Support in-place tier replacement, larger footprints subject to clearance and compatible upgrade modules. Preserve compatible settings.
- Modular humanoid chassis with visible equipment changes. Upgradeable inventory slots, item stack limits, separate equipment and vehicle cargo. No weight mechanic. Recharge automatically inside powered coverage. Keep walking possible at empty battery, with meaningful loss of powered capabilities. Encourage preparation through enemy danger.
- Default commander death drops carried inventory and retains equipped items. Allow configurable consequences. Manufacture a new body at the Hub after each death. No spare chassis stockpile. Retained equipment must never duplicate into salvage.

### Electricity, ammunition and defense

- Poles connect automatically and supply buildings by radius. Include substations, transmission towers, independent backup generation and configurable shortage priorities. No per-building wiring or transmission capacity limits. Fuel, steam, renewables and nuclear belong in progression. Basic enemies can damage infrastructure incidentally. Intelligent enemies may deliberately sever it, and appropriate variants can disrupt it.
- Ammo production starts cheap and simple, expanding into specialized ammunition, fuel, rockets and advanced weapon supplies. Conveyors or rail supply regional Ammo Silos. No individual turret belts. Supply via radius, extensions and sectors with turret magazines. Silos and relays draw no electricity. Compatible vehicles refill automatically in coverage. Deduct each transfer once.
- Turrets require power when engaging and zero when idle. Preserve 360-degree rotation and weapon-specific range. Terrain obstructs direct fire. Friendly structures do not obstruct shots. No friendly fire. Indirect fire follows weapon-specific rules.
- Research wall materials, height, thickness, reinforcement, mounted weapons and defensive platforms. Use conventional, explosive, area, energy and passive defenses. Configurable targeting priorities are the baseline. Add coordinated targeting if profiling supports it.

### Hostile ecology and conquest

- Spawn sites grow when neglected. Combine wave timing or a trigger with population, industrial activity and development. Species react differently to noise, pollution, extraction, expansion, time and casualties. Seek accessible routes and adapt within species intelligence. Unclaimed land can be recolonized and form new sites.
- Personal equipment handles small nests, vehicles help with medium threats. Expand factories toward major settlements, supply forward defenses, suppress the settlement and let the player finish the objective. Major strongholds can retaliate with an extra wave.
- Vary objectives by settlement, including clearing occupants, destroying exposed structures, interacting with protected objectives or preserving a facility for capture. Artillery can finish eligible exposed nests automatically. Preserve personal intervention for objectives that require it.
- Support limited companion drones, personally controlled scouts, combat vehicles, mobile construction, mobile artillery and military trains. Prefer grid-charged vehicles with finite ammunition. Prefer configurable chassis assemblies with fixed vehicles as fallback. No traditional army management or aircraft in current scope.

### Research and campaign persistence

- Powered labs generate research points with capped storage. Output depends on lab count and quality. Higher research requires upgraded labs. Use visually grouped tiers with individual prerequisites. Start with one project and unlock parallel projects. Prefer search, category filters, prerequisite highlighting and a queue.
- Exploration may award direct unlocks, partial progress or hidden branches. Reverse engineering combines recovered salvage, specialized facilities and RP. Both biome and enemy family influence optional opportunities.
- Reset ordinary research on every deployment. Bring only selected archived technology via predeployment loadout. Initially separate technology and equipment budgets. Starting knowledge varies with difficulty, campaign and loadout. Corporate credits are the preferred acquisition mechanism.
- Prefer independent enemy development, reactions to industrial activity and observed countermeasures. Simpler research-linked threat growth is a fallback.

## 3. Changes to prior plans

| Earlier reference or assumption | Current direction | Migration boundary |
|---|---|---|
| U1 readiness groups three mixed buildings in U1C | Split prerequisite proofs from activation. Prioritize extraction and reinvestment before timed defense. | Proposed sequencing only. Keep U1C, U3 and U4 approvals separate. |
| Prototype 15 ingots, zero ore, fixed Hub and finite deposit | Finite configurable starter stock, valid player placement, infinite common deposits and ongoing physical replenishment | Keep current fixtures intact. Finite starter grant never refills itself. |
| Earlier standalone Field Fabricator and no manual production | Latest answer selects integrated Hub manual crafting and slow hand harvesting | Do not require a separate first workstation. |
| Current one-slot construction and single Hub coverage | Future priority queues, local drone stations and limited player participation | Preserve single ownership and returns. Queueing does not imply concurrent custody. |
| Prototype belt-fed turret input or global ammunition | Regional Silo distribution with local magazines | Retain historical test scenes. Define a new supply interface before migration. |
| Earlier +4 transport levels or elevated factories | Four levels capped at +2, terrain buildings, specialized weapon mounts | Transport elevation is separate from terrain height. |
| Earlier flying commander, army or persistent productive worlds | Mechanical commander, player-led sieges and archived worlds | Carry records and selected unlocks only. |
| Previous suggested emergency Hub battery, science pack alternatives or universal unlock carryover | Limited continuous generation, powered labs and selective loadout | No baseline dependency on an extra battery or consumable science. |

Only the first row proposes a change to named milestone sequencing. Other rows distinguish prototype constraints or earlier discussion from current design. No roadmap file has been amended.

## 4. Provisional balancing assumptions

- Compare **10 and 15 minutes** to the first major wave. Measure time to first powered, stocked turret, remaining stock and recovery after one misplaced belt. Keep early patrols distinct from a major assault.
- Prototype one legal landing zone before asking players to choose a region. Validate every offered position or exclude invalid cells with a visible reason.
- Candidate opening proof uses the existing catalog for arithmetic, with a separately priced power extension if needed. Compare an ore grant against hand gathering. Neither 4 ore + 19 ingots nor a radius increase is approved.
- Candidate buffers of three input cycles and two output cycles, lab rates, capacity, battery drain, turret reserves, research costs, campaign length and credit penalties remain tuning examples. The previous illustrative Tier 1 table sums to 2,800 RP (corrected from 2,900). Reprice it after timing the first factory.
- Benchmark close and distant views of the same loaded factory under attack. Compare simulation time, frame time, memory, item totals and throughput. No FPS or enemy-count promise.

## 5. Open decisions by dependency

| Needed before | Decision |
|---|---|
| Starter design | Designated landing area alone or region selection first? Which initial stock and minimum viable technology set apply per difficulty? Can raw ore enter the Hub by hand? Which manual recipes, rates and energy requirements? |
| Coverage proof | Adjust the authored starting position, validate landing sites near accessible ore, or bring forward a limited power extension? What is the recovery path if the first relay has no power? |
| Mixed bills | Which storage can supply construction and how do materials physically enter the ledger? Choose the first sanctioned transfer point. Keep Press Blueprint-only until explicitly decided. Define eligibility for each remaining Direct Build route. |
| Construction economics | Simple early bills and later components preferred. Decide whether specialized kits justify their complexity or retain components only. Define cancellation, relocation and loss recovery quantities. |
| First assault | Choose 10 or 15 minutes after measuring. Decide priority defaults, energy allocation during combat, sector overlap, ammunition refill rate and retaliation limits. |
| Commander and expansion | Set manual building list, battery penalties, emergency chassis cost and recovery if drones are lost. Decide module grid, vehicle complexity and settlement recovery behavior. |
| Research | Full eligible lab output, qualification by one upgraded lab versus individual eligibility, archive purchases versus hybrid rewards, fixed caps versus late repeats and budget rebalance. |
| Campaign | Final victory requirements per assignment, conquest versus successful extraction, archive eligibility, bankruptcy protection, campaign length, New Game Plus versus endless career and sharing format. |

## 6. Implementation dependencies and prioritized roadmap

These are proposed work packages, not replacements for approved milestone IDs. Each row states the evidence needed to proceed after separate authorization.

| Order | Scope | Exit evidence |
|---|---|---|
| P0 | Resolve U1B status | Developer evidence for all six F5 rows including relevant subtrials, observations and discrepancies. Formal decision recorded separately. Preserve prior regressions. |
| P1 | Read-only starter design and feasibility | Dimensioned legal layout, per-step stock and power table, source and destination for each material, failure recovery and exact scope proposal. Compare landing and coverage options. |
| P2 | Minimal reachable supply path | With approved changes only, prove first ore access, a valid site and one physical deposit into construction inventory. If relay capability is essential, isolate its approval before relying on it. |
| P3 | Mixed-material construction accounting | Reuse canonical bills, claims, staging, escrow, allocator and drones. Test partial delivery, cancellation in flight, full destination, outage, stale callback, duplicate completion and exact returns by item. No parallel ledger. |
| P4 | Timed Extractor and Smelter | Build from a fresh world, move real ore, smelt it, route both required items back and pay for a subsequent job without test injections. Preserve Press and historical routes. |
| P5 | First defended factory | Separate operational power, Silo supply and timed Turret changes. Settle Direct Build policy. Demonstrate blocked power, empty Silo, finite magazines, recovery and first-wave survival before claiming universal completion. |
| P6 | Commander, recovery and onboarding | Hub crafting, slow harvesting, personal energy, damage, repairs, priorities, wreckage, replacement body and tutorial. Pull forward only minimum features required by P2. |
| P7 | Industry, research and scaling | Recipe buffers, ports, layers, crate recovery, storage, labs, research queue, grid expansion and performance tests. Define versioned saves before persistent state expands. |
| P8 | One complete regional conquest | Finite map, one biome/family, fog, spawning, claimable site, outpost, rail supply, siege and a finishable objective. Validate recolonization and post-victory state. |
| P9 | Campaign and variety | Three choices, ship, failure, archival, loadout reset, additional worlds, events, specialization and sandbox. Prove a second planetary start without prior inventory leakage. |

**First design deliverable for P1.** Trace a legal start from first ore through first paid expansion. For each action show stock before and after, reserved quantities, cargo, site materials, power source, coverage, time and fallback. Include a deliberately bad placement, insufficient supply and return to full storage. Compare the simplest authored solution with a reusable landing rule. Identify exact affected files, tests and rollback boundaries. Do not enable new gameplay as part of that review.

## 7. Future expansion ideas

Consider shareable conquest certificates, standardized challenge seeds, online leaderboards, optional corporate storytelling, experimental planetary energy, additional rare encounters and advanced module grids after core play is proven. Keep competitive verification separate from creative saves. No continuous previous-world simulation, aircraft or army system is assumed.

## 8. Sources and continuity

- Owner’s Industrial Warfare design discussion through Section 11 on the opening economy. Later explicit answers take precedence over earlier examples.
- [Branch snapshot](https://github.com/ChrisGiggleman/industrial-warfare/tree/b8ec0fb2b0adb988a3b6920b4808638cbfec1427) and [runtime](https://github.com/ChrisGiggleman/industrial-warfare/commit/edbb440cdb6b2cf397dc439eff8a81f6d325647d).
- At that snapshot consult AGENTS.md, docs/ROADMAP.md, docs/U1_UNIVERSAL_TIMED_CONSTRUCTION_READINESS.md, docs/U1B_UNIVERSAL_TIMED_CONSTRUCTION.md, docs/U1B_FOCUSED_COMPATIBILITY.md and docs/U1B_GENUINE_F5.md.
- Local engineering review E:/GameDev/Codex-Handoffs/Industrial-Warfare/CODEX_HANDOFF.md dated 2026-12-18 22:46:50 UTC supplies reach, ledger, recipe and prototype observations. This design review did not independently run the engine.
- For each revision record the date, changed decision, earlier assumption replaced, affected milestone and outstanding verification. Retain engineering evidence separately.

## 9. Copy-ready Codex request

> Review the attached Industrial Warfare design handoff against the latest local engineering handoff, branch, AGENTS.md and U1B evidence. Read-only planning only. Report any changed status, missing F5 evidence and contradictions. Prepare the P1 starter feasibility comparison with layout, item ledger, reach, power, reinvestment, recovery, scoped files, acceptance checks and rollback. Separate recommendations from decisions requiring Chris. Preserve Main, all worktrees, local developer changes, tests, manifests and existing evidence. Do not edit files, launch Godot, run tests, stage, commit, push, open a PR, merge, declare acceptance or begin U1C. Return the proposal in chat and stop.
