# Industrial Warfare — Electrical Infrastructure and Power Systems Design v1.0

**Design owner:** Chris Giggleman  
**Date:** 26 December 2026  
**Revision:** Final design consolidation of electrical design v0.1–v0.6  
**Status:** EL01–EL57 confirmed; publication candidate awaiting separate developer approval. **Design-only. Not implementation authorization.**

## 1. Scope, authority and design principles

This standalone specification records the approved electrical architecture and historical refinements. It should be read with [Master Game Design v0.5](Industrial_Warfare_Game_Design_Master_v0.5.md) (companion publication candidate), [historical Master v0.4](Industrial_Warfare_Game_Design_Master_v0.4.md), Central Hub Design v1.3 (developer-maintained saved reference), [Drone Infrastructure and Automated Logistics v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md), [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md), and actual accepted engineering records.

- **CONFIRMED:** explicit developer decisions and later clarifications, as recorded in §13; preserved governing rules from companion specifications. These describe intended gameplay, not currently implemented functionality.
- **PROVISIONAL:** examples, candidate buildings/labels, UI mockups, numerical values, default ranks, suggested validation mechanisms and unlock sequences. They are not final balance or automatic implementation requirements.
- **DEFERRED:** exact recipes, algorithms, numerical balance, persistence, UI layout, detailed environmental/combat behaviors, and engineering scope.
- **SUPERSEDED:** earlier incompatible design options only to the precise extent of the later approved decision. Preserve dated source documents, prototype fixtures and acceptance records.

Industrial Warfare is an original factory automation and survival-defense game. Power should be easy to distribute and strategically important to protect. Generation, physical electricity delivery, resource logistics, research and defense matter, but daily operation should not require manual wiring, cable throughput management, routine wear maintenance, or repeated switching. Advanced optional controls should reward planning rather than compel micromanagement. All essential technologies remain available without one mandatory Hub specialization. Persistent knowledge does not confer free electricity, hardware, materials or bypass local activation and industrial prerequisites.

## 2. Foundational power model (EL01–EL07; EL24, EL28, EL52–EL53)

**Confirmed foundation:** limited consistent Central Hub generation; automatic compatible connections and coverage; independent networks when not connected; automatic priority allocation and restoration; no per-building wiring, transmission-capacity bottlenecks or routine distance-based electricity losses. Conveyors, Ammo Silos and distribution relays remain unpowered. Retain firing-only turret demand and zero idle turret demand as the existing design rule; any advanced technology-specific standby exception requires review, not a change inferred from EL52.

The recovered v0.1 decision meanings are paraphrases, not verified verbatim option text:

- **EL01:** compatible sources and loads share a budget within each connected grid by default. Researched isolation/control is optional, later specified as EL29.
- **EL02:** ordinary buildings must be fully covered by an eligible distribution node; exceptional large/advanced buildings may have defined connection points. Exact shape/footprint and exception rules await implementation review.
- **EL03:** continuous, standby, activity and event demand depend on function, refined by EL52. No blanket idle power burden on ordinary production.
- **EL04:** discrete operations require full grants; suitable continuous systems may use proportional allocation where separately defined. EL53 clarifies that production cycles pause rather than proportionally speed up or discard progress.
- **EL05:** restrict external distribution by default, preserve local essentials; optional controlled surplus sharing from the relevant protected supply. Interpret with Hub Default/Emergency coverage and reserve policies, not a ban on approved connected-grid sharing. Exact external eligibility, surplus release and interaction with switch policies need review.
- **EL06:** eligible equipment resumes automatically when power is restored; exceptional advanced processes may require startup conditions or player intervention.
- **EL07:** monitor present, peak and prospective/planned additional demand; refined by EL30 and EL54. Exact forecasting method and presentation are deferred.

