# Industrial Warfare — Drone Infrastructure and Automated Logistics Design v0.8

**Design owner:** Chris Giggleman  
**Revision:** v0.8, consolidated following developer approval of DR39–DR54  
**Date:** 22 December 2026  
**Status:** 54 architectural decisions confirmed; prototype values, detailed balance and implementation still gated. **Design-only; not implementation authorization.**

## 1. Purpose, authority and design principles

This is the standalone consolidated drone specification, superseding pending/proposed decision statuses from Drone Infrastructure v0.1–v0.7 and Master Game Design v0.3. Read alongside [Master v0.4](Industrial_Warfare_Game_Design_Master_v0.4.md), [historical Master v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md), Central Hub Design v1.3 (developer-maintained reference), [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md), and the current engineering records. Where an approved DR choice refines earlier design, apply the later choice only to its stated extent. Where a detail is not confirmed, do not infer acceptance. AGENTS.md, actual accepted code and individually approved engineering scopes govern implementation. No automatic changes to fixtures, costs, accepted tests or default scene.

- **CONFIRMED:** selections and developer clarifications in §11, and preserved Hub/opening rules. These are gameplay requirements when the corresponding work is authorized, not assertions that they already exist.
- **PROPOSED:** example roles, UI presentation, suggested defaults, exact algorithm/phase and behavior beyond the selected option. Review before making governing implementation requirements.
- **DEFERRED:** binding numerical parameters, recipe graph, target performance/platform, detailed defense and combat drones, advanced transport, and save implementation.
- **SUPERSEDED:** mandatory charging docks, blanket construction-only drone freight, and any assumption that ordinary repairs can authorize rebuilding destroyed structures. Historic prototype fixtures remain valid for their accepted scope.

Pillars: preserve physical material ownership and conservation; automate repetitive work; allow optional strategic control through understandable default policies and overrides; preserve vulnerable industrial supply lines, local constraints and regional autonomy; retain player exploration; make belts, drones and future transport complementary; avoid both magical logistics and excessive micromanagement. No weight-based inventory requirement, perpetual repair tax, free stock, teleportation, unlimited range or automatic reconstruction of destroyed buildings.

## 2. Fleet, construction of drones and progression (DR01–07, DR47–54)

**CONFIRMED:** small deployed starting fleet; basic Hub drone manufacturing and advanced dedicated facilities; starter universal Utility class remains useful throughout progression; advanced specialized classes offer role efficiencies alongside costs, tradeoffs and infrastructure constraints. Physical drones may suffer damage and destruction; intelligent recovery/avoidance, not guaranteed invulnerability. Automatic eligible assignments with optional player priorities. Later upgrade paths combine foundational model improvement and compatible interchangeable physical equipment; refit existing eligible drones at suitable stations, manufacture fundamentally different advanced models.

| Working role | Direction and boundary |
|---|---|
| Utility | Early flexible basic delivery, construction and unlocked repairs; not made obsolete by specialist access. |
| Construction | Assembly, compatible larger construction teams, dismantling and eligible Hub installation/reconstruction. |
| Logistics | Flexible cargo handling, compatible production feeds, warehouse and regional distribution, authorized inventory retrieval. |
| Maintenance | Efficient repairs, emergency assistance and eligible salvage; ordinary unlocked repairs remain available to starter fleets. |
| Survey | **DR52 confirmed direction:** bounded exploration aid, resource/hazard/detection information; never bypass physical player interaction, fog or operating eligibility. Exact discovery and visibility behavior remains unsettled. |
| Armed combat drones | **DR53 deferred:** separate defense design decision, not an approved active class. Turrets primary automated defense; noncombat drones can supply and repair compatible systems. |

Role names and expected capabilities describe design, not a finalized eligibility matrix. Proposed stages: foundation (Hub basic utility); industrial (construction/logistics); advanced (maintenance, improved cargo/assembly); planetary (regional specialization and adaptation). Shared physical manufactured components plus role-specific advanced components (DR49). Chassis, propulsion, batteries, controls, sensors and structure; potential manipulator, cargo, diagnostic and survey modules are examples only, not recipe bills or unlock order. No free manufacturing or refitting, no refit that duplicates inventory or changes identity during unresolved custody; safely retire or hand off current work first. Research and physical eligible facilities gate advancements; preserve planetary archive versus fresh physical infrastructure rules. No blanket late-tier superiority; compare energy, payload, speed, role utility, vulnerability, costs and infrastructure demands.

