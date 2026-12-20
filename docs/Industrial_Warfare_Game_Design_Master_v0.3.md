# Industrial Warfare — Master Game Design Handoff v0.3

**Project:** Industrial Warfare — 3D factory automation and survival defense  
**Developer / design owner:** Chris Giggleman  
**Date:** 20 December 2026  
**Audience:** Codex Desktop; gameplay design and engineering reconciliation  
**Status:** Consolidated living game design; **NOT implementation authorization**

## 1. Reading guide, authority and scope

This document consolidates the Industrial Warfare 00-series gameplay design conversations, the historical Design Handoff v0.1, Opening Economy v0.2, Central Hub Design v1.3, and subsequent Drone Infrastructure and Automated Logistics Design v0.1–v0.3 through the last explicit developer selections. It is a standalone reference. It does not replace AGENTS.md, the current engineering handoff, source code, manifests, or formal milestone approvals.

Use these status distinctions throughout:

- **CONFIRMED:** Explicit developer decision or previously established design rule preserved from the historical handoff. It is an intended gameplay requirement, not evidence of implementation.
- **APPROVED PROTOTYPE:** A trial value or bounded implementation direction from the separately approved Opening Economy v0.2 D01–D10 package. Not final game balance. Coordinates explicitly labeled candidate remain unverified.
- **PROPOSED:** A design concept or recommended mechanic not independently approved; do not implement as a governing requirement.
- **SUPERSEDED:** An earlier choice, assumption or proposal replaced by a later explicit decision; retain for traceability, not as a current requirement.
- **DEFERRED:** Potential expansion, balancing or engineering topic intentionally outside current scope.
- **UNRESOLVED:** A genuine decision or conflicting detail that still requires the developer's resolution or a later reviewed proposal.

Decision namespaces are deliberately separate: **OE-D01–OE-D10** identify Opening Economy v0.2, **HUB-D01–HUB-D38** identify Central Hub design, and **DR01 onward** identify Drone Infrastructure design. The first two prefixes are editorial namespace labels; original documents used D01 etc. Never treat a Hub decision as permission to change the same-numbered opening-economy decision.

### Source and precedence register

| Source | Role |
|---|---|
| Industrial_Warfare_Design_Handoff_v0.1.md (18 Dec 2026) | Original broad gameplay rules, unresolved questions, historical prototype and P0–P9 dependency roadmap. |
| Industrial_Warfare_Opening_Economy_v0.2.md (18 Dec 2026) | Explicit starter design package and bounded prototype decisions; later developer approval of D01–D10 and conditional P2A recorded separately. |
| Industrial Warfare 00-series conversations after v0.2 | Hub inventory, construction supply, local drones, power, recovery, module expansion, campaign and research clarifications; earlier selections with ambiguities flagged rather than inferred. |
| Industrial_Warfare_Central_Hub_Design_v1.3.md (20 Dec 2026) | Consolidated Hub direction and HUB-D01–D38 selection history; working architecture and deferred values. |
| Drone Infrastructure and Automated Logistics v0.1–v0.3 (subsequent conversation) | DR01–DR07 approved, DR08–DR14 approved including DR09 A; v0.3 proposals DR15–DR22 **not approved as of this handoff**. |
| Developer's current handoff request | Authoritative supplied U1A/U1B acceptance status, inventory and published checkpoint. |

Later explicit developer decisions supersede incompatible earlier design directions only to their stated extent. Preserve unchanged choices; preserve older engineering fixtures independently of new gameplay targets. Assistant recommendations, default radio selections, illustrative UI quantities, visual references and suggestions marked optional are not acceptances. Where an earlier conversation has only a reconstructed summary, use the supporting explanation and flag uncertainties. No live repository inspection or test execution was performed in preparing this master.

## 2. Engineering baseline and current authorization boundary

### Accepted evidence (developer-supplied; preserve exactly)

| Milestone / reference | Accepted state |
|---|---|
| U1A | Formally accepted |
| U1B | Formally accepted |
| Original accepted distinct inventory | 120 suites / 1564 sections (116 / 1536 historical + 4 / 28 U1A) |
| U1B added accepted inventory | 5 suites / 18 sections |
| Current distinct accepted inventory | **125 suites / 1582 sections** |
| Accepted U1B runtime | edbb440cdb6b2cf397dc439eff8a81f6d325647d |
| Published acceptance checkpoint | 192005fa2b420e453d9aa7acd50fc86eb1bdcd40 |
| Accepted U1A runtime (historical) | 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a |
| U1B genuine F5 | Developer reported M01–M06 PASS; no discrepancies or unobserved required subtrials; informational transcript label differences accepted. |
| U1B focused compatibility | 12 suites / 133 manifest-expected sections observed, distinct from added inventory; historical P07 observer fault attempt excluded and successful retry retained. |
| Project | ChrisGiggleman/industrial-warfare |
| Environment | Windows; Godot 4.6.2 Stable; GDScript; Forward+; Jolt. VS Code; Blender for later models. |

The old v0.1/v0.2 references to provisional U1B verification, pending F5 and pending acceptance are superseded. The earlier branch snapshot was feature/u1b-universal-timed-construction at b8ec0fb2b0adb988a3b6920b4808638cbfec1427, with engineering base be2bb36a0c53fccd475f953c8c35e2155dd6907b and tree d560dbfc1326cb39a316f157a2244d80747be2ec. These are historical context, **not assertions about current HEAD, tree, branch or working directory**. The developer previously authorized completion of P1 feasibility and conditional P2A after prerequisites passed. This document does not establish whether P1 or P2A has since been completed, pushed, or verified.

Before any action, Codex must read current applicable AGENTS.md and the latest CODEX_HANDOFF.md, inspect the actual checkout, current status, approvals, candidate scope and relevant dated U1 documents. Respect protected Main, existing worktrees, local developer changes, all accepted tests and manifests, and historical evidence. Do not infer PR, merge, new branch, cleanup, regression, or implementation approval from this handoff.

### Historical accepted construction context; not a permission to activate additional timers

Source: Design Handoff v0.1, reviewing the U1B candidate later accepted. Validate current source before implementation.

| Building | Historical route | Catalog bill | Powered seconds when timed |
|---|---|---|---|
| Storage | Direct or Blueprint | 3 ingots | 10 |
| Ammunition Press | Blueprint only | 5 ingots | 18 |
| Large | Direct or Blueprint | 8 ingots | 20 |
| Belt | Direct or Blueprint | 1 ingot | 2 |
| Merger / Splitter | Each Direct or Blueprint | 2 ingots each | 5 each |
| Extractor | Legacy instant | 2 ore + 3 ingots | 12 proposed in data |
| Smelter | Legacy instant | 2 ore + 4 ingots | 16 proposed in data |
| Turret | Legacy instant | 2 ore + 6 ingots | 15 proposed in data |

Six of nine timed in that snapshot. Timed demand 7; one mission slot including dormant plans; one logistics drone and one builder (existing two-drone fixture). Direct placement queues authorization; a plan waits for authorization. New belt placement is paid; pure conversion of existing infrastructure is free. Preserve inert sites, endpoint checks, power pause, material claims/custody and physical returns. Do not silently turn on the three mixed-material timers.

Historical opening blockers: 15 ingots / zero ore / capacity 40 could not fund Extractor + Smelter (4 ore / 7 ingots), much less the old example with Press, Storage and four belts (4 ore / 19 ingots). Including Turret gave 6 ore / 25 ingots before power extension or Silo. Hub output 12, radius 4.5; historical ore center approximately 9.62 units away with no covered valid Extractor placement. Production authority supported one node and no edges in the earlier review. Separate relay prototype did not prove production power. Existing finite 500-ore fixture, two ore per ingot and four ammo per ingot were prototype observations. A produced item in Storage did not automatically replenish the construction authority. Preserve historical fixtures and verify actual current state; the arithmetic is not a new starting grant or verified layout.

## 3. Game vision and pillars

**CONFIRMED.** A corporate expedition commander lands on hostile planets to industrialize territory and acquire resources. Original 3D factory-building, automation and survival defense. Adjustable overhead/quarter view with exploration and base expansion. Personal combat supports scouting and minor/medium threats; automated factories and defenses handle major assaults. Avoid turning the game into a traditional army RTS, shooter, or RPG. Single-player first; no replicated assets or exact copies of reference games.

- Build a sustainable factory, expand its physical supply networks, defend it, establish outposts, achieve a mission objective and leave the world.
- Resources, construction, cargo and power are meaningful constraints. Automation reduces repetitive work, never creates inventory out of nothing. Travel, throughput, congestion and conservation must hold at all camera zooms/frame rates.
- Distinct planets create distinct strategies. No specialization is necessary for victory; the player's chosen specialization provides tradeoffs and functional synergies.
- The Central Hub is the persistent command center and final defensive stronghold of a deployment. While the Hub survives, the player can recover from ordinary death and setbacks.
- Preserve strategic player authorization for major choices (including destroyed-building reconstruction) while automating ordinary jobs.
- Keep approved game direction separate from exact balance. Use prototypes to measure feasibility, pacing, performance and recovery before final tuning.

## 4. Opening economy and immediate development scope

**CONFIRMED:** finite and non-replenishing starting stock, manual harvesting much slower than automatic extraction, physical deposit into construction supply, basic Hub-integrated manual crafting, no inventory crafting, limited continuous Hub generation, infinite common deposits in the eventual game. Iron, copper, stone and coal comprise the desired first industrial tier; advanced recipes require factories. A viable fresh start and a recovery path from empty stock take precedence over activating all mixed construction bills.

**APPROVED PROTOTYPE:** OE-D01–OE-D10 were selected for the bounded opening economy in v0.2, with conditional P2A approval separately recorded by the developer. The following preserves the detailed historical package, including P1/P2A/P2B acceptance requirements, with the P0 acceptance status updated. The table labels below are original to Opening Economy, not Hub design. P2B/P2C/P3/P4 are subsequent separately reviewed stages; this document does not authorize them.

