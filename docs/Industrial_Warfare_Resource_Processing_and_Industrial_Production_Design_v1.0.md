# Industrial Warfare — Resource Processing & Industrial Production Design v1.0

**Design owner:** Chris Giggleman  
**Date:** 27 December 2026  
**Revision:** Consolidation of design v0.1–v0.7  
**Status:** RP01–RP82 approved; developer refinements incorporated. Publication candidate for review, **design-only; NOT implementation authorization.**

## 1. Authority, scope and status

Industrial Warfare is an original 3D factory automation and survival-defense game. Industrial development is the principal activity; exploration, planetary adaptation and automated defense support it. This specification governs the intended resource extraction, manufacturing, industrial logistics, optimization, adaptation and operational management design.

Read alongside [Master Game Design v0.6](Industrial_Warfare_Game_Design_Master_v0.6.md), its historical [v0.5](Industrial_Warfare_Game_Design_Master_v0.5.md), [Electrical Infrastructure and Power Systems v1.0](Industrial_Warfare_Electrical_Infrastructure_and_Power_Systems_Design_v1.0.md), [Drone Infrastructure and Automated Logistics v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md), Central Hub Design v1.3 (developer-maintained reference), [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md), AGENTS.md and actual accepted engineering records.

- **CONFIRMED:** developer-approved architectural choice or established governing requirement. Intended gameplay, not proof of implementation.
- **APPROVED PROTOTYPE:** narrowly accepted engineering/Opening Economy fixtures; not final balance.
- **PROPOSED:** illustrative facility, recipe, numerical/statistical balance, UI artwork, algorithm or unconfirmed clarification. Do not implement on the strength of this specification.
- **UNRESOLVED / DEFERRED:** requires reviewed design, balance or engineering work; not a blocker for unrelated accepted scope.
- **SUPERSEDED:** earlier direction replaced only to the stated extent by a newer explicit choice.

Decision IDs RP01–RP82 refer to resource processing (not the Research Points abbreviation RP). HUB-D, OE-D, DR and EL selections remain separate. RP47A, RP50A and RP80A below are editorial identifiers for the developer's explicit refinements, not additional primary decisions. RP48 A and RP67 A intentionally differ from the recommended C selections. Preserve every previous design version and accepted engineering record. Publication requires separate approval; no implementation, runtime change, tests, PR or merge is authorized.

## 2. Design pillars and progression

- Begin from a viable, finite initial grant and slow attended harvesting/crafting; automate extraction and manufacturing for sustainable reinvestment.
- Move from extraction → primary processing → components → assemblies → infrastructure, defenses, drones, power, research packages and equipment. Enable alternate paths without compulsory random discoveries or unnecessary intermediate item variants.
- Physical items/fluids, actual routes, eligible suppliers and custody; no teleportation or remote inventory credit. Keep warehouse material ownership, reservations, delivery, returns and capacity distinct.
- Reward both horizontally expanded production and vertical technological advancement. Old machines remain useful for cost, footprint, reliable recipes or compatibility.
- Universal foundations remain viable on supported starting planets. Regional geology/environment creates choices, not arbitrary progression lockouts.
- Reduce micromanagement with independent configurable policies and scalable monitoring. Players retain explicit authorization and control, and automation never removes physical prerequisites.
- Safe pause, recovery and repair are preferred to gratuitous destruction, mandatory wear or universal industrial housekeeping. Defense is primarily automated.
- No numerical examples, facility names, recipe sketches, throughput/efficiency curves, module counts or hazard thresholds in v0.1–v0.7 are final balance. Current accepted prototype numbers remain intact independently.

## 3. Resource classification, extraction and planetary foundations (v0.1)

| ID | Choice | Confirmed direction |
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

Foundational iron, copper, stone and coal are intended to support effectively inexhaustible common deposits; unlimited total deposit supply does not mean unlimited mining output or machine placements. Geology may vary concentration, geometry, depth, reach and extraction capacity. Other resources can regenerate, deplete or have rate limits. Exact resource families/deposit classification and yields remain open. Do not convert the historical finite ore prototype fixture into an infinite one merely because this is the long-term design.

