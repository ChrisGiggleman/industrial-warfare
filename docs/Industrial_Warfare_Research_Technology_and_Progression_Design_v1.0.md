# Industrial Warfare — Research, Technology & Progression Design v1.0

**Project:** Industrial Warfare — 3D factory automation and survival defense  
**Design owner:** Chris Giggleman  
**Date:** 30 December 2026  
**Status:** Consolidated approved gameplay design; private review candidate; **not published and not implementation authorization**.  
**Companion:** Industrial_Warfare_Game_Design_Master_v0.8.md

## 1. Authority, scope and reading guide

This document consolidates the eight Research, Technology & Progression design rounds and all developer refinements, including the final clarification of RT73. RT01–RT80 are preserved as 80 primary decision identifiers, with custom dispositions for RT32, RT33 and RT36 and explicit refinements for RT03, RT16, RT34, RT72, RT73 and RT74. Exact original wording for RT01–RT10 was not recoverable; the developer's C selections and the verified historical research foundations are preserved, without assigning unverified individual meanings to those votes. RT03's explicit early-Hub delivery refinement is known.

This is a gameplay specification, not evidence of implementation. It supplements the confirmed Central Hub Design v1.3 (HUB-D01–D38), Opening Economy v0.2, Drone Infrastructure and Automated Logistics v0.8 (DR01–DR54), Electrical Infrastructure and Power Systems v1.0 (EL01–EL57 and clarifications), Resource Processing and Industrial Production v1.0 (RP01–RP82), the separate Defensive Infrastructure and Fortification Design v1.0, and Master Game Design v0.7. The new combined Master v0.8 preserves the complete earlier Master v0.7 with its defensive consolidation and inherited engineering evidence. RP01–RP82 is a decision namespace: RP in the research economy means Research Points, not the industrial decision namespace.

**Status vocabulary**
- **CONFIRMED:** Developer-approved design, including explicit refinements; not a claim of runtime completion.
- **PROPOSED / illustrative:** Example names, recipes, art, layouts, values and mechanics that have not been finalized. Do not treat sample quantities as constants.
- **DEFERRED:** A future design or playtest question, not permission to implement.
- **HISTORICAL:** Earlier proposals and accepted engineering evidence retained for traceability. A later explicit design refinement supersedes only an incompatible design proposal; it does not rewrite historical tests or accepted prototypes.

This document does not authorize engineering changes, tests, regression promotion, Git operations, document publication, PRs or merges. Any implementation requires separate scoped developer approval after actual checkout, source, applicable AGENTS.md, current engineering handoff and acceptance records are reconciled. Do not derive current engineering status from historical master snapshots.

## 2. Design pillars

Research is part of the factory, not passive experience accumulation. Players extract materials, manufacture components and research packages, physically deliver them to capable powered facilities, acquire finite classes of Research Points, and use their industrial capability to complete authorized research.

- Essential progression and recovery must be reliably available, not blocked by a randomly acquired artifact, a chosen specialization, a circular dependency or completion of unrelated technologies.
- The player chooses the industrial direction, authorizes research, and can change priorities without losing legitimately earned progress.
- Research is expedition-local; eligible permanent knowledge is distinct from physical factory assets and local research activation.
- The opening Central Hub supplies limited foundational research; dedicated laboratories provide automation and increasingly capable research.
- All laboratory generations support all engineering categories at eligible technology levels. No category-specific laboratory buildings are required.
- One active research project by default. More laboratories can increase the rate of research rather than automatically unlocking extra simultaneous projects.
- Discoveries, specializations and archived knowledge add opportunities while preserving normal viable industrial paths.
- Maintain physical material conservation, reservations, electricity, communications, logistics, destruction/reconstruction, and player authorization. No new universal inventory, free resources, remote physical teleportation or duplicated research credits.

## 3. Foundations and progression architecture (RT01–RT20)

### 3.1 Known v0.1 foundations (RT01–RT10)
The developer selected C for every RT01–RT10. Their exact original option text and one-to-one mapping were unavailable during the v0.2 reconciliation; no invented descriptions are assigned. The prior Master v0.6 research and campaign baseline and explicit later decisions establish the following governing direction:

- Local expedition research through a limited Central Hub research capability, then dedicated powered laboratories.
- Manufactured physical research packages supplement powered research infrastructure; capped Research Points remain part of the economy.
- Initially one active project, with potential additional project capacity considered later. RT36 now confirms the single-project baseline and defers parallelism.
- Interconnected visually organized technology tiers, individual prerequisites and higher-capability laboratories for advanced research.
- Optional discovery technologies and faster progress, with reliable essential technology paths.
- Permanent corporate blueprint knowledge may reduce repeat research, while each new expedition starts with fresh physical infrastructure and local prerequisites/activation.
- Preserve approved command specialization, communications-based coordination and autonomous regional operation. Confirmed prior Hub and manufacturing decisions still apply.

