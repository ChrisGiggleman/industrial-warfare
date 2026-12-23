# 00-series reconciliation at P4 acceptance

**Decision boundary.** [P4 acceptance](P4_ACCEPTANCE.md) fixes the evidence baseline. The proposed sequence in [the roadmap](ROADMAP.md) and [P5A recommendation](P5A_READINESS.md) require separate approval. No gameplay, tuning, serialization or historical design changes accompany this review.

## Source order and limits

1. Current explicit developer decisions govern their stated scope. P4A and P4B are accepted, including all three combined F5 runs. The present request preserves free transport and ammunition distribution and authorizes planning only.
2. [Master v0.4](Industrial_Warfare_Game_Design_Master_v0.4.md), 22 December 2026, supersedes [Master v0.3](Industrial_Warfare_Game_Design_Master_v0.3.md) where changed. [Drone Infrastructure v0.8](Industrial_Warfare_Drone_Infrastructure_Design_v0.8.md) §11 supplies the detailed DR01–DR54 register. Both were published in `28329e1f23656cadc25d7467ec3a6a7ee9794f15`, tree `0988981406f35860a2dd9af3751fede2da97ca08`. The accepted runtime and nine inventories are unchanged.
3. [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md), 18 December, supplies OE-D01–D10 for the starter prototype. [Design Handoff v0.1](Industrial_Warfare_Design_Handoff_v0.1.md) of the same date supplies earlier intent and the phase framework where compatible. The historical blobs for Master v0.3, Opening Economy and Design Handoff are respectively `b427f4f179b78f471e02950ce4101caa2b9c2c19`, `11030eb8ada453161e284da9446ceb0da58efe90` and `22e2156966c50111f6861c1ed233a87d4c8f3740`.
4. Actual behavior comes from accepted code, [P3](P3_VERIFICATION.md), [P4A](P4A_VERIFICATION.md), [P4B](P4B_VERIFICATION.md), current roadmap status and the external handoff. The December 11 repository HANDOFF and earlier roadmap entries are historical. Global and repository AGENTS govern engineering work.

Central Hub Design v1.3, the separate Drone v0.1–v0.7 revisions and original 00-series conversations were not independently available here. Use the published consolidations within their stated provenance. No later approved revision was identified. Keep OE, HUB and DR decision identifiers separate.

## What changed since Master

- **Newly accepted implementation decisions.** The authored opening works without P2C. The P2A ore stack became a single eight-unit ore **or** ingot stack. Local U / Shift+U pickup and G redeposit close the factory loop. Holding at an empty Extractor can claim one next yield. No remote credit. P3 proved three bills in isolation. Only Extractor and Smelter gained live mixed Direct and Blueprint construction in P4. The Hub alone supplies them, with ore first, then ingots. Factory output now funds expansion. These decisions close specific §19 uncertainties.
- **Prototype values.** Prices, rates, capacity, coordinates, power and the two-drone proof fleet are accepted for reproduction. Their long-term tuning remains open. The earlier historical distant deposit, instant machines and lack of a replenishment route still describe earlier configurations. The old P2B gate suggesting factory pickup before mixed activation was overtaken by the accepted P3 → P4A → P4B sequence.
- **Previously confirmed.** HUB-D04 replaces D03’s full reset. DR09 A supersedes docking-only recharge. Research packages supersede the earlier exclusion of manufactured science. Regional ammunition supersedes direct turret belts for future gameplay. Global ammo, exact emergency state names and numeric wave timing remain open.

### Confirmed drone changes since v0.3

DR01–14 stand. Drone v0.8 confirms option C for DR15–54. This resolves the earlier proposed status of DR15–22. Use the original decision register for exact wording. These are future design commitments, with no new P4 runtime behavior.

| Decisions | Confirmed direction | Consequence for implementation |
| --- | --- | --- |
| DR15–22 | Per-item warehouse roles, staged reservations, eligible preferred suppliers, configurable replenishment, single destination before multi-stop, local-first authorized regional supply, hierarchical reserves and compatible machine inputs | Retain full construction bills. Shared incoming capacity and protected claims must precede distributed withdrawals. Exact thresholds, routes and release rules remain open. |
| DR23–25 | Individual, group and area authorization with priorities, independent funding per building and building-specific worker caps | Preserve each job’s identity. Do not turn a group plan into one indivisible funding request or increase the proof fleet. |
| DR26–30 | Standing repair policies, revalidated reconstruction settings, primarily drone dismantling, separate loss rules and alternate destinations or marked physical recovery | HUB-D27 still requires explicit reconstruction authority. No automatic inventory replacement. |
| DR31–38 | Adaptive minimum service, hierarchical priorities, eligibility and energy-aware dispatch, safe interruption, emergency response, fairness, condition-driven retry and grouped alerts | Industrial rotation is only a proposed local power policy. It does not implement fleet scheduling. Define safe points and persistent failure reporting before expanded automation. |
| DR39–46 | Facility-based regions, safe mobile deployment, physical supplies, protected assistance, direct or intermediate shipping, outage continuity, confirmed policy drafts and authorized evacuation | During communications loss suspend new shared assignments. Complete or recover prior shipments only with valid custody and destination. Mark stale information and revalidate drafts after reconnection. |
| DR47–54 | Useful universal models, physical refits, shared and role-specific components, environmental upgrades, specialization without losing essential functions, survey support, deferred combat drones and technology trade-offs | Preserve player discovery and turret-led defense. Model costs, energy, ranges and unlocks remain deferred. |