Planetary specialization creates resource and environmental advantages without blocking a viable start. Essential progression must retain reliable acquisition paths. Hand harvesting remains slow and selectively available; specialized resource extraction can require suitable machinery/technology. Preserve the Opening Economy physical reachable ore, explicit nearby Hub deposits and manual rebuilding route, including its existing accepted starter grant and cargo proof. Auto extraction is the sustainable source; no free replenishment. Surveying should increasingly reveal deposit characteristics useful for industrial planning. Exact discovery range, survey tools, progression tiers and geology formulas are deferred.

## 4. Basic processing and manufacturing (v0.2)

| ID | Choice | Confirmed direction |
|---|---|---|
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

### 4.1 Processing chains and facility families

Basic ore may be directly smelted. Progressively unlocked preparation can improve yield/efficiency, recover additional substances or make difficult resources usable. Do not make complex processing a mandatory first step. Illustrative sequences: iron ore → ingot → plate/rod/gear; copper ore → ingot → wire/conductive plate; stone → aggregate/foundational materials; coal/carbon feedstock → compatible fuel/metallurgical material. Advanced concentrates, steel/alloys, electronics, composites and specialized components expand these chains. These examples are not final recipe bills or scientific manufacturing instructions.

Candidate facility concepts include compatible smelters/furnaces, alloy furnaces, presses, machining centers, wire processors, assemblers and specialized ammunition facilities. Select compatible recipes, retain meaningful machine-family distinctions, progressively introduce multi-material assembly. Older machines remain relevant; not every component needs a unique building. Exact naming, unlock graph, number of intermediate products and recipe compatibility remain deferred.

### 4.2 Recipe and physical port contract

Machine ports are physical and recipe-aware. Preserve established placement interaction directions, sensible defaults, orientation, rotation, mirror/copy where valid, and compatibility validation. Input and output are explicit; multi-input machines receive distinct compatible materials. Conveyors transport one assigned material on a line; no hidden multiplexing. Drone delivery is limited to eligible interfaces (DR05 B, DR22 C). Small recipe-dependent buffers allow temporary flow mismatches, not unlimited storage; bulk stock belongs in warehouses.

Players select ordinary recipes. Changing a recipe cannot transform incompatible inventory, lose stored material or give free products. Complete or safely resolve an active cycle, preserve claims/custody, allow incompatible materials to be physically removed and show blockers. The detailed cycle-drain/return implementation is deferred. Full required output buffers pause production safely. Zero operational idle demand applies to ordinary discrete production, including blocked or starved work; use full electrical grants while operating, preserve progress on shortage, honor protected construction/craft and fair allocation. Suitable continuous technology has separately defined compatible electrical behavior (EL04). Conveyors remain unpowered; no change to Silo passive distribution or firing-only turret consumption.

### 4.3 Construction and Hub separation

Increasingly advanced construction bills use physical manufactured components, not arbitrary mandatory unique prefabricated kits for every structure. Specific large facilities may use modules or kits if later designed. The Hub is the fixed command/start/recovery building with selected foundational attended crafting and support recipes; it is not a bulk industrial fabricator. RP48 A below rules out Hub conveyor integration, including as an upgrade. No inventory crafting. Dedicated production facilities are the long-term manufacturing path. Preserve OE and P2B attended crafting rules and actual engineering acceptance.

## 5. Advanced materials, refining, chemical processing (v0.3)

| ID | Choice | Confirmed direction |
|---|---|---|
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

Candidate families: foundational/advanced metals and alloys; composites/ceramics; semiconductors and electronics; polymers/feedstocks/lubricants/coolants; environmental/thermal/radiation-resistant materials; optional exotic resources and technologies. This is a purpose taxonomy, not the final item catalog. Candidate plants include alloy furnaces, refineries, gas processing, chemical plants, polymer and specialized materials facilities. Technology-specific refining processes and byproducts may feed other industry; exact products and balance remain open.

