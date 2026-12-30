# Construction logistics | CL01–CL06 engineering closeout

**Closed for the accepted prototype** at 3e8c93b63fd5d860b04c52d2873d2cebb49a1d08. The [independent logistics decision](INDEPENDENT_LOGISTICS_ACCEPTANCE.md) and [CL03 acceptance](CL03_ACCEPTANCE.md) govern the earlier provisional reports. This record changes no runtime, tests, configuration, balance, design or roadmap.

## Operating model

One construction authority admits and settles one active job. One logistics drone moves material and one construction drone builds. Several authorized blueprints can hold independent reservations and world-space deposits. Waiting plans do not acquire extra construction slots or power grants. The ordinary driver advances motion. The carrier finishes its current trip before accepting another. Handoff can wait for a busy carrier.

| Decision | Accepted behavior | Archived checks |
|---|---|---|
| CL01 | Reserve a complete bill once per authorized plan. Separate physical stock, reservations and free stock. Release unpicked claims once. | K01, K06, L01, V01 |
| CL02 | Supply multiple waiting destinations independently. Keep each lot bound to its plan, route and deposit through unrelated settlement. | K02–K05, L02–L05 |
| CL03 | After paid completion, slot and power release and site exit, fly from the current position to an eligible supplied site. Verify arrival and retire the old mission before granting new work. Return home when no assignment qualifies or recovery requires it. | Y01–Y05, Y09 |
| CL04 | Select by authorization order. Skip a temporarily blocked order deterministically. Keep a valid flight and reconsider the older order at the next selection. | L07–L10, Y01, Y08 |
| CL05 | Track claim, cargo, deposit, escrow and commitment. Recover abandoned physical material by flight. A full Hub leaves cargo in custody until space exists. Prevent stale credits, repeated consumption and reuse at a replacement site. | K02–K09, L13–L14, Y05–Y07, Y09 |
| CL06 | Dispatch on carrier availability after protected handoff. Independent delivery and recovery can overlap builder travel, work and retirement. | V02–V08, L02, L04, L11–L12, Y03 |

The builder rechecks eligibility during transit and can redirect after cancellation or destination loss. Powered homeward movement can intercept newly eligible work. The original Hub anchor remains available for mandatory return. Post-completion movement pauses during an outage. Existing construction parking and recovery restrictions remain in effect.

The [custody and delivery record](INDEPENDENT_CONSTRUCTION_LOGISTICS.md), [dispatch remediation](CONSTRUCTION_DISPATCH_REMEDIATION.md) and [direct travel evidence](CL03_DIRECT_REASSIGNMENT.md) retain the detailed development history. The following measurements reproduce the published comparisons and were reconciled against the archived traces and frame samples.

## Matched schedules

Seq copies use Corner-Retest-F5 (manifest 1633F99451B2CBF7D49A4B5DB3577011AF018D07D4E2D03D606147B5B6E79C17). Hub copies use Dispatch-F5 (851CBA19FA8AF81DEBEF8E9E9D0A4AAB0432C309CCA483453146E2F7688CCA88). Direct copies use CL03. Matching probe and scene per layout. Rendered, one run per final condition. All begin with 15 ingots, one builder and one carrier. Same underlying configuration, bills and timings. No combat intervention observed.

First layout repeats the prior five orders. Press (1.5,1.5), belts at X −4 through −1 on Z 1, cancel the first belt after ten seconds of Press work, verify flow through three survivors. Spread uses the five positions in the [CL03 placement table](CL03_DIRECT_REASSIGNMENT.md) authorized together, no cancellation. For both layouts the Press costs five ingots and each belt one. Only the final return is needed for these supplied queues.

Elapsed wall seconds run from authorization to settled idle including final return. Distance sums measured builder displacement. Travel seconds count positive movement quanta at 0.1 s each including partial steps. Idle seconds count sampled idle/docked states at 60 Hz. Holding in a flight state is outside idle. Shorter elapsed schedules also reduce idle opportunity. Peak counts fully supplied pending sites. Stock is physical/free ingots at rest.

| Run | Elapsed s | Units | Moving s | Returns | Builder idle s | Carrier idle s | Peak | Stock |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Seq1 | 65.49 | 30.51 | 15.6 | 4 | 24.57 | 43.77 | 0 | 7/7 |
| Hub1 | 51.31 | 30.51 | 15.6 | 4 | 10.40 | 25.10 | 3 | 7/7 |
| Direct2 | 44.11 | 16.03 | 8.1 | 1 | 9.78 | 17.88 | 3 | 7/7 |
| SpreadSeq1 | 81.18 | 41.54 | 21.2 | 5 | 32.37 | 52.27 | 0 | 6/6 |
| SpreadHub1 | 59.91 | 41.54 | 21.2 | 5 | 11.08 | 32.98 | 4 | 6/6 |
| SpreadDirect2 | 52.28 | 26.11 | 13.2 | 1 | 10.27 | 25.37 | 4 | 6/6 |