A grid's connectivity, generation availability, requested demand, granted/served demand and actually consumed energy are different concepts. A covered building is not necessarily operating. Use actual grants and eligible loads. Power is a rate and stored energy is a quantity; future units and simulation timebase must be consistent. Allocation, storage and statistics must not invent or duplicate energy.

## 3. Generation and operational control (EL08–EL15, EL23, EL40–EL44)

### 3.1 Technology families and operating rules

**CONFIRMED:** hybrid progression of conventional fuel-powered and renewable generation, increasingly advanced fuel logistics; manual startup support and automated physical fuel delivery. Renewables may be usable across planets, with environmental suitability. All generation remains connected-grid specific. Neither central plants nor distributed generation is mandatory or universally superior.

| Working family | Gameplay role / boundary |
|---|---|
| Hub baseline | Limited continuous founding electricity; not sufficient for entire industrial expansion. |
| Early conventional | Accessible small-scale generation, independent startup and recovery. Fuel complexity increases later. Fuel/steam variants are working catalog directions. |
| Renewable | Solar, wind, geothermal candidates; distributed generation, no conventional fuel-delivery chain, variable suitability; advanced versions remain relevant. |
| Nuclear fission | First high-output advanced industrial generation; processed fuel and appropriate supporting logistics. |
| Particle fusion | Further advanced high-density energy, higher technology and startup requirements; distinct tradeoffs. |
| Nova | Speculative late-campaign stellar-energy reactor; massive industrial investment, construction and operating logistics. |
| Singularity / black-hole | **Excluded from the standard ladder by EL15 B.** Candidate for special missions or future content only; no approved unlock or operating mechanic. |

**EL12 A, EL23 C:** active fuel-burning generators produce fixed technology/condition-adjusted output and consume their normal operating fuel; no automatic demand throttling or demand-triggered startup/shutdown. Manual individual and group on/off control is allowed. Excess generation charges eligible batteries, subject to capacity/rate and reserve rules; otherwise surplus is unused, even when fuel continues to be consumed. Renewable output naturally varies from environment and condition, not demand. Safety shutdown under EL38 is a distinct exception to demand control. Fuel starvation and physical failures stop output as appropriate. No unlimited fuel, free byproducts or automatic physical deliveries.

**EL13 C:** generator damage reduces output in recognizable progressive steps; approximately 25% output increments were the developer's suggested model. For discussion only, health 76–100% yields 100% output; 51–75%, 75%; 26–50%, 50%; 1–25%, 25%; destroyed, zero. Exact breakpoints, thresholds, safety intervention ordering and interaction with efficiency upgrades are provisional. Recommended direction: damage lowers usable output rather than also increasing fuel rate; the exact fuel-damage balance is not separately finalized. Repairs recover output as thresholds are crossed. This rule applies to generators, not ordinary distribution radius (EL27).

## 4. Storage, power allocation, emergency reserve and recovery (EL16–EL23, EL53–EL55)

### 4.1 Energy storage and allocation

- **EL16/18:** progressive basic batteries, industrial banks and high-density energy storage are working tier roles; specialized high-discharge and long-duration variants are optional. Each type has finite storage capacity and maximum charge/discharge performance; different types trade capacity, delivery rate, cost and footprint. No instantaneous unlimited output.
- **EL17:** battery energy remains in its physical battery and is shared only within that battery's connected grid. Network splits/merges do not copy, redistribute instantaneously between isolated storage devices, refill or erase stored energy.
- Surplus charges eligible storage, capped by free capacity and charging rate; deficits draw from eligible stored energy, capped by stored energy and discharge rate. No simultaneous self-charging/discharging loop or generation from storage. Exact efficiency/loss, rate sharing and fill order are deferred. Distinguish generation-only deficit from actual unserved load after storage.
- **EL20:** automatic essential-first load shedding with sensible defaults and eligible configurable group/building priorities. Essential Hub survival/reconstruction protection under HUB-D24 cannot be overridden by discretionary production. Working priority order: survival/reconstruction, defense, charging/repair/emergency logistics, ordinary industry, voluntary/discretionary research. Existing authorized construction/crafting grants, safe interruption, custody and fairness constraints take precedence in current engineering slices; the future taxonomy, tie-breaking, hysteresis and override policy are not prescribed here.
- **EL21:** optional reserve setting protects selected battery energy for emergencies; critical-priority need can release protected reserve under approved policy. Example reserve fractions in v0.3 are illustrative; exact per-battery versus group configuration, release categories, default threshold and precedence are deferred. No protected reserve bypass for arbitrary production.
- **EL53:** production machines that cannot obtain their full required operating grant pause, preserve cycle progress and input ownership, produce no duplicate output and automatically resume when eligible. Full power is required for discrete timed work; suitable continuous services may use proportional allocation if separately designed (EL04). Respect already accepted craft/construction pause semantics rather than changing them under this design.