### 5.1 Solid, liquid and gas interfaces

Solids use single-material conveyors for continuous bulk production. Liquids and gases use compatible dedicated pipe networks. Pipelines use accessible automatic compatible connections, meaningful flow capacity, junctions, segmentation, isolation and relevant specialized pumps/compressors; one compatible substance per connected segment. No arbitrary unlimited flow or detailed mandatory pressure/temperature/friction simulation. Precise pump energy/flow, pipe elevation/crossing, capacity, routing, blocked or contaminated network behavior require later review. Physical containers for selected substances can be loaded/unloaded via eligible equipment and transported by drones, conveyors or future rail where compatible. Container filling, unloading, reuse and custody conserve resources. Tank and gas storage families accommodate compatible assignments and appropriate special handling; stock targets, reserves and transfer priority follow approved logistics policies.

### 5.2 Multi-output recipes and alternatives

Multiple outputs are committed to valid physical destinations. A required blocked output pauses the process, unless a defined authorized alternate route/process is available. No silent deletion. Useful byproducts can be reused; defined disposal or conversion is physical. Alternative recipes are selected unlocks, not an uncontrolled recipe explosion, offering tradeoffs in throughput, input/yield, power, byproducts, locally available materials, footprint and equipment. Essential paths remain reliable and non-random. No single universally optimal route is assumed.

### 5.3 Safety and recycling

RP30 retains technology-dependent operational safeguards for selected advanced facilities (e.g. heat management, containment, pressure system integrity, reactor safety, damaged equipment leakage and local equipment effects where reviewed). No ordinary random catastrophe solely from healthy routine operation, no mandatory periodic maintenance, clear warnings and recoverable protective measures. RP67 A removes mandatory industrial pollution management and routine industrial pollution exposure for the player; do not add ambient contamination meters or required cleanup. Distinguish equipment-specific safety, authored natural hazards and EL reactor safety from ordinary pollution. Potential pollution as an abstract enemy attraction/wave factor is unapproved pending enemy design. No inferred direct player pollution hazard. Existing natural environment/chassis decisions remain unless separately superseded; exceptional safety details need review.

Recycling is selective, never a universal full reversal of manufacturing. Physical dismantling, authorized construction cancellation/refunds, salvage and recycling are distinct. Recovery yields should be technology-dependent, with conservation and clearly defined residual treatment. Do not duplicate refunds or invent recovered resources. Rates, eligible inputs and recovery rules remain deferred.

## 6. Industrial optimization and upgrades (v0.4)

| ID | Choice | Confirmed direction |
|---|---|---|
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

Horizontal expansion, machine-generation changes, module-based optimization and better factory layout all remain viable. Example module categories: throughput, energy/material efficiency, buffer capacity, defensive protection, adaptation and specialized processing. Module compatibility, exact slots, stacking/effect curves, costs and installation duration are not approved statistics. Small installation can be player or eligible drone-assisted; major changes follow authorized physical construction. Pause affected operations as needed, retain input/output claims and physically recover removed modules where eligible. Do not infer instant upgrades or automatic replacement/build authorization.

Economy/standard/overdrive are illustrative compatible operating modes; selected demand is a real demand and ordinary machines require their full grant before production. Respect zero operational idle demand and all EL protections. No automatic generator load-following (EL12 A). Central support systems (illustrative cooling, lubrication, control, protection) require explicit service connection/coverage, eligible capacity and appropriate material/power; no adjacency-only arbitrary bonus, free material or unlimited effect stacking. Integrity effects need not apply uniformly to every machine; no approved numeric damage tiers or percentages. Standing repair may be automatic according to approved DR policies; destroyed reconstruction remains explicitly authorized.

Monitoring tracks theoretical vs actual production, utilization, input starvation, output blocking, outages and bottlenecks subject to appropriate data access. Use player-selected recipes as default; optional advanced stock-target production, discrete requested orders and priority selection remain constrained by physical custody. Copying configuration never duplicates upgrades, stock or installed infrastructure.

## 7. Facilities, storage and production logistics (v0.5)