**DR50 environmental adaptation:** universal foundational improvement plus compatible interchangeable or specialized environmental equipment. Selective hazards apply only to relevant actors/equipment; desert dust/heat, frozen battery efficiency, volatile heat and corrosive atmospheres are candidate effects, not approved percentages/biomes. All command choices retain access to essential mitigation. Expedition may access earlier/superior adaptation (HUB-D20/21/25); paths mitigate terrain movement effects per Hub design. No mandatory Expedition build or equipment that guarantees immunity.

**DR51 specialization synergies:** Industrial Command may emphasize manufacture, cargo and construction; Fortress Command may emphasize maintenance, defensive logistics and emergency recovery; Expedition Command may emphasize mobile hubs, remote logistics and survey/adaptation. These are functional synergy directions, not approved exclusive drone classes, upgrade graphs or numerical bonuses. Respect hybrid universal/primary/secondary Hub branch restrictions, physical installation, costly reconfiguration and material/energy limits; no branch may bypass eligibility, authorization or conservation.

## 3. Physical stations, power, range and recovery (DR08–14)

Four independent concepts: electrical generation/energized coverage, communications connectivity, eligible station operating reach, and physical material route. Connection to any one does not confer the others. Normal drone work requires suitable powered coverage, eligible station reach and sufficient stored energy. Exact geometry, route/return energy, overlap, battery and load parameters require later design and engineering. A connected grid alone does not grant unlimited reach.

Central Hub is the initial physical station. Dedicated drone hubs and eligible upgraded warehouses may station drones; ordinary warehouses remain useful without station upgrades. Regional persistent home assignments support physical transfer and temporary assistance. Check station capacity, role eligibility, live coverage, safe route, energy, existing job, current cargo and return support. Do not teleport drones, grant free fleets upon station creation or treat a station reservation as a drone.

**DR09 A (supersedes docking requirement):** recharge passively inside powered operating coverage. No mandatory dock visits or fixed charger-slot throughput bottleneck for routine recharge. DR14 adaptive recharge priorities apply to available recharge power and eligible energy needs (urgency, low energy, emergency policy). Actual drain, charge rate, available power and optional accelerated standalone recharge are not approved. Electricity still has finite generation; passive recharge is not free unlimited energy. Do not activate separate charger or change P4/P5 approved fixture behavior through this design.

DR13 outage response: stop unsafe new assignments, seek eligible powered support, pause or safely land if necessary, retain actual cargo and claims, recover when access permits. Alternate facilities, player rescue or future recovery drone are potential mechanisms. Avoid inventing unrestricted travel across uncovered areas; emergency recovery eligibility and energy requirements remain open. Preserve recoverable ownership after a loss; no spontaneous recreation of a drone or payload.

## 4. Automated physical material logistics (DR15–22)

Roles are configurable per material at a warehouse: general storage, supply, request and protected reserve, rather than mandatory separate buildings. Regional inventory can be displayed globally when connected but only physically accessible stock may be used. Local-first sourcing; valid cross-region shipments only under approved policies, reach, power, energy and physical transfer constraints. Supplier selection considers eligible stock, request, reserves, distance, route, energy, cargo/destination capacity and player preference. Preference does not override invalidity.

Distinguish physically stored stock, reserved subset, protected subset (with overlaps accounted once), available stock, physical cargo, staged/committed materials and actual incoming quantities/capacity. Quantities protected for an active return cannot be reused. Reservation does not create a second item. An illustrative request calculation is target minus eligible present stock and confirmed incoming quantity, clamped to available destination space, with claims and policy checked before assignment. Exact threshold hysteresis, batching, stock-policy precedence/override and return reservation rules require review. Avoid repeated warehouse balance loops and oversubscription.

DR16 adaptive staged reservation allows shipment granularity or partial satisfaction where appropriate. **Ordinary construction still requires the task-specific full bill** (DR24 and accepted P3/P4 escrow rules); group-level progress does not lower individual construction prerequisites. Consumption/recipe changes occur only through the existing authorized ownership transaction. Release uncollected claims on cancellation; collected material returns physically. No remote automatic credit, stock duplication or unaccounted deletion. Existing proof uses Hub supply only; distributed sourcing is later scope.