### P1 · Prove the start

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

### Prototype tuning only

| Parameter | First test value |
|---|---|
| Hub stock, capacity, generation, radius | 15 ingots + 0 ore, 40 total, 12 power, 4.5 world units |
| Walking speed and interaction reach | 4 units/s, 1.5 units from actor to nearest accessible target surface on the ground plane, unobstructed |
| Cargo | One temporary slot, 8 ore, no weight. Full general inventory is deferred. |
| Harvest | 3 uninterrupted simulation seconds per ore. Hold to repeat. Four ore take 12 seconds. |
| Hub recipe | 2 ore → 1 ingot in 6 powered seconds at 1 power. Existing automated reference is 2 seconds. |
| First major wave | Compare 10 and 15 minutes later. Neither is a P2 timer change. |

Only these settings and the authored geography are trial values. Keep them independently tunable in successor data. Verify hand extraction is slower than the actual Miner before balancing. Preserve common infinite deposits, finite starter stock, slow manual work and limited continuous Hub generation as design rules.

### P2A · Harvest, carry and deposit

1. Use context prompts for Harvest and Deposit ore. Bind through existing input conventions without stealing placement, authorization or camera controls. Ignore interaction while UI or placement owns input. Camera proximity never qualifies.
2. Start a harvest only within reach of valid ore with cargo space. Recheck on completion. Release, obstruction, leaving range or changing target cancels the incomplete cycle. Stop at capacity. No yield from interrupted work or double credit on repeated input.
3. Deposit on one explicit press. Transfer the lesser of carried ore and available Hub capacity. Respect reserved return space. Commit debit and credit together through the existing inventory authority, update its revision and preserve claims. On stale state revalidate or reject without loss. A rejected transfer leaves cargo untouched.
4. Display carried quantity, capacity, Hub ore and ingots, usable stock, progress and clear rejection reasons. Keep any remainder with the player. No crafting, drone pickup from the actor, mixed bills or automatic collection from Storage in P2A.

**P2A acceptance.** Walk the round trip with camera elsewhere. At 2.9 s receive nothing. At 3 s receive one. Hold to eight and stop. Verify blocked and out-of-range interactions, repeat input, finite-source compatibility and a full Hub. At 39/40 with eight carried and no protected space, transfer one and retain seven. Verify reregistered input cannot duplicate the transfer. Confirm a fresh four-ore deposit gives 4 ore / 15 ingots.

### P2B · Attended Hub crafting

- Press Start at the Hub for one batch and remain in range. Reserve two unclaimed Hub ore atomically. Keep inputs in the Hub until completion. Check net capacity after consuming inputs, so a 40/40 Hub containing two available ore can craft down to 39/40. Protect construction reservations and incoming returns. No new inventory ledger.
- Advance only with the full power grant. Use the existing allocator. Preserve a running construction grant. At the reference values 7 construction + 1 crafting fits within 12. Show why work paused and how to restore power. Switching generation on must cost no materials. Loss of power pauses progress, restoration resumes once.
- Leaving range or canceling releases the craft claim, discards partial progress and consumes nothing. Completion atomically debits two ore, credits one ingot, releases the claim and updates the revision once. Ignore stale callbacks. No craft from drone cargo, staging or escrow.
- If cargo or Hub is full, report the actual blocker. Allow crafting from full ore stock. For awkward stock such as 39 ingots + 1 ore, spend an ingot on valid construction or free space through an authorized transfer. Do not silently delete stock. If a later mixed bill needs raw ore with no valid space-making action, require withdrawal before enabling that bill in P3.

**P2B acceptance.** Test one ore, two reserved ore, a full Hub, cancel just before completion, range loss, competing construction, generator off/on, repeat completion and a second batch. From zero stock collect eight ore and deposit. Craft three times to reach 2 ore / 3 ingots, the exact future Extractor bill. This takes 42 seconds of work plus travel and interaction. Demonstrate recovery without spawning resources. No actual timed Extractor is required yet.

### Ledger checks and subsequent gates

| Scenario | Harvest | Craft | Result before construction |
|---|---:|---:|---|
| Normal start, future pair plus one belt | 4 ore | 0 | 4 ore / 15 ingots. Future spend 4 / 8 leaves 0 / 7. |
| Empty start, same pair and belt | 20 ore in three trips | 8 batches | 4 ore / 8 ingots. 108 seconds of work plus travel. |
| Normal start, older four-belt example including Press and Storage | 12 ore in two trips | 4 batches | 4 ore / 19 ingots. 60 seconds of work plus travel. |

These are inventory proofs only. Do not confuse them with a playable verified factory. Track each material across actor, Hub, cargo, stage, escrow and output. Claims are subsets, never extra items. Count extraction, transformations and final expenditure exactly once.

**Sequence (updated status).** P0 is formally accepted; preserve evidence and confirm current checkout. P1 validate the layout and decisions. P2A prove physical deposits. P2B prove recovery. P2C only if required. P3 reserve complete mixed bills, use sequential deliveries and prove exact cancellation and full-return handling. P4 build Extractor and Smelter, bring actual output and raw ore back through authorized transfers and fund another build. Plan player pickup of factory output before distributed Storage supply. Never credit production remotely.

**Engineering boundaries.** Recheck AGENTS.md, current HEAD and current handoff. Reference runtime edbb440 and docs b8ec0fb. Inspect world_interaction.gd, resource_node_runtime.gd, extractor_component.gd, main_construction_reservations_c5b_i2b.gd and existing authority, allocator and recipe components. Preserve U1B entry behavior, historical fixtures, manifests and evidence. Report separate tests, actual timings and unresolved failures per slice. Do not infer acceptance from this design.



### 4.1 P2A impact review — subsequent design decisions

**Conclusion: no later confirmed gameplay decision changes the already approved P2A implementation scope.** The following are compatibility constraints and future dependencies, not reasons to extend P2A.

| Later decision or clarification | P2A consequence |
|---|---|
| Finite starting Hub inventory, no free restock; HUB keeps limited continuous power | Reinforces OE-D02/D07 and recovery goal. Do not add or increase stock/power. |
| Fixed central core and reserved future attachment areas; later player-selected landing | Preserve the authored fixed-Hub successor proof (OE-D01). Do not implement placement customization or modular Hub geometry. |
| Player is a mechanical ground commander with slot/stack cargo; no weight | Consistent with OE-D08 one-slot, eight-ore test actor. No full chassis, equipment, death, batteries or carry-capacity progression added. |
| Automatic passive drone recharging (DR09 A), hybrid coverage (DR08 C) | Future drone operation rule. P2A manual harvesting remains energy/grid independent, and accepted drone and power behavior is preserved. Do not add charging simulation or bays. |
| Small deployed fleet (DR02 B), utility-to-specialist model (DR01 C) | Compatible with existing two-drone prototype. Does not authorize replacing accepted builder/logistics roles, changing quantities or manufacturing drones. |
| Explicit player authorization for destroyed-structure rebuild (HUB-D27); physical material custody | Consistent with existing custody. P2A does not introduce destroyed structures, repair jobs, or reconstruction UI. |
| Hub/local Storage supply direction, withdrawal of unreserved material, later warehouse roles | Introduce only when separately authorized. P2A is explicit nearby actor-to-Hub deposit; no automatic proximity transfer, warehouse supply, conveyor input, drone pickup from actor or output withdrawals. |
| Hybrid research and manufactured packages (HUB-D32/33); campaign, environmental and communications systems | No dependency for this proof. Do not introduce research, environmental debuffs, remote communications, campaign or loadout infrastructure. |
| More general personal crafting discussions | Not a change to confirmed attended Hub ore-to-ingot P2B path; see clarification in §6. |

Keep the P2A P1 feasibility gate, canonical Test Ore/Test Ingot identities, one successor deposit, actor interaction/camera isolation, ownership/revision checks and exact acceptance scenarios. If current checkout evidence contradicts the historical proof assumptions, report the specific conflict and ask for narrow scope approval rather than changing design or accepted baseline.

## 5. World, planets, exploration and mission objectives

### Confirmed planetary structure

- Present three planetary assignments, showing environment and difficulty only before selection; conceal enemy family at selection. Challenge increases through campaign progress, corporate access, player choice and planetary conditions.
- Large, finite, conquerable planetary maps; one biome and one enemy family per planet, with variants within the family. Vary geography, deposits, rarity, optional events and claimable structures. Occasional creatures/events support a sense of discovery; avoid unrelated full enemy families on one world.
- The player ultimately places the fixed Hub within an authorized valid landing area. Region selection before landing is unresolved. One authored proof layout in OE is intentionally narrower.
- Natural terrain constrains initial placement. Later excavation, leveling, foundations, bridges and tunnels are desired, with normal factories grounded on terrain. Specialized weapon platforms are a separate feature from belt elevations.
- Exploration, current visibility and ownership are separate. Unexplored black fog; explored but not currently observed shows grey last-known geography. Real-time enemy movement requires actual observation via the commander or eligible surveillance infrastructure.
- Territory is never permanently safe merely because it is explored or has been occupied. Enemies may retake unclaimed land and form new nests.
- Mission objectives vary: processed-resource shipments to the ship, clearing strongholds plus a final assault, or other separately designed planetary objectives. Deployment duration varies with world, goal and difficulty. Exact victory criteria, extraction rules and minimum/maximum playtime are unresolved.
- Claimable buildings may require clearing occupants, destroying an exposed threat, preserving a facility or interacting with a protected objective. They can offer industrial, research, power, radar, military or logistics benefits; specific facility catalog/rewards are proposals.

### Environmental adaptation (HUB-D20–D22, D25)

