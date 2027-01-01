# Industrial Warfare — Master Game Design Handoff v0.9

**Date:** 1 January 2027  
**Status:** Published gameplay design consolidation; no implementation authorization.  
**Authority:** This v0.9 supplement incorporates [Enemy Ecology, Evolution, Behavior and Wave Progression v1.0](Industrial_Warfare_Enemy_Ecology_Evolution_Behavior_and_Wave_Progression_Design_v1.0.md). The complete Master v0.8 is preserved below, unchanged, as inherited historical design and engineering context. For enemy and end-of-expedition policy, this v0.9 supplement and the linked Enemy Ecology v1.0 govern incompatible older proposals. Research v1.0 remains authoritative except for the explicit developer-approved victory eligibility refinements below.

## New authoritative design integration
1. **EN37 C:** Hybrid organized waves use attack cadence, difficulty, regional populations, off-map reinforcements, evolution, industrial attraction, territorial aggression and progressive intelligence; vary composition, preserve recovery opportunities and avoid exact visible ordinary-wave countdowns.
2. **Victory boundary:** Successful completion of the final planetary assault is the official campaign cutoff. The player need not depart immediately. All official expedition statistics, achievements, leaderboard eligibility and corporate score freeze at that instant. No post-victory historical record is accumulated.
3. **Research already started:** Research genuinely started before final victory may be finished afterward and retain pre-victory progression eligibility. A project merely selected, queued or available does not qualify.
4. **Acquired discoveries (option C):** Specifically obtained pre-victory specimens, blueprints and unique boss technology discoveries retain eligibility for subsequent analysis even if analysis starts after victory; newly discovered post-victory opportunities do not. All ordinary physical delivery, corporate archive, prerequisite and research requirements remain.
5. **Peaceful continuation:** Enemy reproduction, spawning, attacks, territorial expansion and additional bosses stop; remaining hostile populations resolve. Existing production, construction, logistics, power, extraction, local research and saving continue. A permanent End Planetary Operation action permits voluntary departure. Post-victory ordinary research and discoveries remain local.
6. **Planet selection:** Preserve the approved player choice to pin one or more offered planets and reroll unpinned choices, including pinning all three, subject to the existing campaign selection rules.
7. **Orbital ship economy — proposal, not approval:** Developer raised optional boss-dropped discoveries and research/blueprint purchases from the main orbital ship using earned campaign coins/rewards. Exact credits, prices, authorization and balance are not finalized; do not implement or claim approval without a separate decision.

**Traceability limitation:** EN01–EN116 were selected in the prior design conversation, but complete per-ID decision wording is not currently available in the GitHub repository. The linked v1.0 consolidates the confirmed system architecture and final explicit decisions without inventing a per-ID ledger. Earlier approved decisions remain preserved in their original design history. No engineering implementation, acceptance status, or prior test result is changed.

---

## Preserved Master v0.8 baseline (verbatim)

# Industrial Warfare — Master Game Design Handoff v0.8

**Project:** Industrial Warfare — 3D factory automation and survival defense  
**Developer / design owner:** Chris Giggleman  
**Date:** 30 December 2026  
**Status:** Private combined design review candidate; unpublished; **not implementation authorization**.

## Read first — research consolidation and source precedence

This is a new combined revision, explicitly approved as v0.8 for review by the developer, not an overwrite of the existing separate defensive Master v0.7. It incorporates [Research, Technology & Progression Design v1.0](Industrial_Warfare_Research_Technology_and_Progression_Design_v1.0.md) and preserves the complete previous [Master Game Design v0.7](Industrial_Warfare_Game_Design_Master_v0.7.md) as the inherited baseline at the end of this document. This retains the defensive v1.0 consolidation, the complete older v0.6 handoff, the older engineering facts/acceptance inventories, and prior historical provenance. The new research supplement governs incompatible earlier **research design proposals only**, including package/RP integration, specialized laboratory proposals, simultaneous-project proposals and campaign archive details. Preserve unrelated earlier decisions, the defensive v0.7 supplement, all past prototype/acceptance evidence, protected runtime/manifests and separate engineering records.

Read the standalone research v1.0 alongside this master, particularly its consolidated register, RT03/RT16/RT32–36/RT72–74 refinements, detailed accounting and regional constraints, deferred values and validation scenarios. Do not treat the historical earlier research status, candidate values, or historical recommended next engineering action in the inherited text as newly current authorization. If earlier descriptions conflict with a confirmed later refinement, apply the later approved direction only within that design topic. All other topics remain preserved. The exact source v0.7 bytes are included unchanged below; this is an additive read-first consolidation, not a rewriting of old evidence.

**Confirmed:** RT01–RT80 are preserved as 80 primary selections with custom developer dispositions for RT32/RT33/RT36 and explicit refinements. The original individual option wording of RT01–RT10 remains unavailable; preserve the C votes, known foundations and explicit RT03 refinement rather than inventing one-to-one descriptions. All examples of material families, exact unlock graph, levels, costs, RP banks/targets, timing, credit amounts, lab dimensions and interface visuals remain provisional unless separately approved. This review does not implement or publish anything.

**Evidence boundary:** Previous acceptance inventories and engineering reports below are inherited historical records. Newer engineering work, if any, is governed by its actual separate handoff and acceptance artifacts; this consolidation did not inspect or revise them, execute Godot, perform tests, change a checkout or verify current branch HEAD. No new inventory, runtime status, publication, approval or merge is implied. Before any separately authorized future engineering action, reconcile actual source, AGENTS.md, current handoff, accepted records and scope.

## Research foundations and progression (RT01–RT20)

Research is powered physical industrial work within an expedition. The limited Hub supports reliable early foundational research, followed by dedicated laboratories. RT03 explicitly allows the player and eligible supply drones to physically deliver eligible early supplies to the Hub before laboratories unlock; preserve RP48 A (Hub no direct conveyor ports) and prior opening-economy physical deposit and attended crafting constraints. Research does not change the accepted prototype or introduce advanced personal inventory manufacture.

Working visual research tiers: Tier 0 Corporate Deployment, Tier 1 Industrial Foundation, Tier 2 Industrial Expansion, Tier 3 Heavy Industry, Tier 4 Advanced Industry. These labels and placement of specific technologies are illustrative and distinct from Hub tiers. Eight working interconnected categories: Industrial, Logistics, Electrical, Defensive, Expedition, Environmental, Chassis and Command. No requirement to complete every node in a tier or unrelated categories. RT16 developer refinement: a technology's necessary researched manufacturing/component paths must be available before researching it, while actual material stock, construction and operation requirements remain separate. Require relevant cross-category dependencies, appropriate lab capability and local eligibility; do not create circular prerequisites. Standard essential research paths remain reliable, and optional discoveries must not become mandatory.

Research may unlock buildings, recipes, infrastructure improvements, equipment, operating capabilities or command modules. Research is knowledge rather than automatic physical upgrade: compatible installation requires actual manufactured resources and physical work; major upgrades use construction or replacement. Show ordinary prerequisites, and allow exceptional/discovered branches to be concealed until legitimately revealed.

## Research economy and logistics (RT21–RT30)

Manufacture a manageable set of physical research package families; deliver them to appropriate lab ports/buffers by compatible conveyors, drones or player (Hub delivery only player/eligible drones, never direct conveyor). Consume actual package inputs once in a powered compatible facility to generate the corresponding capped Research Point (RP) class, then spend applicable RP as an authorized eligible project advances. Do not simultaneously count physical packages and their corresponding credited RP as two ordinary project costs. Exceptional specific specimens can have separate physical requirements. RP is recorded informational data, not a transported physical item, and not Corporate Credits or RP01–RP82 decision IDs.

The Hub can process eligible early materials and components for foundational research without a circular dependency on lab/package-factory unlocks. Scale relevant research cost through material complexity, RP class and quantity, capable laboratories and work. Players may generate RP before active execution, subject to caps/targets, power, actual material supply and policies. Eligible projects can progress with partial funding and pause safely; no instant completion solely from available points. Preserve physical custody, inventory capacity, protected construction/repair/defense reservations and ordinary electricity rules. No free supply, cargo duplication or research bypass. RT30 confirms player-authorized research projects or prerequisite chains; actual blocked queue scheduling is refined by RT72.

## Laboratories and shared research reserves (RT31–RT40)

- **RT31:** Start with Hub Tier 0 foundational research, then progressively capable physical laboratories. Higher generations support compatible earlier research; exact level count, names and statistics remain provisional.
- **RT32 developer custom:** Level 1 constructed as a building; Level 2 and higher can be placed separately or use the replacement tool to authorize dismantling the old laboratory and drone construction of the new one. Physical build/placement, salvage, custody and approval rules apply; no free conversion.
- **RT33 developer custom:** All laboratories support every engineering tree at their eligible capability level. No category-specific laboratory buildings, including no mandatory separate reverse-engineering, environmental or experimental-only labs. Tier/capability and relevant specimens can still gate exceptional projects.
- **RT34 developer refinement:** Class-specific capped expedition RP bank shared through valid connected research coordination, not physical cargo. Disconnected regions have bounded local allocations; no global access during outage or duplicated credits. Compact distinct icon/color/count balance indicators using original Industrial Warfare styling exemplify the requested research-bank display; exact HUD and final package families remain open.
- **RT35/RT37:** Real eligible laboratory capacity contributes to RP conversion/project execution, constrained by physical supplies, power, available work and caps. More eligible labs can speed a project, not count a unit of capacity twice or function during a shortage.
- **RT36 developer custom:** One active research project at a time by default. Adding labs increases throughput, not project slots. Extra simultaneous slots or one per category remain deferred for separate playtest/design approval.
- **RT38:** Actual operational electricity consumption; work pauses without sufficient energy; no ordinary idle operating demand. Exact demands, rates and thresholds deferred.
- **RT39:** Centralized or distributed research; independent electric networks allowed. Communications coordinate available data and authorized work, not energy or cargo travel. Isolated regions can continue prior authorized work with eligible local material, energy and bounded RP/work allocations; reconcile once, respect single-project baseline, mark stale remote data and forbid new unavailable remote commands.
- **RT40:** Ordinary lab destruction removes affected physical capacity/inventory under existing rules, not legitimate recorded knowledge/progress/RP or archive. Reduced cap below balance stops additional production rather than deleting credits; surviving eligible work may spend available points. Destroyed rebuild requires explicit player authorization. Complete expedition failure differs (RT68).

## Exploration and optional advanced technologies (RT41–RT60)

Discoveries may originate from abandoned locations, unusual artifacts, eligible enemy salvage/specimens or environmental surveying. Progressive visibility through exploration/eligible surveillance, with actual site access, recovery/claim and physical repairs where required. Reward forms may include data, blueprint fragments/knowledge, specimens, alternative recipes, equipment and recoverable infrastructure (RT41–44). RT45 specifically uses the eligible **universal** laboratory for reverse engineering; no separate category lab. Physical discoveries travel by authorized legitimate logistics; legitimately recovered information may transfer through communications (RT46). Random discoveries remain optional, standard essential paths reliable; alternatives offer tradeoffs rather than automatically best recipes. Duplicate claims yield appropriate secondary rewards at most once for an actual discovery. Eligible discovered knowledge can enter the corporate archive, but local industrial/environmental/command restrictions remain (RT47–50).

Preserve existing HUB-D05–D19 specialization architecture — universal foundation; one primary command; one active advanced branch; Tier 4 limited secondary capability through dedicated research and compatible physical module, not complete second branch. Existing working primary commands/branches: Fortress (Bastion Engineering or Tactical Defense), Industrial (Mass Production or Logistics Optimization), Expedition (Reconnaissance or Frontier Operations). RT51–56 preserve essential technology access for all, interconnected relevant branch research, requisite Hub/modules, functional advantages and optional earlier/superior Expedition mitigation. Modules must be unlockable before requiring their own operation; physically install eligible enhancements and pay appropriate resources. No specialization creates free industrial resources or bypasses defense targeting policy/physical requirements.

Advanced technology (RT57–59) requires logically connected industrial, scientific and lab capability, meaningful construction/operational tradeoffs, and optional appropriate specimens for exceptional projects through universal labs. Preserve EL15 B fission -> particle fusion -> nova standard energy progression; singularity/black-hole is potential special mission/future content, not standard required unlock. Earlier technology remains situationally useful. RT60 retains local researched knowledge/incomplete recorded progress when paying for authorized physical command reconfiguration, but makes restricted functions inactive without appropriate active specialization access. Existing equipment remains physically present; do not bypass one-active-branch restriction by accumulated research or free module swaps.

## Corporate archive and campaign progression (RT61–RT70)

A permanent corporate technology knowledge archive is distinct from local activation, ordinary local research banks, physical deployment equipment and layout templates. Each expedition starts with fresh factory infrastructure and local research requirements. Eligible standard, specialized and discovered knowledge can enter the archive through successful expeditions, completed eligible research, qualified discoveries/secured rewards or selected corporate acquisition. Do not assume every locally researched technology is permanently archived immediately or that every earned blueprint must be repurchased.

Archived knowledge reduces/eliminates repeat research while retaining requisite local manufacturing/technology dependencies, facility capability, environmental and specialization eligibility; complex knowledge may require abbreviated local qualification. Limited priority activation selections may be chosen before deployment; other permanent knowledge stays available for normal local activation. Manage priority technology selections and constrained physical loadouts separately. Preserve HUB-D31/D37 corporate-credit, cargo and equipment eligibility, not unlimited equipment transport. Exact budgets and arc acquisition/activation mechanics deferred.

Local RP, incomplete local projects, local activation and former physical infrastructure reset on new expeditions. Successful expeditions provide qualified permanent knowledge, corporate rewards, discoveries/performance records and advancement; completed planets remain historical records with no continuing passive resource generation. On Hub-loss failure, preserve prior corporate archive and formally secured new rewards; lose unarchived local research/RP and expedition-specific infrastructure, with applicable corporate penalty. Ensure a viable minimum recovery deployment even if Corporate Credits exhausted. Keep ordinary standing-Hub player reconstruction independent of mission failure. Preserve three planetary choices by known environment/difficulty and distinct industrial objectives; no mandatory completion of all tech or automatic enemy escalation solely upon research completion. Exact campaign victory/extraction, planetary catalog, archive qualification, credit rewards/penalties and loadout numbers remain deferred.

## Research management and final developer refinements (RT71–RT80)

**RT71:** Central Research tab within broader Infrastructure Management, with compact bank/HUD status, searchable/filterable technology tree, dependencies and precise blockers, progress/queue, archive/eligibility, lab and communications status. Use grouped actionable issue reporting; no per-machine spam or inaccurate live remote status. Final layout and controls await dedicated interface design. Saved defense/manufacturing layouts from Master v0.7 are arrangement/settings blueprints, distinct from permanent researched technology knowledge; placement remains subject to local researched eligibility and physical construction. The ship layout-editor idea remains proposed for separate design.

**RT72 developer refinement — default authorized queue skipping:** If active research or a queued item cannot progress because requirements are unmet, automatically consider the next already player-authorized eligible queued technology rather than blocking all research. Preserve the blocked project's progress, blocker and availability for player reordering/reselection. Never select unrelated unauthorized research or start a second active project due to stale state. If no eligible authorized alternative exists, wait; restored eligibility does not automatically interrupt the running project merely because it returned. The player can move the previously blocked project to the top or switch when ready.

**RT73 final clarification — automatic defaults adopted:** Prioritize active-project needs, allow configurable reserve targets and optional stockpiling through eligible operations, obey protected stock/commitments, actual local supplies and electricity/capacity. The reserve target is a discretionary production objective; the bank cap is the actual storage limit. Illustrative 100-point cap and 60-point target: an idle bank at 70 need not generate more; an active project can still use those points and authorize necessary additional conversion subject to actual available capacity and resources. Balanced policy may replenish reserve during idle periods; optional Stockpile mode may build closer to cap. Active project only is another working policy. Exact default profile, GUI, numbers and batching are not finalized. No duplicated points, free packages or protected-stock appropriation.

**RT74 developer refinement — project-specific checkpoints:** Switch/cancel without deleting earned progress; never-started project begins at 0%, reselected partially completed project resumes from its own retained progress. Example A 65% -> B 0% -> B 30% -> A 65%; B retains 30%. Consumed RP is represented by earned progress, not simultaneously refundable; unload/release genuine unconsumed physical commitments using custody rules. Remove an unstarted queue entry without cost.

**RT75–76:** Failure pauses only affected eligible work; preserve actual recorded points, progress and knowledge, respect local allocation, allow surviving eligible capacity, stop generation overcap without deleting balance and explicitly authorize destroyed reconstruction. Prevent circular prerequisite graph, tier/recipe dependency deadlocks and mandatory random prerequisites; guarantee an actual finite foundational recovery path, not free emergency resources.

**RT77–79:** Balance research through real manufactured inputs, relevant classes/point expenditures, execution throughput, supply/power and meaningful industrial costs instead of arbitrary timers or count alone; all numerical tuning awaits review. Planetary conditions affect actual industrial capability; optional explicit difficulty settings require later design rather than hidden planet-index multipliers. Finite initial technology tree; repeatable/endgame enhancements deferred.

**RT80:** Persist authoritative research state, actual material custody/claims, RP balance/cap/allocations, earned project progress, authorized queue, archive and claimed discovery identity, specialization eligibility and pending regional reconciliation without duplicate completion, reward or spending on save/load/reconnect. Exact save format, migration, offline advancement and implementation protocol are not approved.