**RT03 developer refinement:** Before dedicated laboratories unlock, both the player and eligible supply drones can deliver legitimate early research supplies directly to the Central Hub. Receipt is physical, not a remote credit. The Hub remains without direct conveyor input/output ports (RP48 A). Do not require an unavailable laboratory or advanced package factory to unlock the first laboratory.

### 3.2 Technology tiers and categories
Use visual industrial tiers with selective prerequisite-based progress (RT11, RT13, RT15–16); do not require completion of all nodes in a tier. Research tiers and the four Hub tiers are distinct.

| Working research tier | Illustrative scope — not a final catalog |
|---|---|
| 0 Corporate Deployment | Landing, basic operation, recovery, Hub research |
| 1 Industrial Foundation | First automated production, power, research lab and basic packages |
| 2 Industrial Expansion | Improved transport, power storage/generation, outposts, adaptation, components |
| 3 Heavy Industry | Advanced materials, chemical processing, nuclear generation, higher-capability research |
| 4 Advanced Industry | Fusion/nova, complex automation and advanced industrial/command capabilities |

Working categories (RT12): Industrial Engineering, Logistics Engineering, Electrical Engineering, Defensive Engineering, Expedition Engineering, Environmental Engineering, Chassis Engineering, Command Engineering. Research categories are interconnected; package families need not match categories one-to-one.

**RT16 developer refinement:** The player may prioritize any chosen direction; unrelated research is not mandatory. A technology must have the researched prerequisite knowledge and a valid available manufacturing path for its mandatory construction/production components before it becomes eligible. The goal is to ensure a newly learned technology is usable through a legitimate industrial path. Do not confuse knowledge of a valid path with having every material already in inventory. Require relevant prerequisite projects and facility capabilities, rather than full completion of a tier. An alternative reliable eligible recipe can satisfy a component path where appropriate; do not force an optional discovery. Separate research eligibility, actual construction bills/placement and operational needs (RT14). A research project cannot require the facility it is needed to unlock.

Research rewards (RT17) include blueprints, recipes, equipment, enhancements, operating capabilities and command improvements. Compatible upgrades require physical installation; major changes use construction or replacement (RT18). Standard technology progression and prerequisite blockers are visible; optionally concealed experimental/discovery branches become visible when legitimate discovery criteria are met (RT19–20). No finalized graph, node catalog, unlock quantities or exact prerequisites beyond architectural rules are implied by examples.

## 4. Research materials, points and physical automation (RT21–RT30)

### 4.1 Physical-to-informational accounting
The ordinary research loop is:

```
Extraction -> industrial manufacturing -> research package
  -> physical transport -> eligible powered facility
  -> consume eligible input once -> generate appropriate RP class
  -> capped expedition research bank
  -> authorized project progressively spends RP while eligible work advances
  -> recorded technology completion
```

RT21 establishes class-appropriate Research Points, not a universally interchangeable unlimited currency. For ordinary research, consuming a package generates points; do not consume that same package again when spending those points. Unique research specimens may be additional specifically defined requirements for exceptional projects, not a duplicate ordinary package charge. A physical package is not an RP credit before actual processing. Stored data is not physical cargo. Track physical inputs, material commitments, conversion results, RP balance, project expenditure and earned progress without double counting.

RT22 permits foundational Hub conversion of eligible basic raw/processed resources and manufactured components, delivered manually or by authorized drones. Actual allowed input recipes, yields and early Hub power/processing demand remain to be designed. Ensure no bootstrap circularity and preserve P2A/P2B existing attended manual crafting and opening-economy boundaries. Research is not permission to change an accepted opening fixture or add in-inventory advanced manufacturing.

RT23 uses a manageable number of shared package families. Illustrative families: foundational, electrical, advanced engineering, materials, environmental, experimental. These are examples, not a finalized list. RT24 increases challenge through relevant material variety, production complexity, point costs and laboratory requirements, not the quantity of cheap packages alone. No unrelated category fee should block a valid selected branch.

### 4.2 Supply and authorization
RT25 permits compatible conveyor inputs, supply drones and manual deliveries at dedicated laboratories. Physical storage and local buffers obey ordinary industrial port compatibility, capacity, actual custody and authorized requests. The Central Hub retains its no-conveyor rule.