### 4.2 Central Hub and emergency modes

**EL19, HUB-D23/D24:** a modest integrated emergency battery is the eventual Hub design, upgradeable later for capacity, recharge and duration. Baseline generation is independent of that battery and remains limited and consistent; changing modes does not create generation. No new starter battery, free charge or energy grant is added to the accepted opening proof.

Default and smaller Emergency electric coverage serve different geographic needs. Emergency coverage concentrates on essential nearby defense, player and drone support. Hub operational states (normal, alert, emergency, recovery, last stand) are separate concepts and subject to automatic transitions with manual overrides (HUB-D23); state names, exact switching rules and thresholds are provisional. Essential reconstruction remains available with a standing Hub even during ordinary blackout/attack, without a default resource penalty; this protected ability is not unlimited usable grid electricity. Zero Hub integrity still ends the deployment.

**EL22, EL41, EL55:** blackout recovery combines limited Hub capability, accessible independent-start generators, player transport of fuel/materials, safe repair, recreation of lost infrastructure only after authorization, and staged restart of eligible advanced generators. Avoid circular requirements (every possible generator or its fuel chain needing unavailable external power). No automatic free emergency electricity/stock; legitimate destruction or resource unavailability still has consequences. Existing OE manual harvesting is grid- and battery-independent; attended Hub crafting requires a full low-power grant. Preserve the physical recovery route.

## 5. Distribution, resilience, switching and network identity (EL24–EL31, EL51)

### 5.1 Automatic topology

Ordinary buildings attach automatically to appropriate electrical coverage. Dedicated poles/substations extend connection reach; eligible advanced structures may optionally contribute limited secondary distribution. Higher-tier distribution improves reach, durability and monitoring, not transmission throughput. **EL27:** at any positive health, standard distribution nodes maintain full coverage; at destruction, they cease to provide connectivity. Reduced range on damage is explicitly **playtesting-only consideration**, not a baseline mechanic.

EL25 developer clarification: when a valid connection disappears, use remaining valid alternate paths first. If no path connects two portions, they become independent electrical networks. Each evaluates only its own connected generators, physically present batteries and loads; a local surplus can charge its own reserves but cannot power the other disconnected section. If either portion lacks sufficient local generation/discharge output, apply shortage/load shedding; if there is nothing usable, it blacks out. Multiple routes preserve connectivity without extra transmission-capacity accounting (EL26); provide resilience information to identify vulnerable single connections. This is connectivity topology, not direction-based downstream failure.

Reconnection automatically merges connected power budgets and updates the UI, allocation and battery policies without free energy or duplicate identities. Destroyed nodes require normally authorized physical reconstruction; a valid alternate/restored route automatically reconnects. Loss of communications alone is not a power failure.

### 5.2 Universal Switch Node (EL29A–C)

One optional switch building supports two explicit use cases, not mandatory wiring:

| Mode | ON | OFF |
|---|---|---|
| Assigned machine/group | Assigned eligible loads may request electricity normally | Assigned loads are disabled from grid power; ordinary coverage cannot bypass their explicit assignment. Unassigned machines retain normal automatic coverage. |
| Pole-to-pole connection | Controlled link participates in topology | Only that controlled link is disabled, overriding automatic reconnection of that same link. Other valid paths remain effective; a segment separates only if no alternate path connects it. |

Allow individual selection, explicit group selection, area-based selection of compatible loads, or specific pole-pair assignment. The optional area selection is a convenient assignment tool, not automatic capture of every future nearby machine. No effect on unassigned equipment or unrelated valid links. Local interaction available; later remote controls become available under adequate research/communications access. Menu availability is not remote control permission. Show consequences of planned isolation and affected networks/load groups where possible; do not introduce manual wiring for ordinary buildings. No routine operational electricity charge intended for poles/switches; exact compatibility, multiple-controller precedence, reassignment and physical destruction behavior need review. Safeguards against accidental bypass, contradictory assignments or remote commands with stale information require engineering validation. No auto-authorized reconstruction when a switch is destroyed.

### 5.3 Network identity and display

Use stable unambiguous internal identity distinct from display label. In a split, an established/custom name stays tied to its designated relevant section; existing named outposts keep their own identity when applicable. The Hub-containing part retains the primary Hub network designation. Otherwise assign a temporary name, e.g. Grid 1, Grid 2, using the **lowest unused positive integer**. When a temporary grid merges and ceases to exist as an independent grid, release its display number; reuse the lowest freed number for a later split. Never rely on temporary name for saved switch assignments, policy references or stale command targeting. Preserve custom names and identity/history across topology changes; exact primary-anchor rule for ambiguous non-Hub splits, label namespace, assignment persistence and merge precedence are deferred.

**Example (illustrative only):** Main Grid A produces 500, requests 350; outpost B produces 200, requests 450, and can discharge up to 50. While connected their shared generation is 700, demand 800; storage on either side may cover shortage. After the last link is severed, A has surplus 150; B is 250 short on generation and at least 200 short even at maximum battery discharge. A cannot export across the gap. B sheds eligible loads using its local priorities until power is restored. If rebuilt link restores connectivity, budgets merge without teleporting stored material or creating energy.

### 5.4 Outposts and enemy pressure

Outposts may remain connected to the main grid or run independently with local generation/storage. Connected outposts may maintain redundant paths, local backup and switch boundaries. A mobile drone hub's independent generation and station reach are limited by approved drone architecture; electricity connectivity is not communications reach or cargo transfer permission.

EL31 approves progressive in-game targeting: early enemies may cause incidental damage; fitting later enemy variants may prioritize appropriate exposed electrical infrastructure. This is a strategic game mechanic; exact enemy selection, knowledge, timing, balance, perception, and defensive counters belong to the separate enemy/defense design. Avoid omniscient enemy behavior and frustrating forced redundancy.

## 6. Environmental effects (EL10, EL32–EL35, EL44, EL49)

Use planetary baseline suitability with regional opportunities and temporary environmental variation. Renewables are not arbitrarily prohibited on every unfavorable planet. Most generators can be placed wherever normal placement rules permit; suitability and exceptional physical requirements are shown prior to construction. Do not equate a poor region with invalid placement unless a reviewed technology genuinely requires it.

- Solar: responds to daylight and darkness; advanced technology improves low-light performance, but complete darkness still requires storage or alternative power.
- Wind: planetary and regional conditions may increase or decrease output, with extreme weather potentially interrupting generation.
- Geothermal: regional heat suitability; continuous renewable role where viable.
- Everyday weather generally causes manageable variation. Major events can cause meaningful temporary disruption; available monitoring provides warnings. Specific environmental modifiers, time cycles, hazards and battery temperature effects are not final.
- Basic suitability and expected output available during planning; advanced monitoring/scanning/Hub upgrades add regional and forecast detail progressively. Avoid blind construction.
- Advanced renewable technology remains an independent progression with improved output/efficiency/density while retaining environmental and footprint tradeoffs and lower fuel logistics.