Single destination initially; advanced multi-stop delivery requires researched capability, individual valid requests, energy/capacity/route and custody at each stop. Direct deliveries only at compatible, eligible manufacturing interfaces; belts remain primary continuous bulk transport. No unrestricted direct supply to every machine, no direct turret belt authorization or aircraft system. Future rail, pipes and other transportation need separate design.

## 5. Construction, blueprint authorization and stage control (DR23–25)

Preserve Direct Build (authorizes construction) and Blueprint (plan awaits authorization), current Press Blueprint-only restriction, timed work, valid placement and resource requirements. DR23 supports explicit individual/group/area authorization and construction priorities; an inert unapproved plan neither consumes nor reserves stock nor produces. Exploration/visibility, placement obstruction and exact UI filters require design. Planned sites outside reach are not executable until valid. Bulk authorization is not a guarantee of execution and must not implicitly remove existing structures.

Workflow (conceptual, not prescribed code states): valid authorized plan → material eligibility and reservation → physical pickup and transport → physical site staging → full bill commitment/escrow → eligible worker(s) and powered assembly → single verified completion → operational eligibility if requirements satisfied. Stage/cargo/escrow are distinct physical owners or accounted states. No double debit, teleport, stale completion or automatic dependency bypass.

DR24 permits a group of individually funded valid structures to progress rather than waiting for all group materials. Reserve/deliver the ordinary site's complete bill under accepted rules; sequential trips can satisfy it. Advanced phased megaprojects remain proposed, with specific separately approved bills and completion boundaries. No change to the accepted one-mission proof architecture or dormant slots without reviewed successor work.

DR25 developer clarification: each building type defines its own maximum simultaneous construction drone capacity; never exceed it. Not every available position must be filled. More drones can increase parallel independent work and accelerate compatible large structures. Only physical eligible work positions contribute; exact per-building numbers, worker scaling/diminishing returns, electricity and progress semantics are deferred. Do not reuse sample counts (e.g. belt 1, smelter 2, large Hub expansion 6) as approved balance.

## 6. Repair, reconstruction, dismantling and salvage (DR26–30)

Standing damage and destruction are distinct, with Hub threshold degradation (HUB-D18). No routine mechanical wear. Eligible standing infrastructure can be automatically repaired with available materials, valid access, coverage, power as required, and approved repair policy. DR26 developer clarification: a small management tab allows group/type repair priorities and intelligent default reactions for players who never customize; inherit global defaults with local/individual overrides where eligible. Configurable thresholds, importance, emergency modes, protected reserves; prevent over-repair and repeated spending. Specific default ranks, thresholds, costs, tool recipes, speed and Maintenance Drone efficiency are proposals. A critical generator and defensive infrastructure may outrank optional production depending on policies. No automatic destruction-to-rebuild transition.

Destroyed ordinary structures retain a reconstruction blueprint; explicit player authorization individually or via quick bulk UI (HUB-D27). DR23 supports group/area authorization; DR27 preserves compatible type/tier, position/orientation, recipe/filter/priority/automation settings, revalidates physical support and connections. Do not recreate lost inventory, ammunition, expired jobs, duplicate claims or free replacement materials. Rebuild uses normal validated construction and bills. No emergency mode bypass. If a site is destroyed again or invalidated, resolve custody and require new appropriate authorization rather than uncontrolled rebuild loops. Exact saved field whitelist remains engineering design.

DR28 primary removal is deliberate player-authorized drone dismantling, limited personal removal of eligible simple infrastructure. Concept: stop new work, resolve existing material/job commitments, physically disassemble and separate recoverable inputs/output and structural salvage, clear when valid, transport to eligible storage. Relocation may orchestrate dismantle and rebuild, with revalidated settings, time, costs and actual movement. Major Hub reconfiguration retains costly physical rules. Existing clearance material-return direction preserved. DR29 distinguishes eligible intact/orderly recovery, condition-dependent damaged recovery and surviving enemy-destruction salvage; exact rates and eligible item lists deferred (no blanket full-refund or arbitrage). Earlier quick conveyor-content removal yields actual items in a nearby recoverable crate; visual grouping does not change counts. No credit retained player equipment as salvage; death chest rules remain HUB-D29/D38.