## Cross-system dependencies and later verification scope (design only)

| Interface | Governing considerations |
|---|---|
| Opening economy / Central Hub | RT03/22 physical early research delivery; no Hub conveyor ports (RP48 A); no broadened accepted starter fixture or altered attended crafting. |
| Construction / drone logistics | RT18/32 physical install and replacement; authorized dismantle, actual return custody, valid bills, placement and power; no free rebuild or automatic destroyed reconstruction. |
| Resource production / logistics | RT21–28 package families, actual extraction/manufacture and compatible laboratory supply, real reserve/custody rules; preserve downstream production/defense/repair protections. |
| Electrical / communications | RT34–40/73/75 independent budgets, protected operational grants, idle vs active work, local valid allocations, capped banks and stale status. |
| Defense v1.0 and shared templates | Preserve separate DF specification and v0.7 register/explicit refinements; technology grants eligibility, not arbitrary target selection, physical construction or free ammunition; layouts distinct from knowledge. |
| Enemies / planetary conditions / exploration | RT41–50/56/70/78 optional exploration, reliable essentials, universal environmental viability and actual industrial constraints; no new wave trigger from research completion. |
| Hub specialization / campaign | RT51–70 one active advanced branch, limited secondary access, command eligibility, local qualifying prerequisites and credit/loadout/reset boundaries. |
| Management / persistence | RT71–80 research tab, default eligible queue skipping, own-project checkpoints, reserve control, grouped issues, partition and physical/persistent consistency. |

Later design validation topics include: no lab-unlock circularity; physical package conversion and one-time RP spending; quota/target/cap and emergency allocation; replacement or new lab construction; single active project despite multiple labs/isolation; blocked queue skip and reorder; A/B checkpoint retention; protected reserve, power and reconnection recovery; lab destruction/overcap retention; discovery redemption once; specialization switch; fresh planet activation, success/failure and recovery; save/load conservation. These are **future design validation topics, not executed tests, final prototype settings, an engineering milestone, acceptance criteria approved for immediate implementation or regression-promotion authority**.

## New research design decision register — RT01–RT80

| ID | Selection | Confirmed direction / limitation |
|---|---|---|
| RT01 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT02 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT03 | C, refined | Explicit developer refinement: player or eligible drones physically deliver early research supplies to Central Hub before lab unlocked; original full option wording unavailable. |
| RT04 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT05 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT06 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT07 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT08 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT09 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT10 | C | Original individual option meaning unavailable; preserve vote and known foundational baseline §3.1. |
| RT11 | C | Visually organized technology tiers with individual prerequisites. |
| RT12 | C | Interconnected engineering categories with shared dependencies. |
| RT13 | C | Specific relevant cross-category prerequisites, not broad unrelated completion. |
| RT14 | C | Separate research prerequisites, physical construction and operation requirements. |
| RT15 | C | Essential foundations alongside optional strategic branches. |
| RT16 | C, refined | Selective advancement; prerequisite manufacturing knowledge before a technology requiring those components becomes eligible; no whole-tier requirement. |
| RT17 | C | Varied buildings, recipes, equipment, capabilities and compatible improvements. |
| RT18 | C | Physical compatible upgrade installation and major construction/replacement. |
| RT19 | C | Reliable essentials alongside optional environmental, discovery and specialization branches. |
| RT20 | C | Visible standard progression and prerequisites; undiscovered exceptional branches may remain concealed. |
| RT21 | C | Physical packages generate appropriate classes of Research Points; no double charge. |
| RT22 | C | Hub processes eligible basic materials delivered by player/drones; packages for advanced research. |
| RT23 | C | Manageable shared research-package families. |
| RT24 | C | Scale complexity through varied materials, RP costs and facility capabilities. |
| RT25 | C | Compatible conveyor, drone and manual laboratory supply; Hub no conveyors. |
| RT26 | C | Advance RP generation within cap, power, supply and operating policy. |
| RT27 | C | Progressive eligible point consumption with safe pause. |
| RT28 | C | Priority allocation and material reservation/protected stock rules. |
| RT29 | C | Preserve legitimate progress during interruption and resume when eligible. |
| RT30 | C | Player-authorized individual projects or prerequisite chains, automatically scheduled when eligible. |
| RT31 | C | Progressively capable lab generations supporting compatible prior research. |
| RT32 | Custom C | Build Level 1 lab; for Level 2+ replace existing by tool or construct another separately. |
| RT33 | Custom | All research categories in every eligible lab level; no category-specific labs. |
| RT34 | C, refined | Connected shared capped RP bank; bounded local allocations; compact original icon/count reserve display. |
| RT35 | C | Additional supplied/powered labs increase actual available research capacity. |
| RT36 | Custom | One active research project by default; additional projects or one per category deferred. |
| RT37 | C | Compatible labs collaborate; allocate finite capacity without duplicate contribution. |
| RT38 | C | Electrical consumption according to actual operations and established allocation rules. |
| RT39 | C | Centralized/distributed labs, communications coordination and bounded locally authorized research. |
| RT40 | C | Preserve recorded research/points while losing destroyed physical facility and applicable physical supplies. |
| RT41 | C | Multiple optional discovery sources. |
| RT42 | C | Progressive exploration, surveillance and eligible scanning visibility. |
| RT43 | C | Some discoveries yield technology; some facilities can be claimed, repaired or repurposed. |
| RT44 | C | Varied discovery rewards (data, blueprint, specimen, recipe, physical or facility reward). |
| RT45 | C | Reverse engineering through existing eligible universal labs. |
| RT46 | C | Physical discoveries use physical transport; legitimately collected digital data uses communications. |
| RT47 | C | Variable optional discoveries; reliable essential research paths. |
| RT48 | C | Alternative recipes have tradeoffs and relevant resource advantages. |
| RT49 | C | Appropriate duplicate secondary rewards; no repetitive claim exploit. |
| RT50 | C | Eligible discoveries may enter archive; preserve local activation/constraints. |
| RT51 | C | Universal technologies plus command advantages and exclusive capabilities. |
| RT52 | C | Additional research branches within interconnected tree. |
| RT53 | C | Relevant research, Hub and physical module prerequisites. |
| RT54 | C | Tier 4 limited secondary capabilities via dedicated research and physical compatible module. |
| RT55 | C | Functional specialization benefits, equipment, infrastructure and appropriate efficiency. |
| RT56 | C | Universal environmental viability; applicable earlier/superior specialization benefits. |
| RT57 | C | Logically connected advanced industrial/scientific/infrastructure prerequisites. |
| RT58 | C | Exceptional research via eligible universal labs with RP, prerequisites and appropriate specimen when needed. |
| RT59 | C | Meaningful advanced capabilities and industrial/construction/operating tradeoffs. |
| RT60 | C | Retain researched knowledge during costly command reconfiguration; enforce active eligibility for restricted use. |
| RT61 | C | Eligible standard, specialized and discovered knowledge may enter permanent archive. |
| RT62 | C | Hybrid acquisition through success, qualified research, discoveries and selected corp acquisition. |
| RT63 | C | Archive reduces/eliminates repeated research but preserves local eligibility. |
| RT64 | C | Limited priority selection; other archived knowledge remains recorded and locally activatable. |
| RT65 | C | Separate knowledge/priority technology and limited physical loadout allocations. |
| RT66 | C | Reset local RP, incomplete projects and infrastructure; qualified permanent archive persists. |
| RT67 | C | Success gives eligible permanent progression, awards and records. |
| RT68 | C | Failure protects prior archive and formally secured rewards; loses unarchived expedition-specific progress. |
| RT69 | C | Corporate consequences without permanently blocking a viable recovery deployment. |
| RT70 | C | Diverse campaign opportunities based on planetary difficulty, goals and corporate progress. |
| RT71 | C | Central research management interface, compact HUD and local controls. |
| RT72 | C, refined | Default skip blocked project to next authorized eligible queue item, retain progress/blocker, permit player reorder. |
| RT73 | C, clarified and confirmed | Automatic active-project priority, configurable reserve targets/optional stockpiling, material/power protections. |
| RT74 | C, refined | Switching/cancelling preserves each project's progress; never-started starts at 0; reselected resumes; no duplicated refund. |
| RT75 | C | Preserve recorded research while enforcing actual recovery/infrastructure limitations. |
| RT76 | C | Prevent prerequisite circularity; reliable essential progression and recovery. |
| RT77 | C | Balance materials, RP, throughput, project execution and support infrastructure. |
| RT78 | C | Planetary conditions affect actual industry; optional explicit difficulty modifiers separately considered. |
| RT79 | C | Finite initial tree; repeatable/endgame research deferred. |
| RT80 | C | Preserve authoritative state and physical custody, prevent unintended loss or duplication. |

## New review provenance, open decisions and authority boundary

RT01–RT10 C votes and RT03 early delivery clarification were explicit; individual original v0.1 option wording unavailable. RT11–RT80 meanings derive from the current 00-series research decision conversation, including RT16 selective manufacturing graph, RT32 optional physical replacement, RT33 universal eligible labs, RT34 research counters/bank, RT36 one active project, RT72 default skip/reorder, RT73 confirmed automatic defaults and RT74 retained per-project progress. The developer explicitly approved the new v0.8 combined master review version to avoid displacing the existing defensive v0.7.

Deferred topics are recorded in standalone Research v1.0 §11: exact initial mapping, graph and package catalog, lab counts/bills/cap/rates/targets, protocols and UI, optional parallel capacity, discoveries and specialty details, archive costs and qualification events, campaign economy/balance, optional difficulty/endgame and save design. Other design tracks, including defensive, opening progression, construction logistics, controls, player interface and engineering, remain independent. Do not silently resolve or replace their decisions.

This review revision contains the complete saved previous Master v0.7 as an inherited historical source below. Source filename: Industrial_Warfare_Game_Design_Master_v0.7.md; source size 174876 bytes; SHA-256 3dad95822cd3bd12578dd016406630aef44ed911b1c22c06939c3e4725dd2a89. Its own header identifies defensive review/unpublished status. The inherited v0.6 text records source and acceptance history as of earlier preparation; no current remote branch or newer engineering status has been asserted here. No GitHub, runtime, test, acceptance, handoff, manifest or protected branch mutations. No implementation, publication, PR or merge. Any later publication proposal must be separately approved and reverify actual branch, new filenames/paths, source versions and protected records. Any later implementation requires its own scoped engineering approval.

---

# INHERITED MASTER v0.7 — COMPLETE PREVIOUS DESIGN AND HISTORICAL EVIDENCE (PRESERVED VERBATIM)

The following entire prior document starts with its original title, includes the defensive v1.0 consolidation, and retains its inherited v0.6 baseline. Use the read-first v0.8 research supplement above for conflicting older research proposals; all unrelated approved historical design and engineering evidence remains intact.

# Industrial Warfare — Master Game Design Handoff v0.7

This revision incorporates Defensive Infrastructure and Fortification Design v1.0. Its decisions supersede conflicting earlier defense notes. The complete v0.6 baseline follows for continuity. Separate research work remains on its own track.

**30 December 2026 · Design review · Unpublished**

The player manages defensive policy while the factory supplies and maintains the defenses. DF71, DF72 and DF96 are deferred. Numerical balance, exact recipes, weapon rosters and interface layouts remain provisional. These design decisions do not change prototype behavior or engineering acceptance.

## Defense menu

Open the overview to check breaches, operational turrets, ammunition, shield charge, radar coverage, repair availability and electrical headroom. For example, selecting “2 turrets without supply” should locate both turrets and show whether their silo is empty or out of range. The same menu leads to sectors, weapons, ammunition, fortifications, shields, repairs, intelligence and wave history. The entry point remains open.

## Shared blueprint library

Save a production line, a fortified gate or a mixed section such as an ammunition press feeding a silo behind a turret line. Reuse the design across the factory or on another planet. A saved layout specifies arrangement and compatible settings. Research unlocks determine what can be built. Physical construction still consumes local resources and drone time.

**Ship editor proposal for later review.** From the main menu, enter the ship, arrange structures on a planning grid and save a layout without starting an expedition. An open question is whether locked equipment can appear in drafts. A useful first version could use unlocked parts and show footprint, connections and material estimates. Editor access and features await a separate decision.

## Scope and interpretation

The register consolidates decisions by identifier. Later refinements govern the same topic. In particular, replacing a wall creates a gap, turrets draw ammunition by radius, terrain governs obstruction, and targeting uses policies. Repair kits and a self-contained auto-repair building remain future candidates. The conventional weapon power table, exact replenishment threshold and upgrade salvage credit remain balance or design questions.

## Perimeters and access

- **DF01** Use barriers to protect production and shape approaches.
- **DF02** Build walls from modular 1×1 segments.
- **DF03** Preview connections across planned and finished segments.
- **DF04** Unlock stronger materials progressively.
- **DF05** Completed passive walls need no power and alone provide physical blocking, unlike plans.
- **DF06** Support single placement and continuous dragging.
- **DF07** Let players control turns and preview the route.
- **DF08** Mark invalid tiles and require explicit confirmation before placing only valid portions.
- **DF09** Use cardinal connections. Highlight corner gaps instead of assuming diagonal contact seals a perimeter.
- **DF10** Estimate materials for the whole plan and authorize or fund segments independently.
- **DF11** Provide personnel, vehicle and railway gates plus logistics ports. Railway dimensions and signaling remain open.
- **DF12** Offer automatic, open, locked, manual and emergency modes. Check occupancy before closing.
- **DF13** Draw power during operation. Unpowered gates retain position and allow slower manual use. Powered lockdown needs energy.
- **DF14** Enemies may enter open gates. Closed gates receive ordinary barrier treatment without attack preference.
- **DF15** Pass conveyors and pipes through secure ports without reducing throughput. A destroyed port can sever supply and open a breach.
- **DF16** Flying drones can cross walls within operating limits. Ground units need traversable routes.
- **DF17** Allow global and sector lockdown with status for obstruction, damage and power loss.

## Durability and replacement

- **DF18** Track health per segment and aggregate it by wall and sector.
- **DF19** Progress from inexpensive through reinforced and advanced materials. Support bulk replacement.
- **DF20** Use health, armor and material resistances. Exact damage classes remain provisional.
- **DF21** Show deterioration around quarter-health intervals and contextual indicators.
- **DF22** Intact segments block passage until destroyed. Specialized abilities can degrade. Preserve port throughput until destruction.
- **DF23** Leave passable debris. Clear it during reconstruction. Salvage rates remain open.
- **DF24** Group nearby breaches. Show a notification, audible ping and pulsing red minimap ring. Distinguish outer breaches from Hub exposure.
- **DF25** Select compatible segments, estimate cost, authorize and supply. Drones dismantle each old segment before building its replacement on the same tile. This creates a temporary gap. Stage materials first where possible.
- **DF26** Allow independent adjacent layers and separate rings. Only appropriate area damage can affect multiple segments at once.

## Maintenance

- **DF27** Construction drones perform basic repairs. Research unlocks dedicated repair drones.
- **DF28** Consume proportional construction materials. Keep repair kits deferred.
- **DF29** Configure per-structure or sector thresholds. Aim for full restoration once dispatched.
- **DF30** Permit combat repairs under configurable risk limits and drone assignment caps.
- **DF31** Retain a destroyed structure’s layout and settings for authorized reconstruction. Do not restore consumables or regenerate deliberately removed objects.
- **DF32** Check local safety, coverage, supply and occupancy. Other sectors can remain in combat.
- **DF33** Allow priority overrides and account for dependencies such as generators supplying defenses.
- **DF34** Use shared materials with configurable reserves and optional local depots.
- **DF35** Expand Hub maintenance through regional facilities. An independent automatic repair building with internal storage remains a future candidate.
- **DF36** Manual repairs require appropriate tools and materials physically in the player’s inventory.

## Weapons

- **DF37** Research specialized weapon families including ballistic, incendiary, indirect, missile, anti-air and energy weapons.
- **DF38** Scale footprints by weapon class.
- **DF39** Combine global research, physical upgrades and compatible replacements.
- **DF40** Permit compatible light weapons, sensors and protective attachments on supported walls.
- **DF41** Use ammunition, electrical energy or both according to weapon family.
- **DF42** Define rotation and firing arcs per weapon. Display coverage during placement.
- **DF43** Friendly buildings do not obstruct fire. Natural terrain blocks direct fire. Mortars and other indirect weapons require a valid trajectory.
- **DF44** Protect friendly units and infrastructure by default. Advanced difficulty may allow friendly damage.
- **DF45** Use configured fire rate and supply availability. Exclude overheating, heat meters and cooling requirements.
- **DF46** Keep early weapons economical against suitable targets.

## Ammunition