A conceptual planning relationship is rated generation × environment suitability × relevant weather/daylight factors × condition; exact factors, combinations, caps and warning horizon require review. This is not a mandatory equation or approved numerical curve. No planetary archetype list, weather calendar or efficiency matrix is final.

## 7. Advanced generator hazards, startup, repair and support (EL36–EL43)

These are fictional gameplay abstractions; not engineering models of real reactors.

- **EL36:** technology-dependent localized secondary hazards when destroyed (minor conventional, more consequential advanced risks; each actual hazard profile awaits design). Do not permit an unbounded chain reaction to erase an entire factory. Exact radius, probability, damage and containment behavior require review.
- **EL37/38:** self-contained baseline safety; optional reinforcement, containment, monitoring and other compatible upgrades. Manual shutdown plus automatic intervention in critical unsafe conditions; not demand throttling. A safe shutdown stops generation and may lead to shortage; restart requires restored eligibility. Startup, shutdown latching, warning thresholds and possible automatic restart policy require reviewed design.
- **EL39:** normal eligible repair architecture remains effective; advanced generators may require higher-tier manufactured repair materials. No mandatory unique maintenance crew for every tier or routine periodic wear. Standing damage is repaired via DR26; destroyed assets require explicit DR27 blueprint authorization, full bill, physical delivery and construction.
- **EL40/41:** progressive output with distinct cost, footprint, fuel and recovery tradeoffs. Early generators permit independent startup. Advanced generators require increasing startup energy and suitable input conditions; no advanced chain should eliminate all independent recovery paths. Startup demand draws real available energy; cannot create energy before valid start. Exact energy bill, rate, startup progress/cancellation and compatibility with load priorities are deferred.
- **EL42:** some advanced generators may produce technology-dependent recoverable or hazardous byproducts. Physical stock, output capacity, transport and processing rules must conserve materials. Specify shutdown/blocked-output rules before implementation; avoid every generator requiring another mandatory logistics chain.
- **EL43:** self-contained essential operating systems; optional modular support enhances safety, efficiency, startup or handling. Exact facility list, inputs, interactions, slot rules, effects and recipes remain deferred; no mandatory separate cooling/control network inferred.

## 8. Technology progression and construction (EL45–EL51)

Research branches for fuel/reactor generation, renewable generation, storage, distribution/control and safety may intersect at logical prerequisites. Broad technology tiers communicate capabilities without forcing completion of unrelated technologies. Working electrical tiers:

| Working tier | Capability examples, not a required final unlock list |
|---|---|
| 0 — Expedition | Initial Hub electricity and coverage |
| 1 — Basic | Small conventional and renewable generators, poles, batteries |
| 2 — Industrial | Improved generation, industrial storage, geothermal, switch nodes, improved coverage |
| 3 — Nuclear | Fission, refined fuel, appropriate safety, monitoring |
| 4 — Fusion | Particle fusion, high-density storage and advanced renewables/support |
| 5 — Stellar | Nova generation, exotic processing and late-campaign supporting technology |

These working electrical tiers are not Hub Tiers 1–4, nor a completed campaign/research graph. Preserve HUB-D32–36: foundational Hub research then physical laboratories with manufactured packages and electricity; permanent Blueprint Archive reduces/removes repeat research where appropriate; activation, local industrial prerequisites, specialization restrictions and physical build requirements still apply. Essential pathways must be reliably obtainable. Research packages/RP interface and final unlock order are separate research-track decisions.

Ordinary electrical construction uses existing Direct Build/Blueprint permission, validated placement, physical full bill, construction authorization, timed work, appropriate granted power, and eligible drones with per-building worker limits. Advanced construction progressively requires more sophisticated materials, time, footprint and logistics. No exception to existing authorized construction routes (including Press Blueprint-only), custody, physical return, or conservation. No separate electrical construction authority. Group authorizations authorize work, not free stock or simultaneous paid construction.