DR30 if intended destination unavailable, try eligible alternate (policy, capacity, range and custody); otherwise keep actual material at a recoverable location with clear status. Never silently delete or credit a distant warehouse. Blocked/unsafe disposal is not completion. Stranded drone, wreckage and enemy loss rules require separately validated ownership; salvage cannot exceed surviving physical value.

## 7. Scheduling, fleet allocation, conflict and failure (DR31–38)

Intelligent default automation with optional hierarchical priority overrides and visible dynamic adjustments (DR31). Proposed ranks: Critical, High, Normal, Low, Paused; names, weights and exact precedence/override/release rules not binding. Global → region → type/group → individual inheritance is the design direction; overlapping groups and emergency protected priority tie-breaking require definition. A high priority cannot make an ineligible or unauthorized job valid.

DR32 adaptive allocation rather than fixed permanent percentages; configurable minimum service requirements (e.g. local logistics supporting defense) protect eligible capacity, remaining drones flexibly assigned. Minimum service is a scheduling protection, not a resource/energy guarantee. DR33 first validate capability, current home assignment, valid coverage/reach/energy, route, ownership/cargo/destination/work position, then choose using specialization, distance, availability, energy and estimated completion. Exact suitability formula, task ordering, tie-breaks and simulation cadence deferred.

DR34 interrupt only at safe material-conserving states. Idle or uncollected claims may be released/replanned; physical cargo must finish delivery or follow authorized physical recovery before reassignment. Pause assembly/repair only with valid progress and custody and no repeated consumption. Prioritize safe energy recovery. No lost work through a stale callback, duplication, preemptive claim stealing or restart inconsistency.

DR35 react to Hub operational states and threats with configured policies; proposed states Normal, Defensive Alert, Emergency, Recovery, Last Stand (HUB-D23). Keep operational state separate from default/emergency smaller electrical range. Reserve essential recovery/defense services where feasible; protect Hub reconstruction when standing; no automatic destroyed rebuild. DR36 waiting eligible nonemergency work receives fairness without overriding essential survival protection (aging is a proposed mechanism, no time constants approved). Avoid conflicting assignments, double cargo claims, excess builders, over-repair and starvation. DR37 recover organically, retry on relevant condition changes, escalate persistent problems without polling endlessly. Conditions include supply depletion, full destination, blocked placement, energy/network loss, missing drone and stranded materials. DR38 group routine notifications by underlying cause; immediately surface critical failures, optional configurable alerts and actionable reason; no pretending blocked tasks completed.

## 8. Remote outposts and frontier expansion (DR39–46)

A physical eligible station establishes a region, with player-controlled naming, eligible grouping and management. Permanent outposts may combine mining, manufacture, distribution, power, defense and survey; functions are not mandatory dedicated building types. Regions hold assigned fleet, actual warehouses, electricity, construction/repair queues, reserves, policies and defenses. Central Hub remains sole mission command/respawn anchor. No permanent safe territory; enemies may damage or retake areas.

Proposed expansion sequence: explore accessible location, physically prepare supplies/drones/equipment, deploy mobile hub, build foundational infrastructure, establish permanent eligible facilities and communications/material routes, grow production. DR41 resources are physically loaded, delivered and/or locally harvested; no repeated deployment grant, infinite power or free equipment. If operating bootstrap can deadlock, design a legitimate local recovery route, not spawned stock.

Mobile hub (DR12/40): limited independent supply, temporary local coverage/fleet/cargo, stationary deployed state for normal construction/repair versus transport state. Before redeployment resolve active work, physically recall/reassign drones, secure cargo and staged material, identify loss of coverage and warn about stranded entities. Do not duplicate hub/fleet/cargo, transfer stock automatically, or permit normal construction while moving. Exact mobility platform, fuel/battery, duration, capacities, movement, pack/deploy cost and coverage remain open.

DR42 regional fleets retain home assignment, physically transfer permanently or provide configurable temporary assistance while protecting minimum local service; verify actual receiving station capacity, energy and route. A temporary assist does not expand reach or duplicate drones. DR43 direct eligible shipments where practical; physical intermediate distribution warehouses where needed. Each handoff is an accounted delivery and pickup, not magic relay. Preserve direct authorization, capacity, local-first policies and route eligibility at every leg.