**CONFIRMED:** selective environmental effects on the player, drones, future vehicles and eligible industrial equipment. All specializations can research and manufacture mitigation; Expedition Command gains earlier/basic advantages and superior adaptations. Roads/pathways mitigate terrain-specific movement penalties, not absolute safety or obligatory universal speed bonuses.

**Design directions / proposals:** Snow and sand can slow unadapted off-road movement; mud/shallow water, cold/heat, dust storms, corrosive atmospheres and visibility hazards are candidate effects. Selectively model energy, traction, visibility and equipment efficiency without penalizing every actor in the same way. Equipment can address broad hazard categories rather than requiring a new gear item for every texture. Developed concrete routes can restore reliable movement; ordinary concrete paths can be built over. Specialized floors for hazards and reinforced transport roads are future details.

Do not treat illustrated 70%, 95%, 98%, 100% movement values, listed biomes, storm frequencies or environmental energy penalties as approved statistics. Exact planetary catalog, occurrence and damage/mitigation models are deferred.

## 6. Player, interaction, chassis, crafting and recovery

### Confirmed player model

- Mechanical humanoid corporate expedition commander, physically present in the world. Visible equipment changes desired; separate installed equipment and inventory. Adjustable overhead camera stays independent of actor interaction reach.
- Slot/stack inventory, no item-by-item weight mechanic. Vehicles have their own cargo. Movement remains possible with an empty personal battery, with loss of powered capabilities; recharge automatically inside powered coverage. Environmental movement and travel danger are distinct from inventory weight. Preparation and enemy danger discourage unrestricted roaming.
- Early manual gathering/crafting is a bootstrap and recovery tool, not an advanced portable manufacturing chain. Basic crafting is at a physical station, with integrated Hub crafting established in OE-D06/P2B and HUB design. No inventory crafting. Ordinary advanced goods are made by factories.
- Timed construction and drones remain primary. Limited personal construction/assistance at approved sites and portable equipment deployment are broader design directions; personal construction/assistance consume personal battery and must respect bill, placement, coverage where required and completion authority.
- Later hybrid chassis (HUB-D25, D28): permanent foundational improvements plus interchangeable equipment. Research, manufacture and physical installation at a suitable Hub/facility for advanced gear; Expedition earlier and superior adaptation. Equipment categories (mobility, environmental resistance, energy, sensors, utility, cargo, protection), exact slots and stats are proposals.

**Crafting clarification:** The early conversation considered a separate Field Fabricator, a personal crafting station, and the extent of emergency/basic Hub recipes. The mandatory separate first workstation was superseded by integrated Hub manual crafting. The recovered later reference to a personal Crafting Station / option B does not establish a replacement of OE-D06 or an additional P2A/P2B requirement. Long-term division of personal-station vs Hub recipes, including emergency crafting and cheap ammunition, must be resolved before expanding beyond the approved attended ore-to-ingot proof.

### Death and recovery (HUB-D29, D38)

- As long as the Hub stands, default commander reconstruction is available without a resource penalty or spare chassis stockpile. Ordinary enemy attacks or power outages cannot cancel the ability to reconstruct. Manufacture/reassemble a new body through the Hub; the mechanism cannot create duplicate equipment. Hub destruction ends the mission.
- Installed equipment, permanent chassis upgrades and active configuration are restored after death. Carried materials, manufactured parts, uninstalled equipment and other inventory items drop into a physical recovery chest at death. Do not include retained equipment in salvage or credit cargo twice.
- Persistent marked chests can be collected manually or through player-authorized drone retrieval inside eligible operating reach. Multiple chest handling, partial collections, inaccessible landings, enemy immunity/destruction and exact default death/reconstruction duration remain unresolved. Earlier proposal that chests are immune to enemies is not independently approved. Optional difficulty-specific consequences were desired; do not change default recovery.
- D38 authorizes a gameplay mechanic, not automatic retrieval without player authorization. The drone can pick up only actual still-present contents, respecting destination capacity and custody.

### Vehicles and mobile operations

**CONFIRMED direction:** limited companion drones, personally controlled scouts, ground combat vehicles, mobile construction, mobile artillery and military trains. Prefer grid-charged vehicles with finite ammunition. Configurable chassis assembly is preferred, fixed vehicles a fallback. A deployable mobile drone hub is confirmed (DR12 C). No traditional army management or aircraft in current scope. Vehicle assembly complexity, terrain navigation, cargo, ammunition and unlock costs are deferred. Do not treat an advanced drone survey/air freight concept as authorization for an aircraft system.

## 7. Central Hub, modules and specializations

Source: Central Hub Design v1.3; all confirmed Hub selections are carried in the decision register (§17) with numerical tuning separated.

### Core architecture (CONFIRMED)

- Fixed core, permanent within each planetary deployment; Hub is not invulnerable. When structural integrity reaches zero, the deployment fails. Four initial physical expansion positions (HUB-D01), additional slots unlock through physically constructed framework. Exact site geometry, dimensions and final capacity are unresolved.
- Mixed upgrade installation: some internal upgrades directly installed; major modules and structural expansions physically built using construction drones. Variable-sized modules occupy compatible positions, with hybrid attachment restrictions and flexible placement. Clear conflicting infrastructure with applicable material recovery, build over ordinary concrete paths. No free repositioning or magical relocation.
- Reconfiguration costs resources and time, uses dismantling and reconstruction, and respects material custody. Four working Hub tiers: Expedition, Industrial, Advanced, Planetary. Tier labels, exact prerequisites, total positions, small/medium/large footprint examples and cost statistics are provisional.
- Core functions develop from basic inventory, manual crafting, starting fleet coordination, limited power, integrated defense and reconstruction. Landing scope stays governed by Opening Economy, not the eventual late-game Hub.
- Existing construction authority remains the source of truth. Hub/local eligible Storage sourcing is the longer-term direction; initially no required direct conveyor feeding of Hub. Earlier questions about optional Hub conveyor input and expanded storage supply had conditional/mixed answers; keep these unresolved beyond the opening proof.

### Specializations

**CONFIRMED architecture (HUB-D05–D17, D19):** universal systems for every specialization, progressive unlock of one primary command and one active advanced branch, functional supporting-module synergies, physical branch modules, costly reconfiguration. Supporting module types can be used across commands with matching-command benefits. All strategies must be viable; enemy types influence strategy without mandating a branch.

| Primary command (working names) | Advanced branch A | Advanced branch B | Intended differentiation, not finalized stats |
|---|---|---|---|
| Fortress Command | Bastion Engineering | Tactical Defense | Defensive endurance, resilience and coordination versus active defense. |
| Industrial Command | Mass Production | Logistics Optimization | Manufacturing coordination/throughput versus material transport and supply. |
| Expedition Command | Reconnaissance Command | Frontier Operations | Exploration, hazard detection and surveying versus remote infrastructure and regional operations. |

Tier 1 universal; Tier 2 foundational specialization; Tier 3 advanced branch; Tier 4 exclusive enhancement and potential limited secondary capability. Secondary access requires Tier 4 infrastructure **and** dedicated research, compatible auxiliary physical module, available space and resources (D17 hybrid B+C). It never provides a second complete primary branch or all Tier 4 exclusives. Tier 4 exclusive upgrades install on the corresponding existing branch module through drone-assisted construction. These are architecture requirements; the actual branch names, module catalog, functions, benefits, power bills, mutual exclusion matrix and unlock graph remain working design directions.

### Damage and survival

HUB-D18 confirmed threshold-based degradation: clearly distinguish operational, damaged, critical and destroyed; exact thresholds and disabled functions are deferred. Passive physical improvements should not vanish because electrical power is lost. Advanced powered functions need their valid support. Structural dependency behavior (a disconnected downstream module pauses rather than instantly being destroyed) is proposed, not an approved cascade rule.

The Last Stand should concentrate available resources on survival rather than guarantee invulnerability or free supplies. Detailed triggers and transfer/reserve mechanics remain open. Do not alter accepted gameplay behavior just to support these future Hub states.

## 8. Electricity, communications, emergency mode and policies

### Confirmed electrical directions

- Power poles connect automatically and supply by radius; substations, transmission towers and backup generation progress later. No per-building wiring or electrical transmission-capacity limit. Generation and demand still matter. Fuel, steam, renewables and nuclear are future production tiers.
- Hub generates consistent limited power throughout mission; no baseline dependency on a separate emergency battery. Default and Emergency coverage modes; Emergency smaller coverage to support essential nearby defense, drones and player. Output does not magically increase on switching modes.
- Conveyors consume no electricity. Ammo Silos and distribution relays draw no electricity under existing design. Turrets require power while firing, zero when idle. Powered manufacturing and lab facilities depend on sufficient granted power. Avoid violating existing construction grant, pause and resume rules.
- Configurable shortage priorities; protect essential functions (HUB-D24) and allow eligible priority overrides. Player reconstruction remains available while Hub stands even in ordinary blackout or attack; define implementation without creating unlimited operational grid power.
- DR08 hybrid drone coverage requires valid powered coverage + eligible station reach + sufficient energy. DR09 A passive replenishment in powered operating coverage; DR14 adaptive charging priorities based on energy, urgency, emergency modes and policies. Personal automatic recharge within powered coverage is also established. Detailed power demand, recharge/consumption and reserve thresholds remain deferred.
- Basic enemies may damage infrastructure incidentally, intelligent species may explicitly target electricity infrastructure, appropriate variants may disrupt it. No direct wire micro-management.

### Operational modes and automation

HUB-D23: automatic Hub operational states with player override. Proposed working names: Normal Operations, Defensive Alert, Emergency Operations, Recovery Operations and Last Stand. They are logically distinct from Default/Emergency electrical coverage mode. Proposed priorities: survival/reconstruction, immediate defense, emergency recovery/repair/charging, essential logistics and construction, then discretionary advanced systems. Exact priority taxonomy, trigger timing and oscillation prevention are not finalized.