RT26 allows reserve production before a project is active, with finite point storage, available materials, sufficient electrical/processing capacity and operating settings. Stop discretionary conversion at the applicable target or capacity; never consume a full package for unusable credit. Exact batch handling, cap values and point conversion ratios are deferred.

RT27 progressively consumes the relevant point classes as eligible research work advances; a partially funded project may begin and must stop safely if the required funding or capability is absent. Point availability is not instant project completion: eligible execution capacity and work time remain necessary. Preserve committed physical resources, construction/repair/defense priorities and configurable protected stock (RT28). Research cannot appropriate protected material merely because its queue is urgent.

RT29 preserves legitimate completed progress on ordinary interruption, outage, pause or switching. RT30 allows player-authorized individual projects and prerequisite chains with eligible automatic scheduling. See RT72/74 for the later mandatory skip-and-resume behavior.

## 5. Laboratory infrastructure, point bank and scaling (RT31–RT40)

### 5.1 Unified laboratory generations and physical replacement
The Central Hub does limited Tier 0 foundational research. Dedicated laboratory generations progressively support more demanding research (RT31); higher levels ordinarily support compatible earlier research. Working examples are Level 1 Foundational, Level 2 Industrial, Level 3 Advanced and Level 4 Experimental. Final level count, names, capabilities, footprint, construction bills and speeds are deferred.

**RT32 custom:** Construct a Level 1 laboratory as a physical building. For Level 2 and higher, the player may place an additional new laboratory elsewhere or use the approved replacement-tool concept to authorize removal of an existing laboratory followed by physical construction of the upgraded facility at that site. Drones dismantle and construct under existing material, placement, coverage and authorization rules; eligibility, footprints, salvage and return handling are revalidated. No automatic free transformation, duplicated materials or instant relocation. Compatible enhancements may be considered under existing upgrade architecture; exact enhancement catalog is not final.

**RT33 custom:** All levels of laboratory support all research trees at the technology complexity for which they qualify. Do not introduce dedicated category laboratories, separate mandatory environmental labs, reverse-engineering labs or experimental-only laboratory categories. Special eligibility and specimens may govern projects, not a separate mandatory building per research category. Earlier specialized-lab proposals are superseded.

### 5.2 Shared informational research bank
RT34: Connected laboratories contribute to class-specific capped expedition Research Point reserves. The bank represents recorded knowledge/data, not a transportable physical item. Connected compatible projects can access the authorized bank; isolated regions use bounded valid local allocations. Shared bank and local partition accounting must not duplicate the same credit or allow uncontrolled spending during disconnection.

**Developer refinement:** Represent balances with compact identifiable icon/color/count counters, inspired by the general resource-bank concept in the supplied screenshot. Original Industrial Warfare iconography and UI layout are required; no reproduction of another game's assets or interface. Colors must be accompanied by distinguishable icons, labels or accessible detail. The centralized research menu provides balances, cap/target and status; HUD position and exact visuals remain open.

RT35: Each laboratory contributes actual available throughput; more eligible supplied laboratories can speed research, limited by real packages, electricity, storage, processing and eligible work. No artificial output reduction merely because additional laboratories exist, and no full output while inadequately supplied. RT37: compatible laboratories can collaborate on a project. Allocate their real finite capacity among package conversion and research execution; do not count the same work capacity multiple times. Eligible output and work units need not imply final linear performance constants.

**RT36 custom:** One active research project at a time is the baseline. More labs improve throughput, not simultaneous project slots. A second project, one project per engineering category, or researched command coordination capacity are **deferred playtest possibilities**; do not implement or treat them as approved parallelism. A queue is not simultaneous execution.

RT38: Electrical consumption reflects actual eligible operations/capabilities and established allocation policies. No ordinary idle operational draw in the presented laboratory design; active conversion or execution requires its applicable grant, and pauses safely without it. Exact electrical quantities, standby exceptions (if any), and equipment coefficients are deferred.

### 5.3 Regions and failure handling
RT39 supports centralized research complexes and distributed regional laboratories. A remote facility may use an independent local power network; communications do not provide electricity, drone range or physical cargo travel. When communications fail, preserve last valid local policy and allow previously authorized locally feasible work using real materials, local power and bounded RP/work allocations. New remote instructions, remote reserve access and live remote status cannot bypass loss of communication. Mark stale status and reconcile validated local credits/progress exactly once; results pending synchronization do not become expedition-wide by magic. Exact partition/reconnect protocol and local activation rules are engineering design questions; preserve single-project baseline and avoid a second active project caused by disconnection.