| ID | Choice | Confirmed direction |
|---|---|---|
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

### 7.1 Warehouse capacity, ports and custody (RP47A)

**Developer refinement:** a storage building can hold as many distinct items as available input ports. Since an individual conveyor carries one item type, larger/more advanced warehouses can increase both total capacity and number of distinct material types by adding compatible input ports. This is a material diversity cap, not a requirement to occupy all ports or store equal amounts. Shared slot/stack capacity, optional allocations, filtering and protected reserves remain. Ordinary warehouse families, specialized bulk storage, separate compatible liquid/gas storage and independent Ammo Silo rules remain distinct; no mandatory warehouse taxonomy.

Advanced warehouses can support ground/elevated conveyor access and optional drone loading/stationing where compatible. Preserve conveyor layers −1, 0, +1, +2; ordinary factory/warehouse footprints remain on terrain. Actual port counts, physical arrangement, output-port rules, count/assignment effects of disconnected/damaged ports, access from player/drone interfaces, and safe handling of existing stock when capacity/port availability changes need detail. Do not bypass the stated material-type limit through a new ingress mode; recommended common validation for player/drone deliveries is a proposed implementation detail. Existing stored stock cannot silently disappear on port changes. Definition of an available port and recovery of over-limit retained stock need reviewed design.

### 7.2 Central Hub (RP48 A)

The developer explicitly rejected Hub conveyor connections to protect space for its existing reserved module/upgrade geometry and keep the building focused on command/start and progression. No direct belt input or output through any future Hub upgrade. This resolves the historical open question; earlier optional Hub conveyor concepts are superseded. Do not interpret this as removing integrated foundational attended crafting, existing physical deposits, authorized logistics/construction transfers, emergency/start support, Hub defense, finite stock, or advanced Hub modules already confirmed. General industry, warehouses, and production connections remain outside the Hub. No automatic manufacturing credit to Hub inventory.

### 7.3 Eligible construction suppliers (RP49)

Long-term construction can draw from eligible Hub and local warehouse stock according to DR15–22, prefer suitable reachable suppliers and preserve full-bill reservation before commitment, physical custody and delivery, protected reserves, and valid return/recovery capacity. Do not oversubscribe already claimed stock or silently take emergency/production reserves; deliberate authorized override may be designed. Exact local-versus-cross-region supplier selection, return-space policy, eligible warehouse withdrawal rights, ordering and fairness require detailed review. Preserve current accepted Hub-only material authority and paid sequential construction where engineering has not separately changed it. No automatic future supply expansion in a prototype due to this specification.

### 7.4 Conveyor and splitter contract (RP50, RP50A)

Single lane, one material per line, established assignment by first item; compatible direct ports, mergers and elevation validation. All ordinary conveyor tiers unpowered. Upgrade or replace safely preserving stock and physical route validity; capacity, speed, durability/environment adaptations, compatibility and costs remain open.

**Default splitter:** equal 1:1:1 allocation (for three available outputs), no configuration. **Smart splitter:** selectable output priorities; more advanced tech unlocks percentage-based and quantity-based distribution controls. Developer clarification: when one line backs up, the remaining two increase their allocation until space becomes available again. Restore the original configured distribution when the blocked output can accept material. Preserve stock/backpressure if all are blocked; no deletion. Equal redistribution across available exits for default and proportional normalization of remaining positive weights for a smart percentage configuration are recommended interpretations, not an approved per-item algorithm. Example only: configured 50/30/20 with the 50% output blocked can temporarily yield 60/40 to the other two; restore 50/30/20 after availability. Integer rounding, fairness/sequence, zero/disabled-output semantics, priority/overflow interaction, fixed-quantity window and restart behavior remain review items. Mergers and compatible filters retain single-material validation; no mixed-material belt behavior is introduced.

### 7.5 Regional transportation and factory districts