- **DF47** Share ammunition families across compatible weapons.
- **DF48** Progress through recipe-selectable production facilities.
- **DF49** Support mixed, filtered, dedicated and reserved silo storage.
- **DF50** Physically transport ammunition to silos. Compatible turrets including the Hub turret draw directly within radius. No last-mile drones or conveyor links.
- **DF50A** Expand silo coverage through upgrades and research.
- **DF50B** Use a small fixed operational silo load with no incremental draw per turret or transfer. See DF68 for outages.
- **DF50C** Compatible fuel tanks supply flamethrowers by radius.
- **DF50D** Allow a wave warning to trigger one configurable top-up pass.
- **DF51** Maintain independent internal inventories.
- **DF52** Fill on initial supply and request a batch near empty. Debit actual transferred amounts once. After a shortage, retry on supply or coverage changes. Avoid continuous polling.
- **DF53** Use preferred silos with compatible fallback, partial fills, sector priorities and fair distribution among equal priorities.
- **DF54** Unlock optional specialized variants.
- **DF55** Configure preferred, fallback and prohibited variants.
- **DF56** Report stocks, reservations, production, consumption, shortages and estimated endurance centrally.
- **DF57** Scale destruction effects by stored contents and difficulty. Limit chain reactions by default.

## Fire control

- **DF58** Default to sensible weapon-specific threat selection.
- **DF59** Allow ordered priorities and exclusions.
- **DF60** Estimate committed damage to reduce overkill. Reassign when shots miss or targets become invalid.
- **DF61** Configure individual, group, sector and weapon-family behavior.
- **DF62** Combine local detection with shared sensors and radar. Respect fog of war and weapon reach.
- **DF63** Use standing policies only. Players may direct a weapon family toward higher-tier enemies through preferred or exclusive filters. No individual enemy designation.
- **DF64** Escalate locally during breaches and preserve coverage elsewhere.
- **DF65** Support minimum ranges and configurable engagement zones.
- **DF66** Allow conservation policies, hold fire and authorized emergency overrides.
- **DF67** Unlock advanced coordination progressively while retaining basic autonomous defense.
- **DF68** Continue distributing existing silo stock during outages.
- **DF69** Advanced coordination uses a defensive command building. Losing it preserves local targeting.
- **DF70** Build intelligence from encounters, scans or research. Expose basic information early.

## Advanced infrastructure

- **DF71** Deferred — external trap fields remain outside the current turret-focused scope.
- **DF72** Deferred — trap replenishment and reconstruction depend on revisiting DF71.
- **DF73** Construct trenches, platforms or obstacles on existing terrain. Full terrain deformation remains optional future work.
- **DF74** Research individual and regional shields.
- **DF75** Use low standby demand and higher recharge demand. Stored shield energy lasts until depleted during outages.
- **DF76** Allow redundant coverage and limited reinforcement without unlimited stacking.
- **DF77** Differentiate projectile, structural, movement and specialized protection.
- **DF78** Auto-connect compatible powered barrier nodes. These are perimeter infrastructure.
- **DF79** Use local support buildings with bounded bonuses.
- **DF80** Gate expensive strategic weapons behind advanced research and planetary achievements. Apply standing engagement policies.
- **DF81** Allow broad research with practical specialization through resources, power and limited simultaneous enhancements.

## Command and campaign

- **DF82** Provide one Defense menu. Entry through the Hub, a dedicated menu option or both remains a UI choice. Keep basic management independent of advanced command facilities.
- **DF83** Organize structures automatically and allow players to draw, name, recolor and resize sectors. New defenses inherit sector settings.
- **DF84** Offer selectable overlays for firing arcs, terrain, ammunition, shields, detection, integrity, repairs, sectors, threats and gaps.
- **DF85** Place readiness on the Defense overview. Select an indicator to inspect affected structures and locations. Avoid survival predictions.
- **DF86** Group alerts by location and severity. Configure audio and visibility. Preserve the breach ping and red pulse.
- **DF87** Provide brief wave results with optional detailed damage, losses, expenditure, repair and weapon reports.
- **DF88** Use one reusable layout system for defense, manufacturing and mixed sections. Preserve compatible settings. Require construction materials and work for each placement.
- **DF89** Save behavior presets independently and apply them in bulk.
- **DF90** Offer menu-based trigger and response policies for preparation, breach response, reserves, power and repairs.
- **DF91** Carry unlocked knowledge, layouts, presets, intelligence and permanent rewards forward. Rebuild physical assets, stock, local sectors and enemy locations on each planet.
- **DF92** Exclude natural deterioration during normal operation.
- **DF93** Manufacture replacement drones after losses.
- **DF94** Extend the replacement tool to compatible factory infrastructure, including labs. Preserve separate new construction as an option.
- **DF95** Allow compatible interchangeable weapon assemblies on modular foundations.
- **DF96** Deferred — mobile military units remain a future possibility.
- **DF97** Use existing industrial pollution for defensive enemy attraction.
- **DF98** Allow optional permanent planetary blueprint rewards without requiring every optional unlock.

---

# Preserved v0.6 baseline

# Industrial Warfare — Master Game Design Handoff v0.6

**Project:** Industrial Warfare — 3D factory automation and survival defense  
**Developer / design owner:** Chris Giggleman  
**Date:** 27 December 2026  
**Audience:** Codex Desktop; gameplay design and engineering reconciliation  
**Status:** Consolidated living game design; publication candidate pending separate approval. **NOT implementation authorization**

## 1. Reading guide, authority and scope

This revision preserves the full published [Master Game Design v0.5](Industrial_Warfare_Game_Design_Master_v0.5.md) and its earlier [v0.4](Industrial_Warfare_Game_Design_Master_v0.4.md) baseline, consolidating RP01–RP82 and explicit developer refinements in [Resource Processing & Industrial Production Design v1.0](Industrial_Warfare_Resource_Processing_and_Industrial_Production_Design_v1.0.md). Read alongside [Electrical Infrastructure and Power Systems v1.0](Industrial_Warfare_Electrical_Infrastructure_and_Power_Systems_Design_v1.0.md), [Drone Infrastructure and Automated Logistics v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md), Central Hub Design v1.3 (developer-maintained), [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) and historical [Master v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md). Earlier versions remain unchanged snapshots. The detailed electrical, drone and industrial specifications govern their respective design details; later explicit choices supersede only incompatible earlier directions. This is not a replacement for AGENTS.md, source, current engineering handoff, manifests or formal milestone approvals.

Use these status distinctions throughout:

- **CONFIRMED:** Explicit developer decision or previously established design rule preserved from the historical handoff. It is an intended gameplay requirement, not evidence of implementation.
- **APPROVED PROTOTYPE:** A trial value or bounded implementation direction from the separately approved Opening Economy v0.2 D01–D10 package. Not final game balance. Coordinates explicitly labeled candidate remain unverified.
- **PROPOSED:** A design concept or recommended mechanic not independently approved; do not implement as a governing requirement.
- **SUPERSEDED:** An earlier choice, assumption or proposal replaced by a later explicit decision; retain for traceability, not as a current requirement.
- **DEFERRED:** Potential expansion, balancing or engineering topic intentionally outside current scope.
- **UNRESOLVED:** A genuine decision or conflicting detail that still requires the developer's resolution or a later reviewed proposal.

Decision namespaces are deliberately separate: **OE-D01–OE-D10** identify Opening Economy v0.2, **HUB-D01–HUB-D38** identify Central Hub design, **DR01–DR54** identify Drone Infrastructure design, **EL01–EL57** plus EL29A–C/EL30A–D identify Electrical Infrastructure, and **RP01–RP82** identify Resource Processing & Industrial Production (RP47A, RP50A and RP80A are editorial developer-refinement labels, not extra primary votes). The latter is distinct from the Research Points abbreviation RP. The OE/HUB prefixes are editorial labels for historical D numbers. Never treat one namespace as permission to change another.

### Source and precedence register

| Source | Role |
|---|---|
| Industrial_Warfare_Design_Handoff_v0.1.md (18 Dec 2026) | Original broad gameplay rules, unresolved questions, historical prototype and P0–P9 dependency roadmap. |
| Industrial_Warfare_Opening_Economy_v0.2.md (18 Dec 2026) | Explicit starter design package and bounded prototype decisions; later developer approval of D01–D10 and conditional P2A recorded separately. |
| Industrial Warfare 00-series conversations after v0.2 | Hub inventory, construction supply, local drones, power, recovery, module expansion, campaign and research clarifications; earlier selections with ambiguities flagged rather than inferred. |
| Industrial_Warfare_Central_Hub_Design_v1.3.md (20 Dec 2026) | Consolidated Hub direction and HUB-D01–D38 selection history; working architecture and deferred values. |
| [Drone Infrastructure and Automated Logistics v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md) (22 Dec 2026) | All DR01–DR54 approved; original DR02 B, DR05 B, DR09 A and DR10 B retained. New construction/repair, scheduling, regions and advanced drone directions incorporated. |
| [Industrial Warfare Electrical Infrastructure and Power Systems Design v1.0](Industrial_Warfare_Electrical_Infrastructure_and_Power_Systems_Design_v1.0.md) (26 Dec 2026) | All EL01–EL57 confirmed, including EL12 A, EL15 B, custom segmentation, switch and interface refinements. See §8 and §17.5; numerical balance and implementation separately gated. |
| [Resource Processing & Industrial Production Design v1.0](Industrial_Warfare_Resource_Processing_and_Industrial_Production_Design_v1.0.md) (27 Dec 2026) | All 82 primary industrial selections confirmed: RP48 A, RP67 A, remaining 80 C. Developer refinements on Hub ports, storage diversity, smart/default splitters, pollution and industrial status/issues integrated; see §10, §16 and §17.6. |
| Developer handoff and current engineering records | P4 and P5A historical acceptance preserved; P5A.1 candidate status superseded by [formal P5A.1 acceptance](P5A1_ACCEPTANCE.md); [P5B acceptance](P5B_ACCEPTANCE.md) and [P5C acceptance](P5C_ACCEPTANCE.md) observed. Historical verification/procedure records remain intact. No new acceptance is inferred. |

Later explicit developer decisions supersede incompatible earlier design directions only to their stated extent. Preserve unchanged choices; preserve older engineering fixtures independently of new gameplay targets. Assistant recommendations, default radio selections, illustrative UI quantities, visual references and suggestions marked optional are not acceptances. Where an earlier conversation has only a reconstructed summary, use the supporting explanation and flag uncertainties. Remote documentation and commit references were inspected at the stated checkpoint; no local checkout inspection, runtime execution or new tests were performed in preparing this revision.

## 2. Engineering baseline and current authorization boundary

### Accepted evidence (preserve historical facts and newer recorded acceptance exactly)

| Milestone / reference | Accepted state |
|---|---|
| U1A | Formally accepted |
| U1B | Formally accepted |
| Original accepted distinct inventory | 120 suites / 1564 sections (116 / 1536 historical + 4 / 28 U1A) |
| U1B added accepted inventory | 5 suites / 18 sections |
| Accepted U1B distinct inventory (historical) | **125 suites / 1582 sections** |
| P2A accepted inventory | 126 suites / 1592 sections (+1 / 10), acceptance 8d87cac19dec9ac81a789c2eaa0d46f78dfb5021; runtime fcd3419f44d381c32389bf46654d07716f154d8d |
| P2B accepted inventory | 128 suites / 1603 sections (+2 / 11), acceptance 18a8a575b75fcd7af1644e4aa930dc7d1f1efd75; runtime d76ff890d52aea159edd379b2ccb8db1c3eec268 |
| P3 accepted inventory (historical) | 131 suites / 1621 sections (+3 / 18), acceptance a08ed1178df7bcbd74d3e5e63e801bc77f99800f; runtime a37d9581c3bee4077a3ddc7bd7df7f4ba66609fd |
| P4A accepted runtime | ac42d01a762f300385da9f0af8cf2066ebcca0f7; tree d0e8684ac3a2927e55f6aa8776cba06c09eb71f2; gameplay 17/17, focused rerun 125/125, new distinct 4 / 17 |
| P4B combined accepted runtime | 6182c87577870c85bb9db273c61fe9d02719e6aa; tree 1bc4e6165d21715ce6ce840f9e6f473c588f6030; gameplay 27/27, focused rerun 256/256, new distinct 2 / 13 |
| P4A/P4B formal acceptance publication | 845cf27bfa508662e8b187ed5345a90ede68da26; all three combined genuine developer F5 runs accepted |
| Distinct accepted P4 inventory (historical) | **137 suites / 1651 expected sections** = 131/1621 + 4/17 + 2/13. 44 executed P4 sections contribute 30 distinct manifest sections; no focused rerun double counting. |
| P5A remote readiness checkpoint (historical static proposal) | e79031573d5c04546d7ce12fe288b0e099739b10; tree b68d9058543fa68d2e13d22e7dec612557bfa603. No implementation recorded at that historical checkpoint; superseded by later formal acceptance. |
| P5A accepted runtime | 58f6e951cb6b7e6921b89c85f1ea55612f66fa22; tree 4008c953e28b3d1e9fdfcd146ad89795e3dddf05; 40/40 successor sections, 258/258 focused rerun sections, ten normal and three controlled noncombat F5 passes. Retain blocked combat observations and unsuccessful attempts. |
| P5A distinct accepted inventory (historical) | **146 suites / 1691 expected sections** = 137/1651 + 9/40; compatibility reruns add zero. See [P5A acceptance](P5A_ACCEPTANCE.md). |
| P5A.1 remote candidate (historical, superseded status) | Runtime d12c05607214bc762006c48cf77a30c927b65bf5; verification/procedure published provisionally at a1511010a3acce97d8ff0a7ffb58d86d7759723e. Preserve the candidate records and unsuccessful attempts; subsequent formal acceptance below. |
| P5A.1 formal acceptance | [Record](P5A1_ACCEPTANCE.md): runtime d12c05607214bc762006c48cf77a30c927b65bf5, tree 0ac66a04315884c0cf5daa2fe8505b3053095acc; 18/18 controlled developer checks, 3/10 distinct successor suites/sections → **149 / 1701**. No double count Edge02/Zero01 or developer checks. |
| P5B formal acceptance | [Record](P5B_ACCEPTANCE.md): runtime 298e574c197d7100914b2c9c0f25a3b19c84a4bd, tree bb4fd5b047bb56b82ad9e6a0311823d7de48702f; 18/18 controlled developer checks, 4/13 distinct → **153 / 1714**. Preserve seven unsuccessful attempts, including unresolved Plant1. |
| P5C formal acceptance | [Record](P5C_ACCEPTANCE.md): runtime/tests 4e8af431e00eeacd9eb38858264a30e78e743448, tree 216b23c576c8a36523343a100142d65d995355f0; provisional records 40c7cb70763737ae43d9665fc615f402d9df2074; developer 9/9 controlled groups, 5/18 distinct. |
| Latest published distinct accepted inventory observed in preparation | **158 suites / 1732 manifest-expected sections** = 153/1714 + 5/18; no double-counting 12 focused sections, repeated/failed runs, or developer observations. This is read-only from P5C acceptance, not new testing or acceptance. |
| Accepted U1B runtime | edbb440cdb6b2cf397dc439eff8a81f6d325647d |
| Published acceptance checkpoint | 192005fa2b420e453d9aa7acd50fc86eb1bdcd40 |
| Accepted U1A runtime (historical) | 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a |
| U1B genuine F5 | Developer reported M01–M06 PASS; no discrepancies or unobserved required subtrials; informational transcript label differences accepted. |
| U1B focused compatibility | 12 suites / 133 manifest-expected sections observed, distinct from added inventory; historical P07 observer fault attempt excluded and successful retry retained. |
| Project | ChrisGiggleman/industrial-warfare |
| Environment | Windows; Godot 4.6.2 Stable; GDScript; Forward+; Jolt. VS Code; Blender for later models. |

The earlier pending U1B, P4 and P5A statuses, and P5A.1 provisional status at v0.5 preparation, are historical. The earlier branch snapshot was feature/u1b-universal-timed-construction at b8ec0fb2b0adb988a3b6920b4808638cbfec1427, with engineering base be2bb36a0c53fccd475f953c8c35e2155dd6907b and tree d560dbfc1326cb39a316f157a2244d80747be2ec. These are historical context, not current local checkout facts. [P4 acceptance](P4_ACCEPTANCE.md), [P5A acceptance](P5A_ACCEPTANCE.md), [roadmap](ROADMAP.md) and [00-series reconciliation](00_SERIES_RECONCILIATION.md) record P1/P2A/P2B/P3/P4A/P4B/P5A accepted and P2C unnecessary for this landing. P5A.1, P5B and P5C formal records now exist; their original provisional records remain historical. P5C establishes a controlled first defended factory loop. Normal coverage 4.5, controlled coverage 12, generation 12, regional Silo supply radius six remain prototypes; standard-radius defended factory, permanent automatic assault timing, expanded Hub defense and production readiness are not established. All 9 developer groups reported PASS; shots/kills not recorded, magazine refill during outage not observed, combat HUD and debugger status not assessed. Automated checks are distinct evidence. Preserve failed attempts, notably P5B Plant1, pointer/visibility/pacing concerns, all manifests and distinct inventories. The separate engineering track, not this design, governs next authorization.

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

**APPROVED PROTOTYPE:** OE-D01–OE-D10 were selected for the bounded opening economy in v0.2, with conditional P2A approval separately recorded by the developer. The following preserves the detailed historical package, including P1/P2A/P2B acceptance requirements. The table labels below are original to Opening Economy, not Hub design. P1, P2A, P2B, P3 and P4A/P4B have subsequently been accepted in separate engineering records; P2C unnecessary for the accepted layout. No reopening or new implementation permission.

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