Communications distinct from power, material transport and flight. HUB-D30/35 already approve progressive remote access and local autonomy when disconnected. Continue locally feasible authorized work with last valid policies and actual resources. Local physical player control remains where eligible. DR44 previously authorized shared shipments can complete only if custody and destination eligibility remain verifiable; otherwise safely wait/recover. Suspend new shared cross-region assignments during outage; never spend stale remote stock. DR45 mark last-known data as stale, permit policy drafts (not executed commands); validate current state and require confirmation after reconnection. Reconcile actual inventories, completed work, local changes, cargo, claims, fleet assignments and pending drafts once before new shared coordination. No duplicated requests or replay of stale commands; exact reconciliation protocol/topology deferred.

DR46 player-authorized evacuation stops nonessential new work, resolves commitments, recovers available drones/materials, physically reassigns fleet and dismantles authorized infrastructure where feasible. Unrecoverable or stranded assets remain subject to real physical loss/recovery; abandoning an outpost cannot teleport assets. Reclaim later if possible. No alternate respawn, no replacement Central Hub, mission still ends on Central Hub destruction.

## 9. Interface, visibility and engineering dependencies

Conceptual management surfaces: construction/repair/rebuild/salvage, fleet and blocked jobs, warehouse role/target/reserve per material, operations alerts, regional status and coverage overlays. Confirmed interaction directions: group/type repair tab with defaults, explicit single/bulk rebuild, group/area construction authorization, hierarchical controls, configurable grouped alerts, stale regional status/drafts. Exact art, layouts, icons, sample numbers, default priority ordering and input bindings are proposed. Show actual status/reasons (authorization, missing material, return-space capacity, no worker, energy/coverage, blockage, connection); avoid presenting remote or stale data as usable live stock. No need for manual per-drone assignment. Use local policies offline.

Cross dependencies: canonical item/claim/cargo/stage/escrow and completion ownership; power authority and separate coverage; construction/repair/destruction/return consistency; physical station identities and regional state; research and manufacturing; eligibility of ports; visibility and communications; player equipment/death/recovery; save/versioning before scaling persistent regions; simulation measurement before numerical limits. No generic parallel ledger, free inventory, power authority duplication or performance promise. Visual grouping, rendering and camera must not change counts or earned progress. Ensure no double ownership, stale callback, duplicate signal, invalid grant or silent loss. These are invariants and design validation topics, not newly executed tests.

## 10. Engineering boundary and deferred balance

The current verified remote source observation before publication is development branch feature/u1b-universal-timed-construction at e79031573d5c04546d7ce12fe288b0e099739b10 (P5A static readiness). [P4 acceptance](P4_ACCEPTANCE.md) records P4A/P4B formal acceptance after three genuine developer F5 runs, 137 distinct suites / 1,651 expected sections. Historic U1A, U1B, 125/1582, P3 131/1621 and P4 runtimes retained; see Master §2 for full identifiers. P5A remains an approval proposal at this observed checkpoint. P0–P4 implementation/acceptance records are independent of this design. Accepted two-drone proof, one mission, full-bill sequential delivery, physical pickup/deposit, power and starter values are not revised by this spec. P2C was unnecessary for accepted layout. No change to existing P3/P4 routes or P5A scope, no passive charging or expanded drone scheduler in P5 merely because this direction is confirmed.

Proposed P5A operational manufacture electricity (two units per eligible ready machine, full grants, one-second fair industrial rotation after construction/attended craft) is **not approved by this document**; consult [P5A readiness](P5A_READINESS.md) and current developer approval. Keep belts, Silos and distribution relays unpowered per design; turret power only when firing. Ammo logistics, defensive gameplay, commander equipment and expanded drones, later storage/industry/research, regional conquest and campaign require incremental reviewed milestones. Review latest handoff and actual checkout before any work. No engine/test execution, staging, merge, PR or future implementation authorization implied.

Deferred balance/decisions: initial end-game fleet count and caps; class eligibility/recipes, refit/cost/recycle details, research/tech unlocks, numerical class stats, station capacity/reach, demand/charge/battery/recharge priorities, emergency mobility, repair/refund/condition costs and thresholds, material request hysteresis/capacity/inheritance, multi-stop paths, exact work scheduling/aging/tie-breaks/preemption states, protected releases/return-space, local offline reconnection protocol, mobile power/cargo and route rules, survey-specific fog/visibility, environmental mitigation coefficients, specialization benefits, salvage loss, UI and persistence/performance. Armed combat drones expressly deferred. No need to make these numerical decisions for architectural completion; make them only when a reviewed implementation slice needs them.