HUB-D26: hierarchical global defaults, local/outpost overrides and individual eligible overrides. Sensible automatic defaults minimize micromanagement. DR04 supports automatic drone assignment with optional priorities. New priority decisions must not steal physical cargo or invalidate active commitments; normal work should not starve indefinitely when resources are ample. Protected stock policy is a design direction; exact limits, eligible releases, inheritance and accounting are pending DR21. Automatic policy changes cannot authorize rebuilding destroyed structures.

### Communications and remote management

HUB-D30 progressive communications: basic monitoring and local controls at landing, later communications research and relay/outpost networks. Distinguish electricity, communications, drone operating reach and material transport. A communication tower is not a power or flight-range extender. Local deposits, chassis installation and physical interactions remain local even when remote management is available.

HUB-D35: upon communication outage, disconnected outposts retain their last valid local policies and continue locally feasible tasks if power, materials and other infrastructure permit; lose live remote control/status. No artificial shutdown of an entire otherwise functioning outpost. Exact range, relays, topology, stale status, command handling and reconnection reconciliation are deferred. The precise rule for new cross-region logistics during an outage is part of DR20 and later design, not a blanket approval.

## 9. Construction, repairs, demolition, salvage and physical recovery

### Confirmed construction

- Preserve timed construction, Direct Build and Blueprint workflows, physical material delivery, valid placement and authorization, power checks, exact costs, and conservation. Drones remain primary. Existing Press Blueprint-only restriction preserved until separate approval.
- Material reserved on assignment under established drone construction direction; preserve actual accepted full-bill/staged rules and claims in current source. Logistics DR16 staged reservation alternative remains **unapproved**, not a migration instruction.
- Relocation: dismantling, recover eligible materials, physical movement and reconstruction. In-place tier replacement or larger footprints subject to clearance and compatible module/recipe/settings where approved.
- Early simple materials; progressively mixed bills/components; specialized prefabricated kits remain an open decision. No bypass of bills through personal assistance or duplicated material ledger.
- No routine mechanical wear. Repairs are to damage, not an idle maintenance tax.
- Standing damaged structures may be repaired automatically according to configured repair policies with real available repair materials, eligible drones, valid coverage and access. Construction/utility drones can repair initially when capability is available, later Maintenance Drone improves role efficiency; player repair kits are a desired option. Repair costs and timing are deferred.
- Destroyed ordinary buildings retain a reconstruction blueprint and require explicit developer/player authorization before rebuilding (HUB-D27 clarified). Individual click or quick bulk selection through UI; area selection was a proposed convenience. After approval, normal material and construction task rules apply. Auto repair must never circumvent reconstruction authorization.
- Preserve recoverable items, count recovered material before replacement expenses, and retain the building's intended settings where compatible; exact saved recipe/orientation/priority/connection restoration rules are proposed. No uncontrolled repeated destruction/rebuild loop.
- Quick clear of conveyor contents recovers actual items into a nearby crate for logistics drone pickup and delivery to nearest eligible Storage. If capacity or path missing, keep items recoverable. Destruction drops cargo on ground; grouping visuals must not change amounts. Dismantling refunds, crate interaction, enemy-caused losses and explicit destruction policy need further design.

### Deferred v0.4 drone design

Blueprint placement/staging rules, bulk building, construction, repairs, authorized rebuild, dismantling/salvage, return-space handling beyond accepted foundations and UI are next design topics, not confirmed new algorithms. Preserve existing material custody chain (source, reservation, cargo, staging, escrow, consumption, returned cargo, lost/recoverable items). Cancellation before collection releases claims; after collection any material recovery must be physical. Any intended consumption/loss must be explicit. A reservation is not an extra item; terminal events cannot duplicate inventory on stale callbacks or retries.

## 10. Resources, manufacturing, conveyors, logistics and storage

### Confirmed industry

- Raw common deposits (iron, copper, stone, coal first tier) are infinite, with variable geology, concentration, size, depth and access/throughput. Rare materials may be finite or rate-limited. Hand gathering slow; automated mining the sustainable industrial source. Keep historical finite resources intact.
- Progress from ingots to plates, rods, gears, increasingly specialized processing, configurable/selectable assembler recipes, future refining, chemistry, fluids and electronics. Advanced construction prefers components; specialized kits not finalized.
- Direct machine ports; choose input then output during placement, sensible defaults, detection, repetition, copy, rotation, mirror and safe reconfiguration. Small recipe-dependent buffers; preserve stock across pauses, recipe change, blocked output or capacity conflicts.
- Physical belts single lane, single material per line assigned by first item. Direct connections; splitters and mergers; four elevations only (−1 underground, zero, +1, +2). Ordinary factory structures remain on terrain. Layer visibility must not disable underlying simulation. Belts require no electricity. Preserve quick-clear and dropped cargo rules.
- Physical storage, slots/stacks, filters and protected reserves as preferred progression. No global teleporting physical stock or remote credit of manufacture to construction. Player deposit/pickup and authorized transfers are physical. Future regional bulk freight via railway and fluids/gases via pipelines. Air/aircraft not currently in scope.
- Upgrade storage footprint/capacity and optional drone stationing. Developer endorsed investigating two-layer storage access with elevated conveyors and drone loading/stations; two-layer geometry and actual slot/port configuration remain unfinalized. Earlier A/C warehouse choice was mixed; no mandatory warehouse role taxonomy yet.
- Earlier Hub sourcing direction: Hub plus eligible local Storage, nearest eligible source as a preferred starting decision, with potential wider selection to prevent resource lock. Explicit handling of unreserved withdrawal was favored; exact destination, protected return capacity, reserve override and production extraction permissions remain unresolved. Do not infer direct Storage authority for P2A, or authorize new material sources via this handoff.

### Logistics direction and boundary change

Historical v0.1 restricted logistics drones to construction, repair and recovery materials, excluding ordinary production freight. **DR05 B** selects complementary systems with belts for continuous bulk transport and drones for flexible delivery, not full replacement and not strict construction-only separation. This revises the earlier categorical restriction to the extent that flexible warehouse/regional logistics are intended; it does not approve unrestricted direct delivery to all production buildings. DR22 is awaiting a decision. Present physical movement, eligible pickup/delivery, task assignment and constraints as requirements; leave detailed request-based production supply unapproved.

## 11. Drone Infrastructure and Automated Logistics

### 11.1 Approved fleet model (DR01–DR07)

- Small deployed starting fleet (DR02 B); existing two drones are the opening-economy proof fixture, not a final number. Utility/general-purpose drones initially (DR01 C), with later specialized variants; do not retroactively change accepted builder/logistics actors without separate engineering scope.
- Basic Hub drone manufacturing plus dedicated facilities for advanced units (DR03 C). Physical manufactured assets; can be damaged or destroyed, with sensible recovery/avoidance behavior (DR06 C). Actual replacement rates, enemy targeting, cargo loss, manufacturing recipes and damage thresholds are deferred.
- Automatic eligible task assignment, optional player priorities and regional policies (DR04 C). No requirement to micromanage each drone. Belt/drone complementary roles (DR05 B).
- Eligible models can be refitted at appropriate stations; advanced models require dedicated manufacture (DR07 C). Do not convert a drone with active custody into another drone or duplicate its inventory; refit costs and compatible models require design.

| Working class | Proposed capabilities and role (not final restrictions) |
|---|---|
| Utility Drone | Basic construction, flexible material delivery and unlocked repair tasks; remains useful as a relatively simple multipurpose asset. |
| Construction Drone | Efficient assembly, module installation, authorized reconstruction; limited delivery/support. |
| Logistics Drone | Flexible physical material transport, larger cargo, warehouse/outpost distribution and authorized inventory retrieval. |
| Maintenance Drone | More efficient repairs and emergency recovery of eligible infrastructure. |
| Survey Drone | Potential mapping, environmental awareness and exploration support; future design, not an approved specific vehicle or mandatory unlock. |
| Combat drone | Deferred to defense design; turrets remain the primary automated defense. |

Proposed level order: starter utility fleet, specialized construction/logistics, maintenance and regional fleets, advanced planetary/environmental variants. Illustrative tiers, unlock recipes (structural components, motors, electronics, batteries, specialized tools), payloads, flight/transport speed, health and allocation statistics are unapproved balance.

### 11.2 Stations, range, charging, reassignment (DR08–DR14)

- **DR08 C:** normal work requires powered coverage, station reach and sufficient energy. The electrical network does not grant unlimited regional operating range merely by being connected. Distinguish fleet coordination, physical home station, operating coverage and energy.
- **DR09 A:** drones passively recharge in powered coverage. **Do not mandate a dedicated docking/charging-bay visit for routine operation.** Earlier DR09 C physical distributed charging recommendation is superseded, as are assumptions that every station needs a fixed simultaneous bay throughput bottleneck. The energy model may still represent nonzero drain and available power; the exact active/idle recharge rate, priority allocation and consumption are unconfirmed. Dedicated/accelerated charging or supplementary support is optional and requires approval if retained.
- **DR10 B:** selected warehouses optionally upgrade to house/station drones; ordinary warehouse storage remains useful. Central Hub station and dedicated drone hubs as architecture; the exact housing, coordinating, refit and zone-capacity rules are to design. Warehouse drone charging means powered recharge in the approved model, not a mandatory dock.
- **DR11 C:** regional fleets with persistent eligible home assignments; physical reassignment between facilities and temporary assistance, never teleport. Check capacity, route, energy, current task and material custody. Exact relocation triggers and cooperation rules are proposed.
- **DR12 C:** deployable mobile drone hub, establishing temporary local operations and limited independent power/coverage. It must support remote expansion without unlimited energy or materials. Proposed stationary deployment and finite cargo, local fleet, redeployment behavior to finalize.
- **DR13 C:** intelligent recovery following outage: stop unsafe new work, seek available powered support, pause or safely land when necessary; preserve physical cargo. Recovery may involve a reachable alternate facility, restored coverage, player rescue or future recovery drone. Exact thresholds, routes, stranded-drone recovery costs, emergency transit across uncovered areas and failure behavior remain deferred.
- **DR14 C:** adaptive charging priority still applies under passive charging by allocating available recharge power to critical energy, urgent tasks, emergency state and player policies. This is not approval of the earlier charging queue/bay design.