Conveyors are continuous solid freight; pipelines compatible continuous fluids/gases; drones flexible eligible delivery under DR rules; railway future high-volume long-distance freight; player/ground vehicles manual, expedition and emergency roles. Preserve no aircraft/army expansion. Freight terminals use compatible physical loading/unloading/buffers and shipment requests, integrating regional warehouses. Bulk solids may move loose, components group into cargo; specialized feedstocks may require physical reusable containers. No invented container duplication or loss. Choose compatible transport by reach/capacity, not unrestricted teleport; detailed train/terminal/vehicle operations and exact pipeline elevations/crossings remain future review.

Districts are player-defined management groups for names/map labels, monitoring, stock targets, group settings and priority requests; they do not establish actual power connectivity, drone operating reach, communications or transportation routes. Overflow policies may route excess to eligible capacity, reuse, recycling or defined disposal. When no valid destination exists, pause safely. Do not automatically discard products or bypass reserves. Maintain existing material claims and physical recovery.

## 8. Environmental adaptation and planetary industry (v0.6)

| ID | Choice | Confirmed direction |
|---|---|---|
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

Examples of planet/region characteristics (not a finalized roster of starting worlds or biomes): volcanic, frozen, arid, thin/dense/corrosive atmospheres and localized hazards. Existing planet structure retains three starting assignment choices displaying environment/difficulty, one biome and enemy family with variants per planet, finite maps. Regional variation does not require multiple biomes or enemy families on one planet. Relevant facilities may experience reduced output, higher support demand or temporary interruption; favorable locations can provide benefits (e.g., cooling-intensive processes in cold conditions, thermal advantages in hot regions, local feedstocks). No identical penalty across all systems. Terrain preparation, foundations, bridges or specialized routes may help; normal valid ground construction remains accessible. Paths can mitigate applicable movement penalties; ordinary concrete paths may be built over.

Weather can affect appropriate equipment/resources, renewable power and transport without routine mandatory repair. Forecasting supports planning, not compulsory trial-and-error factory loss. Universal environmental mitigation remains available regardless of Hub specialization; Expedition can get earlier/superior adaptations (HUB-D20 C, relevant DR/EL). Central services need real capacity, reach, service connection/coverage and required power/materials. No universal protection aura. Illustrative temperature numbers, weather rates, adaptation modules, environmental penalties and regional catalog are not approved balance.

**RP67 A developer departure from recommendation C:** ordinary industrial pollution is not a simulation the player must manage. No routine player pollution exposure, cleanup, contamination meters or mandatory housekeeping. The developer expressed interest in pollution as a possible enemy attraction or wave factor; not a confirmed mechanic, parameter or wave trigger. Defer to Enemy Families/Waves design. RP30's relevant equipment-specific operational safeguards and earlier natural planetary hazards remain distinct, not an invitation to impose pollution exposure; personal environmental/chassis rules from Hub v1.3 remain unless explicitly reconsidered. Exceptional safety effects and any tension with technology-specific electrical hazard rules need explicit review, not inference.

Ensure viable starting industry on supported assignments and nonrandom access to essential adaptations. Higher challenge may affect recoverable choices but cannot silently alter established resource conservation, starting/crafting, reconstruction or Hub defeat semantics. Campaign progression continues to use fresh planetary infrastructure and permitted archive/loadout only.

## 9. Industrial automation, resilience and management (v0.7)

| ID | Choice | Confirmed direction |
|---|---|---|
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

### 9.1 Management and demand

Progress from individual machines to production lines, industrial groups/districts and optional planetary coordination. Inherit compatible policies with deliberate local overrides. Policies cannot override physical compatibility, stock commitments, safety interlocks, full electrical grants or explicit construction authorization. Ordinary player-selected recipes stay valid. Replenishment thresholds/targets avoid constant start-stop for single-item changes; existing approved order may continue until target, no duplicate requests. Actual stock and eligible incoming material claims require revalidation; no imaginary future output treated as available. Exact hysteresis, fairness weights, policy precedence, update/stock windows and queue algorithms remain deferred.