Suggested future design validation (not executed): separate proof of passive recharge and no mandatory bay, mixed eligible roles, full bill and bounded workers, group partial progress, authorized rebuild versus automated repair, preserved recipe/settings but no free stock, protected reserves and in-transit accounting, local-first cross-region flow with physical intermediate handoff, safe preemption and no starvation, safe outage/return and repeated recovery, mobile deploy/pack without duplicate fleet or cargo, stale drafts not executed, physical evacuation, optional survey and adaptations, nonexclusive essential capabilities, two-planet reset with permitted archive only. For each approved slice specify scope, dependencies, costs, identity/custody/terminal states, rollback, focused/compatibility tests and genuine developer verification separately.

## 11. Approved decision register

All 54 selections are explicitly confirmed. Non-C choices are DR02 B, DR05 B, DR09 A and DR10 B. No new implementation permission.

### DR01–07 · Fleet and progression

| ID | Selection | Confirmed direction |
|---|---|---|
| DR01 | C | Universal starter Utility Drones, progressively specialized classes. |
| DR02 | B | Small deployed fleet from landing; existing two-drone proof fixture unchanged. |
| DR03 | C | Basic physical manufacture at Hub; dedicated advanced manufacturing. |
| DR04 | C | Automatic eligible task assignment with optional player priorities. |
| DR05 | B | Belts for continuous bulk movement; drones for flexible physical deliveries. |
| DR06 | C | Physical vulnerable assets with intelligent avoidance and recovery. |
| DR07 | C | Compatible physical refits; manufacture fundamentally different advanced models. |

### DR08–14 · Stations, range and energy

| ID | Selection | Confirmed direction |
|---|---|---|
| DR08 | C | Normal operation combines powered coverage, station reach and sufficient energy. |
| DR09 | A | Passive recharge inside powered operating coverage; no mandatory charging dock. |
| DR10 | B | Optional warehouse upgrades for drone stationing. |
| DR11 | C | Regional home assignments, physical relocation and temporary assistance. |
| DR12 | C | Deployable mobile hub with limited independent local power and temporary coverage. |
| DR13 | C | Intelligent outage response: seek valid support, suspend unsafe work, safely land/recover. |
| DR14 | C | Adaptive charging priority by energy, urgency, emergency state and policies; applied to passive recharge. |

### DR15–22 · Physical material logistics

| ID | Selection | Confirmed direction |
|---|---|---|
| DR15 | C | Per-material configurable warehouse roles (general, supply, request, reserve). |
| DR16 | C | Adaptive staged reservations; retain construction-specific complete-bill rules. |
| DR17 | C | Intelligent supplier eligibility and selection, with player preference overrides. |
| DR18 | C | Configurable replenishment thresholds, targets and priorities. |
| DR19 | C | Single destination initially; advanced eligible multi-stop delivery later. |
| DR20 | C | Local-first distribution with authorized automatic cross-region logistics. |
| DR21 | C | Hierarchical protected reserves, no duplicate accounting or invalid preemption. |
| DR22 | C | Direct delivery only to compatible manufacturing interfaces. |

### DR23–30 · Construction and recovery

| ID | Selection | Confirmed direction |
|---|---|---|
| DR23 | C | Individual, group and area blueprint authorization with priorities. |
| DR24 | C | Fund and stage individual structures independently within an authorized expansion. |
| DR25 | C | Building-specific maximum number of simultaneous eligible construction drones; larger compatible structures can support multiple workers. Developer clarified per-building caps. |
| DR26 | C | Automated standing repairs with configurable thresholds, group/type priorities, regional policies and emergency states; intelligent defaults for players who do not customize. |
| DR27 | C | Retain compatible reconstruction settings, revalidate connections, never restore lost stock for free. |
| DR28 | C | Drone-assisted dismantling primarily; limited personal removal of eligible simple infrastructure. |
| DR29 | C | Distinct orderly dismantling, damaged structure and enemy destruction recovery rules. |
| DR30 | C | Eligible alternate material destination or preserve physical recovery location and notify. |

### DR31–38 · Scheduling and recovery

