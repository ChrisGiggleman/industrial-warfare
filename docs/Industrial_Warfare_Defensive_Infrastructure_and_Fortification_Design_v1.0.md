# Industrial Warfare — Defensive Infrastructure and Fortification Design v1.0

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