RT40: Destruction removes the affected physical facility, processing and storage capability and applies existing rules to its physical inventory. Preserve recorded technology, legitimate recorded project progress, unspent recorded RP and permanent archive. A reduced cap below an existing balance pauses additional generation rather than deleting earned RP; eligible surviving facilities may spend available points. Reconstruct destroyed structures only after explicit authorization under established construction rules. Full expedition failure is separately governed by RT68. See RT75 for corresponding recovery cases.

## 6. Discoveries and reverse engineering (RT41–RT50)

- **RT41:** Optional technology opportunities may originate from abandoned installations, unusual artifacts, enemy salvage/specimens or environmental discoveries. Specific source catalog and distribution are provisional.
- **RT42:** Discover points of interest progressively by exploration, local investigation, surveillance, suitable surveying and researched scanning tools. Keep fog of war and known vs currently observed status distinct; no omniscient map.
- **RT43:** Some installations offer recoverable knowledge/resources; others can be claimed, repaired, secured or repurposed through legitimate tasks, applicable power and material bills. Recovery/capture conditions vary by site. No automatic ownership or mandatory restoration of every structure.
- **RT44:** Rewards may include useful research data, blueprint fragments or full knowledge, specimens, alternative recipes, recovered equipment and claimable infrastructure. A record of a blueprint does not bypass prerequisites, local activation, manufacturing facilities or the capability needed to interpret it.
- **RT45:** Reverse engineer physical discoveries through an eligible existing universal laboratory; no separate reverse-engineering building. Require applicable RP, authorized work, specimen/custody where specified and correct facility level. Unlock optional knowledge or capabilities rather than creating finished equipment for free.
- **RT46:** Physical artifacts, specimens and salvage move through eligible player/drone and other approved physical logistics. Legitimately collected digital records and scan data may use communications after access/collection, respecting partition/stale state. Do not teleport a physical discovery into the Hub.
- **RT47:** Discovery availability and rewards vary between expeditions. All essential technologies have reliable normal research paths; mandatory progression cannot depend on random luck.
- **RT48:** Discovered alternatives have meaningful costs and regional/industrial advantages; no universal superiority. Preserve reliable standard recipes. An alternative route may be valid for a prerequisite if it reliably provides the required component for that expedition.
- **RT49:** Already-known discoveries may supply useful secondary rewards (salvage, research data, appropriate corporate reward); consume/record each actual reward once. No repeated farming of a single claimed discovery or duplication by moving/reloading it.
- **RT50:** Eligible discovered knowledge may enter the corporate archive, subject to acquisition, local industrial prerequisites, environmental limitations and applicable command eligibility. Physical samples, unique environments and materials are not automatically transferred.

Points of interest, occurrence, rarity, reward values, capture rules, exact specimens and recipes remain unfinalized. Preserve finite planets, optional exploration, one biome/enemy family per planet under earlier design, and actual industrial recovery.

## 7. Specialization and advanced research (RT51–RT60)

### 7.1 Preserve existing command architecture
Universal technology remains available to every specialization, including essential defense, manufacturing, logistics, energy and environmental mitigation. Specializations grant optional earlier access/advantages and restricted deeper capabilities rather than blocking essential categories (RT51).

Existing working command/branch names from HUB-D05–D19:

| Primary command | Advanced branch A | Advanced branch B |
|---|---|---|
| Fortress Command | Bastion Engineering | Tactical Defense |
| Industrial Command | Mass Production | Logistics Optimization |
| Expedition Command | Reconnaissance Command | Frontier Operations |

RT52 integrates command branches in the same interconnected research tree, not separate laboratory types or automatically granted every technology. RT53 ties appropriate command research to Hub development, technology prerequisites and physical active modules. Unlock module blueprints before requiring those modules; advanced projects may require already installed compatible command infrastructure.

Hub Tier 1 is universal; Tier 2 primary command; Tier 3 one active advanced branch; Tier 4 exclusive physical branch enhancements and potential limited secondary capabilities. Preserve original physical attachment, variable-sized compatible modules, resource cost and reconstruction constraints (HUB-D05–D19). RT54 allows only selected secondary capabilities via Tier 4 infrastructure, dedicated research and a compatible physical auxiliary module, resources and space. No second complete primary branch or simultaneous universal access to all exclusives.