**Historical candidate X/Z layout from the original Codex reconciliation (now accepted in P4 where specified below).** Hub (−4.5, 3.5), ore (−6, −2), future Extractor (−6.5, 1) rotated three quarter-turns, belt (−5, 1) same rotation, Smelter (−3.5, 1.5). The deposit itself may extend beyond coverage. Validate the full machine footprint and actual extraction reach. Walk both ways before and after reserving future footprints. Keep an accessible harvest face and Hub interaction point. Reject blocking the last recovery route in the starter proof. These were unverified candidates at v0.3 preparation. The later P4 acceptance confirms the authored starter Extractor, Smelter and belt positions; expansion Smelter (−4.5, 6.5), rotation 0°. P2C was unnecessary. See the accepted P4 layout/checklist; do not change accepted geography or infer new coverage.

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

These historical calculations were inventory proofs only, not yet playable factory evidence. P4 later accepted the factory and reinvestment proof below. Track each material across actor, Hub, cargo, stage, escrow and output. Claims are subsets, never extra items. Count extraction, transformations and final expenditure exactly once.

**Sequence (updated status).** P0 U1B and P1 authored opening accepted; P2A manual supply and P2B attended crafting accepted; P2C unnecessary for current layout; P3 isolated mixed custody accepted; P4A live mixed Extractor/Smelter and P4B physical produced-stock pickup and factory-funded reinvestment formally accepted. Historical P3 isolated Turret bill was not live authorization; subsequent P5C has its own narrow accepted live timed turret scope. P5A operational electricity, P5A.1 construction queue/controlled coverage, P5B Silo distribution and P5C controlled defended factory are formally accepted per their records. See §2 and §20; no expansion or migration of starter fixtures through this design.

**Accepted P4 reproduction (prototype only).** The actual first factory was funded from 15 ingots plus four manually harvested ore. Settled Hub balances (ore/ingot): start 0/15 → 4/15 → Extractor 2/12 → Smelter 0/8 → belt 0/7 → collect/deposit two produced ore 2/7 → collect/deposit four produced ingots 2/11 → another Smelter 0/7. Accepted integration snapshot: 94 extraction events reconciled to 46 remaining raw, 23 manufactured ingots, two collected raw. Natural buffer saturation, restart, partial deposit and protected returns verified per engineering report. The second mill proves funding, not doubled continuous throughput. Cancellation/restoration and three-Press zero-stock recovery (harvest eight ore, craft three attended batches, build Extractor with 2/3) passed genuine developer F5. P4 cargo is one typed stack of eight ore **or** ingots; U/Shift+U physical output pickup and G nearby deposit; no remote production credit. Only Extractor/Smelter live mixed routes activated; no automatic warehouse distribution. Production electricity is still absent from accepted P4. Preserve accepted values and test identities, not final balance.

**Engineering boundaries.** Recheck AGENTS.md, current HEAD and current handoff. Preserve historical runtime edbb440 and docs b8ec0fb; use actual accepted P4 runtime 6182c875 and formal P4 acceptance for current review. Inspect world_interaction.gd, resource_node_runtime.gd, extractor_component.gd, main_construction_reservations_c5b_i2b.gd and existing authority, allocator and recipe components. Preserve U1B entry behavior, historical fixtures, manifests and evidence. Report separate tests, actual timings and unresolved failures per slice. Do not infer acceptance from this design.



### 4.1 P2A impact review — subsequent design decisions

**Conclusion: no later confirmed drone or Hub gameplay decision retroactively changes the accepted P2A/P2B/P3/P4 scope.** The following are compatibility constraints and future dependencies, not reasons to extend P2A.

| Later decision or clarification | P2A consequence |
|---|---|
| Finite starting Hub inventory, no free restock; HUB keeps limited continuous power | Reinforces OE-D02/D07 and recovery goal. Do not add or increase stock/power. |
| Fixed central core and reserved future attachment areas; later player-selected landing | Preserve the authored fixed-Hub successor proof (OE-D01). Do not implement placement customization or modular Hub geometry. |
| Player is a mechanical ground commander with slot/stack cargo; no weight | Consistent with OE-D08 one-slot, eight-ore test actor. No full chassis, equipment, death, batteries or carry-capacity progression added. |
| Automatic passive drone recharging (DR09 A), hybrid coverage (DR08 C) | Future drone operation rule. P2A manual harvesting remains energy/grid independent, and accepted drone and power behavior is preserved. Do not add charging simulation or bays. |
| Small deployed fleet (DR02 B), utility-to-specialist model (DR01 C) | Compatible with existing two-drone prototype. Does not authorize replacing accepted builder/logistics roles, changing quantities or manufacturing drones. |
| Explicit player authorization for destroyed-structure rebuild (HUB-D27); physical material custody | Consistent with existing custody. P2A does not introduce destroyed structures, repair jobs, or reconstruction UI. |
| Hub/local Storage supply direction, withdrawal of unreserved material, later warehouse roles | Introduce only when separately authorized. Historical P2A is explicit nearby actor-to-Hub deposit; no automatic proximity transfer, warehouse supply, conveyor input, drone pickup from actor or output withdrawals. RP48 A later expressly rejects Hub conveyor ports; RP49 later confirms eligible supplier architecture without altering P2A. |
| Hybrid research and manufactured packages (HUB-D32/33); campaign, environmental and communications systems | No dependency for this proof. Do not introduce research, environmental debuffs, remote communications, campaign or loadout infrastructure. |
| More general personal crafting discussions | Not a change to confirmed attended Hub ore-to-ingot P2B path; see clarification in §6. |

Preserve the historical P2A gate, canonical identities, successor deposit, actor/camera isolation, ownership and acceptance scenarios. P4 additionally proves typed pickup and redeposit; DR15–54 govern later architecture only. They do not authorize introducing advanced automation, multiple construction workers, charging loads, repair, distributed stock or regions into P5A. Report concrete conflicts rather than widening scope.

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

**RP58–RP69 industrial adaptation supplement:** planet-wide and regional/local variation within the existing one-biome/one-enemy-family planetary design; compatible universal foundational equipment and selective equipment effects, thermal and atmospheric conditions, accessible ordinary terrain with specialized foundations, forecastable selective events, individual and capacity-aware centralized protection and advantageous regional recipe/resource paths. Guaranteed viable opening and reliable essential acquisition/mitigation paths remain. Expedition specialization gets earlier/superior adaptation without making it mandatory. RP67 A rejects ordinary industrial pollution-management and routine player pollution-exposure/cleanup; natural planetary/chassis mitigation and technology-specific operating safety remain distinct. Possible abstract industrial pollution as an enemy/wave factor is deferred, not a confirmed trigger. No final region/planet catalog or numerical penalties are implied.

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
- Existing construction authority remains the source of truth. Hub/local eligible Storage sourcing is the longer-term direction, with physical delivery under RP49. **RP48 A (developer clarification): no direct conveyor input/output ports on the Central Hub, including future upgrades.** Preserve space for the previously approved modular expansion architecture and avoid turning the Hub into a manufacturing building. Existing foundational attended crafting, physical player/authorized drone deposits/transfers, protected construction stock, research, defense and recovery remain. Earlier optional Hub conveyor concept is superseded; eligible external warehouse details remain subject to later approval.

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

### Confirmed electrical directions (EL01–EL57)

The full design and decision meanings are in [Industrial Warfare Electrical Infrastructure and Power Systems Design v1.0](Industrial_Warfare_Electrical_Infrastructure_and_Power_Systems_Design_v1.0.md); §17.5 indexes all decisions. Confirmed gameplay architecture:

- **Automatic distribution and consumption (EL01–07, EL24, EL52–53):** common budgets in each actually connected network, full ordinary building coverage by suitable node, exceptional connection points where defined; no routine wiring, throughput bottlenecks or distance-based losses. Ordinary production receives full grants, zero idle consumption, and pauses/preserves progress on shortage. Suitable continuous systems may have appropriate continuous/standby or proportional demand under separately defined rules. Current/peak/planned demand is visible. Protect local essentials and controlled surplus. Conveyors, Ammo Silos and distribution relays remain unpowered; turrets need power only when firing under the existing rule. Preserve authorized construction/craft grants.
- **Generation (EL08–15, EL23, EL40–44):** progressively complex physical fuel/renewable logistics; conventional sources produce fixed output and consume normal fuel while active, manually controlled individually/groups. Surplus charges batteries or is wasted; no demand-based throttling. Distinct generation technologies remain useful. Advanced progression: nuclear fission → particle fusion → nova. Singularity is reserved for potential special missions or future content (EL15 B), not a standard unlock. Renewable output depends on environmental suitability/daylight/weather. Generators degrade output in steps (proposed 25% steps, exact thresholds provisional). Baseline reactor safety, localized technology-dependent hazards, optional enhancements, manual/automatic safety shutdown distinct from demand control, increasingly demanding startup energy and technology-dependent byproducts; no mandatory periodic wear.
- **Storage/emergencies (EL16–23, EL54–55):** tiered finite storage and charge/discharge limits, optional specialized storage, shared only within connected networks, protected reserve policies and automatically prioritized eligible loads with player overrides. Hub has eventual upgradeable dedicated emergency reserve, **not a dependency of baseline Hub generation and not a new approved opening fixture.** Default and smaller Emergency electrical coverage; switching modes does not generate more power. Protected standing-Hub reconstruction and zero-HP mission failure unchanged. Independent-start sources, manual supply and physical repairs support recoverable blackout failures; no unlimited rescue power/stock.
- **Topology and outposts (EL24–28, EL31, EL51):** automatic reconnection through alternate routes; destroyed final connection splits grids into independent local generation/storage/load budgets, with local load shedding or blackout where insufficient; valid restored links merge automatically. Redundancy diagnostics. Distribution nodes maintain full coverage at positive health, fail on destruction; range reduction reserved solely for possible playtesting. Later tiers increase coverage, resilience and monitoring, not throughput. Outposts may be connected or independent, with backup. Progressive enemy targeting of electricity is a design direction subject to separate enemy design.
- **Universal switch nodes (EL29A–C):** optional individual/group/area assignment to eligible machines, or control a specific pole-to-pole link. OFF machine assignment prevents bypass via normal coverage; unassigned loads remain normal. OFF pole link suppresses that specific automatic connection; alternate valid paths still operate. Local interaction plus progressively eligible remote access; no manual wiring requirement.
- **Interface and identity (EL30A–D):** compact gameplay HUD shows only local network; no pinned/second network panel. Centralized expandable Infrastructure Management menu accessible anywhere, with Power tab listing all available networks and optional detailed diagnostics. Communications govern live remote data/control; stale status marked. Preserve custom names, use lowest unused positive temporary number after split, release and reuse on merge; stable internal identity distinct from display name. Exact ambiguous anchors/overlap resolution deferred. Separate future Infrastructure Management & Player Interface design track covers broader UI.
- **Environment (EL32–35, EL44, EL49):** planet baseline plus regional opportunities, manageable weather, daylight and technological low-light improvements, progressively available forecasts, suitability preview and flexible placement. Exact environmental factors and exceptional physical restrictions deferred.
- **Technology and balance (EL45–57):** broad branching electrical tiers, complementary research branches, earlier equipment retains situational advantages; normal paid timed construction and compatible upgrades versus major physical replacement. Respect archived knowledge, local activation, industrial and specialization prerequisites. Optional reserve planning; consistent mechanics with differing severity; all final numerical settings require controlled playtesting. No changes to accepted prototype constants authorized.

DR08 hybrid drone coverage requires energized coverage, eligible station reach and sufficient stored energy. DR09 A passive charging in powered operating coverage (not mandatory dock visits); DR14 adaptive charge priorities. Personal automatic recharge remains consistent with existing design. Charge energy and actual demand must be finite. Normal grid connectivity never extends drone, communications or cargo travel reach by itself. Ordinary outage handling must preserve physical cargo, reservations, safe pause/landing and authorized rebuilding under DR13 and DR23–30.

### Operational modes and automation

HUB-D23: automatic Hub operational states with player override. Proposed working names: Normal Operations, Defensive Alert, Emergency Operations, Recovery Operations and Last Stand. They are logically distinct from Default/Emergency electrical coverage mode. Proposed priorities: survival/reconstruction, immediate defense, emergency recovery/repair/charging, essential logistics and construction, then discretionary advanced systems. Exact priority taxonomy, trigger timing and oscillation prevention are not finalized.

HUB-D26: hierarchical global defaults, local/outpost overrides and individual eligible overrides. Sensible automatic defaults minimize micromanagement. DR04 supports automatic drone assignment with optional priorities. New priority decisions must not steal physical cargo or invalidate active commitments; normal work should not starve indefinitely when resources are ample. DR21 confirms hierarchical protected stock; exact limits, eligible releases, inheritance and accounting details are deferred. DR26 and DR31–38 confirm default/group/type repair controls, intelligent priorities, adaptive fleets, safe interruption, fairness and grouped alerts. Automatic policy changes cannot authorize rebuilding destroyed structures.

### Communications and remote management

HUB-D30 progressive communications: basic monitoring and local controls at landing, later communications research and relay/outpost networks. Distinguish electricity, communications, drone operating reach and material transport. A communication tower is not a power or flight-range extender. Local deposits, chassis installation and physical interactions remain local even when remote management is available.

HUB-D35: upon communication outage, disconnected outposts retain their last valid local policies and continue locally feasible tasks if power, materials and other infrastructure permit; lose live remote control/status. No artificial shutdown of an entire otherwise functioning outpost. Exact range, relays, topology, stale status, command handling and reconnection reconciliation are deferred. DR20 and DR44–45 now confirm local-first distribution, suspend new shared assignments while disconnected, safely finish or recover prior authorized shipments only if eligibility remains verifiable, mark stale status, and permit drafts requiring validation and confirmation after reconnection.

## 9. Construction, repairs, demolition, salvage and physical recovery

### Confirmed construction

- Preserve timed construction, Direct Build and Blueprint workflows, physical material delivery, valid placement and authorization, power checks, exact costs, and conservation. Drones remain primary. Existing Press Blueprint-only restriction preserved until separate approval.
- Preserve actual accepted full-bill/staged rules and claims. DR16 adaptive staged reservations and DR24 individual project funding are confirmed for future logistics; ordinary construction retains the individual complete-bill gate. No migration of P3/P4 authority is authorized.
- Relocation: dismantling, recover eligible materials, physical movement and reconstruction. In-place tier replacement or larger footprints subject to clearance and compatible module/recipe/settings where approved.
- Early simple materials; progressively mixed bills/components; specialized prefabricated kits remain an open decision. No bypass of bills through personal assistance or duplicated material ledger.
- No routine mechanical wear. Repairs are to damage, not an idle maintenance tax.
- Standing damaged structures may be repaired automatically according to configured repair policies with real available repair materials, eligible drones, valid coverage and access. Construction/utility drones can repair initially when capability is available, later Maintenance Drone improves role efficiency; player repair kits are a desired option. Repair costs and timing are deferred.
- Destroyed ordinary buildings retain a reconstruction blueprint and require explicit developer/player authorization before rebuilding (HUB-D27 clarified). Individual click or quick bulk selection through UI; area selection was a proposed convenience. After approval, normal material and construction task rules apply. Auto repair must never circumvent reconstruction authorization.
- Preserve recoverable items, count recovered material before replacement expenses, and retain the building's intended settings where compatible; exact saved recipe/orientation/priority/connection restoration rules are proposed. No uncontrolled repeated destruction/rebuild loop.
- Quick clear of conveyor contents recovers actual items into a nearby crate for logistics drone pickup and delivery to nearest eligible Storage. If capacity or path missing, keep items recoverable. Destruction drops cargo on ground; grouping visuals must not change amounts. Dismantling refunds, crate interaction, enemy-caused losses and explicit destruction policy need further design.

### Confirmed construction and recovery refinements (DR23–30)

DR23 individual/group/area blueprint authorization; DR24 independently fund/stage eligible structures; DR25 building-specific maximum simultaneous construction drones, no mandatory full assignment; DR26 intelligent repair defaults and optional group/type priority tab, thresholds and emergency policies; DR27 preserve compatible settings, revalidate links, never restore lost stock for free; DR28 primary drone-assisted dismantle, limited personal removal; DR29 condition-dependent orderly/damaged/enemy destruction salvage; DR30 eligible alternate destination or preserve physical recoverable materials and notify. These are confirmed architecture, not an approved new algorithm, numeric balance or migration. Preserve existing material custody chain (source, reservation, cargo, staging, escrow, consumption, returned cargo, lost/recoverable items). Cancellation before collection releases claims; after collection any material recovery must be physical. Any intended consumption/loss must be explicit. A reservation is not an extra item; terminal events cannot duplicate inventory on stale callbacks or retries.

## 10. Resources, manufacturing, conveyors, logistics and storage

All RP01–RP82 architecture confirmed, 82 primary selections plus explicit developer refinements, with RP48 and RP67 A. See [Resource Processing & Industrial Production Design v1.0](Industrial_Warfare_Resource_Processing_and_Industrial_Production_Design_v1.0.md) for full consolidated specification, exact scope, developer refinements, and detailed deferred register; §17.6 preserves the complete primary decision register. This section supersedes historical tentative industrial proposals only where explicitly approved. No prototype or implementation migration is authorized.

### Resources, processing and machine architecture (RP01–20)