Stationing, electrical coverage and communications overlays are proposed management aids. The exact geometry of power/network/station reach, allowed travel routes, overlap, safe return-energy checks, fleet capacity, power draw and independent mobile supply need later balancing/verification. No new powered coverage requirement for OE manual harvesting.

### 11.3 Automated material logistics v0.3 — proposed pending DR15–DR22

The entire v0.3 decision set remains unapproved. The physical material conservation principle and assignment-time reservation from earlier design are retained; none of these newer detailed rules is a direct implementation instruction.

| Proposed mechanic | Intended behavior | Status / decision |
|---|---|---|
| Configurable warehouse roles | General storage, supply, request and reserve roles per item; not four mandatory buildings | DR15 pending |
| Consolidated inventory | Distinguish physically stored, reserved, protected, available and physically in-transit stock; disconnected regions not instantly accessible | Design direction; detailed visibility pending |
| Adaptive staged reservations | Individual assigned shipments, partial fulfillment where appropriate, construction preserves task-specific complete bill requirements | DR16 pending |
| Intelligent supplier selection | Eligible material, distance, availability, drone coverage, charge, destination capacity, player preference | DR17 pending |
| Configurable replenishment | Minimum/target stock, in-transit accounting, shipment batching, request priority and permitted regions; prevent duplicate requests or balancing loops | DR18 pending |
| Progressive delivery optimization | Single-destination early; researched multi-stop delivery later with valid request, cargo, destination capacity and energy | DR19 pending |
| Local-first connected distribution | Prefer regional sources, allow automatic authorized cross-region transfers when supported; offline local autonomy | DR20 pending |
| Hierarchical protected reserves | Global/region/warehouse priorities without double protection or preempting active claims; explicit emergency-release policies | DR21 pending |
| Eligible manufacturing interfaces | Direct drone delivery only to compatible logistics interfaces; retain conveyors as primary continuous production | DR22 pending |

Proposed drone cargo slot/stack capacities, warehouse quantity sliders, sample inventories and priority tiers P0–P4 are illustrative. The direction is to avoid a per-item weight system; specialized cargo details remain open. Global display is not global consumption authority. Track actual stored stock, reservations as subsets, cargo and destination capacity separately.

Examples for later design review: simultaneous requests cannot reserve the same quantity; incoming shipments reduce outstanding demand; canceled jobs release uncollected reservations and physically return collected resources; a full/destroyed destination blocks or redirects only through authorized paths; lost/stranded drones preserve recoverable ownership where possible. Warehouse-to-warehouse cycles should not repeatedly ship identical stock back and forth. These are safety/consistency design requirements or proposals consistent with accepted custody, not approval of a new scheduler or an instruction to modify existing tests.

### 11.4 Future drone phases

v0.4 construction/repair/reconstruction/salvage; v0.5 scheduling, fairness, conflicts and failure recovery; v0.6 remote outposts and mobile infrastructure; v0.7 advanced specialization benefits; v0.8 consolidated drone design. Fortress command may improve repair/emergency coordination; Industrial command may improve distribution/manufacturing; Expedition command may improve remote and environmental operations. Specific benefits must not bypass universal eligibility, power, material or risk constraints. All remain future scope.

## 12. Ammunition distribution, automated defense and first assault

**CONFIRMED:**
- Ammunition starts cheap/simple and progresses into specialized ammunition, fuel, rockets and advanced weapon supplies. Physical manufacture and storage remain meaningful.
- **No direct conveyor feed to individual turrets.** Conveyors or rail may supply regional Ammo Silos (not the turret itself); Silo coverage/extensions/sectors and individual turret magazines are the planned design. Ammo Silos and relays consume no power. Compatible vehicles can refill automatically in coverage. Deduct each material transfer once.
- Hub integrated turret from deployment, small internal deployed ammunition reserve and replenishment from the Silo system. Limited Hub power; Emergency mode concentrates support on critical nearby functions.
- The earlier and later discussions allow evaluating a global ammunition-storage abstraction if local Silo consumption/ranges fail to balance very large attacks. **This is an alternative for later balancing, not an approved replacement** for regional Silo rules. The no-turret-belt decision is unchanged. Preserve the current prototype ammunition-only input compatibility boundary until a separately approved migration.
- Turrets draw power while firing and zero when idle; 360° rotation, weapon-specific range, terrain obstructs direct fire, friendly structures do not block friendly shots, no friendly fire. Indirect fire rules depend on weapon type.
- Future defensive research: wall material, height, thickness, reinforcement, mounted weapons, defensive platforms, conventional/explosive/area/energy/passive defenses. Configurable targeting priorities baseline; coordinated targeting if profiling permits. No mandatory combat drone system.
- Major attacks handled largely by automated defenses. Early patrols distinct from first major assault; compare 10 and 15 minutes only after starter pacing measurement. Neither timer is an approved P2A/P2B change. Test time to first powered/stocked defense and recovery from mistakes.

**UNRESOLVED:** final Silo sector/range/overlap, transfer event and magazine rules, replenishment rate, starting reserve count, global-ammo fallback, power/fire synchronization and priority rules, Direct Build policy for timed Turret, retaliation limits, actual first-wave timing and enemy count. Establish first defended factory in separately authorized slices; preserve historical turret input scenes and tests.

## 13. Enemy families, waves, nests, siege and conquest

**CONFIRMED:** one primary enemy family per planet with appropriate variants and behaviors; e.g. biological/zombie or mechanized family as candidate themes, not a final roster. Danger arises from the environment and the player industrializing territory.

- Spawn sites/nests grow when unmanaged. Waves use a timer or trigger with population, industrial development and animal/species behavior factors. Different enemies react to combinations of noise, pollution, extraction, expansion, time and casualties.
- Enemies seek accessible routes; intelligence varies by species, and smarter enemies may prioritize exposed critical infrastructure or exploit observed countermeasures. Basic types may attack incidentally. Territory can be recolonized; no permanent safe zone.
- Prefer independent enemy development followed by industrial threat assessment, species-specific reactions and adaptation to player capabilities actually encountered. Research-completion threat increases are a simpler fallback, not final primary behavior. Avoid punishing players just for researching.
- Small nests can be cleared personally, medium threats may require vehicles and support, major strongholds need industrial expansion, forward supply/defenses and suppression before the player finishes required objectives. Large sites may retaliate with an extra assault.
- Exposed nests may be finished by eligible artillery automatically; objectives needing physical interaction or preservation of claimable buildings require the player. Vary capture/clearance types.
- Rare creatures, random events and discoverable facilities enhance world variety; exact encounter types, frequency, rewards, wave AI, nest sizes, siege thresholds and enemy adaptation performance are deferred.

## 14. Research, technology tree and manufacturing progression

### Confirmed and updated research mechanics

- Research is local to the current expedition, enabled by physical infrastructure. Originally electricity-powered laboratories generated Research Points (RP), with capped storage, one active project initially, unlockable parallel projects, and quantity/quality determining output. Technology is visually organized in industrial tiers with individual prerequisites and interconnected categories; higher tiers require higher-capability labs.
- **HUB-D32 C:** basic foundational research integrated into Hub, followed by dedicated automated research laboratories.
- **HUB-D33 C:** factories manufacture physical research packages; research uses these in addition to appropriate powered infrastructure. This **supersedes the earlier exclusion of manufactured science/consumable research materials**. Keep power and lab progression directions; do not silently replace the previously confirmed capped RP model. Whether packages generate a capped RP pool, directly fund project progress, or use another hybrid accounting method remains an explicit integration question. Rates, idle behavior under material starvation and allocation between labs/projects require a design decision and balance.
- Preserve preference for search, filters, visual prerequisite highlighting and queue; UI layout remains proposed. Lab construction costs, research storage cap, output, simultaneous-project count and high-tier eligibility are not final. Earlier laboratory efficiency question permitted A (full output) or D (higher-tier labs) as compatible possibilities; exact interaction/diminishing returns is unresolved.
- Discovered technologies, abandoned research facilities, environmental surveys and recovered enemy technology are meaningful optional rewards. HUB-D36 C confirms discoveries can grant optional technology and accelerate progress, but essential technologies must always have reliable non-random progression paths. Reverse engineering may combine salvage, specialized facilities and RP under the earlier selection; update this interface coherently once package accounting is decided.
- Enemy-family and biome-specific technologies are appropriate optional paths. Research architecture should encourage automated industrial progression and exploration without a mandatory specific branch or random bottleneck.

### Working tier structure (not a finalized unlock graph)

Hub Tier 1–4 is separate from the industrial/research tier catalog. An earlier research proposal used Tier 0 Corporate Deployment, Tier 1 Industrial Foundation, Tier 2 Industrial Expansion, Tier 3 Heavy Industry and Tier 4 Advanced Industry. Those labels and alignment with Hub Tier 1–4 are provisional. Confirmed preference is visual tier grouping and prerequisite-based advancement, not a strict linear gate requiring every unrelated research item.

| Candidate category | Purpose |
|---|---|
| Industrial engineering | Extraction, manufacturing, processing and recipes |
| Logistics engineering | Conveyors, drones, storage, transportation |
| Electrical engineering | Power generation, distribution, storage |
| Defensive engineering | Turrets, ammunition, walls, countermeasures |
| Expedition engineering | Exploration and outposts |
| Environmental engineering | Adaptation and hazard mitigation |
| Chassis engineering | Installed equipment and player upgrades |
| Command engineering | Hub structure, specializations, modules |

