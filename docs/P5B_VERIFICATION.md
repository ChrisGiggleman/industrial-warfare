# P5B provisional regional ammunition supply

Engineering base d4d160922a4c434c913bf5a69998e30fe30014b7, tree 81cf48817e4d736865a52befa854d7eef4645901. [P5A.1 acceptance](P5A1_ACCEPTANCE.md) remains the accepted inventory of 149 suites and 1,701 expected sections. [Developer F5](P5B_F5.md) and explicit P5B acceptance are pending.

## Scope and boundary

The developer's subsequent provisional P5B decisions resolve the prototype values left open in Master Game Design v0.4 §12. They do not fix campaign balance. The regional model preserves the opening economy, Hub stock, accepted power allocator, drone roles and physical construction custody. No changes to design documents, accepted tests, existing bills or recipes, historical manifests, engine configuration or original entry. No new turret, magazine, Hub refill, relay building, firing, enemy wave or combat integration.

The new opt-in scene inherits P5A.1. The P5B catalog substitutes the Silo for the inactive ninth slot. The 1×1 Silo definition and guarded recipe require three ingots and ten powered seconds. Plans retain their original sequence number on the job when promoted. The existing seven-unit construction grant, cancellation, physical returns and retirement remain authoritative. Each finished Silo starts empty with a 16-round inventory, west-facing input at zero rotation, no output and no power request. Changing capacity or bill requires updating the matching identity guards. Supply radius is independently exported at 6.0. No new save format or migration.

The existing Press is the only gameplay source of manufactured rounds here. The Silo port filters the existing ammunition item and uses conveyor custody and free-space checks. No item injection, extra generator, standing ammunition reservation, direct turret connection or automatic redistribution. Existing guarded destruction transfers contents to physical salvage and excludes the destroyed source. No stock credit for the construction bill.

## Consumer interface

RegionalSupply.candidates evaluates each Silo against its paid completion, live health, stock, unreserved quantity and inclusive horizontal center distance. Candidates sort by squared distance and original plan order. Overlap only expands the choice of source. The cursor readout and stock labels expose this view.

RegionalSupply.request binds a fresh opaque ticket to an eligible receiver, inventory revision, location, amount and physics frame. It holds no items. redeem consumes the ticket before resolving live sources again. Invalid, expired or repeated requests return stale and move zero. An eligible request with no usable source or space returns unavailable. A partial draw uses the nearest usable single source. With allow_partial false a short source is skipped. The synchronous InventoryComponent.transfer_to path has no yield or signal between debit and acceptance and restores rejected quantity. No request splits between Silos.

Currently only the controlled developer probe can receive. Its J action uses one ticket for one round at the mouse ground point and a separate session inventory of 64. This capacity is a fixture limit. The probe never feeds a building. Normal P5B has neither this receiver nor its draw shortcut. Future consumers require an explicit eligibility adapter and separate approval. No consumer-binding or timing policy is inferred for P5C.

## Rendered evidence

External batch C48-73335dea0c344f16800632c887a003b4 under E:/GameDev/Industrial-Warfare-P01-Staging and E:/GameDev/Industrial-Warfare-Regression-Evidence. Godot 4.6.2 stable 71f334935, rendered Windows D3D12 Forward+, native collector, isolated import and test per attempt. Verified process and window, natural zero exits, ordered markers, final line, clean matching logs, empty stderr and observer stream hashes. Counts are labeled sections.

| Run | Sections | Coverage |
|---|---:|---|
| Normal2 | 1 | Hostile profile, near placement, far rejection at 4.5, receiver absent |
| Layout1 | 1 | Nine unfunded placements, adjacent belts and two parallel lanes |
| Silo3 | 3 | Powered cancellation, two finished queued Silos, physical cost, duration, empty supply and filter |
| Factory1 | 8 | Reinvestment, production, both regions, interruptions, supply selection and replay, capacity, salvage, continuous feed |
| Edge1 | 4 | Unchanged P5A terminal grants, outages, frame caps and depletion |
| Queue1 | 5 | Unchanged P5A.1 waiting, bypass, returns, power recovery and drone reuse |
| Zero1 | 4 | Unchanged P5A zero-stock recovery through physical harvest, crafting and extraction |

The four P5B suites add 13 provisional sections. The 13 focused rerun sections add no distinct inventory. Build2 also verified the three construction sections before the exact-quantity option was added and is excluded from the final count.

Factory1 uses the existing manual supply helper for four ore. It builds extraction and smelting, walks two eight-ingot collection trips and pays for two Presses, two Silos and their output belts. The controlled batch transfers ten real smelted ingots to the Press inputs through inventory transactions. All forty rounds are reconciled across physical inventories, including two full Silos, one on a belt and seven upstream. Outage and recovery, boundary and overlap, equal distances, stale and duplicate tickets, empty and short-source fallback and single-source partial supply are exercised. A subsequent real ingot brings the total to 44. Destroying a stocked Silo preserves four rounds in salvage. The existing ticket selects the surviving source and the receiver reaches 24. Three more paid belts then connect continuous physical smelting to the Press. Two Hub ingots remain in this automated two-Press variant.

The fresh F5 project matched all 1,296 Factory1 inputs. The only changes from development are the successor entry, verified hostile suppression in main.tscn and expanded_testing in the disposable P5A.1 parent. F5 uses one Press and one deposit trip for a shorter manual review. Its exact player sequence, J input ergonomics, HUD clarity and performance remain developer observations. The automated factory test ran for 1,341.513 seconds including construction and assertions. This is not a benchmark. Revert to the accepted P5A.1 scene in a separate copy for rollback.

## Retained exceptions

Base01 import had two inherited test constant conflicts and a rejected process module observation. Base02, Build1, Normal1, Silo1 and Silo2 each lacked verified engine module identity. Plant1 funded the expansion but failed to preview a belt at (3, 1) beside a pending Silo. Layout1 independently validated all adjacent positions. Factory1 asserts the planned centers before funding and stages authorization in groups. No overlap check or historical assertion was relaxed. The original failure remains unexplained. Preserve historical pointer sensitivity and combat pacing concerns.