- Foundational common iron, copper, stone and coal intended effectively infinite; hybrid resource classification also supports renewable, finite and rate-limited categories. Geology, concentration, size, depth and access/throughput affect extraction capacity; unlimited deposit supply does not imply unlimited mining rate or placement. Standardize common item identity rather than inventory variants by quality; selective slow manual harvesting, progressive surveying, general and specialized extraction equipment, environmental adaptation. Guarantee viable foundations, planetary specialization with reliable essential paths. Preserve the historical finite ore fixture and Opening Economy proof.
- Direct foundational processing, later optional advanced preparation; general-purpose compatible smelters and specialized furnaces. Expand from ingots to plates, rods, gears, wire, progressively advanced assembly/refining/chemistry, fluids and electronics. Configurable machine families alongside dedicated specialized facilities. Candidate building and item catalog/recipes remain provisional; advanced construction increasingly needs manufactured components, no obligation to use unique kits for everything. Hub foundational/emergency/support crafting only; bulk and advanced manufacture stays in dedicated factories.
- Player-selected compatible recipes, optional authorized scheduling later. Direct physical machine ports; choose input then output during placement, sensible defaults, detection, repetition, copy, rotation, mirror, safe reconfiguration. Configurable recipe-aware ports; small recipe-dependent input/output buffers, preserve materials/claims/progress across interruption, blocked output, incompatible recipe change or capacity conflict. Ordinary discrete work requires full operational electrical grant, zero operational idle draw, safe pause/resume, protected construction/crafting and fair allocation.
- Incremental upgrades, new machine generations and specialized alternatives. Selected advanced processes have byproducts/defined waste; basic production remains simple. No silent deletion or remote construction credit.

### Advanced industrial sectors (RP21–32)

- Meaningful material families: metals/alloys, composites, electronics, chemical materials, specialized environmental/thermal materials and optional exotic materials, with limited needless variants; candidate names not a finalized catalog. Configurable alloy facilities, refineries and chemical plants combined with specialized machinery.
- Continuous solid conveyors, compatible fluid/gas pipelines, selected optional containerization for flexible physical transport. Accessible capacity-aware pipelines with compatible automatic connections, one substance per segment, junctions, isolation and appropriate pumping/compression; not unlimited flow or mandatory detailed fluid dynamics. Separate compatible configurable liquid/gas storage families; define capacity, routing, energy and crossing rules later.
- Primary/secondary recipe outputs, physical capacity and controlled byproduct handling; required output blockage pauses safely unless a defined valid route exists. Standard recipes with selectively unlocked alternatives offering meaningful tradeoffs; reliable essential progress without random gating. Selective tech-dependent recycling; distinguish dismantling/refund/salvage/recovery, no duplication.
- RP30 technology-dependent industrial operating safeguards, without random routine catastrophe or mandatory maintenance. RP67 A excludes mandatory pollution cleanup and routine industrial pollution exposure for the player; optional enemy attraction is deferred. Natural planetary adaptation and exceptional equipment safety remain distinct.

### Optimization (RP33–44)

- Horizontal capacity expansion and compatible in-place improvements versus major equipment replacement/expansion. Machine-dependent compatible universal/specialized modules, finite capacity, tradeoffs, diminishing returns/exclusivity where appropriate; physical installation proportional to complexity, safe stop and recoverable upgrades. Variable size not strictly correlated with tier. Optional production modes with actual requirements/full grants; no generator load-following (EL12 A).
- Physical shared industrial support (heat/cooling/lubrication/control/protection as concepts) benefits compatible connected/covered equipment with real capacity and support requirements; no unlimited bonuses or free stock. Appropriate damage thresholds affect selected capabilities; critical shutdown possible; standing damage repaired under existing DR policy, destroyed sites await explicit authorization. Numerical curves, module lists, exact operating modes and thresholds remain deferred.
- Foundational production status and progressive analysis (actual/theoretical throughput, starvation/blockage, electrical interruptions, bottlenecks); optional player-configured stock/order/priority scheduling. Individual configuration, groups/templates and compatible bulk management, explicit exceptions; no duplication of material/upgrades.

### Physical logistics and warehouse refinements (RP45–57)

- Configurable general-purpose warehouse families plus specialized storage; shared capacity by default, slots/stacks, filters, optional allocations and protected reserves. **RP47 and RP47A developer refinement: distinct stored material types limited by count of available input ports.** Advanced storage may be larger and have more ports, thus more distinct items. Single-material conveyors. Port count/layout, alternate ingress, assignments, damaged/disconnected port effects and output behavior require review; never silently delete existing stock. Shared limit for manual/drone deposits is a recommended validation interpretation; precise edge cases remain deferred.
- Warehouse-specific vertical access, compatible elevated conveyors and optional drone loading/stationing. Ordinary buildings remain on terrain; four conveyor elevations only (−1 underground, zero, +1, +2). Layer visibility does not disable simulation. Direct compatible physical ports and crossings, safe clearance validation; pipeline elevations deferred. No global material teleportation, remote credit or duplicated cargo. Preserve quick-clear and dropped cargo rules. **RP48 A: no Hub conveyor ports, including upgrades.** Keep Hub command/start/recovery role and physical manual/authorized drone transfers, not automated bulk manufacture; preserve physical module space.
- Long-term construction eligible Hub/local warehouse suppliers under DR15–22 and RP49, favor reachable nearby eligible supply, protect full-bill reservations, custody, return paths and reserves. Deliberate authorized reserve override where designed; precise release, source selection, storage withdrawal and protected returns remain open. Existing P2/P4 Hub-only authority and accepted later paid sequential work remain untouched.
- **RP50 / RP50A:** Default splitter equal 1:1:1 configuration; separate smart splitter priority controls, later percentages or quantity-based allocations. When one output backs up, its share redistributes to accepting outputs until space returns; preserve original configured distribution on recovery. All blocked means normal backpressure. Proportional remaining-weight redistribution and equal available default are recommended interpretations; exact per-item rounding, zero weights, priority, fixed quantity windows, scheduling and overflow interaction deferred. Single lane and one material per line defined by first item. Compatible mergers; ordinary belts unpowered through all tiers. Safe compatible speed/throughput/durability upgrades; no policy change to power.
- Complementary modes: continuous conveyors/pipes, eligible flexible logistics drones, future rail for high-volume regional freight, player/ground vehicle manual/emergency roles; no aircraft. Physical compatible terminal loading/unloading, bulk cargo/grouped shipments/specialized container reuse, custody. Districts are named management groupings not electrical/drone/communications membership. Safe default backpressure and configured eligible overflow, warehouse, reuse or defined disposal. No product vanishes because blocked downstream.

### Environmental industry (RP58–69)

Regional/planet-wide conditions, localized hazards, universal foundations, selective temperature/atmosphere effects and equipment compatibility, accessible terrain and relevant foundations, forecastable weather with mitigation, module/specialized adaptation and capacity-aware connected/covered support. Keep uniform foundational recovery paths, optional planetary production advantages and local alternative recipes. Research-based universal mitigation; Expedition earlier and superior benefits. RP67 A rejects pollution-management/exposure as routine gameplay; possible abstract enemy/wave influence deferred. Progressive environmental surveying; no mandatory preventable trial-and-error failure or arbitrary lockout. Exact planets, environment values, support demands and exceptional harm are not finalized.

### Industrial operation, resilience and management (RP70–82)

Hierarchical inherited policies/explicit overrides, configurable stock thresholds/targets and discrete orders, production priorities/fairness, player-defined emergency profiles and optional pre-authorized triggers. Policies cannot bypass electrical grants, stock protection, physical reach, safety, existing material commitments or construction authorization. Ordinary interruptions recover automatically on valid prerequisites; manual stops and safety shutdowns stay stopped until appropriately released. Preserve custody/progress and define exceptional process handling. Authorized alternate suppliers/routes, optional controlled shutdown/drain, local validated operations during communications outages with remote-dependent request revalidation. Templates save compatible configuration/layout but not physical stock/upgrades or authorization. RP80A compact Hub aggregate status indicator and centralized sortable issues tab (see §16); avoid per-machine notification spam. Scalable distant simulation retains active expedition results, no offline closed-game production or old-world resource carryover. Coordinated recovery identifies damaged systems, repairs standing facilities by authorized policy, and assists explicitly authorized reconstruction of destroyed buildings; no free rebuild.

### Logistics direction and boundary change (historical reconciliation preserved)

Historical v0.1 restricted logistics drones to construction, repair and recovery materials, excluding ordinary production freight. **DR05 B** selects complementary systems with belts for continuous bulk transport and drones for flexible delivery, not full replacement and not strict construction-only separation. This revises the earlier categorical restriction to the extent that flexible warehouse/regional logistics are intended; it does not approve unrestricted direct delivery to all production buildings. DR22 C now explicitly permits delivery to compatible manufacturing interfaces only; DR15–21 establish configurable stock/supplier/replenishment and regional policies. RP45–57 further refine physical logistics without changing existing accepted engineering authority. All advanced interfaces remain later implementation scope; P4 preserves actual Hub-only construction supply and physical player pickup/deposit. See current accepted records before any separate engineering change.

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
| Survey Drone | DR52 confirms exploration support through mapping/discovery within eligible operating restrictions while retaining meaningful player interaction. Exact capability/unlock unsettled. |
| Combat drone | DR53 confirms armed combat drones deferred to dedicated defense design; turrets remain the primary automated defense. |

Working level order (DR47 confirmed progression direction): starter utility fleet, specialized construction/logistics, maintenance and regional fleets, advanced planetary/environmental variants. Illustrative tiers, unlock recipes (structural components, motors, electronics, batteries, specialized tools), payloads, flight/transport speed, health and allocation statistics are unapproved balance.

### 11.2 Stations, range, charging, reassignment (DR08–DR14)

- **DR08 C:** normal work requires powered coverage, station reach and sufficient energy. The electrical network does not grant unlimited regional operating range merely by being connected. Distinguish fleet coordination, physical home station, operating coverage and energy.
- **DR09 A:** drones passively recharge in powered coverage. **Do not mandate a dedicated docking/charging-bay visit for routine operation.** Earlier DR09 C physical distributed charging recommendation is superseded, as are assumptions that every station needs a fixed simultaneous bay throughput bottleneck. The energy model may still represent nonzero drain and available power; the exact active/idle recharge rate, priority allocation and consumption are unconfirmed. Dedicated/accelerated charging or supplementary support is optional and requires approval if retained.
- **DR10 B:** selected warehouses optionally upgrade to house/station drones; ordinary warehouse storage remains useful. Central Hub station and dedicated drone hubs as architecture; the exact housing, coordinating, refit and zone-capacity rules are to design. Warehouse drone charging means powered recharge in the approved model, not a mandatory dock.
- **DR11 C:** regional fleets with persistent eligible home assignments; physical reassignment between facilities and temporary assistance, never teleport. Check capacity, route, energy, current task and material custody. DR42 confirms configurable physical temporary assistance with protected local service; exact triggers remain deferred.
- **DR12 C:** deployable mobile drone hub, establishing temporary local operations and limited independent power/coverage. It must support remote expansion without unlimited energy or materials. DR40 confirms transport and stationary deployment modes with safe redeployment; DR41 confirms physical supplies and local harvesting, no free package. Exact capacities, power and mobility remain deferred.
- **DR13 C:** intelligent recovery following outage: stop unsafe new work, seek available powered support, pause or safely land when necessary; preserve physical cargo. Recovery may involve a reachable alternate facility, restored coverage, player rescue or future recovery drone. Exact thresholds, routes, stranded-drone recovery costs, emergency transit across uncovered areas and failure behavior remain deferred.
- **DR14 C:** adaptive charging priority still applies under passive charging by allocating available recharge power to critical energy, urgent tasks, emergency state and player policies. This is not approval of the earlier charging queue/bay design.

Stationing, electrical coverage and communications overlays are proposed management aids. The exact geometry of power/network/station reach, allowed travel routes, overlap, safe return-energy checks, fleet capacity, power draw and independent mobile supply need later balancing/verification. No new powered coverage requirement for OE manual harvesting.

### 11.3 Automated material logistics — confirmed DR15–DR22

All DR15–DR22 are explicitly confirmed C. The physical material conservation principle, assignment-time reservation and existing construction-specific requirements remain; none of the new architecture is a direct implementation instruction.

| Mechanic | Intended behavior | Status / decision |
|---|---|---|
| Configurable warehouse roles | General storage, supply, request and reserve roles per item; not four mandatory buildings | DR15 C confirmed |
| Consolidated inventory | Distinguish physically stored, reserved, protected, available and physically in-transit stock; disconnected regions not instantly accessible | Design direction; detailed visibility pending |
| Adaptive staged reservations | Individual assigned shipments, partial fulfillment where appropriate, construction preserves task-specific complete bill requirements | DR16 C confirmed |
| Intelligent supplier selection | Eligible material, distance, availability, drone coverage, charge, destination capacity, player preference | DR17 C confirmed |
| Configurable replenishment | Minimum/target stock, in-transit accounting, shipment batching, request priority and permitted regions; prevent duplicate requests or balancing loops | DR18 C confirmed |
| Progressive delivery optimization | Single-destination early; researched multi-stop delivery later with valid request, cargo, destination capacity and energy | DR19 C confirmed |
| Local-first connected distribution | Prefer regional sources, allow automatic authorized cross-region transfers when supported; offline local autonomy | DR20 C confirmed |
| Hierarchical protected reserves | Global/region/warehouse priorities without double protection or preempting active claims; explicit emergency-release policies | DR21 C confirmed |
| Eligible manufacturing interfaces | Direct drone delivery only to compatible logistics interfaces; retain conveyors as primary continuous production | DR22 C confirmed |

Proposed drone cargo slot/stack capacities, warehouse quantity sliders, sample inventories and priority tiers P0–P4 are illustrative. The direction is to avoid a per-item weight system; specialized cargo details remain open. Global display is not global consumption authority. Track actual stored stock, reservations as subsets, cargo and destination capacity separately.

Examples for later design review: simultaneous requests cannot reserve the same quantity; incoming shipments reduce outstanding demand; canceled jobs release uncollected reservations and physically return collected resources; a full/destroyed destination blocks or redirects only through authorized paths; lost/stranded drones preserve recoverable ownership where possible. Warehouse-to-warehouse cycles should not repeatedly ship identical stock back and forth. These are safety/consistency design requirements or proposals consistent with accepted custody, not approval of a new scheduler or an instruction to modify existing tests.

### 11.4 Construction, repairs and physical recovery (DR23–30)

See §9 and [Drone Infrastructure v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md) §§5–6. Ordinary full bills remain required even when groups progress independently. Preserve Direct Build and dormant plan distinction, explicit single/group/area authorization, physical deliveries and earned powered progress, building-specific work-position limits. Standing damage auto repair may use default or player group/type priorities. Explicit player authorization always required for reconstruction of destroyed structures; remember valid configuration, not lost resources. Orderly removal and salvage remain physical, with condition-dependent eligible recovery and alternate valid destinations or marked recoverable custody when blocked. No free construction, refund, restored stock or new arbitrary salvage rates.

### 11.5 Scheduling, fleet allocation and failure recovery (DR31–38)

Intelligent priority defaults plus hierarchical overrides and dynamic adjustments; adaptive fleet minimum service and flexible remaining capacity; eligibility first, then suitability by role/distance/energy/availability/estimated completion; interrupt only at safe custody and progress boundaries. Hub operational modes may reprioritize eligible work but never bypass player authorization, protected reserves or power. Fairness for waiting eligible nonemergency tasks without compromising essential recovery. Conditional retries on restored eligibility rather than repeated impossible attempts, and configurable grouped alerts with immediate critical notifications. Example priority rank names, allocation counts, algorithms and notification timing remain proposed.

### 11.6 Remote outposts, mobile hubs and communications (DR39–46)

Physical eligible drone facilities establish operating regions with player naming/grouping; functions can mix mining, manufacture, logistics, power, defense and exploration. Mobile hubs have transport and stationary deployment modes with safe packup/physical recovery, finite local supply and physical expedition cargo; no automatic grant. Region home fleets provide eligible temporary assistance while preserving minimum local service; direct eligible delivery or intermediate physical distribution, not teleportation. Distinguish electricity, communications, station reach and material routes; local autonomy under last valid policies when disconnected, no new shared assignments, only validated prior shipment completion/recovery. Last-known data explicitly stale; drafts require validation and confirmation when connected. Reconcile actual work/ownership first. Player-authorized physical evacuation/recovery, no magical asset transfer and no alternate commander respawn or permanent safety.

### 11.7 Advanced progression and specialization (DR47–54)

Utility drones stay useful; specialized/advanced models provide meaningful improvements and tradeoffs. Foundational upgrades plus compatible interchangeable gear at physical refit stations, advanced manufacture via shared and role-specific physical components. Universal mitigation and specialized environmental equipment, with Expedition earlier/superior adaptations. All branches retain essential drone capability; Industrial manufacture/logistics, Fortress maintenance/defensive recovery and Expedition frontier/environmental synergies are directions, not finalized modifiers. Survey assists discovery with meaningful player action and eligibility; armed combat drones deferred to dedicated defense work, turrets primary. Exact unlocks/components, model eligibility, cost, energy, capacity, range, hazard and efficiency stats deferred. See full standalone specification and §17 for confirmed choices. All future implementation requires separate authorization.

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