Compatible in-place improvements (e.g. containment, efficiency, durability) may upgrade existing technology. Fundamentally different generator types require physical construction/replacement, not free transformation. Preserve earlier generators' situational value for outposts, distributed generation and independent startup. Final build costs, refund rules, module compatibility, upgrade installation effects and tier unlocks await design/balance.

## 9. Consumption, reserve planning and difficulty (EL52–EL57)

| Function | Governing direction |
|---|---|
| Extractor, Smelter, Press/production | Operating-only demand; zero idle/unready demand, full grant for discrete progress; pause and resume. Preserve accepted P5A prototype behavior. |
| Conveyors, Ammo Silos, distribution relays | Unpowered existing rule. |
| Turrets | Firing-only, zero idle existing rule. Distinct future advanced standby mechanics would require specific review. |
| Eligible continuous services | Function-dependent continuous, standby or event demand, if appropriately defined (e.g. communications). |
| Drone/player recharge | Finite real energy draw inside eligible powered coverage; DR09 A passive recharge, DR14 priority; no compulsory routine charging dock. |
| Research / Hub | Actual functional requirements, protected essential recovery, no new opening demand or automatic free output. |
| Batteries | Charge from real surplus, discharge eligible energy; not ordinary consumption-producing machines. |
| Construction / attended craft | Preserve accepted full grant and protected operation rules; no override by new features without separate approved scope. |

Reserve percentages and generation margin are voluntary planning choices; diagnostics should show shortage, stored energy, discharge rate, estimated runtime, vulnerable topology, current/peak/planned demand and distinct grids. A large global surplus may coexist with an isolated outage. Duration estimates are conditional on load, reserves, discharge and current supply, not promises.

Difficulty changes environmental/resource/hazard/enemy severity and margins, not fundamental electricity rules; no difficulty-specific mandatory wiring or maintenance. Balance exact output, consumption, energy capacities, rates, coverage, construction bills, startup requirements, weather, enemy pressure, prioritization and hazard severity through separately authorized controlled playtesting. All example quantities in v0.1–v0.6 are provisional unless already explicitly approved as bounded engineering trial values.

## 10. Local HUD and Infrastructure Management interface (EL07, EL30A–D, EL54)

**Confirmed developer refinement:** the gameplay HUD shows **only the electrical network associated with the player's current location**; update when entering another grid or leaving coverage. No pinned secondary network and no permanent simultaneous multi-grid statistics. Outside coverage, a simple No Local Grid indication is a proposed presentation. Resolve overlap deterministically with a legible selection rule; exact overlap tie-breaking and HUD layout remain in the dedicated interface track.

The player can open a centralized expandable **Infrastructure Management** menu from anywhere. Its **Power** tab lists available electrical networks in one place, including per-network generation, demand, storage and health, plus optional details/diagnostics. Compare networks without implying that disconnected electricity or resources are pooled. Live remote information/control requires the appropriate communications capability; disconnected outpost data should be explicitly marked stale. Remote commands and drafts follow HUB-D30/D35 and DR44/45 rules (validation and confirmation on reconnect, not replaying blindly or auto-executing). Local operation continues under valid policies. Opening the menu never grants remote switch access or physical inventory transfer.

Working future tabs: Overview, Power, Supplies, Production, Logistics, Research, Defense, Outposts and other relevant systems. The expandable tab architecture and Power view are confirmed; exact additional tabs, content, interaction, notification strategy, shortcuts, layout, priority controls and research-tree visualization remain to be designed. Supplies totals do not mean locally available stock. Research is not unlocked by displaying a tree.

**Separate future design track:** Infrastructure Management & Player Interface Design v0.1; covers HUD, centralized menu, tab architecture, status/notifications, detailed diagnostics, construction controls, inventory, research trees, logistics, outpost/defense views and accessibility. Keep this separate from electrical and Codex engineering scope. No UI implementation is authorized.