Industrial priority applies to eligible material/production requests and does not automatically alter independent electrical, drone or construction permissions. Optional profiles (illustrative normal, defensive emergency, conservation, recovery) can adjust authorized behavior with explicit settings, player activation or advanced pre-authorized triggers. No automatic new build authorization, unauthorized stock reserve release or bypass of power/drone safety. Player disable and safety stops remain effective. Any explicit emergency reserve release must follow applicable reviewed policies.

### 9.2 Pause, routing and controlled recovery

Temporary input/output/power/environment interruptions can resolve automatically when all valid conditions are restored; deliberately disabled machines stay disabled, critical safety stops release only under appropriate conditions, destroyed infrastructure awaits reconstruction authorization. Ordinary discrete work retains appropriate progress and custody through interrupted full-grant operations. Exceptional continuous/safety processes need separately specified start/stop/return behavior. Validate output capacity, inputs and claims; no silent consumption, duplication or disposal. Planned shutdown/drain procedures are optional, not mandatory wear or maintenance. Safe cancellation, removal, replacement and routing must preserve physical stock.

Authorized alternate eligible suppliers and physical existing routes can be chosen on a disruption; verify genuine reachable capacity, claims, protected stock and stranded cargo ownership. No duplicate shipments, no automatic construction or magical transfer. If no eligible alternative, wait/report. As before, standing damage may be repaired through approved policy; destroyed structures require explicit player authorization (individual or validated bulk). Recovery assistance can identify blockers, rank infrastructure and maintain critical progression without generating resources or reconstructing without consent. Mission ends at Hub destruction; commander reconstruction under standing Hub retains approved rules.

### 9.3 Local autonomy and blueprints

During communications loss, retain locally validated policies, eligible machine operations and physical local logistics subject to electricity/drone/transport reach. Do not assume communications, electrical grids and drone networks coincide. Remote-dependent commands or shared cross-region claims must pause/revalidate before execution. Preserve stale-data indication and safe reconciliation after reconnect; no duplicate dispatch. Optional draft changes may follow previously approved communications policy; do not present stale info as live.

Templates can capture compatible building placement/orientation, conveyors/pipes, recipes, smart splitter settings, group definitions, requested module configuration and warehouse material assignments. A template represents plans/configuration, not existing material or paid work; validate local technology, archive/activation eligibility, site, power, material and route prerequisites. No duplicated inventory, upgrades or physical buildings; player authorizes construction. Saving/copying settings does not itself start unrestricted builds or transfers. Exact saved configuration whitelist, safe remapping and cross-planet eligibility remain deferred.

### 9.4 RP80A — industrial status and centralized issues (developer refinement)

Avoid constant per-machine alerts. The developer requested a compact Hub status indicator (icons for stopped production, power outage or other issue categories), with a centralized menu tab listing affected machines and issues and offering sorting. Keep the earlier local-only electrical HUD and centralized expandable Infrastructure Management menu; the new industrial aggregate indication is not a pinned remote electrical panel. Use concise category-level indication/grouped issues rather than notification spam. Detailed machine/status rows, grouped common root causes, potentially severity/machine/issue/district sorting and optional filters are compatible; exact sorting fields, whether counts/badges are shown, icon placement (Hub indicator/HUD), thresholds, urgent escalation, stale data presentation and actual tab labels/layout are for the separate Infrastructure Management & Player Interface design. No new mandatory interruption popups. Access to live remote status/commands remains communications-dependent, not unrestricted. RP42 monitoring remains complementary, not redundant engineering approval.

### 9.5 Scale

During an active expedition, remote factory operations do not stop solely due to the camera/player being elsewhere. Suitable reductions in distant visual/simulation detail must preserve equivalent physical production, cargo/stock, power, damage, blockage and timing results. No duplication at view/LOD transitions or while hidden by layer visibility. No offline production while the game is closed is authorized by RP81; old completed planets are archival, not continuously producing. Exact performance targets, simulation architecture, save schema, clock granularity and profiling require separate technical proposals.

## 10. Cross-system reconciliation and priority register