**Engineering status update (read-only):** the historical unresolved items above describe final balance/previous scope, not missing P5B/P5C prototype evidence. [P5B acceptance](P5B_ACCEPTANCE.md) records physical belt-fed independent passive 16-round Silos, independent range six, finite physical supply, fallback and backpressure under accepted trial values. [P5C acceptance](P5C_ACCEPTANCE.md) records the controlled defended factory, paid mixed builds, finite magazines, firing grants before consumption, successful defense/replenishment, outage and empty-ammo behavior. No standard-radius defended factory, permanent assault timing, expanded Hub defense or final balance established; retain first-wave timing and actual new scope as unresolved. No direct conveyor ports on Hub (RP48 A); preserve approved internal defensive capability and separately defined eligible Silo replenishment.

## 13. Enemy families, waves, nests, siege and conquest

**CONFIRMED:** one primary enemy family per planet with appropriate variants and behaviors; e.g. biological/zombie or mechanized family as candidate themes, not a final roster. Danger arises from the environment and the player industrializing territory.

- Spawn sites/nests grow when unmanaged. Waves use a timer or trigger with population, industrial development and animal/species behavior factors. Different enemies may react to species-specific combinations of noise, extraction, expansion, time, casualties and other reviewed factors. Historical pollution reaction idea remains an optional future candidate only: RP67 A rejects ordinary industrial pollution management and routine personal exposure; developer expressed possible abstract industrial pollution/attraction or wave influence for later enemy design, not an approved trigger or severity.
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

**RP design dependency:** manufacturing sectors, advanced alloys/fluids/electronics, selected alternative recipes, upgrades, logistics and environmental adaptation are now confirmed architectural categories, not finalized unlock trees or package bills. Next design-only track Research & Technology Progression should resolve packages/Research Points interaction first; preserve local lab/eligibility, archive activation, standard reliable essential recipes and optional discoveries. No industrial design decision authorizes a new lab implementation.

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

- Centralized expandable **Infrastructure Management** menu (EL30C) is accessible anywhere (EL30D); communications gate live remote data and command eligibility. Global defaults plus regional/individual overrides remain. Normal HUD shows only the local electrical grid, automatically following player location, with no pinned secondary power panel (EL30A).
- Confirmed **Power** tab displays available electrical networks and optional detail (EL30B). Working additional tabs include Overview, Supplies, Production, Logistics, Research, Defense, Outposts, Construction, Chassis and Policies. **RP80/RP80A**: use compact aggregate Hub status icons for stopped production, power outage or comparable issue categories rather than per-machine popups; centralized production/issues tab lists affected machines and issues with sorting. Prioritized/grouped actionable reporting with possible root-cause aggregation; exact icon placement (Hub/HUD), sorting fields (severity, machine, district, issue are candidates), filtering/escalation, tab structure/art and control/accessibility remain for **Infrastructure Management & Player Interface Design v0.1**. Preserve local-only electrical HUD/no pinned secondary power panel, global menu access with communications-based live data/commands, marked stale remote info, aggregate vs physically accessible stock. UI design intent not code authorization.
- Proposed selectable power/drone/communications overlays, placement validity/coverage preview, map markers for recovery chests, searchable/filterable research, bulk reconstruction control. Avoid unexplained failures, dead buttons and hidden assumptions. Keep actor reach separate from camera reach.
- Manual deposits and equipment installation require physical interaction; remote management subject to progressive communication access. Bulk authorization does not imply automatic execution when material, power or site prerequisites fail.
- Optional tutorial planet, contextual help, searchable encyclopedia and configurable creative sandbox (tech, enemies, resources). These are intended game features, not part of P2A. Preserve first playable onboarding before advanced UI work.
- Define save/versioning requirements before persistent simulation expands: physical material ownership, inventory, claims/cargo, construction progress, research, upgrades, drone state, local policies, visibility and planet archival. Exact save format, migrations and offline simulation are engineering design tasks.
- Keep simulation throughput, item/cargo counts, energy and progress invariant under visual grouping, camera zoom, frame rates or layer visibility. RP81 confirms gameplay-level distant active-expedition industrial continuity at appropriate scalable detail without duplication or free advancement; no closed-game offline production or continuous completed-world production is approved. Profile the same loaded factory across views and combat in separately authorized engineering work. No approved FPS, enemy-count or active-drone-count performance promise.

## 17. Decision registers

### 17.1 Opening Economy v0.2 — OE-D01–OE-D10

The detailed original table and trial values in §4 are preserved. These are **approved bounded prototype directions**, not final balance or authorization beyond existing P2A scope. The original ten rows are complete. Conditional P2A approval was followed by recorded P1/P2A/P2B formal acceptance and P3/P4 milestones; see §2. Values remain prototype reproduction values, not final balance.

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

### 17.4 Drone Infrastructure — approved DR15–DR54

All selections below are explicit developer approvals following v0.3–v0.7 decisions and the final combined decision submission. See [Drone Infrastructure v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md) for the full standalone architecture and DR01–DR54 register. Earlier rejected alternatives remain historical in Master v0.3 and the design conversations.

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
| DR23 | C | Individual, group and area blueprint authorization with priorities. |
| DR24 | C | Fund and stage individual structures independently within an authorized expansion. |
| DR25 | C | Building-specific maximum number of simultaneous eligible construction drones; larger compatible structures can support multiple workers. Developer clarified per-building caps. |
| DR26 | C | Automated standing repairs with configurable thresholds, group/type priorities, regional policies and emergency states; intelligent defaults for players who do not customize. |
| DR27 | C | Retain compatible reconstruction settings, revalidate connections, never restore lost stock for free. |
| DR28 | C | Drone-assisted dismantling primarily; limited personal removal of eligible simple infrastructure. |
| DR29 | C | Distinct orderly dismantling, damaged structure and enemy destruction recovery rules. |
| DR30 | C | Eligible alternate material destination or preserve physical recovery location and notify. |
| DR31 | C | Intelligent default priorities, hierarchical overrides and dynamic adjustments. |
| DR32 | C | Adaptive fleet allocation with configurable minimum service requirements and flexible remaining capacity. |
| DR33 | C | Assign using specialization, eligibility, distance, availability, energy and estimated completion. |
| DR34 | C | Priority-based interruption only at safe, material-conserving states. |
| DR35 | C | Adaptive fleet response to Hub states, threats and configured emergency policies. |
| DR36 | C | Priority scheduling with fairness for waiting eligible nonemergency tasks. |
| DR37 | C | Recover where possible; retry when relevant conditions change; escalate persistent failures. |
| DR38 | C | Configurable grouped notifications and immediate critical alerts. |
| DR39 | C | Physical drone infrastructure establishes regions; player-controlled naming, management and eligible grouping. |
| DR40 | C | Mobile hubs alternate between transport and stationary deployment with safe redeployment. |
| DR41 | C | Physical expedition supplies, eligible logistics and local harvesting; no redeployment grants. |
| DR42 | C | Home fleets with configurable temporary assistance and protected local service requirements. |
| DR43 | C | Direct eligible shipments and physical intermediate distribution facilities for longer routes. |
| DR44 | C | Safely complete/recover previously authorized shipments when custody and destination eligibility remain valid; suspend new shared assignments during outages. |
| DR45 | C | Mark last known regional information; allow policy drafts requiring validation and confirmation after reconnection. |
| DR46 | C | Player-authorized evacuation coordinates physical recovery of drones, materials and infrastructure when feasible. |
| DR47 | C | Keep universal drones useful while unlocking specialized and advanced models. |
| DR48 | C | Foundational model improvements plus compatible interchangeable equipment and physical refitting. |
| DR49 | C | Shared manufactured components plus role-specific components for progressively advanced drones. |
| DR50 | C | Universal foundational environmental improvements plus interchangeable/specialized adaptations. |
| DR51 | C | All specializations retain essential capabilities; specialization-specific efficiency advantages and advanced synergies. |
| DR52 | C | Survey drones assist discovery and exploration within operating restrictions; preserve player interaction. |
| DR53 | C | Defer armed combat drones to dedicated defense design; turrets remain primary automated defense. |
| DR54 | C | Technology advancement with class tradeoffs, manufacturing costs and operating constraints. |

### 17.5 Electrical Infrastructure — approved EL01–EL57

The historical EL01–EL07 approvals are confirmed C. Their descriptions below are recovered paraphrases from the previous v0.1 conversation context, consistent with the source specifications; exact earlier option wording was not available. The remaining entries consolidate the visible decisions and developer clarifications from v0.2–v0.6. All 57 primary IDs are retained. EL29 and EL30 have multiple binding refinements.

| ID | Selection | Governing decision |
|---|---|---|
| EL01 | C | Automatic shared budgets within connected grids; optional researched grid isolation/control. |
| EL02 | C | Standard buildings fully covered by one eligible node; defined connection points for exceptional large/advanced structures. |
| EL03 | C | Hybrid continuous/standby/activity/event electrical consumption. |
| EL04 | C | Full grants for discrete operations; proportional allocation only for suitable continuous systems. |
| EL05 | C | Restrict external distribution by default; protect local essentials; optional controlled surplus. |
| EL06 | C | Eligible machinery resumes automatically; exceptional advanced startup/intervention possible. |
| EL07 | C | Current, peak and prospective/planned demand visibility. |
| EL08 | C | Hybrid generator progression. |
| EL09 | C | Progressive fuel complexity. |
| EL10 | C, clarified | Renewables potentially usable across planets with environment-dependent efficiency. |
| EL11 | C | Manual startup support and automated fuel logistics. |
| EL12 | A | Fixed generation while running, manual on/off; no demand automation. |
| EL13 | C, clarified | Progressive generator damage/output degradation and drone repair; approximately 25% steps suggested; thresholds provisional. |
| EL14 | C | Centralized/distributed generation both viable. |
| EL15 | B | Nuclear → particle fusion → nova; singularity reserved for special missions/future content. |
| EL16 | C | Progressive battery tiers with optional specialized storage. |
| EL17 | C | Storage shared within connected electrical networks only. |
| EL18 | C | Tiered storage/discharge characteristics. |
| EL19 | C | Upgradeable dedicated Hub emergency reserve, independent of baseline generation. |
| EL20 | C | Automatic load priority with eligible player customization and protected essential systems. |
| EL21 | C | Configurable protected battery reserves with emergency release policy. |
| EL22 | C | Hybrid recovery, limited Hub capability plus manual/physical intervention. |
| EL23 | C | Fixed generation/fuel consumption; manual individual/group controls; unused surplus wasted. |
| EL24 | C | Hybrid automatic coverage and dedicated distribution extensions. |
| EL25 | Custom | Automatic segmentation/merge via valid connectivity, independent local generation/storage/demand; local shortage or blackout if insufficient. |
| EL26 | C | Automatic alternate routes and resilience information. |
| EL27 | Custom / A baseline | No coverage reduction until destroyed; revisit possible range degradation only in playtesting. |
| EL28 | C | Hybrid connected/independent remote outposts. |
| EL29 | Refined | Optional universal switch node, with EL29A–C below. |
| EL29A | Custom / C | Machine/group control or pole-to-pole link control; only controlled links/loads affected, alternate paths remain. |
| EL29B | C | Local operation with upgrade-dependent remote access. |
| EL29C | C | Individual/group/area assignment and explicit pole connection assignment. |
| EL30 | Refined | Contextual interface and centralized management, following EL30A–D. |
| EL30A | Revised custom | Local-only HUD, no pinned or secondary network display; supersedes earlier pinned-monitoring C proposal. |
| EL30B | Revised custom | Centralized Infrastructure Management Power tab showing available networks and optional diagnostics. |
| EL30C | C | Expandable centralized management menu with tabs. |
| EL30D | C | Open anywhere; live information and control permissions respect communications. |
| EL31 | C | Progressive enemy electrical infrastructure targeting. |
| EL32 | C | Planetary baseline with regional energy opportunities. |
| EL33 | C | Day/night generation dependency with technological progression. |
| EL34 | C | Meaningful but manageable weather effects. |
| EL35 | C | Progressive monitoring and forecasting. |
| EL36 | C | Technology-dependent localized generator destruction hazards. |
| EL37 | C | Built-in baseline safety and optional upgrades. |
| EL38 | C | Hybrid manual and automatic emergency safety shutdown. |
| EL39 | C | Universal eligible repair architecture with advanced material requirements. |
| EL40 | C | Progressive output with strategic tradeoffs. |
| EL41 | C | Progressive startup requirements with independent recovery possibilities. |
| EL42 | C | Technology-dependent byproducts. |
| EL43 | C | Self-contained baseline generators, optional modular enhancements. |
| EL44 | C | Continued advanced renewable progression with distinct advantages. |
| EL45 | C | Broad electrical tiers and branching progression. |
| EL46 | C | Interconnected electrical research branches. |
| EL47 | C | Earlier technologies remain situationally useful. |
| EL48 | C | Universal construction architecture with progressive requirements. |
| EL49 | C | Flexible placement, suitability feedback, exceptional physical prerequisites as defined. |
| EL50 | C | Compatible in-place upgrades and major technology replacement through construction. |
| EL51 | C | Progressive distribution coverage, durability and diagnostic resilience; no throughput restrictions. |
| EL52 | C | Function-dependent consumption; preserve activity-only ordinary production. |
| EL53 | C | Pause/preserve progress and resume on valid electrical grant. |
| EL54 | C | Optional reserve planning and resilience diagnostics. |
| EL55 | C | Recoverable failure via legitimate existing infrastructure and effort. |
| EL56 | C | Consistent mechanics with adjustable difficulty severity. |
| EL57 | C | Qualitative design framework; controlled playtesting for numeric balance. |

**Additional developer-confirmed network naming rule (v0.4):** keep custom names, temporary system names use lowest available positive number, release/reuse freed numbers, preserve stable internal identities. Not an additional primary EL number. Infrastructure Management & Player Interface is a separate future design track.

### 17.6 Resource Processing & Industrial Production — RP01–RP82

All 82 primary architectural selections confirmed (80 C, RP48 A, RP67 A); detailed standalone specification governs their scope. RP01–RP09 recovered as summarized rather than verbatim original option wording; remaining decisions from explicit current design discussions. Developer refinements follow table.