RT55 favors functional improvements, compatible equipment/infrastructure and appropriate efficiency advantages over pure stat inflation. Examples are reinforced defensive coordination, improved legitimate delivery scheduling, advanced manufacturing coordination, surveying and remote operations. No free ammunition, electricity, cargo or resource generation; preserve defense targeting policies, actual material and power constraints and separate defense spec. RT56 keeps baseline environmental mitigation universal with earlier/superior eligible Expedition advantages; no mandatory specialization.

### 7.2 Advanced and experimental research
RT57 uses logically relevant cross-category dependencies and capable infrastructure instead of completion of unrelated branches. Preserve existing EL15 B advanced energy progression: fission -> particle fusion -> nova, with singularity/black-hole energy reserved for possible exceptional missions or future content rather than standard mandatory unlock. Advanced metallurgy, electronics, material processing, logistics and chassis upgrades are other illustrative paths; exact trees remain unfinalized.

RT58 uses existing eligible universal labs, relevant research points, industrial prerequisites and physical specimens only when specifically appropriate. Exceptional/discovery technology must not block reliable essential technology acquisition. No mandatory separate specialized experimental laboratory.

RT59 gives advanced equipment meaningful capabilities alongside appropriate bills, complexity, power, logistics and operating tradeoffs; earlier equipment can remain valuable at smaller outposts or constrained locations. Preserve physical construction/installation and replacement rules rather than automatically upgrading every existing machine.

RT60 permits costly physical command reconfiguration per prior Hub design while retaining legitimately researched local knowledge and recorded unfinished progress. Restricted capabilities requiring a former active command become inactive until appropriate access/module requirements return; physically manufactured assets do not magically vanish. Universal functions remain available where independently eligible. An inactive branch cannot keep all exclusive functions operational as a loophole, and swapping specialization must not create free modules, knowledge duplicates or bypass restrictions. Permanent retention across expeditions is governed by archive eligibility below.

## 8. Corporate Blueprint Archive and campaign progression (RT61–RT70)

Separate (1) permanent recorded blueprint knowledge; (2) local research/activation and prerequisite eligibility; (3) physical equipment/facilities and supplies. A new landing never inherits the former physical factory. Preserve three planetary assignment choices showing approved environment/difficulty information, finite planetary expeditions, constrained loadouts, Hub-loss mission failure, and archived completed-world records.

| Rule | Confirmed contract |
|---|---|
| RT61 | Eligible standard, specialization and discovered knowledge may become permanent under defined retention requirements; not every transient discovery or incomplete project is guaranteed to qualify. |
| RT62 | Hybrid acquisition from successful expeditions, eligible completed research, discoveries, corporate rewards and selected corporate acquisitions. Do not require every legitimately earned blueprint to be purchased again. Exact criteria, selections and prices deferred. |
| RT63 | Archived knowledge reduces or eliminates repeat research. Local prerequisite knowledge, appropriate lab capability, industrial eligibility and specialization restrictions still apply; more complex knowledge may require abbreviated local qualification. Physical construction and operation remain separate. |
| RT64 | Limited priority starting technology selections, subject to local prerequisites; unselected archived knowledge remains permanently recorded and may be activated later through normal progression. Allocation limit and exact technology budget remain deferred. |
| RT65 | Permanent knowledge, priority technology selections and limited physical starting equipment/loadout are separately managed, constrained by corporate credits, cargo capacity and equipment eligibility where applicable (HUB-D31/D37). No unrestricted factory/equipment carryover. |
| RT66 | Reset local RP reserves, unfinished local research and physical research infrastructure between worlds. Qualified permanent knowledge persists; local activation reestablished. No transfer of the entire former research bank. |
| RT67 | Successful completion awards eligible knowledge, corporate rewards, discoveries/performance records and future opportunities. Completed worlds are historical records, not revisitable passive resource farms. Exact victory, extraction and export conditions remain deferred. |
| RT68 | On Hub-loss failure retain the pre-existing permanent archive and formally secured new archive rewards, but lose unarchived local research, unfinished projects, local RP and physical factory. Apply separately defined corporate consequences. Do not assume all local research immediately qualifies for permanent security. |
| RT69 | Meaningful corporate-credit consequences and optional deployment benefits, but a viable minimum fresh deployment/recovery path remains even when credits are exhausted. Corporate Credits are separate from local RP and physical industrial supplies. Exact penalties and values deferred. |
| RT70 | Corporate progress, archive knowledge, planet difficulty and assignment goals create diverse expedition opportunities, without requiring every technology to be completed before advancement. Avoid wave escalation merely because research completes; existing world/industrial threat logic governs. |

