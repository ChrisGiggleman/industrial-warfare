# P5A.1 provisional construction workflow

Base cf764d814a30bb3a51aa6ec043b811fe9acfdd6e ([P5A acceptance](P5A_ACCEPTANCE.md)). See [developer F5 procedure](P5A1_F5.md). This is a developer candidate. Keep the accepted inventory at 146 suites and 1,691 expected sections pending separate approval.

## Configuration and limits

The opt-in main_gameplay_p5a1.tscn scene inherits P5A. The original project entry stays U1B. Normal P5A.1 keeps the hostile scene and 4.5 radius. For a disposable copy select this successor as the main scene, use the verified P5A controlled main.tscn with both prototype enemy instances replaced by disabled empty Node3D placeholders and set expanded_testing on ConstructionPlans. The option requires both placeholders. These are the only three input file differences from development. The approved test value is 12 world units. No obstacle relocation was necessary. The central cube and ground edges still constrain placement.

The new controller takes no stock, makes no power grants and creates no drones. It runs after the driver, craft and industry. Build selection and position are captured on a fresh preview. Each transient marker reserves space against other plans. E and Ctrl+E flag work once. Direct marks work authorized at placement for definitions that already permit Direct. X removes a waiting plan or requests physical cancellation of the actual site. Idle dispatch scans in placement order and skips blocked or unfunded work. An older plan gets first choice next time it qualifies. Funding can still change before the driver takes the request. A rejected pristine site retires by the existing cancellation path and retains its priority. No refund is issued by the queue.

The live authority independently rechecks geometry and bill, owns the guarded job and handles physical withdrawal, escrow, delivery, powered work, returns and retirement. A plan outside the full electrical footprint is denied at preview. Link range remains 8. No new flight, communications or transport range derives from coverage. Generation stays 12, construction 7, attended crafting 1, active machines 2 each, idle machines 0. Construction can coexist with other loads within the established priority rules.

One logistics drone, one builder and one active escrow support sequential missions. Two powered builds need 14 units. For future parallel construction, first isolate job identity, reservation, escrow, cancellation and retirement per site, then allocate distinct drones and full grants across sites. Require independent mixed returns and teardown tests before enabling a second mission. This needs separate architecture approval. Straight pieces discover open neighbors on paid insertion. Place endpoints first for the tested layout. Special live corner and gap conversions remain idle-only. Drag placement and persistent saves are outside this change.

## Isolated rendered evidence

Batch C48-a4fc650f3d4b4b75ad74e3378b2b4f68 under E:/GameDev/Industrial-Warfare-P01-Staging and E:/GameDev/Industrial-Warfare-Regression-Evidence. Godot 4.6.2 stable 71f334935 D3D12 Forward+, native collector, fresh copy and import per run. Rechecked observer window, natural zero exits, matching output, empty stderr, ordered markers and terminal lines, and three stream hashes per phase.

| Run | Sections | Observation |
|---|---:|---|
| Normal02 | 1 | Normal hostile successor, 4.5 near and far preview |
| Line02 | 4 | Four harvested ore, six paid jobs, three adjacent belts, duplicate denial, placement during delivery and paused build, automatic resume, production and walking access |
| Return01 | 5 | Unfunded bypass, Direct, loaded return, waiting cancellation, restoration, powered mixed recovery, far idle Press and drone reuse |
| Edge02 | 4 | Unchanged P5A end-of-tick demand, render caps, outages and depletion |
| Zero01 | 4 | Unchanged P5A paid stock exhaustion, manual collection, crafting and live extraction |

10 new sections and 8 compatibility sections. The test harness uses live preview coordinates and input handlers. Return01 also uses the existing supply helper for its two ore. Line02 walks the route and waits for actual harvest. The original P5A suites retain their authored fixtures. No generated sidecars are staged. Runtime sources match across successful successor runs apart from intentional profile differences. The return test was appended after Normal02 and Line02 without changing their checks. All 1,284 fresh F5 inputs matched Return01 and all non-test inputs matched Line02.

Unsuccessful attempts retained separately. Normal01 checked the ledger while the world was queued for deletion. The new monitor now ends at the existing world teardown boundary. Line01 requested half coordinates for Storage, whose pivot snaps to integers. The new scenario now targets (3, -3). Edge01 lacked verified engine module identity and was excluded despite markers. No historical tests, manifests or collector checks changed. Earlier pointer-sensitive failures remain unresolved.

These checks establish the stated layouts and sequences. They do not establish all obstacle arrangements, all pointer devices, human readability, hostile survival, combat HUD clarity or final balance. The previous enemy interference remains an opening-economy pacing concern. Roll back by selecting the accepted P5A scene and checkpoint in a separate copy. No data migration is required. Do not advance to P5B until developer acceptance.