## Reuse and limits by system

| Area | Accepted behavior and reusable boundary | Extension or decision to defer |
| --- | --- | --- |
| 1. Hub | Fixed core, stock, dock, generator and craft interaction. Preserve physical capacity and identity. | HUB-D01–D19 envisage four initial positions, physical growth, one primary branch and limited secondary access, costly reconfiguration and damage thresholds. Preserve passive functions through outages. No module bus needed now. |
| 2. Supply | One enabled 12-unit Hub, 4.5 radius. Reuse live network and source health. | Automatic pole connections, independent components, future generators and smaller Emergency coverage need separate production integration. |
| 3. Construction power | Real full escrow, seven-unit grant, one builder clock and explicit release. | Keep site requests exclusive to construction. Fixed spare assertions would reject machine requests in that list. |
| 4. Craft power | Two claimed ore, one granted unit for six seconds, one ingot. Existing attendance, cancel and net-capacity checks. | Share the residual budget. Multiple independent reads of spare supply can overspend it. |
| 5. Extraction and manufacture | Infinite starter and finite historical resources, stored yield signal, input/output checks and transactional completion. | Gate clocks and completion together. Existing stop helpers reset time. Recipe expansion and balance wait. |
| 6. Conveyors and ports | Physical reciprocal links, directional transfer and blocked cargo retention. | Keep movement independent of power. No new junction load. Later transport layers retain ownership. |
| 7. Commander | Independent camera, collision, reach, clear approach, timed harvesting and one typed stack. | HUB-D25, D28–29, D38 cover equipment, restored installations and recoverable cargo. Personal energy and chassis recovery wait. |
| 8. Inventory | Existing item identities, revision and claim checks, Hub ingress and protected return space. | Reuse the ledger. Energy bookkeeping must never become a second material owner. |
| 9. Construction | Direct requests work, plans wait. One mission, sequential trips, staged loads, escrow, cancellation and exact retirement. | Use committed identity before operation. Keep isolated Turret accounting distinct from live activation. |
| 10. Drones | Dedicated logistics and builder remain the proof fleet. DR01–07 establish future utility and specialized roles. | DR08–14 require station reach, energy, passive powered recharge, optional warehouse stations, regional support, mobile coverage and outage recovery. No new charging load or scheduler now. |
| 11. Storage | Physical stock and ports remain separate from authorized Hub construction supply. | DR15–22 define future logistics. Exact capacity policy and rollout remain open. Avoid parallel freight logic. |
| 12. Damage | Reuse committed loss records, salvage cache, protected return and exact loss handling. | Damage, repair and reconstruction are distinct. HUB-D27 requires explicit rebuilding authority. Future player recovery remains available while the Hub stands even during ordinary outage. |
| 13. Defense | Blueprint Press uses the shared producer. Historical turret ammo port stays available to its fixtures. | Master §12 requires physical regional Silo supply, magazines, integrated Hub defense and firing-only power. Resolve starting ammo, range and first assault from measured timing. |
| 14. Environment | One authored landing proves access only. | HUB-D20–22 call for selective environmental effects, adaptation and paths. Preserve a validated recovery corridor in later procedural worlds. |
| 15. Research | Existing recipes and item definitions can represent future inputs. | HUB-D32–34 and D36 require foundational Hub research, powered labs, physical packages, archival benefits and optional discoveries. Settle capped RP interaction before implementing. |
| 16. Communications | Local physical transfers work without remote systems. | HUB-D30/35 retain feasible local work under last valid policy when communications fail. Separate stale status, commands and reconnection from grid state. Apply DR20 and DR44–45 together. |
| 17. Campaign | No campaign persistence demonstrated by fresh F5 worlds. | HUB-D04/31/34/37 retain knowledge and constrained loadouts with a new physical base. Define save ownership before scaling and distinguish planet loss from archive loss. |
| 18. Interface | Reuse contextual actions, progress and generator controls. Overlapping debug panels remain deferred. | Show actual grants and reasons beside the affected task. Keep full onboarding, automation overrides and management UI later. |

**Planning consequence.** Only one shared residual calculation and a reliable power pause boundary are immediate prerequisites. Reuse current physical ownership, component topology and construction guarantees. There is no evidence for an extra infrastructure phase before the first powered factory.