Archive acquisition, secure-reward events, budget/priority selection sizes, eligibility, use of credits, exact activation effort and victory/failure economy are still design/balance details. Already qualified permanent archive knowledge is not deleted by ordinary lab loss or local mission failure. Preserve existing knowledge after a normal player death while standing Hub reconstruction follows separate confirmed rules.

## 9. Research management, policies, recovery and persistence (RT71–RT80)

### 9.1 Information and control (RT71)
Provide a centralized Research tab within Infrastructure Management plus appropriate local controls and compact research bank/HUD information. Include technology trees with search/filter/sort, dependency highlighting and precise unavailable requirements, active progress, authorized queue, archive/discovery state, points by class, cap/target, reserve funding, lab operating status and communications status. Use grouped actionable issues rather than per-laboratory popups; preserve local/remote stale data and existing management design direction. Exact interface entry point, layout, icon art, accessibility implementation and sorting fields are deferred. 
**Note:** A saved physical factory-layout blueprint (defense/shared construction) is not the same as the corporate technology blueprint archive. Layouts remain eligible for placement only where researched local technology, footprint, bills and construction authority permit.

### 9.2 Default skip-and-resume queue — RT72 developer refinement
When the current project or the next item cannot progress because its requirements are not met (including incompatible facility, prerequisite, funding, appropriate power or available work), the scheduler considers the next eligible *already player-authorized* queued project. This is the default behavior, not a requirement for the player to enable a special skip setting. No selection of unrelated unauthorized technology and no prerequisite bypass.

- At most one active executing project. Skip/suspend the blocked item, preserve its recorded progress and show the blocking reason; examine other authorized entries in their queue order.
- If no authorized eligible item is available, research execution waits. Allowed RP reserve conversion may continue where independently eligible.
- A blocked project remains available to the player, who can reorder the queue or explicitly switch when the requirements are met. Resuming eligibility alone does not require interrupting an already executing project; player priorities and authorized scheduling determine next work.
- Respect valid local/remote authorization and single-project ownership during communications loss; do not start a second project because a remote state is stale. Exact queue presentation and scheduling/revalidation cadence remain implementation design topics.

**Illustrative:** Project A at 65% becomes blocked on an unavailable RP class. B, a queued eligible project, begins; A is visibly suspended. The player restores A's supplies and can move it to the top or explicitly switch back. A resumes at 65%; B retains its own progress.

### 9.3 Automatic production policies — RT73 developer clarification [confirmed]
Default laboratory operation automatically prioritizes the active project's needs and supports configurable reserve targets and optional stockpiling. It obeys relevant research-family RP caps, actual work capacity, physical material availability, stockpile protections, authorized logistics, electricity and current communications/regions. No routine individual package authorization and no unlimited free point generation.

A **bank cap** is the maximum ordinary stored RP for a class; a **reserve target** is a desired discretionary stockpile level below or at the cap. The target is not a second hard cap and does not prevent eligible RP expenditure. Active-project demand may justify producing above the discretionary target, subject to the hard cap and real resources. If production is unnecessary or physically impossible, do not consume input. Exact modes/options, defaults, target percentages and batching limits are not final.

| Potential control mode | Intended behavior |
|---|---|
| Active project only | Focus conversion on authorized current research requirements; no discretionary idle stockpile. |
| Balanced (recommended working default) | Prioritize active requirements, then replenish configured reserve targets using eligible surplus capacity/materials. |
| Stockpile (optional) | Pre-generate eligible RP toward configured reserve/cap while respecting all material and electrical protections. |

**Illustrative scenarios, not final quantities**
1. Electrical RP bank cap 100; discretionary target 60; stored 70. With no active electrical research need, discretionary conversion stops because the desired reserve is already met. The existing 70 remains available.
2. A selected project needs 90 Electrical RP over its execution. Current balance 70; the project can spend the stored points progressively. Lab(s) may automatically produce additional eligible electrical points, subject to their power, materials, cap, work allocation and operator policy. The 60-point discretionary target does not prohibit satisfying active demand.
3. The bank holds only 25 and no project is active. Balanced mode may use eligible surplus supplies to build reserve toward 60; it stops at the target or if constrained. Optional Stockpile mode may target closer to the allowed cap. Do not consume surplus items from a protected construction, recovery or ammunition stockpile without authorized policy.
4. A critical power or material shortage affects the factory. Research competes through the existing priority rules; protected allocations remain protected. The affected lab pauses if a requirement fails and resumes only when eligible. No automatic theft from committed construction or repairs.

The player can retain automatic defaults or adjust reserve targets/optional stockpile preferences. Detailed controls are to be reconciled with the broader Infrastructure Management design; no numerical targets or specific layout are finalized.