| Existing area | Current design interpretation / boundary |
|---|---|
| Opening Economy and accepted U1/P1–P5 evidence | Long-term infinite common resources, manufacturing progression and warehouses do not change finite starter fixture, physical deposits, attended crafting, accepted timed bills/sequence or verified controlled profiles. |
| Central Hub v1.3 | RP48 A resolves historical optional belt question: no Hub conveyor ports; preserve reserved expansion geometry, foundational support, research, defense, reconstruction and physical authorized transfers. |
| DR01–54 | Existing roles, passive recharge, reach, protected reserves, physical logistics and repair/reconstruction authority retained. RP logistics refines eligible industrial interfaces; not global warehouse transfer or unrelated drone changes. |
| EL01–57 | Full ordinary discrete grants/zero operational idle, supply protection, allocation, connected coverage and switch policies retained. Advanced modes/support draw appropriate power, no demand tracking for conventional generators. Ordinary belts/Silos/distribution relays remain unpowered, turret firing-only demand. |
| Material custody and transport | RP47A diversity cap, one-material belts, safe blocked outputs, smart splitters, physical warehouse and future freight, no unapproved global accounting. |
| RP30 and RP67 A | Technology-specific equipment safeguards remain; no mandatory pollution/exposure cleanup or player pollution hazard. Natural environmental/chassis rules unchanged unless explicitly reconsidered. Optional enemy attraction remains open. |
| Research & campaign | Standard plus selected alternative recipes and manufactured research packages; essential reliable paths. Existing archive/activation and local prerequisites survive. Research points/package accounting, detailed unlock graph, budgets remain unresolved. |
| RP80A & EL30 | Compact industrial status indicator and central sortable issue list; avoid spam and distinguish from local-only power HUD. Exact UI deferred; communications gate live remote data. |
| Engineering track | Separate review and approval for every runtime milestone; no accepted inventory is increased by this document, no test or F5/F6 observation inferred. |

## 11. Engineering baseline and constraints (read-only reference)

The published development branch is `feature/u1b-universal-timed-construction` in `ChrisGiggleman/industrial-warfare`. Current repo documents observed during preparation:
- [P5A acceptance](P5A_ACCEPTANCE.md): historical distinct accepted inventory 146 suites / 1691 sections.
- [P5A.1 formal acceptance](P5A1_ACCEPTANCE.md): runtime d12c05607214bc762006c48cf77a30c927b65bf5, controlled 18/18; 149 suites / 1701 expected sections.
- [P5B formal acceptance](P5B_ACCEPTANCE.md): runtime 298e574c197d7100914b2c9c0f25a3b19c84a4bd, controlled 18/18; 153 suites / 1714 expected sections.
- [P5C formal acceptance](P5C_ACCEPTANCE.md): runtime/tests 4e8af431e00eeacd9eb38858264a30e78e743448, tree 216b23c576c8a36523343a100142d65d995355f0, developer 9/9 controlled groups; 158 distinct suites / 1732 manifest-expected sections (adds 5 / 18, not compatibility reruns or developer checks). Controlled factory proved extract → process → ammo manufacture → transport → store → defend → replenish. Normal 4.5 coverage, controlled 12 coverage; generation 12 and Silo supply radius six are historical fixtures, not balance. No permanent assault timing, standard-radius defended factory, expanded Hub defense, production readiness or next-phase authority established. Preserve exact accepted/failed/provisional evidence. Shots/kills, mid-outage refill observation, combat HUD and debugger status remain unreported/not assessed as documented. P5B unexplained Plant1 and historical pointer/pacing limitations remain open.

This reference does not independently verify the developer's local state or modify an engineering record. The original 116/1536, 120/1564, 125/1582, 131/1621, 137/1651 and subsequent inventories retain their historical identity. Read current AGENTS.md, ROADMAP.md, accepted manifests, runtime and external CODEX_HANDOFF.md when authorized; no local/runtime inspection or tests performed for this design. The external handoff was not accessible via expected repository paths. Do not presume authorization for P6, P7, advanced industrial features or migration of accepted fixtures.

## 12. Design verification topics and deferred decisions