Illustrative research packages: basic engineering, electrical, advanced engineering, environmental, command and planetary. The exact list, recipes, number of categories, rates and lab output coefficients are **PROPOSED**. Do not make illustrative RP tables (including the historical corrected 2,800 RP Tier 1 example), package recipes or real-world kW/MW figures into final constants.

Repeatable endgame research remains deferred. Dedicated specialized labs for experimental discoveries rather than every category remain an option, not an approved final facility catalog. The confirmed Hub-to-lab sequence does not add research to P2A or the attended P2B proof.

## 15. Campaign progression, failure, archives and starting loadout

**CONFIRMED:**
- Finite campaign of planetary deployments/objectives; optional New Game Plus or endless career after completion. Exact campaign length, victory requirements, campaign difficulty progression and final endgame selection remain unresolved.
- On victory archive the completed planet as a historical record, with no return to play, passive resource production or continuous simulation of old worlds. Achievements and career statistics persist.
- Hub destruction loses the mission. Return to ship with financial penalty and route to another attempt; exact penalty, credit acquisition/accounting and bankruptcy protection are open. Player death while Hub stands is different from mission failure.
- HUB-D04 C and D34 C: permanent corporate blueprint archive, fresh physical planetary factory, local research/activation and industrial prerequisites. Previously archived knowledge reduces or removes repeat research as appropriate but cannot bypass local dependencies, required production facilities, command restrictions or researched prerequisites. Planet-specific research is reset/reestablished. Do not assume all researched technologies enter archive automatically.
- HUB-D31 C and D37 C: physical equipment may transfer only through an eligible limited starting loadout, constrained by corporate credits, cargo capacity and eligibility. This is not a player inventory weight system. Equipped items persist through ordinary local death; transfer across planets is a different restriction.
- Earlier preference for separate technology and equipment budgets/selected archived starting knowledge is preserved as a historical design direction where compatible. Whether archived technology access/activation consumes technology slots/budget independently of physical cargo, or changes under the later hybrid archive model, must be decided. No unrestricted carryover of built factories, unlimited equipment or full local research status.

**UNRESOLVED:** archive acquisition (earned, selected, purchased, hybrid), exact technology activation/eligibility, credit costs and rewards, loadout budgets, whether technology and equipment budgets remain separate, starting tech availability by difficulty, planetary victory-specific export criteria and campaign failure protection. Do not decide these implicitly from examples of cargo units or corporate credits.

**PROPOSED/FUTURE:** shareable conquest certificates and standardized challenge seeds, optional corporate storytelling, experimental planetary energy, prestige/endless advancement, separate online leaderboards and additional rare encounters. Creative and competitive progress should not silently share verification or campaign rewards.

## 16. Management, controls, onboarding, persistence and performance

### Confirmed intent vs proposed interface

- Central Hub as centralized management interface with gradually exposed features; global policies plus regional/individual overrides, automatic with manual control where appropriate.
- Proposed tabs: Overview, Construction, Logistics, Power, Defense, Research, Chassis, Policies. Surface real production, status, shortage, coverage, blocked jobs, reserves and active overrides without requiring constant manual micromanagement. Layout/art, shortcut bindings and numerical UI values are not approved.
- Proposed selectable power/drone/communications overlays, placement validity/coverage preview, map markers for recovery chests, searchable/filterable research, bulk reconstruction control. Avoid unexplained failures, dead buttons and hidden assumptions. Keep actor reach separate from camera reach.
- Manual deposits and equipment installation require physical interaction; remote management subject to progressive communication access. Bulk authorization does not imply automatic execution when material, power or site prerequisites fail.
- Optional tutorial planet, contextual help, searchable encyclopedia and configurable creative sandbox (tech, enemies, resources). These are intended game features, not part of P2A. Preserve first playable onboarding before advanced UI work.
- Define save/versioning requirements before persistent simulation expands: physical material ownership, inventory, claims/cargo, construction progress, research, upgrades, drone state, local policies, visibility and planet archival. Exact save format, migrations and offline simulation are engineering design tasks.
- Keep simulation throughput, item/cargo counts, energy and progress invariant under visual grouping, camera zoom, frame rates or layer visibility. Profile same loaded factory across views and combat; choose simulation detail based on evidence. No approved FPS, enemy-count or active-drone-count performance promise.

## 17. Decision registers

### 17.1 Opening Economy v0.2 — OE-D01–OE-D10

The detailed original table and trial values in §4 are preserved. These are **approved bounded prototype directions**, not final balance or authorization beyond existing P2A scope. The original ten rows are complete. Conditional approval of P2A after U1B acceptance and P1 verification was supplied in the engineering conversation; do not assume subsequent P2A completion or approval for P2B.

### 17.2 Central Hub — HUB-D01–HUB-D38

Selections below preserve Central Hub v1.3. The original option descriptions are consolidated paraphrases. HUB-D03 records the initial A selection historically; later explicit D04 C governs final campaign progression, rather than attempting to reconstruct or assign an uncertain D03 final option letter. Separate decision on upgrade installation: C, hybrid internal direct / major physical drone construction (confirmed).

| ID | Selection | Consolidated direction |
|---|---|---|
| D01 | B | Four initial attachment positions; additional expansion capacity becomes available later. |
| D02 | B | Modules can be replaced by dismantling and rebuilding, with material recovery rather than free swapping. |
| D03 | A initially; superseded | Initial full reset preference was reconsidered; D04 governs the final campaign carryover policy. |
| D04 | C | Permanent blueprint archive; every planet starts with fresh physical industrial infrastructure. |
| D05 | B | Mutually exclusive advanced specialization modules. |
| D06 | B | Costly drone-assisted dismantling and reconstruction for reconfiguration. |
| D07 | C | Hybrid architecture: shared universal capabilities, one primary command specialization, and supporting choices. |
| D08 | B | Variable-sized physical modules use different numbers of attachment positions. |
| D09 | C | Progressive specialization unlocks as the Hub develops. |
| D10 | B | Supporting module types available across specializations, with matching-command advantages or synergies. |
| D11 | C | Adaptive specialization strategy in response to enemy types; no mandatory specialization. |
| D12 | C | One active advanced branch; costly physical reconfiguration permitted. |
| D13 | B | Physically expandable Hub framework. |
| D14 | C | Specialization benefits emphasize functional synergies. |
| D15 | B | One primary advanced branch with limited secondary capabilities. |
| D16 | C | Hybrid attachment system combining defined structural connections with flexible module use. |
| D17 | D, hybrid B+C | Limited secondary branch access requires Tier 4 infrastructure and dedicated research, plus a compatible physical auxiliary module. |
| D18 | C | Threshold-based module damage degradation. |
| D19 | B | Tier 4 exclusive upgrades are physically installed through drone-assisted upgrades to existing branch modules. |
| D20 | C | Universal environmental mitigation; earlier or superior Expedition Command adaptations. |
| D21 | C | Environmental effects selectively apply to player, drones, future vehicles and relevant equipment. |
| D22 | B | Roads and paths mitigate terrain penalties rather than serving only as decoration. |
| D23 | C | Hub operational states activate automatically with player override. |
| D24 | C | Protected essential emergency power priorities and customizable remaining priorities. |
| D25 | C | Hybrid player adaptation: basic specialization advantages, advanced researched/manufactured chassis upgrades. |
| D26 | C | Hierarchical automation policies: global defaults, local/outpost and individual overrides. |
| D27 | C, clarified | Configurable reconstruction with explicit player authorization of destroyed-building blueprints, individually or in bulk. |
| D28 | C | Permanent foundational chassis improvements plus interchangeable equipment. |
| D29 | A | Installed equipment and upgrades restored after player death; carried inventory drops into a recovery chest. |
| D30 | C | Progressive communications and remote management. |
| D31 | C | Limited physical equipment carryover through expedition loadout; retained permanent blueprints. |
| D32 | C | Foundational Hub research followed by physical automated research laboratories. |
| D33 | C | Manufactured research packages, with limited discovery-related requirements. |
| D34 | C | Archived knowledge reduces or removes repeat research; local industrial prerequisites remain. |
| D35 | C | Disconnected outposts operate autonomously according to their last valid policies; live remote management is lost. |
| D36 | C | Discoveries grant optional technologies and accelerate research; essential progression has reliable paths. |
| D37 | C | Starting loadout constrained by corporate credits, cargo capacity and equipment eligibility. |
| D38 | C | Persistent marked recovery chests, collected manually or by player-authorized drones within operating range. |

### 17.3 Drone Infrastructure — approved DR01–DR14

| ID | Selection | Confirmed direction |
|---|---|---|
| DR01 | C | Hybrid classification: universal starting utility drones, progressively specialized classes. |
| DR02 | B | Small deployed fleet from landing. Existing proof fleet unchanged. |
| DR03 | C | Hybrid manufacturing: basic Hub manufacture, dedicated advanced facilities. |
| DR04 | C | Automatic task assignment with optional player priorities. |
| DR05 | B | Complementary conveyors and drones; continuous bulk vs flexible delivery. |
| DR06 | C | Physical vulnerable assets with sensible intelligent recovery/avoidance safeguards. |
| DR07 | C | Eligible refitting plus dedicated manufacture for advanced drone models. |
| DR08 | C | Hybrid powered coverage, station reach and sufficient drone energy. |
| DR09 | A | Passive recharge within powered coverage. Earlier distributed physical docking recommendation not selected. |
| DR10 | B | Optional warehouse upgrades for drone stationing. |
| DR11 | C | Regional assigned fleets with physical relocation and temporary assistance. |
| DR12 | C | Deployable mobile hub with temporary independent limited power/operating coverage. |
| DR13 | C | Intelligent power-outage recovery, alternate support, suspension or safe landing. |
| DR14 | C | Adaptive charging priority by energy, urgency, emergency modes and policies, adapted to passive recharge. |