### 9.4 Switching, cancellation and resumed projects — RT74 developer refinement
Each project owns its own earned progress. Switching away, cancelling the active selection, or stopping due to a failure cannot reset legitimate progress. A never-started project begins at 0%; an already-started project resumes its own recorded progress, not the previous project's percentage. A previously cancelled/suspended project continues from its retained checkpoint whenever selected again and eligible. Removing an unstarted queued item incurs no research cost. Spent points remain accounted for by earned progress; no refund with retained progress. Release unconsumed commitments safely, and recover physical resources only via established custody rules. Do not duplicate package processing or project completion.

**Illustrative:** A is paused/cancelled at 65%; B starts at 0%, reaches 30%; the player selects A again; A resumes at 65% and B remains at 30%. No points are refunded simply for switching. The percentages are illustrations, not design constants.

### 9.5 Infrastructure failure and technology deadlock safeguards (RT75–RT76)
On power loss, material shortage, unavailable RP or damaged/destroyed facilities preserve completed knowledge and legitimately recorded progress. Only real eligible capacity may execute. Remaining compatible labs can contribute; damaged/disabled/disconnected services obey applicable physical and communications rules. Bank cap reductions below balance pause further generation without deleting recorded credits. Restore eligible service after power, material, capability and communications revalidation. Destroyed labs require explicit reconstruction approval; do not change physical destruction/recovery rules. Distinguish research recovery from standing-Hub commander reconstruction and complete Hub-loss expedition failure.

Validate technology dependency paths, including recipe/technology and laboratory-tier relationships, to prevent circular dependencies. Every essential capability requires a deterministic reliable path. The previous lab or Hub must be able to conduct the project unlocking the next laboratory. Avoid randomly required artifacts, mandatory unrelated specializations or requiring an item that the project itself first makes available. Preserve an ordinary founding/rebuilding path with finite inputs, local basic work and compatible existing infrastructure. Do not grant free stock, free buildings or unconditional research unlocks merely because the player encountered a blocker.

### 9.6 Balancing, difficulty and endgame (RT77–RT79)
Balance research through relevant package complexity, RP requirements, powered laboratory throughput, execution work, transport and physical industrial development. More eligible labs should meaningfully benefit throughput; neither long arbitrary waiting timers nor lab count alone should dominate. Examples of RP quantities, per-minute output, percentages, lab levels, time/funding estimates and tier/technology names are not approved final tuning.

Planetary conditions and industrial/security constraints may naturally affect research operations. Avoid hidden cost inflation solely by expedition number or arbitrary slowdowns; any optional explicit difficulty modifiers require later configuration/balance review. The essential recovery/progression graph remains viable. Preserve separately approved enemy, environmental, electrical and defense policies.

Initial research tree is finite and meaningful. Endless/repeatable research, uncapped stat stacking and prestige/economy changes are **deferred** for separate endgame design and testing. No repeatable efficiency research is an approved initial requirement.

### 9.7 Persistence and consistency (RT80)
Preserve authoritative recorded unlocks, project progress, player-authorized queue/ordering, Research Point balances and capacity/targets, physical package inventory/custody, committed allocations, current operation/eligibility, discovered and claimed reward identity, archived technology acquisition, specialization access and pending regional synchronization. Saving/loading or reconciling interrupted work must not duplicate physical material, research credits, project completion, rewards or archive acquisition. Recorded progress and actual valid consumption survive interruptions, and stale or duplicate completion events cannot grant a second result. An incomplete project is not an unlocked technology. Offline research progression, exact file formats/migrations, implementation protocol and corruption recovery remain deferred for engineering design and separate approval.

## 10. Design validation checklist — future implementation only

These are design examples and invariants for later approved engineering assignments, **not executed tests, acceptance evidence, runtime targets or a request to implement**.