Compared with accepted independent logistics, the cancellation run saved 7.20 seconds and 14.48 units. Spread saved 7.63 seconds and 15.44 units using unrounded data. Physical re-deposit in Direct2 increased stock from six to seven at tick 1596. Both direct runs ended with no outstanding claims.

Start–completion seconds by paid site from physics samples. Press observations include the existing terminal boundary, with 18 s paid work unchanged.

| Run | Press | Belt 1 | Belt 2 | Belt 3 | Belt 4 |
|---|---|---|---|---|---|
| Seq1 | 10.98–29.08 | 38.48–40.48 | 49.18–51.18 | 61.18–63.18 | — |
| Hub1 | 11.02–29.12 | 34.52–36.52 | 40.52–42.52 | 47.02–49.02 | — |
| Direct2 | 11.00–29.10 | 32.60–34.60 | 36.20–38.20 | 39.80–41.80 | — |
| SpreadSeq1 | 10.98–29.08 | 37.78–39.78 | 49.48–51.48 | 60.58–62.58 | 75.78–77.78 |
| SpreadHub1 | 11.00–29.10 | 34.40–36.40 | 40.60–42.60 | 47.00–49.00 | 54.50–56.50 |
| SpreadDirect2 | 10.98–29.08 | 33.08–35.08 | 37.68–39.68 | 42.28–44.28 | 46.88–48.88 |

### Rendered frame samples

Average FPS from frame-post-draw intervals. Idle is a short quiet opening. Work pools constructing, multiple waiting and overlap phases outside the dedicated cancellation window. Cancel covers the first three seconds after X. The 6.5 s window beginning at X includes physical recovery and deposit in Hub1 and Direct2. Seq1 only releases an unpicked plan. Direct covers post-completion travel toward a staged order. Peak is the longest work interval in ms.

| Run | Idle | Work | Direct | Cancel | 6.5 s window | Peak ms |
|---|---:|---:|---:|---:|---:|---:|
| Seq1 | 117.43 | 113.68 | — | 115.95 | 117.76 | 157.25 |
| Hub1 | 118.38 | 113.63 | — | 114.23 | 116.89 | 131.16 |
| Direct2 | 117.98 | 117.78 | 118.83 | 119.84 | 120.00 | 129.35 |
| SpreadSeq1 | 117.99 | 117.90 | — | — | — | 130.18 |
| SpreadHub1 | 118.39 | 116.22 | — | — | — | 133.55 |
| SpreadDirect2 | 117.61 | 117.84 | 118.91 | — | — | 133.83 |

Direct travel p99 was 28.86 and 28.94 ms. Build entry peaks were 214.26 and 204.26 ms. These observations support schedule savings only. Isolated frame spikes remain, including historical Build and construction spikes. No general FPS improvement, release-build or large-factory guarantee. Preserve historical failed attempts, the unresolved individual conveyor authorization timeout, OP05 targeting limits, Plant1 and HUD overlap limitations.

## Compatibility and unresolved observations

- Normal electrical radius 9.0, controlled radius 12, historical 4.5 configurations and Hub generation 12 remain unchanged. Drone destination eligibility still follows electrical coverage. OP05 visualization, the camera and 13.5-unit tether, conveyor connectivity and corners, construction costs and durations, movement parameters, production, combat, 120-second hostile preparation and performance safeguards are preserved. The selected compatibility runs used normal P5C.
- Original Logistics-F5 reported zero ingots. The cause remains unknown. Dispatch-F5 subsequently reconciled seven on all three readings. Direct-F5 reconciled six on its different layout. Neither later result explains the original discrepancy.
- The intermittent individual conveyor authorization timeout at T03 remains unexplained despite later passes. Retain OP05 targeting instability, the Plant1 placement limitation, HUD presentation and overlap limitations, and all unsuccessful attempts and logs. Earlier Build entry reached 398.85 ms. Smooth developer feedback does not rule out isolated stalls.

## Engineering readiness

These results cover the tested prototype layouts. Advanced drone infrastructure, battery progression, multiple builders, independent flight-range enforcement and large-scale production readiness remain outside the accepted implementation. No permanent balance conclusion follows from the matched runs.

[P6](ROADMAP.md) remains the next numbered engineering milestone for commander equipment, repairs and reconstruction. Integrated opening playability, progression-triggered hostility, defensive walls and gates, and P6 are proposals requiring separate authorization. Walls and gates also require an approved Defensive Infrastructure and Fortification Design specification before implementation. No subsequent work is authorized by this closeout.