### 17.4 Drone Infrastructure v0.3 — pending DR15–DR22

All option choices below are **unresolved**. The recommended C was proposed by the assistant, not confirmed by the developer.

| ID | Decision | A | B | C (proposed) |
|---|---|---|---|---|
| DR15 | Warehouse roles | Universal unrestricted storage | Separate role buildings | Per-material configurable warehouse roles |
| DR16 | Reservation granularity | Whole request when assigned | Per drone shipment | Adaptive staged reservations respecting construction-specific requirements |
| DR17 | Source selection | Nearest eligible supplier | Explicit manual supplier | Intelligent eligibility and preference overrides |
| DR18 | Replenishment | Manual requests | Fixed automatic thresholds | Configurable targets, thresholds and priorities |
| DR19 | Delivery routes | One destination | Multi-stop by default | Start single-destination, unlock multi-stop |
| DR20 | Regional distribution | Global connected logistics | Manual inter-region transfers only | Local-first plus authorized automatic cross-region delivery |
| DR21 | Protected stock | Global only | Warehouse-specific only | Hierarchical protection, no duplicate accounting |
| DR22 | Production delivery | Warehouses only | All machines | Compatible manufacturing interfaces only |

## 18. Dedicated change register since Design Handoff v0.1 / Opening Economy v0.2

| Area | Earlier governing direction or state | Change / status in master v0.3 | Impact / boundary |
|---|---|---|---|
| U1B acceptance | Runtime provisional, F5 and acceptance pending (v0.1/v0.2) | **SUPERSEDED:** formally accepted; 125/1582 and published checkpoint in §2 | P0 complete; do not rerun acceptance or increase inventory absent new approval |
| Starter economy | v0.1 still choosing stock/ore route and station | **CONFIRMED / APPROVED PROTOTYPE:** OE D01–D10 and P2A conditional scope | Preserve full v0.2 requirements; no new P2A features |
| Placement | Player placement eventually; historical fixed Hub | Fixed core with reserved expansion; current authored proof intentionally fixed | General landing-area placement deferred, selection of region open |
| Integrated crafting | Earlier standalone Field Fabricator | **SUPERSEDED** as mandatory first station by integrated attended Hub recipe; later personal station details unresolved | P2B remains separately reviewed; no P2A crafting |
| Hub stock | Finite grant; no authorized production replenishment | Starting allocation reaffirmed; eligible local Storage supply direction, authorized withdrawals favored | Future supply/return policy; no P2A expansion |
| Coverage | Historical inaccessible ore and one production node | OE D10 successor-deposit relocation and full footprint/reach proof | P2C only if adjusted geography still fails |
| Hub expansion | Upgrade modules under consideration | Hybrid install, initial four positions, physical expansion, variable-size attachment and costly reconfiguration | Future tier prerequisite; no P2 |
| Specializations | Campaign/advanced mode planned | Primary + limited secondary hybrid architecture, progressive branch and Tier 4 exclusives | Future, not all branches simultaneously |
| Hub electricity and emergency | Limited continuous generation | Default/Emergency coverage, protected priorities, automatic states with override | No added baseline battery; P2 retains existing output and allocator |
| Construction and repairs | Wreckage/reconstruction, automatic priorities | Standing repairs can auto-run; **destroyed builds require explicit player authorization**, individually or quick bulk | Do not auto-authorize repair/rebuild equivalence |
| Player death | Default inventory dropped, equipped retained; manufacture new chassis | Free uninterrupted reconstruction while standing Hub, installed upgrades retained, carried parts in persistent marked recovery chest | Manual/authorized drone retrieval; no new P2 death system |
| Environment | World variety, biome and equipment concepts | Selective debuffs, universal mitigation, superior Expedition adaptation, pathways mitigate | Exact effects deferred |
| Player equipment | Modular chassis, no weight | Hybrid permanent and interchangeable slots; physical install, loadout restrictions | No P2 full inventory/chassis |
| Research | Powered laboratories and capped RP, no manufactured science packs | **SUPERSEDED in part:** foundational Hub + labs with manufactured research packages; RP integration unresolved | Preserve tiers and power; resolve package/RP interface before lab implementation |
| Research discovery | Optional discoveries, reverse engineering | Clarified optional unlock/progress, no random block of essential tech | Recipe/reverse engineering details open |
| Campaign knowledge | Planetary reset; selected carryover | Permanent blueprint archive with hybrid activation and fresh physical infrastructure | Eligibility, budget/activation details unresolved; no immediate full unlocks |
| Physical starting loadout | Selected equipment/technology budgets | Credits + cargo + eligibility confirmed for physical loadout | Technology budget interaction still open |
| Remote operations | Local drone range and outpost concepts | Progressive communications separate from power; disconnected outposts locally autonomous | No unlimited remote reach; detailed synchronization future |
| Drone fleet | Distinct construction/logistics roles and local range | Utility starter then specialists; basic/advanced manufacturing; refits; automatic priorities; physical recoverable assets | DR01–07 approved; don't change existing two-drone fixture in P2 |
| Drone coverage | Power-based operating range | Powered coverage + station reach + energy | DR08 approved, later infrastructure scope |
| Drone recharge | Powered support; v0.2 proposal for dock/bay charging | **DR09 A supersedes distributed mandatory physical charging recommendation:** passive recharge in powered coverage; adaptive charging priority | Optional accelerated charging not approved; no P2 charging model |
| Stationing | Hub, local stations, potential warehouse upgrades | Optional warehouse bays, regional fleets and temporary physical assistance, deployable mobile hubs | DR10–12 approved; exact station capacities/route rules deferred |
| Outage recovery | Earlier power pause/returns | Intelligent drones suspend/seek support/land safely, preserve custody | DR13 approved; detailed fault recovery future |
| Production freight | v0.1 construction/repair/recovery-only drone freight | DR05 B complementary flexible logistics; earlier blanket restriction moderated | Direct manufacturing delivery and all detailed DR15–22 pending |
| Warehouse stock policies | Filters/reserves preferred, some mixed choices | v0.3 proposal for role-by-item requests, staged allocation, local-first distribution, reserves and eligible direct delivery | **UNRESOLVED:** DR15–22; no approval inferred |
| Ammo | Regional Silo network, no turret belts | Hub integrated turret/reserve confirmed; global ammo abstraction remains possible future fallback | No new global ammo approval; no P2 defense migration |
| Visual/UI and balance | Historical examples | Later interface sketches and illustrative stats remain proposed; no final tuning values | Do not copy UI sample values into runtime |
| Roadmap | P0–P9 high-level plan, P2 prerequisites unresolved | P0 accepted, defined P1/P2A/P2B/P2C sequence; Hub/drone dependencies and pending decisions mapped | Separate authorizations for later milestones |

## 19. Unresolved decision and deferred balancing register

Unresolved does not mean a blocker for every current milestone. Determine which decision is needed for the specific authorized implementation. Do not ask the developer to repeat already confirmed choices.

| Area / gate | Genuine unresolved choices or required evaluation |
|---|---|
| Current P1/P2A | Confirm actual present engineering state and P1 feasibility evidence against OE; candidate layout validation and interaction input binding are evidence/engineering tasks, not new gameplay decisions. If prerequisites fail, choose a narrow correction rather than inventing funding. |
| P2B and P2C | Review separate scopes. Exact authorized way to restore power and free full inventory while preserving returns. Only consider poles if P1 geography cannot solve coverage. |
| P3/P4 | Complete mixed-material reservation/delivery policy and exact authorization for each remaining Direct/Blueprint route; direct factory output pickup and Hub redeposit before broader distributed supplies. Full-storage withdrawal/recovery before a mixed bill can lock progression. |
| Storage | Final warehouse structure, filter rules, vertical ports, Hub conveyor availability later, local vs cross-region suppliers, withdrawal and protected return-space policy. DR15–22 open. |
| Construction | Advanced components vs prefabricated kits, personal construction list and assistance limits, relocation/refund quantities, destroyed blueprint retained configuration and retry handling. |
| Drone classes and infrastructure | Final class eligibility, manufacturing/refit cost and unlocks, energy drain/recharge/demand priority, station range/fleet capacity, mobile deployment energy, vulnerability, stranded drone and cargo disposition. Optional accelerated recharge support? |
| Drone logistics | DR15–22 explicit choices, multi-stop routes, requests/thresholds and incoming capacity, reserve override/inheritance, fairness/priority schedules, cross-region offline rules, destruction recovery. |
| Power | Actual generation/radii/demand scaling, priority classes, load shedding/resumption, energy draw for passive recharging, Emergency mode thresholds and Hub reconstruction interface. |
| Hub | Exact dimensions, physical module positions, max capacity, module/branch functions and synergies, costs, tier prereqs, damage thresholds, secondary limitations and refund/downtime. |
| Player | Chassis slot details, installation options, personal craft station scope, emergency/manual recipes, energy behavior and death consequences beyond confirmed default. Chest protection, inaccessible location and multiple deaths. |
| Environment | Biomes, difficult terrain effects, adaptation coefficients, weather and hazard models, structures affected, concrete mitigation and access. |
| Defense | Ammo Silo range/refill/sector architecture and later global-ammo alternative; magazines, initial ammo, powered firing integration, enemy counts, first-wave 10 vs 15 minute tests. |
| Enemy/conquest | Exact sizes, AI/behavior variants, wave metrics, spawn/repopulation and siege thresholds; objective-specific means and capture rewards. |
| Research | Resolve RP + packages interface, cap/idle behavior, lab eligibility/output and simultaneous project allocation; package recipes, tier progression, archive activation, optional discoveries, repeatable research. |
| Communications | Relays/coverage, outage state, cross-region and reconnection policies; no automatic equivalence between grid and comms. |
| Campaign | Landing region selection, archive earning, local activation, loadout equipment and tech budget relation, credit rules, starting tech, failure protections, final objectives/length and endless vs NG+. |
| Vehicle systems | Exact chassis configuration vs fixed vehicle model, transport capacity, ammo/energy, remote deployment, artillery and rail systems. No aircraft/army expansion presently. |
| UX/persistence/performance | Real UI/control decisions, save schema/versioning, simulation granularity, visual grouping, profile before performance limits. |