| Scenario | Expected design outcome |
|---|---|
| First landing before lab | Hub receives eligible actual supplies by player or eligible drone; first lab remains reachable without circular requirements or Hub conveyor ports. |
| Research material accounting | One actual accepted package conversion produces its applicable points once; ordinary project expenditure consumes credits rather than the same package again. |
| Multiple RP families | Required classes cannot be replaced by unlimited cheapest research supplies without an expressly defined eligible route. |
| Target/cap | Discretionary conversion stops at target; active demand can justify eligible production above target but not beyond cap; no protected-stock theft. |
| Power/shortage | Affected work stops without false credits or progress; sufficient eligible surviving capacity can continue. |
| Lab replacement | Physical old lab dismantled and higher-level lab constructed through existing authorization and custody; unaffected research records retained. New separate construction also allowed. |
| Universal categories | An appropriately capable lab can perform eligible research across every category; higher tier requires appropriate capability, not a category building. |
| Multi-lab scaling | Real available lab capacity contributes; do not count a unit of capacity twice or create a second active project. |
| Blocked queue | When A cannot progress, select next eligible authorized B, retain A's progress, mark blocker and permit reordering. No eligible alternative -> wait. |
| Switching | A 65% -> B 0% (B 30%) -> A resumes 65%; B remains 30%; no spent point refund. |
| Communication partition | Eligible prior authorized bounded local work can continue; stale state marked, no second spend/project and no unapproved remote control; reconcile once. |
| Lab destroyed/overcap | Recorded RP/progress and technology retained; capacity and affected physical inventory follow destruction rules; stop generation overcap; reconstruct only on authorization. |
| Discovery | Optional recoverable records/specimens acquired once, delivered through proper custody/data route; no random prerequisite for essential progress. |
| Specialization swap | Recorded knowledge retained; inaccessible exclusive functions paused, physical objects retained, valid other capabilities preserved. |
| New world | Fresh factory, local research bank reset; eligible archive persists; local prerequisites/activation and constrained loadout enforced. |
| Success and failure | Qualifying successful-extraction or formally secured rewards retained; failure preserves prior permanent archive, loses unarchived local work and permits a viable recovery expedition. |
| Save/load | Stable materials, credits, progress, queue, archive/claim state and partition allocations; no duplicate consumption/credit/reward. |

## 11. Deferred design and balancing register

- Exact RT01–RT10 original option descriptions and one-to-one mapping not recovered; retain the C votes, verified foundations and explicit RT03 refinement.
- Exact research-node graph, category/family names/counts, material recipes, yields, RP caps, local allocation units, conversion/processing coefficients and costs, lab number/level names and footprints.
- Final reserve control modes, numeric targets, priority defaults and policies, blocked-queue presentation, details of communication partitions/reconciliation and processing-capacity allocation.
- Future parallel project slots, category-based parallel work, internal lab enhancement catalog, replacement salvage coefficients/timing and compatibility details. No separate category-specific labs.
- Discovery catalog, rarity, rewards, specimens, facility claim/recovery objectives, optional alternative recipes.
- Exact specialization rewards, exclusive-function compatibility matrix and physical module install bills; no engine changes or new warfare mechanics are authorized.
- Corporate archive qualifying/secure-reward events, priority selections/limits, local requalification effort, optional corporate acquisition costs, successful-extraction criteria, credit values/penalties and physical equipment eligibility.
- Detailed interface/HUD placement, accessible iconography, sorting/filtering/notifications, management control policies.
- Research pacing, difficulty variants, balancing experiments, optional repeatable/endgame research, offline progression, save format/migrations, implementation performance and verification.
- Independent engineering and acceptance work, opening progression, defense, cameras, controls, logistics, management and player interface decisions continue on their separate tracks.

## 12. Primary decision register (RT01–RT80)

Selections and refinements are recorded as the developer approved them. Descriptions are consolidated paraphrases, not claimed verbatim original options. A custom selection supersedes only the conflicting proposal. No extra primary votes are introduced by editorial refinements.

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

## 13. Provenance and review/publication boundary

The source for RT11–RT80 is the eight-round Research, Technology & Progression conversation with explicit developer approvals and refinements; the first-round C selections and the RT03 refinement are recorded verbatim in the developer's approved decision message. Exact original v0.1 option wording was unavailable earlier in this same research conversation and is not reconstructed as fact. Known foundational rules were reconciled against the saved Master v0.6 research section and the complete Master v0.7 defensive-plus-historical baseline.

The final developer clarification selected RT73 C (automatic defaults, active-project priority, configurable reserve targets/optional stockpiling, applicable protections) and authorized a **new Master v0.8 combined review revision** instead of overwriting the existing separate defensive Master v0.7. Both standalone research v1.0 and combined master v0.8 are private review candidates. Existing documents, all prior design decisions, accepted prototype values, historical acceptance records, engineering handoffs and tests remain intact. Master v0.8 preserves the complete prior Master v0.7 text as an inherited historical baseline; its read-first research consolidation supersedes only conflicting earlier research proposals.

No local Godot execution, implementation, repository modification, publication, stage, commit, push, PR, merge, or regression promotion has occurred. Separate publication approval is necessary; if later approved, verify actual branch, new target paths, existing documents and protected records before any write. Do not infer implementation permission from publication or approval of this design.