| ID | Selection | Consolidated direction |
|---|---|---|
| RP01 | C | Hybrid resource categories: common foundations and more specialized resources with meaningful uses. |
| RP02 | C | Hybrid infinite, renewable, exhaustible and rate-limited availability. |
| RP03 | C | Guaranteed foundational resources with planetary specialization. |
| RP04 | C | Selective manual extraction, principally bootstrap and recovery. |
| RP05 | C | General-purpose extraction upgrades plus specialized extraction equipment. |
| RP06 | C | Standardized common resource items; concentration influences productivity rather than proliferating inventory variants. |
| RP07 | C | Geology-based extraction capacity. |
| RP08 | C | Progressive surveying capabilities. |
| RP09 | C | Universal foundations with specialized environmental adaptations. |
| RP10 | C | Direct foundational processing with progressively advanced resource preparation. |
| RP11 | C | Compatible general-purpose smelters and specialized furnaces. |
| RP12 | C | Manageable foundational components expanding with technology. |
| RP13 | C | Configurable manufacturing machine families plus specialized equipment. |
| RP14 | C | Player-selected compatible recipes; optional advanced production scheduling later. |
| RP15 | C | Configurable, recipe-aware physical ports. |
| RP16 | C | Small recipe-dependent input/output buffers; optional capacity improvements. |
| RP17 | C | Incremental improvements, different machine generations and specialized alternatives. |
| RP18 | C | Foundational manufacturing stays simple; selected advanced processes generate secondary products or defined waste. |
| RP19 | C | Foundational construction uses basic materials; advanced infrastructure increasingly needs manufactured components. |
| RP20 | C | Selected foundational/emergency/support recipes at Hub; dedicated factories handle bulk and advanced manufacturing. |
| RP21 | C | Distinct material families with meaningful industrial applications and limited unnecessary variants. |
| RP22 | C | Compatible multi-recipe alloy facilities plus specialized metallurgy for exceptional materials. |
| RP23 | C | Configurable refinery families and specialized advanced refining. |
| RP24 | C | Configurable chemical plants and specialized processing facilities. |
| RP25 | C | Continuous dedicated transport for solids/liquids/gases; optional compatible containerization for flexible transport. |
| RP26 | C | Accessible capacity-aware pipelines, segmentation and specialized pumping/compression as appropriate. |
| RP27 | C | Compatible liquid/gas storage families with configurable assignments. |
| RP28 | C | Recipe-defined primary and secondary outputs; configurable valid byproduct handling and defined disposal. |
| RP29 | C | Reliable standard recipe plus selected research/technology/discovery-based alternatives. |
| RP30 | C | Selected advanced facilities have manageable technology-dependent operational hazards and safeguards; clarify scope with RP67 A. |
| RP31 | C | Universal foundational industry with advanced planetary advantages/resource constraints and reliable essential acquisition paths. |
| RP32 | C | Selective recycling and industrial material recovery with technology-dependent efficiency. |
| RP33 | C | Compatible upgrades in place; major architectural changes require replacement or expansion. |
| RP34 | C | Machine-dependent slots for compatible universal and specialized modules. |
| RP35 | C | Combine compatible upgrade categories within capacity; powerful specialization has meaningful tradeoffs. |
| RP36 | C | Physically supplied upgrade components; installation requirements proportional to complexity. |
| RP37 | C | Compatibility/capacity, diminishing returns or exclusivity where appropriate. |
| RP38 | C | Selectable operating modes on compatible machines, with optional advanced automation later. |
| RP39 | C | Variable footprints based on capacity, specialization and technology; higher tier need not be larger. |
| RP40 | C | Physical connected or explicitly covered industrial support infrastructure with real requirements. |
| RP41 | C | Selected machine performance/capability affected by defined integrity thresholds; critical shutdown possible. |
| RP42 | C | Essential status always available; progressively advanced analysis and forecasting. |
| RP43 | C | Optional authorized user-configured automation policies unlocked by advanced industrial technologies. |
| RP44 | C | Individual configurations plus groups, templates and bulk management with exceptions. |
| RP45 | C | Configurable general-purpose warehouses and specialized storage families. |
| RP46 | C | Compatible warehouse-specific vertical ports; advanced facilities can support additional levels and optional drone access. |
| RP47 | C | Shared capacity by default with optional filters, material allocation and reserves; material diversity limited by available input-port count (RP47A). |
| RP48 | A | No direct Central Hub conveyor connections, including later upgrades. |
| RP49 | C | Construction draws from eligible physical suppliers under authorized local policies and protected reserves. |
| RP50 | C | Distinct default and smart splitters; progressive advanced output controls and adaptive blocked-line allocation (RP50A). |
| RP51 | C | Improved compatible conveyor tiers with safe replacement/upgrade. |
| RP52 | C | Controlled vertical routing and compatible crossings with placement/clearance validation. |
| RP53 | C | Complementary transport modes for continuous, flexible and bulk regional freight. |
| RP54 | C | Physical compatible freight terminals connect transport modes, warehouses and industry. |
| RP55 | C | Bulk cargo, grouped shipments and specialized containers where needed. |
| RP56 | C | Optional player-defined industrial districts integrated with management groups and regional infrastructure. |
| RP57 | C | Default safe backpressure; optional configured overflow distribution and authorized recovery/disposal. |
| RP58 | C | Planet-wide conditions plus regional variation and localized hazards. |
| RP59 | C | Universal foundational machinery with relevant operating limits and adaptation. |
| RP60 | C | Selective temperature effects, appropriate thermal support and adaptation. |
| RP61 | C | Relevant atmosphere effects and specialized extraction/protection opportunities. |
| RP62 | C | Accessible ordinary construction, specialized foundations for relevant terrain/facility needs. |
| RP63 | C | Predictable/forecastable events with selective effects and achievable mitigation. |
| RP64 | C | General protection plus specialized technology-dependent adaptations. |
| RP65 | C | Individual protection and appropriately sized centralized support. |
| RP66 | C | Reliable foundational paths, advantageous planetary alternatives and specialized resource chains. |
| RP67 | A | No ordinary industrial pollution-management or player pollution-exposure requirement; possible abstract enemy-attraction factor deferred. |
| RP68 | C | Foundational environmental information before major investment, progressive detailed survey. |
| RP69 | C | Progressive difficulty and viable recoverable foundational industry. |
| RP70 | C | Hierarchical policies with inheritance and explicit compatible individual overrides. |
| RP71 | C | Configurable stock thresholds, replenishment targets and discrete production orders. |
| RP72 | C | Configurable industrial priorities with sensible defaults and fair allocation within equivalent eligible requests. |
| RP73 | C | Player-defined emergency operating profiles, manual activation and optional authorized advanced triggers. |
| RP74 | C | Automatic recovery of temporary interruptions; deliberate stops and safety shutdowns require appropriate release. |
| RP75 | C | Common conservation/recovery rules with explicitly defined machine-specific exceptional processes. |
| RP76 | C | Alternate eligible physical suppliers/routes within authorized logistics policies. |
| RP77 | C | Optional authorized shutdown/draining/upgrade procedures, no mandatory periodic maintenance. |
| RP78 | C | Local validated policies and eligible operations during communications loss; remote-dependent work suspended or revalidated. |
| RP79 | C | Save compatible layouts/configurations in templates; physically supply every building, upgrade and material. |
| RP80 | C | Prioritized/grouped/actionable reporting with compact status icons and a sortable centralized machine issues list (RP80A). |
| RP81 | C | Scalable distant simulation while preserving consistent industrial results during active expedition. |
| RP82 | C | Coordinated recovery assistance and authorized prioritized reconstruction; no free automatic rebuilding. |

**Developer refinements (editorial references, not separate primary IDs):**
- **RP47A** warehouse material diversity limit equals available input port count; more ports in larger/advanced storage permit more distinct items; single-material belts. Port availability, assignment, alternate ingress and safe retained-stock edge cases require reviewed detail.
- **RP48 A** Central Hub never has direct conveyor connections, including later upgrades, to preserve reserved upgrade layout and keep it out of bulk manufacturing; foundational attended crafting and physical authorized transfers unchanged.
- **RP50A** distinct default 1:1:1 splitter and smart priority/advanced percentage or quantity controls; blocked line allocation increases shares to other accepting lines until it can accept again; restore configured weights. Default equal/proportional illustrative scheduling is an interpretation; exact quantity, rounding and recovery behavior deferred.
- **RP67 A** no mandatory ordinary industrial pollution management or routine player exposure. Possible abstract pollution-related enemy attraction/waves explicitly deferred for enemy design, not an approved wave trigger. Existing natural environmental and technology-specific equipment safety architecture remains distinct.
- **RP80A** compact Hub status indicators (stopped/power outage/other category), centralized issues listing affected machines and sortable by relevant fields; grouped reporting, no per-machine alert spam; precise UI and remote stale data rules in separate UI track.

No numerical recipe, balance, catalog, port count, damage threshold, trigger, exact algorithm or UI artwork is approved from examples. See standalone §12 for deferred items and later design validation topics.

## 18. Dedicated change register since Design Handoff v0.1 / Opening Economy v0.2

| Area | Earlier governing direction or state | Change / status in master v0.3 | Impact / boundary |
|---|---|---|---|
| U1B acceptance | Runtime provisional, F5 and acceptance pending (v0.1/v0.2) | **SUPERSEDED:** formally accepted; 125/1582 and published checkpoint in §2 | P0 complete; do not rerun acceptance or increase inventory absent new approval |
| Starter economy | v0.1 still choosing stock/ore route and station | **CONFIRMED / APPROVED PROTOTYPE:** OE D01–D10 and P2A conditional scope | Preserve full v0.2 requirements; no new P2A features |
| Placement | Player placement eventually; historical fixed Hub | Fixed core with reserved expansion; current authored proof intentionally fixed | General landing-area placement deferred, selection of region open |
| Integrated crafting | Earlier standalone Field Fabricator | **SUPERSEDED** as mandatory first station by integrated attended Hub recipe; later personal station details unresolved | P2B separately accepted; preserve P2A scope |
| Hub stock | Finite grant; no authorized production replenishment | Starting allocation reaffirmed; eligible local Storage supply direction, authorized withdrawals favored | Future supply/return policy; no P2A expansion |
| Coverage | Historical inaccessible ore and one production node | OE D10 successor-deposit relocation and full footprint/reach proof | P2C only if adjusted geography still fails |
| Hub expansion | Upgrade modules under consideration | Hybrid install, initial four positions, physical expansion, variable-size attachment and costly reconfiguration | Future tier prerequisite; no P2 |
| Specializations | Campaign/advanced mode planned | Primary + limited secondary hybrid architecture, progressive branch and Tier 4 exclusives | Future, not all branches simultaneously |
| Hub electricity and emergency | Limited continuous generation | Default/Emergency coverage, protected priorities, automatic states and eventual upgradeable emergency reserve (EL19) | No dependency of Hub baseline generation on storage and no new battery in the approved starter proof |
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
| Production freight | v0.1 construction/repair/recovery-only drone freight | DR05 B complementary flexible logistics; DR22 C compatible manufacturing interfaces only | No arbitrary machine delivery or current P4 distributed supply |
| Warehouse stock policies | Filters/reserves preferred; v0.3 proposals pending | **CONFIRMED:** DR15–22 all C; configurable roles, adaptive allocation, eligible suppliers, replenishment, progressive delivery, local-first, protected reserves, compatible interfaces | Later separately approved logistics |
| Ammo | Regional Silo network, no turret belts | Hub integrated turret/reserve confirmed; global ammo abstraction remains possible future fallback | No new global ammo approval; no P2 defense migration |
| Visual/UI and balance | Historical examples | Later interface sketches and illustrative stats remain proposed; no final tuning values | Do not copy UI sample values into runtime |
| Roadmap | P0–P9 high-level plan; P2 prerequisites previously unresolved | Historical v0.5 baseline: P0–P4 and P5A accepted (P2C unnecessary); P5A.1 provisional at that earlier snapshot. v0.6 reads formal P5A.1/P5B/P5C acceptance. DR01–54, EL01–57, RP01–82 confirmed in design | Separate authorization for later engineering milestones; preserve history |
| DR23–30 construction/recovery | v0.3 future design | **CONFIRMED:** group/area authorization, individual full-bill projects, building-specific work caps, default and group/type repair priorities, validated reconstruction settings, physical removal and salvage/return alternatives | No widening current construction proof |
| DR31–38 management | v0.3 future scheduling | **CONFIRMED:** intelligent defaults/overrides, adaptive minimum service, eligible suitability, safe preemption, emergency response, fairness, retries and grouped alerts | Later scheduler; no new P5A charging or scheduler |
| DR39–46 regions | v0.3 general direction | **CONFIRMED:** physical regions, stationary mobile deployment, physical bootstrap, protected fleet assistance, physical distribution, validated outage work, stale drafts, player-authorized evacuation | No automatic respawn or free resources |
| DR47–54 advanced models | v0.3 proposed tiers/roles | **CONFIRMED:** universal + specialized progression, mixed refits, manufactured components, adaptation, branch synergies, optional survey; armed combat drones deferred, tradeoffs | Exact balance and technology graph still deferred |
| Opening proof since v0.3 | P1/P2A pending at publication | P1/P2A/B/P3/P4A/B/P5A accepted; P2C unnecessary; physical power/production/recovery proofs retained | 146/1691 historical published P5A inventory; 125/1582, 131/1621 and 137/1651 historical; P5A.1 provisional at that earlier snapshot, now accepted per §2 |

### v0.5 electrical change supplement

| Earlier status / proposal | Confirmed refinement and boundary |
|---|---|
| Future power tiers / generator controls | EL08–15/23 fixed conventional generation and fuel use; manual groups; nuclear/fusion/nova; no standard singularity or demand throttling. |
| Hub emergency architecture, no starter battery | EL16–22 eventual finite reserve and storage tiers, automatic priorities, eligible emergency release; opening remains unchanged. |
| Automatic coverage and future grid growth | EL24–28/51 alternate paths, independent segments, full coverage to destruction, hybrid outposts, better reach but no capacity limit. |
| Optional isolation | EL29A–C universal switch; machine/group/area or specific pole links; optional remote control subject to access. |
| Earlier pinned network concept | EL30A–D superseded by local-only HUD and centralized tabbed menu; reusable names with stable distinct identities. |
| Environment / advanced energy / safety previously broad | EL32–44 approved direction, not recipe or numerical balance. |
| Power levels and research | EL45–57 broad branching progression, standard construction and full grant/pause, voluntary planning, recovery safeguard, severity scaling and controlled balance. |
| P5A static proposal at v0.4 | Historical v0.5 preparation: published P5A acceptance read, 146/1691 inventory; P5A.1 candidate separately provisional at that snapshot, subsequently formally accepted per §2. No engineering acceptance written here. |

### v0.6 industrial change supplement

| Earlier direction / question | Confirmed refinement and boundary |
|---|---|
| General resource/manufacturing architecture | RP01–32: hybrid resources, universal foundations, geological capacity, survey, direct and advanced processing, configurable compatible machines, selected alternatives and byproducts, specialized refining/metallurgy/chemical/storage, defined physical recycling. |
| Optimization broad future proposal | RP33–44: physical upgrades, compatible slots and tradeoffs, selectable modes and sizes, support systems, damage thresholds, progressive monitoring and optional configuration/scheduling. |
| Hub conveyor access unresolved | **SUPERSEDED: RP48 A** explicitly no Hub conveyor ports, protect reserved module geometry. Existing Hub manual/authorized supply and support preserved. |
| Mixed early warehouse direction | RP45–49, RP47A: configurable families and vertical access, limited distinct item types by available input-port count, reserves and eligible physical construction suppliers. No global stock credit or widening current proof. |
| Single-material conveyors, splitter behavior open | RP50/50A: separate equal default vs smart priority/advanced controls, blocked output share redistribution and restoration; algorithms/quantities open. RP51–57: compatible tier/crossings, complementary transport, terminals, cargo, districts and valid overflow. |
| Planetary variation and hazard framework | RP58–69: relevant regional conditions, universal foundations, selective effects and adaptations/services, weather/survey and recoverability. RP67 A rejects ordinary pollution management and routine personal industrial exposure; potential abstract enemy attraction deferred. |
| Management and resilience proposals | RP70–82: hierarchical policies, demand/priority, optional emergency automation, safe recovery/custody, alternate routes and planned shutdown, local autonomy, saved config, grouped issues, scalable active expedition and disaster assistance. RP80A aggregate Hub indicator and sortable issue tab. |
| Engineering evidence v0.5 snapshot | Formal P5A.1/P5B/P5C read: 149/1701, 153/1714, 158/1732 respectively; retain original 146/1691 and all historical milestones, unsuccessful attempts, controlled limitations. No new acceptance or scope written. |

## 19. Unresolved decision and deferred balancing register

Unresolved does not mean a blocker for every current milestone. Determine which decision is needed for the specific authorized implementation. Do not ask the developer to repeat already confirmed choices.

| Area / gate | Genuine unresolved choices or required evaluation |
|---|---|
| Accepted P1/P2A/P2B | Preserve accepted proof and historical OE requirements; do not reopen accepted geography or input bindings absent concrete discrepancy. Reconcile actual checkout before work. |
| P2C / grid growth | Unnecessary for accepted layout; revisit only if measured reach or sustained generation/shortage needs warrant separately approved scope. Preserve return capacity and physical recovery. |
| P3/P4 and later authority | Accepted isolated accounting, live Extractor/Smelter and paid reinvestment; P5B/P5C subsequent specific regional Silo and controlled timed turret proof accepted. Other mixed routes, new suppliers/storage withdrawals, broad return-space policies, normal defended layout and later scope await separate approval. |
| Storage | RP45–49/RP47A confirmed: configurable compatible families, material-type diversity bounded by available inputs, compatible vertical access and eligible suppliers; **Hub conveyor availability resolved no (RP48 A)**. Exact counts/geometry, filters/assignments, port damage/disconnection, manual/drone ingress and output semantics, reserve release, local/cross-region supplier and return capacity rules deferred. |
| Industrial processing / routing | RP01–82 architecture confirmed; exact resource catalog, geology/yields, recipes/bills, alternate processing, module effects/capacity, conveyor/pipe capacity and elevations, smart splitter integer allocation/blocked restoration/quantity semantics, freight interfaces/rail, tank compatibility, byproduct handling and recycling yields. See industrial v1.0 §12. |
| Construction | Advanced components vs prefabricated kits, personal construction list and assistance limits, relocation/refund quantities, exact destroyed blueprint saved-field whitelist, configuration revalidation, retry implementation and building-specific work-position numbers. |
| Drone classes and infrastructure | Final class eligibility, manufacturing/refit cost and unlocks, energy drain/recharge/demand priority, station range/fleet capacity, mobile deployment energy, vulnerability, stranded drone and cargo disposition. Optional accelerated recharge support? |
| Drone logistics | DR15–54 architectural choices confirmed; exact multi-stop route algorithms, request thresholds and incoming capacity, protected release/inheritance, scheduler fairness weights and safe state boundaries, offline reconciliation and destruction recovery implementation. |
| Power | EL01–57 architecture confirmed. Exact allocation/fairness, protected reserve release, startup, charge/discharge, coverage/overlap, priority taxonomy and restoration, hazard thresholds, fuel/byproduct chains, generator/switch behavior on damage and persistence, passive recharge demand, Hub reconstruction interface, network anchor/identity and numbering implementation, forecasting and numerical balance. See standalone v1.0 §12. |
| Hub | Exact dimensions, physical module positions, max capacity, module/branch functions and synergies, costs, tier prereqs, damage thresholds, secondary limitations and refund/downtime. |
| Player | Chassis slot details, installation options, personal craft station scope, emergency/manual recipes, energy behavior and death consequences beyond confirmed default. Chest protection, inaccessible location and multiple deaths. |
| Environment | RP58–69 architecture confirmed. Exact planet/region catalog, difficult terrain effects, environmental coefficients, weather and equipment-specific hazard/safety models, protection capacities and costs. No mandatory ordinary pollution management/player pollution exposure (RP67 A); optional enemy-attraction effect deferred. Natural environment decisions retain scope. |
| Defense | Accepted P5B/P5C controlled prototype evidence retained; final Silo range/refill/sector architecture, global-ammo alternative, magazines, initial ammo, powered firing integration/priority, standard-radius defended factory, expanded Hub defenses and first-wave timing/counts remain open. |
| Enemy/conquest | Exact sizes, AI/behavior variants, wave metrics, spawn/repopulation and siege thresholds; objective-specific means/capture rewards; whether industrial activity/pollution abstraction influences waves or attraction (RP67 A optional developer idea). |
| Research | Resolve RP + packages interface, cap/idle behavior, lab eligibility/output and simultaneous project allocation; package recipes, tier progression, archive activation, optional discoveries, repeatable research. |
| Communications | Exact relays/coverage, validated custody on outages, draft/reconnection protocol and interruption logic; DR44/45 direction confirmed. No automatic equivalence between grid and comms. |
| Campaign | Landing region selection, archive earning, local activation, loadout equipment and tech budget relation, credit rules, starting tech, failure protections, final objectives/length and endless vs NG+. |
| Vehicle systems | Exact chassis configuration vs fixed vehicle model, transport capacity, ammo/energy, remote deployment, artillery and rail systems. No aircraft/army expansion presently. |
| UX/persistence/performance | Separate **Infrastructure Management & Player Interface Design v0.1**: local-only HUD, centralized Power tab/expandable menu, compact RP80A industrial status icons and sortable issues list/no per-machine spam. Exact layouts, sort/filter, control/accessibility, grouping/escalation, stale/remote status, overlapping grid selection deferred. RP81 active-expedition distant continuity; save schema/versioning, stable identity, simulation granularity, profiling and reconciliation require reviewed proposals. No offline closed-game advancement approved. |