| ID | Selection | Confirmed direction |
|---|---|---|
| DR31 | C | Intelligent default priorities, hierarchical overrides and dynamic adjustments. |
| DR32 | C | Adaptive fleet allocation with configurable minimum service requirements and flexible remaining capacity. |
| DR33 | C | Assign using specialization, eligibility, distance, availability, energy and estimated completion. |
| DR34 | C | Priority-based interruption only at safe, material-conserving states. |
| DR35 | C | Adaptive fleet response to Hub states, threats and configured emergency policies. |
| DR36 | C | Priority scheduling with fairness for waiting eligible nonemergency tasks. |
| DR37 | C | Recover where possible; retry when relevant conditions change; escalate persistent failures. |
| DR38 | C | Configurable grouped notifications and immediate critical alerts. |

### DR39–46 · Remote and regional operations

| ID | Selection | Confirmed direction |
|---|---|---|
| DR39 | C | Physical drone infrastructure establishes regions; player-controlled naming, management and eligible grouping. |
| DR40 | C | Mobile hubs alternate between transport and stationary deployment with safe redeployment. |
| DR41 | C | Physical expedition supplies, eligible logistics and local harvesting; no redeployment grants. |
| DR42 | C | Home fleets with configurable temporary assistance and protected local service requirements. |
| DR43 | C | Direct eligible shipments and physical intermediate distribution facilities for longer routes. |
| DR44 | C | Safely complete/recover previously authorized shipments when custody and destination eligibility remain valid; suspend new shared assignments during outages. |
| DR45 | C | Mark last known regional information; allow policy drafts requiring validation and confirmation after reconnection. |
| DR46 | C | Player-authorized evacuation coordinates physical recovery of drones, materials and infrastructure when feasible. |

### DR47–54 · Advanced models and specialization

| ID | Selection | Confirmed direction |
|---|---|---|
| DR47 | C | Keep universal drones useful while unlocking specialized and advanced models. |
| DR48 | C | Foundational model improvements plus compatible interchangeable equipment and physical refitting. |
| DR49 | C | Shared manufactured components plus role-specific components for progressively advanced drones. |
| DR50 | C | Universal foundational environmental improvements plus interchangeable/specialized adaptations. |
| DR51 | C | All specializations retain essential capabilities; specialization-specific efficiency advantages and advanced synergies. |
| DR52 | C | Survey drones assist discovery and exploration within operating restrictions; preserve player interaction. |
| DR53 | C | Defer armed combat drones to dedicated defense design; turrets remain primary automated defense. |
| DR54 | C | Technology advancement with class tradeoffs, manufacturing costs and operating constraints. |

## 12. Change and provenance register

| Prior design | Consolidated direction |
|---|---|
| Master v0.3 DR01–14 approved; DR15–22 pending | DR01–54 now approved; earlier non-C selections unchanged. |
| Mandatory distributed charging dock suggested | DR09 A supersedes; passive charging with adaptive power priorities. |
| Earlier v0.1 restriction to construction/repair/recovery freight | DR05 B and DR15–22 confirm limited flexible logistics including compatible manufacturing interfaces, not unrestricted freight. |
| Construction and salvage pending | DR23–30 confirm group authorization, individually funded projects, building-specific work caps, default and group/type repair priorities, settings-aware explicit rebuild, physical removal and recovery. |
| Scheduling and conflict handling planned | DR31–38 confirmed with safe preemption, protection/fairness and conditional retries. |
| Regional architecture planned | DR39–46 confirmed with stationary mobile modes, finite physical supplies, regional assistance, outage autonomy and draft validation, evacuation. |
| Advanced roles and benefits planned | DR47–54 confirm model/class progression, mixed refits, components, adaptation, synergies and survey; armed combat drones deferred. |
| Engineering at U1B acceptance / pending opening | P1, P2A/B, P3, P4A/B accepted per remote engineering records; P5A static proposal only. Separate track. |

Sources: approved developer selections in 00-series Drone Infrastructure v0.1–v0.7 and final approval for DR39–54; explicit v0.4 clarification on per-building maximum worker counts and default/group/type repair controls; Master v0.3 and the historical design documents preserve earlier selections. Consolidated paraphrases, not assertion of verbatim unavailable historical messages. This specification is architecturally complete, not a finalized balance/technology graph or milestone acceptance.

**End of design-only specification.**