Future separately approved implementation slices should review (not execute simply because listed):
- Zero-stock foundational recovery and industrial reinvestment without free grants; geology/survey and appropriate deposit throughput.
- Recipe switching with incompatible buffered inputs/outputs; output backpressure; full grants and safe pause/resume; multi-output accounting, no duplicate completion or free disposal.
- Physical supplier selection, complete bill reservation, manual/drone transfers, protected reserves, partial delivery/return and storage material diversity including port removal/damage.
- Default splitter equal shares, smart priority/ratios, blockage with remaining outputs accepting, all blocked and restored ratios; valid single-material routes; no deleted or duplicated items.
- Compatible vertical ports/layers, safe conveyor upgrading, pipe segregation/isolation, fuel/fluid loading and unloading, cargo containment and recycling custody.
- Module installation/removal, safe shutdown, configuration/template validation, group overrides, stock target hysteresis, equivalent-priority fairness and authorized emergency profiles.
- Environmental start viability, appropriate adaptation, equipment-specific disruption and protection, no routine pollution exposure/cleanup, reliable basic alternatives.
- Communications isolation, stale status, eligible local operation, revalidation, physical rerouting, no duplicate shipment; damaged vs destroyed building recovery; aggregation of factory alerts.
- Distant simulation/visibility invariance, persistence and no old-planet or closed-game production under current authorization.

Deferred register: final resource/item/facility catalog and technology graph; deposits and throughput, processing bills, times, yields and alternate-recipe balance; port geometry/count/assignments/vertical and compatible ingress/output rules, blocked-smart splitter integer sequencing and target semantics; storage return-space/reserve release, supplier-distance/local versus remote policies; conveyors/pipe tiers, physical pipe network capacities/pumps and freight/rail loading; equipment/module costs, stacking and capacity curves, operational damage thresholds; detailed atmospheric/weather/environment coefficients, support services and safety/recovery; disposal/recycling yields; production policy priority and stock-order accounting, UI icon placement and sort/filter/escalation; authoritative save/LOD and profiling; pollution as possible enemy attraction, wave pacing and enemy responses; Research Points + package accounting, lab progression and campaign archive activation. No example percentages, times, counts or material names are finalized unless independently approved as prototype evidence.

## 13. Next design track, provenance and publication gate

RP01–RP82 design architecture is complete. Of 82 primary selections, 80 are C; RP48 and RP67 are A. Developer refinements on Hub separation, warehouse diversity, default/smart splitters and blocked-line redistribution, no pollution/exposure management, and industrial status/issue sorting are retained. RP01–RP09 descriptions were recovered as prior conversation summaries and reconciled against Master v0.5; original verbatim v0.1 option wording was not available. RP10–RP82 and refinements are from the current 00-series design conversation. Example material lists, illustrations and recommended interpretations are not approvals of exact implementation.

Read-only source snapshots: Master v0.5 blob 5d8e988d619684a239940af871acea1c6f53caa3; Electrical v1.0 effa20c899c6dcbc260d3ecfa7c1068a49c343bb; Drone v0.8 cf451253c05074ca33a6d6e5944807b442e304b7; Opening Economy v0.2 11030eb8ada453161e284da9446ceb0da58efe90; Central Hub v1.3 developer's saved reference; formal P5A.1/P5B/P5C records read on designated branch. Master v0.6 companion consolidates these decisions while preserving historical content and accepted evidence.

Recommended next design-only track: Research & Technology Progression, especially manufactured research packages and Research Points integration, local eligibility/activation, lab tiers, and reliable essential unlocks. Preserve separate Infrastructure Management & Player Interface design. Enemy/wave design to resolve possible industrial attraction. No repeat architecture votes necessary unless developer explicitly changes a decision.

Publication candidate: exactly this new versioned Markdown file and Master v0.6 for `docs/`; no publication until separate developer authorization. Verify target branch head and both target paths before any publication. Do not modify existing documents, runtime, manifests, tests, acceptance records, engineering handoff, protected branches, create a PR or merge. No implementation authorization.