All example balance values outside the explicitly approved OE package and documented historical fixtures are provisional. This includes movement percentages, speed/charge curves, structural integrity thresholds, fleet counts and station counts, logistics reserve/request examples, material and build costs for new structures, laboratory output and credit budgets. Do not change existing accepted constants merely to match later gameplay design sketches.

## 20. Cross-system dependencies and recommended development sequence

This is a planning sequence based on the latest confirmed design, preserving the P0–P9 framework from v0.1 and the P1/P2A/B/C split from v0.2. It does not replace named engineering milestones or authorize implementation.

| Order | Scope | Required proof / exit gate |
|---|---|---|
| P0 | U1B verification and acceptance | **Completed, formally accepted per developer.** Preserve exact published checkpoint, runtime and 125/1582 distinct inventory. |
| P1 | Starter feasibility | Reconcile actual current P1 status. Confirm legal authored layout, actual ore reach, machine footprint/power coverage, valid roundtrip walk, per-action ledger and failure recovery within OE D01–D10. |
| P2A | Manual harvest, carry and physical nearby Hub deposit | Existing conditional authorization only if P1 prerequisites pass. Prove correct timed yield, capacity, collision/reach, explicit interaction, partial deposits and no duplicate transfers, as §4. No crafting, automatic distributed delivery or mixed bills. |
| P2B | Attended Hub crafting | Separate reviewed scope. Full power-granted ore-to-ingot batch, claims, cancellation, pause/resume, net capacity and zero-stock recovery. |
| P2C | Starter electrical extension only if needed | First evaluate successor layout. If still blocked, propose minimal compatible power extension with reviewed scope; no broad electrical redesign. |
| P3 | Mixed-material construction | Reuse existing canonical bills, claims, stage/escrow/custody; full-bill reservation and sequential deliveries, cancel/return/retry and exact material accounting. No parallel ledger. Resolve return destination capacity/withdrawal. |
| P4 | Sustainable factory, timed Extractor/Smelter and reinvestment | From fresh world, real ore extraction through manufacturing and physical pickup/deposit; fund additional build without injections. Validate actual geography, material bills, time and power. |
| P5A | Operational electricity and resilient supply | Bring advanced grid functionality only after required foundational proof; separate power shortage and recovery contracts. |
| P5B | Ammo Silo distribution | Separate design/engineering approval; demonstrate physical manufacture, stock, finite local reserves, refill, empty supply, policy and no double deduction. |
| P5C | Timed turret and first defended factory | Separate approval, powered firing/idle, blocked power, finite ammo, recovery, actual first assault timing from measured factory pace. Retain prior routes/test coverage. |
| P6 | Commander and recovery, foundational drone expansion | Broader slot inventory, equipment and death/recovery, repair vs authorized reconstruction, drone manufacturing/stationing and eligibility as approved. Introduce components only when dependencies and scope are clear. |
| P7 | Industry, research, scaling and logistics | Powered labs with settled packages/RP, additional recipes, storage roles after DR15–22 decisions, advanced physical ports and transport, drone scheduling/coverage/refits, power and simulation performance; establish versioned persistence. |
| P8 | Regional conquest | Finite map, visibility, environment and mitigation, one family and variants, spawning, claimable facilities, autonomous outposts/communications, rail/mobile hub support, forward siege and finishable planetary objective. |
| P9 | Campaign progression and variety | Blueprint archive/activation, credits and loadout, failure/ship/three assignments, completed-world archives, Hub tiers and specializations as underlying systems mature, additional worlds/events and sandbox. Prove clean second expedition with no prior inventory leakage. |

P5A/B/C are planning subdivisions for operational power, ammunition distribution and timed turret changes, not approved new milestone identifiers. Advanced Hub, drone and campaign work can be split into narrower reviewable milestones when prerequisite systems are ready. Design progression may proceed in parallel, but proposed feature design does not belong in the current opening-economy runtime.

### Dependency map

| Gameplay system | Prerequisites | Must establish |
|---|---|---|
| Manual opening loop | Actor, reachable ore, explicit physical Hub transfer | Finite start, recoverability from zero stock |
| Mixed construction and expansion | Physical ore/ingot replenishment, canonical bills, material authority, timed jobs and custody | Exact consumption/return and no lockout |
| Production/reinvestment | Legal layout, powered extraction/smelting, physical belts/pickup/transfer | Sustainable growth without grants |
| Passive drone energy and regional fleet | Powered coverage, station assignment, valid route/reach, energy model, material custody | No teleport/cargo duplication, resilient failures |
| Advanced storage/request network | Physical storage and eligible transfer paths, DR15–22 decisions, reservation/return capacity | No oversubscription or double accounting, local autonomy |
| Module installation/branches | Hub tier and attachment graph, construction materials, drone work, research | Exclusivity, physical install, valid recovery |
| Emergency and defense | Power allocator, priorities, actual Silo supply, ammo magazines, Hub functional state | Controlled survival and failure, no free production |
| Player/environment and recovery | Actor lifecycle, inventory, chassis persistence, terrain and energy | Installed vs dropped state separation, viable adaptation |
| Communications/outposts | Local policies, separate power/drone/logistics reach, network connectivity | Offline local operation, reconnect semantics |
| Research | Sustainable factory, powered lab, packages/RP contract, tech prerequisites | Repeatable progression without compulsory random discoveries |
| Enemies/planet objectives | Combat/defense, world state, visibility, expansion networks | Meaningful waves, recolonization and achievable goals |
| Campaign | Objective completion/failure, persistent archive and eligibility, ship/credit/loadout accounting | Fresh planet, retained knowledge only as permitted |

### Implementation and verification guardrails

For each subsequent approved slice, identify exact decision IDs, affected current files, prerequisite evidence, approved scope and non-goals, state transitions, resource conservation, failure/retry/return paths, focused and compatibility tests, genuine F5/F6 evidence where required, and rollback. Keep distinct accepted inventory separate from reruns and provisional observations. Do not accept an incomplete observation or manifest mismatch silently.

Design validation scenarios for later approval: one functional fresh-world factory and its first funded expansion; zero-stock recovery; module attachment compatibility and exclusive-branch enforcement; essential power recovery and uninterrupted standing-Hub player reconstruction; standing repair vs unapproved destroyed rebuild; one physical chest transfer on death; local operation during communication outage; passive drone recharge without mandatory charging dock, safe power loss and physical cargo recovery; regional shipment eligibility; optional exploration without blocking baseline progress; failure at zero Hub health; clean planetary reset with permitted archive/loadout only. These are design acceptance topics, not executed tests or new approval.

## 21. Recommended next action for Codex Desktop

Read this complete document and the latest engineering handoff. Perform a read-only reconciliation of the latest checkout, current AGENTS.md, P1 feasibility evidence, accepted U1A/U1B documentation, exact P2A authorization and any progress already recorded. Report discrepancies first. Keep P2A aligned with Opening Economy v0.2; none of the newer confirmed design decisions independently widens that scope. If existing authorized work remains incomplete and prerequisites are satisfied, follow the prior explicit authorization and existing workflow, not this document as permission. If the actual state or scope differs, request a specific decision. Do not launch unapproved tests, modify files, stage, commit, push, open PRs, merge or implement future systems merely because they appear in this design master.

Parallel design next step: obtain the developer's explicit DR15–DR22 answers before proceeding to Drone Infrastructure v0.4. Continue preserving the decision register and mark changes before issuing another master revision.

## 22. Provenance and limitations

Historical documents were read in full from the saved project files:
- [Industrial_Warfare_Design_Handoff_v0.1.md](Industrial_Warfare_Design_Handoff_v0.1.md) — preserved historical handoff.
- [Industrial_Warfare_Opening_Economy_v0.2.md](Industrial_Warfare_Opening_Economy_v0.2.md) — preserved opening-economy decision package.
- Industrial_Warfare_Central_Hub_Design_v1.3.md — developer-maintained design reference.
- Earlier research design conversation record, including established research choices and questions.

Later 00-series design statements and decisions were consolidated from the available conversation history, including recovered summaries where older turns were not available verbatim. Earliest Hub decision wording, the long-term personal station terminology, early warehouse choice details and research option lettering are not independently reconstructable in full; ambiguities are flagged in this document rather than converted into new requirements. The comprehensive current gameplay directions are preserved; individual unavailable historical message wording is not asserted verbatim. Latest engineering facts come from developer's explicit request and prior acceptance report, not a new repository audit. Current branch, P1/P2A progression and latest runtime beyond the accepted U1B checkpoint are not verified here.

**Publication note (20 December 2026):** The remote `feature/u1b-universal-timed-construction` branch was verified at the published U1B acceptance checkpoint `192005fa2b420e453d9aa7acd50fc86eb1bdcd40` immediately before this documentation-only publication. Both historical design files already existed in `docs/` and matched the saved source documents apart from their terminal newline. The checkpoint's [P1 feasibility record](P1_OPENING_ECONOMY_FEASIBILITY.md) records static review complete and local rendered feasibility confirmation pending. This is a remote repository observation, not verification of the developer's local checkout or new implementation authorization. Reconcile current local progress in Codex before acting.

**End of design-only handoff.**