## 11. Cross-system integration review and engineering boundary

Read-only source comparison on the development branch at observed remote commit `a1511010a3acce97d8ff0a7ffb58d86d7759723e`; historical drone/master publication `28329e1f23656cadc25d7467ec3a6a7ee9794f15`. Canonical repository: ChrisGiggleman/industrial-warfare; target for any later documentation-only publication: `feature/u1b-universal-timed-construction`.

| Source | Integration result |
|---|---|
| Master v0.4 (blob d4fc7e49695a7874fb565edc395198ed7439c625) | Compatible foundation, with expanded EL register and new details. Update prior “no added baseline battery” interpretation only for later Hub design; no battery is added to accepted starter scope. Historical P5A readiness is not current acceptance status. |
| Central Hub v1.3 (developer-maintained saved Markdown, not found at expected repository path) | Preserve limited consistent generation, smaller Emergency coverage, protected essentials, default standing-Hub reconstruction even during outage, zero-HP mission failure, automatic states vs electrical modes, and specialization limits. Add eventual modest upgradeable emergency reserve without increasing baseline generation or granting immunity. |
| Drone v0.8 (blob cf451253c05074ca33a6d6e5944807b442e304b7) | Preserve DR08 hybrid eligibility, DR09 A passive recharge, DR13 safe outage recovery, DR14 adaptive charge priority, actual physical ownership, DR23–30 authorization/repair rules, DR44–45 offline autonomy. Any charging-station example from electrical v0.6 is not a return to mandatory docks. Advanced drone energy, actual demand and optional accelerated charging remain gated. |
| Opening Economy v0.2 (blob 11030eb8ada453161e284da9446ceb0da58efe90) | Preserve OE-D01–D10, physical manual harvest/deposit/craft, finite no-refill starter supplies, independent recovery and P2C conditionality. Exact trial output 12 and radius 4.5, construction/crafting and starter stock remain scope-specific. No new power equipment at landing is mandated. |
| P5A acceptance (blob 632de799fa2b8c479c7b95209ae1c7765dd0488d) | Formal published acceptance: runtime 58f6e951cb6b7e6921b89c85f1ea55612f66fa22, tree 4008c953e28b3d1e9fdfcd146ad89795e3dddf05; 146 distinct suites / 1691 expected sections (137/1651 + 9/40). 40/40 successor and 258/258 focused sections; ten normal and three controlled F5 passes; combat interruptions/other limitations remain recorded. Preserve operational 2-unit demand for each ready Extractor/Smelter/Press, zero idle, full grant/fair rotation, protected construction/craft, no new source or drone loads. |
| P5A.1 verification (blob ed08fcaf4e144119d67d8f4ba7b738ce7ca3042e) | Remote record remains provisional at observed commit; runtime d12c05607214bc762006c48cf77a30c927b65bf5; developer later reported requested F5 tasks performed successfully in conversation. Formal publication/acceptance and any inventory addition remain separate engineering decisions. Candidate supports multiple waiting/authorized blueprints and sequential jobs with one active authority; not concurrent paid work. Controlled test radius 12 is not normal radius 4.5 or final balance. Do not advance P5B from this design consolidation. |

No current local checkout or external CODEX_HANDOFF.md was accessible in this task; remote repository reading is not local verification. No Godot execution, build, tests, implementation, acceptance, repository file, branch, PR, merge, manifest, configuration or engineering handoff changes. Keep all historical design versions and prior accepted evidence. Any implementation must establish independently authorized scope, actual current checkout, base, code/contracts, tests, validation and rollback as required by AGENTS.md.

## 12. Deferred design and future validation

These are proposed validation topics, not test executions or authorization.