All example balance values outside the explicitly approved OE package and documented historical fixtures are provisional. This includes movement percentages, speed/charge curves, structural integrity thresholds, fleet counts and station counts, logistics reserve/request examples, material and build costs for new structures, laboratory output and credit budgets. Do not change existing accepted constants merely to match later gameplay design sketches.

## 20. Cross-system dependencies and recommended development sequence

This is a planning sequence based on the latest confirmed design, preserving the P0–P9 framework from v0.1 and the P1/P2A/B/C split from v0.2. It does not replace named engineering milestones or authorize implementation.

| Order | Scope | Required proof / exit gate |
|---|---|---|
| P0 | U1B verification and acceptance | **Completed, formally accepted per developer.** Preserve exact published checkpoint, runtime and 125/1582 distinct inventory. |
| P1 | Starter feasibility | **Accepted.** Authored layout and recovery route preserved; verify current checkout against recorded evidence, do not rerun or alter without approval. |
| P2A | Manual harvest, carry and physical nearby Hub deposit | **Accepted.** Preserve correct timed yield, capacity, actor reach, explicit interaction and transfer conservation; no scope expansion. |
| P2B | Attended Hub crafting | **Accepted.** Preserve full grant, claims, cancellation, pause/resume, net capacity and recovery. |
| P2C | Starter electrical extension | **Unnecessary for accepted layout.** Reopen grid expansion only on demonstrated need with separate scope. |
| P3 | Mixed-material construction | **Accepted isolated accounting.** Retain full-bill reservation, sequential physical deliveries, cancellation/return/retry; Turret isolated bill not live authorization. |
| P4A/P4B | Sustainable factory, timed Extractor/Smelter and reinvestment | **Formally accepted.** Three genuine developer F5 passes, factory funded expansion, recovery. 137/1651 distinct accepted inventory. Operational machine electricity remains outside P4. |
| P5A | Operational electricity and resilient supply | **Formally accepted** per [P5A acceptance](P5A_ACCEPTANCE.md): ready Extractor/Smelter/Press trial demand 2 each, zero idle, full grants, fair rotation preserving construction/craft. 146 suites / 1691 expected sections. Preserve separately recorded limits and combat interruptions. |
| P5A.1 | Multiple plans / bulk authorization and sequential construction | **Accepted** per [P5A.1 acceptance](P5A1_ACCEPTANCE.md): 18 controlled developer checks, 149/1701 distinct. Retain one active authority, sequential paid work, controlled radius 12 only vs normal 4.5; preserve provisional records and failed attempts. |
| P5B | Ammo Silo distribution | **Accepted** per [P5B acceptance](P5B_ACCEPTANCE.md): 18 controlled developer checks, 153/1714 distinct. Verified physical manufacture, finite local stock, refill/backpressure, empty/overlap fallback and custody; preserve unresolved Plant1 and trial parameters. |
| P5C | Timed turret and first defended factory | **Accepted controlled scope** per [P5C acceptance](P5C_ACCEPTANCE.md): 9/9 developer groups, 158/1732 distinct; firing/idle, finite ammo, genuine defense, outage/restoration, second turret, empty turret damage. Normal coverage 4.5/controlled 12; no final assault timing, standard defended layout, combat HUD/readability assessment or permanent tuning. |
| P6 | Commander and recovery, foundational drone expansion | Separate future engineering approval; broader slot inventory, equipment and death/recovery, repair vs authorized reconstruction, drone manufacturing/stationing and eligibility as approved; do not introduce components without clear prerequisites and scope. |
| P7 | Industry, research, scaling and logistics | RP01–82 confirmed long-term architecture: slice physical processing, material diversity, port/warehouse/transport, power and logistics dependencies; settle packages/Research Points, lab eligibility, versioned persistence and simulation proof. DR/EL constraints preserved. Separate approval required for each slice. |
| P8 | Regional conquest | Finite map, visibility, environment and mitigation, one family and variants, spawning, claimable facilities, autonomous outposts/communications, rail/mobile hub support, forward siege and finishable planetary objective. |
| P9 | Campaign progression and variety | Blueprint archive/activation, credits and loadout, failure/ship/three assignments, completed-world archives, Hub tiers and specializations as underlying systems mature, additional worlds/events and sandbox. Prove clean second expedition with no prior inventory leakage. |

P5A/P5A.1/P5B/P5C are separately controlled successive engineering subdivisions: operational power, expanded planning/queue, physical ammunition distribution and controlled timed turret factory. Formal acceptances observed; historical provisional records preserved. Consult current [roadmap](ROADMAP.md), [P5A](P5A_ACCEPTANCE.md), [P5A.1](P5A1_ACCEPTANCE.md), [P5B](P5B_ACCEPTANCE.md), [P5C](P5C_ACCEPTANCE.md), [00-series reconciliation](00_SERIES_RECONCILIATION.md) and current external CODEX_HANDOFF.md if available. Preserve free conveyors, unpowered Ammo Silos/distribution relays, firing-only turret power, actual grants/consumption and individually authorized scopes; final assault/normal coverage balance open. Advanced industry, electrical, Hub, drone and campaign work may be split into narrower reviewed slices only as prerequisites and permissions allow. No new milestone is authorized.

### Dependency map

| Gameplay system | Prerequisites | Must establish |
|---|---|---|
| Manual opening loop | Actor, reachable ore, explicit physical Hub transfer | Finite start, recoverability from zero stock |
| Mixed construction and expansion | Physical ore/ingot replenishment, canonical bills, material authority, timed jobs and custody | Exact consumption/return and no lockout |
| Production/reinvestment | Legal layout, powered extraction/smelting, physical belts/pickup/transfer | Sustainable growth without grants |
| Passive drone energy and regional fleet | Powered coverage, station assignment, valid route/reach, energy model, material custody | No teleport/cargo duplication, resilient failures |
| Advanced storage/request network | Physical storage and eligible transfer paths, confirmed DR15–22, separately reviewed reservation/return capacity | No oversubscription or double accounting, local autonomy |
| Module installation/branches | Hub tier and attachment graph, construction materials, drone work, research | Exclusivity, physical install, valid recovery |
| Emergency and defense | Power allocator, priorities, actual Silo supply, ammo magazines, Hub functional state | Controlled survival and failure, no free production |
| Player/environment and recovery | Actor lifecycle, inventory, chassis persistence, terrain and energy | Installed vs dropped state separation, viable adaptation |
| Communications/outposts | Local policies, separate power/drone/logistics reach, network connectivity | Offline local operation, reconnect semantics |
| Research | Sustainable factory, powered lab, packages/RP contract, tech prerequisites | Repeatable progression without compulsory random discoveries |
| Enemies/planet objectives | Combat/defense, world state, visibility, expansion networks | Meaningful waves, recolonization and achievable goals |
| Campaign | Objective completion/failure, persistent archive and eligibility, ship/credit/loadout accounting | Fresh planet, retained knowledge only as permitted |

### RP design dependencies for later review

| Interface | Prerequisites / design proof |
|---|---|
| Industrial processing | Actual compatible buffers and recipes, full discrete power grants, physical output and protected progress; repeatable foundational recovery and advanced multi-output conservation. |
| Warehouse and logistics | RP47A material diversity, physically validated suppliers/ports, custody, protected stock/return capacity, DR/EL interfaces; default/smart splitter blockage, rerouting and restoration without deletion. |
| Advanced pipes/freight | Segmented compatible substances, capacity and physical load/unload/containers, local operation and separate power/communications where defined. |
| Optimization and adaptation | Compatible manufactured modules, authorized installation, service connection/capacity, predictable selective environmental effects and recoverable failure; no pollution cleanup requirement. |
| Automation and scale | Validated policies/templates, stock claims, local autonomy and remote revalidation, grouped issues, safe interruption and explicitly authorized reconstruction; versioned physical persistence and active-expedition invariance. |

### Implementation and verification guardrails

For each subsequent approved slice, identify exact decision IDs, affected current files, prerequisite evidence, approved scope and non-goals, state transitions, resource conservation, failure/retry/return paths, focused and compatibility tests, genuine F5/F6 evidence where required, and rollback. Keep distinct accepted inventory separate from reruns and provisional observations. Do not accept an incomplete observation or manifest mismatch silently.

Design validation scenarios for later approval: one functional fresh-world factory and its first funded expansion; zero-stock recovery; module attachment compatibility and exclusive-branch enforcement; essential power recovery and uninterrupted standing-Hub player reconstruction; standing repair vs unapproved destroyed rebuild; one physical chest transfer on death; local operation during communication outage; passive drone recharge without mandatory charging dock, safe power loss and physical cargo recovery; regional shipment eligibility; optional exploration without blocking baseline progress; failure at zero Hub health; clean planetary reset with permitted archive/loadout only. These are design acceptance topics, not executed tests or new approval.

## 21. Recommended next action for Codex Desktop

Read this full master, [Resource Processing & Industrial Production Design v1.0](Industrial_Warfare_Resource_Processing_and_Industrial_Production_Design_v1.0.md), [Electrical Infrastructure and Power Systems v1.0](Industrial_Warfare_Electrical_Infrastructure_and_Power_Systems_Design_v1.0.md), [Drone Infrastructure v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md), applicable AGENTS.md, latest external CODEX_HANDOFF.md (if accessible), current [roadmap](ROADMAP.md) and [P5A](P5A_ACCEPTANCE.md), [P5A.1](P5A1_ACCEPTANCE.md), [P5B](P5B_ACCEPTANCE.md), [P5C](P5C_ACCEPTANCE.md) formal records. Reconcile the actual authorized checkout, branch, commit, tree, working state and evidence in the separate engineering conversation. Preserve 158/1732 published distinct accepted inventory and each historical inventory, manifest, candidate, failed and accepted evidence. No design-document acceptance implies current local state, runtime changes, next milestone or PR/merge authorization.

Controlled P5C proved the foundational extract → process → ammo manufacture → convey/store → defend → replenish loop and nine developer groups, not production readiness or final assault/normal coverage tuning. Preserve previous grants/idle behavior, fair allocation, protected construction/crafting, physical custody and free conveyors, passive regional Silos and firing-only turret demand. Unreported combat counters, mid-outage refill, HUD and debugger assessments remain unknown. Future P6/P7 scope, advanced manufacturing/ports, distribution, power, new starter grant, research, drone energy, advanced UI and persistence require distinct reviewed approvals.

DR01–54, EL01–57 and RP01–82 confirmed as design-only, including non-C decisions and developer refinements. Recommended next design-only track is **Research & Technology Progression**, resolving manufactured packages vs Research Points contract, lab eligibility/progression, local activation and reliable essential unlocks. Preserve independent Infrastructure Management & Player Interface design (RP80A) and enemy/wave attraction questions (RP67 A). Do not launch tests, change runtime, stage, commit, push, create PRs, merge or implement features merely because these documents exist.

## 22. Provenance and limitations

Historical v0.4 provenance (retained from that revision):
- [Industrial_Warfare_Design_Handoff_v0.1.md](Industrial_Warfare_Design_Handoff_v0.1.md) — preserved historical handoff.
- [Industrial_Warfare_Opening_Economy_v0.2.md](Industrial_Warfare_Opening_Economy_v0.2.md) — preserved opening-economy decision package.
- Industrial_Warfare_Central_Hub_Design_v1.3.md — developer-maintained design reference.
- Earlier research design conversation record, including established research choices and questions.

Historical v0.3–v0.5 provenance: later 00-series design statements and decisions in those revisions were consolidated from available conversation history, including recovered summaries where older turns were not available verbatim. Earliest Hub wording, long-term personal station terminology, early warehouse choices and research option lettering were flagged rather than inferred. Historically engineering facts were from earlier developer reports and documentation/commit metadata including P4_ACCEPTANCE.md and P5A_READINESS.md at e79031573d5c04546d7ce12fe288b0e099739b10. Prior P4 provisional report is preserved historically; P4 formal acceptance supersedes it. DR39–54 and DR25/26 clarification incorporated. Newer v0.6 preparation evidence and explicit RP refinements follow below; no local checkout or Godot verification performed and no numerical balance silently accepted.

**Historical v0.3 publication note (20 December 2026):** The remote `feature/u1b-universal-timed-construction` branch was verified at the published U1B acceptance checkpoint `192005fa2b420e453d9aa7acd50fc86eb1bdcd40` immediately before this documentation-only publication. Both historical design files already existed in `docs/` and matched the saved source documents apart from their terminal newline. The checkpoint's [P1 feasibility record](P1_OPENING_ECONOMY_FEASIBILITY.md) records static review complete and local rendered feasibility confirmation pending. This is a remote repository observation, not verification of the developer's local checkout or new implementation authorization. Reconcile current local progress in Codex before acting.

**v0.4 preparation note (22 December 2026):** The published development branch was read at e79031573d5c04546d7ce12fe288b0e099739b10 before preparing this revision. Original v0.1/v0.2/v0.3, all engineering acceptance documents and manifests are preserved. The current master and standalone drone spec are design documents only. No gameplay, engine, test, balance, settings or acceptance changes.

**v0.5 preparation note (26 December 2026):** Read-only repository inspection was made at remote ref a1511010a3acce97d8ff0a7ffb58d86d7759723e on feature/u1b-universal-timed-construction. Read the versioned Master v0.4 (blob d4fc7e49695a7874fb565edc395198ed7439c625), Drone v0.8 (cf451253c05074ca33a6d6e5944807b442e304b7), Opening Economy v0.2 (11030eb8ada453161e284da9446ceb0da58efe90), and AGENTS.md; Central Hub v1.3 was read from the developer's saved reference because the expected repo path was unavailable. P5A acceptance and P5A.1 provisional verification were read at the same ref. EL01–07 C selections confirmed; their recovered prior conversation descriptions are paraphrases (verbatim original option wording unavailable), while EL08–57 and custom refinements come from the current design conversation. §8 and §17.5 incorporate design decisions without revising accepted prototype fixtures. Corrections to live status reflect later published evidence; inherited historical notes remain historical. Local checkout and external CODEX_HANDOFF.md were not accessed. No Godot execution, new tests, formal acceptance, implementation, repository branch or settings changes.

**Historical v0.5 publication proposal:** exactly two new files in docs/: the companion Electrical Infrastructure and Power Systems Design v1.0 and Master v0.5. Retain every existing document and all engineering artifacts, preserve protected branches, no PR/merge and no other changes. P5C formal acceptance identifies their design-only publication at d1848fccc4eb7c8a9884f42f8b3282291612d03c after P5B acceptance c7cf1999a5cfea285db5476597e55745b893539a.

**v0.6 preparation note (27 December 2026):** exact published Master v0.5 source blob 5d8e988d619684a239940af871acea1c6f53caa3 is preserved as historical input. Read designated branch versioned Master, Electrical v1.0 effa20c899c6dcbc260d3ecfa7c1068a49c343bb, Drone v0.8 cf451253c05074ca33a6d6e5944807b442e304b7, Opening Economy v0.2 11030eb8ada453161e284da9446ceb0da58efe90, AGENTS.md d0c89ecded6fc066b1f151407ffa16650de5fb5e, and saved Central Hub v1.3. RP01–RP09 descriptions reconstructed from available summary, not verbatim prior options; later selections/refinements from explicit conversation. Read-only formal acceptance blobs: P5A.1 27848c9ce5ef203d1a769e4ce82b302417d850a8, P5B 0b50ae2b8c13dcfe8a8e359f016949816e67dac5, P5C ec1a20035e2eb6e64b150038b39a6700204f50ac. Older preparation/acceptance statuses remain historical. Current external CODEX_HANDOFF.md unavailable at expected repo paths; local checkout/Godot execution not inspected. No acceptance, code, manifest, runtime or repository change.

**v0.6 publication proposal:** exactly two new files in docs/: Industrial_Warfare_Resource_Processing_and_Industrial_Production_Design_v1.0.md and Industrial_Warfare_Game_Design_Master_v0.6.md. Review candidate only; separate approval required. Reverify branch HEAD and target-path absence before any publication; preserve all existing documents, source, tests, manifests, acceptance/handoff and protected branches. No PR/merge/implementation.

**End of design-only handoff.**