| Area | Outstanding detail / later design validation |
|---|---|
| Networks | Define valid coverage/exception attachment and overlap rules, graph split/merge, alternate paths, stable anchor/identity policy; verify local supply only, no phantom power or duplicate storage. |
| Switches | Verify assigned OFF loads cannot bypass; unassigned loads unaffected; controlled pole link OFF suppresses same link; alternate routes still work. Decide multiple assignments, removal/rebuild, remote command and persistence semantics. |
| Energy | Check dimensional accounting, no storage duplication, rate/capacity clamps, reserve release eligibility, priority/fairness and no oscillating grants; exact charge efficiency, startup and demand formulas. |
| Recovery | Prove no avoidable circular startup requirement; preserve manual supply, full paid materials, standing Hub reconstruction, safe drone/cargo recovery and no free energy. |
| Damage | Test generator output threshold behavior, full node radius until destruction, restoration, bounded fictional hazards and safety intervention; trial range reduction only if approved for testing. |
| Planetary effects | Decide archetypes, regional sampling, daily cycles, weather variation, forecasting, optional storage effects and severity; test multiple viable strategies. |
| Technology | Recipe/fuel/byproduct catalog, production chains and capacity, optional modular support, prerequisites, exact costs/time/footprints, research/RP packages, upgrade/replacement and salvage. |
| UI and persistence | Local-only HUD, all available networks in menu, stale data, appropriate remote control, temporary positive number reuse, stable IDs and eligible saved settings. Final menu layout and data freshness semantics in separate track. |
| Combat | Test resilience, redundant paths, meaningful threats and no excessive micromanagement. Enemy/defense track specifies behavior. |
| Balance | Controlled scenarios compare opening, midgame, advanced and isolated outpost viability; verify conservation, production pause/resume and actual progress. No final numerical constants approved by this design. |

Recommended next independent design track: Resource Processing & Industrial Production, then Research & Technology Progression, Planetary Environments & Exploration, Enemy/Defensive Infrastructure, Infrastructure Management & Player Interface, and Campaign/Corporate Progression. Design ordering is a recommendation, not engineering authorization.

## 13. Complete approved electrical decision register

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

## 14. Historical consolidation and publication boundary

| Phase | Final status / changes carried forward |
|---|---|
| v0.1 | EL01–EL07 C; recovered earlier meanings retained, exact verbatim options unavailable. |
| v0.2 | EL08–EL15 confirmed; EL12 A and EL15 B retained. v0.2 final selection excludes standard singularity. |
| v0.3 | EL16–EL23 all C; storage, sharing, reserves, startup recovery and fixed generator control. |
| v0.4 | EL24–EL31 confirmed with custom split semantics, no baseline range degradation, switches, local-only HUD (earlier pinned idea superseded), shared tabbed management and communication restrictions, reusable name numbering. |
| v0.5 | EL32–EL44 all C; environment, hazards, safety, repair, generator differentiation, startup, byproducts, optional support and renewables. |
| v0.6 | EL45–EL57 all C; tiers, research, construction, consumption, recovery, difficulty and playtesting. |
| v1.0 | Consolidated specification; all choices confirmed, exact numerical and implementation details deferred. Unpublished review candidate. |

Superseded ideas include mandatory local battery coverage separate from valid connected grids, demand-driven fuel-saving throttles, standard singularity progression, required manual wiring and cable capacity, distribution range loss as a baseline, pinned/secondary electrical HUD, mandatory specialized charging docks, all-or-nothing downstream shutdown despite alternate paths, and replacing every older generator with the highest tier. The specific supersessions follow only the approved choices; preserve historic proposals for reference rather than implementing them.

Proposed publication consists of exactly two new versioned Markdown files in docs/: this specification and companion Master v0.5. No overwrite of v0.4/older or other docs; no modifications to runtime, tests, manifests, acceptance, separate engineering handoff, settings, protected branches, PR or merge. Reverify branch head and target-path absence before any separately authorized publish. If branch or scope differs, stop and review. Publication requires explicit developer approval.

**End of design-only specification.**
