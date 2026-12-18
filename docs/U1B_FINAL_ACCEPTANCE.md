# U1B — formal final acceptance (2026-12-18)

The developer explicitly confirms genuine U1B F5 M01–M06 PASS at runtime `edbb440cdb6b2cf397dc439eff8a81f6d325647d`, with discrepancies: none and unobserved required subtrials: none. The developer accepts the documented informational connection-label differences in focused compatibility and formally accepts U1B. This is developer-local verification and explicit acceptance, not an independent engine rerun.

## Accepted identities

- Feature branch: `feature/u1b-universal-timed-construction` only.
- Runtime commit: `edbb440cdb6b2cf397dc439eff8a81f6d325647d`
- Runtime tree: `169163b39248640949dee2406799c23e8b892cc9`
- Engineering base: `be2bb36a0c53fccd475f953c8c35e2155dd6907b`
- `project.godot` blob: `548f946658b64b966a4001e3fefbad9a650ef0a0`
- Entry: `res://scenes/core/main_gameplay_u1b.tscn`, scene blob `1f3ffb848088d76248d333d0376dc52f9547ef6e`
- Focused compatibility and F5 checklist checkpoint: `b8ec0fb2b0adb988a3b6920b4808638cbfec1427`
- Design v0.1 and proposed P2A planning checkpoint: `13371ba8404821f1814116a40769b8521bd938ed`

Published [implementation](U1B_UNIVERSAL_TIMED_CONSTRUCTION.md), [focused compatibility](U1B_FOCUSED_COMPATIBILITY.md) and [genuine F5 checklist](U1B_GENUINE_F5.md) remain unchanged as historical records. This acceptance supersedes their provisional status, without changing the evidence.

## Accepted verification

| Coverage | Suites or scenarios | Expected sections | Result |
|---|---:|---:|---|
| U1B isolated rendered | 5 | 18 | 18/18 |
| Existing U1A focused compatibility | 4 | 28 | 28/28 observed |
| Existing production focused compatibility | 7 | 89 | 89/89 observed |
| Existing legacy focused compatibility | 1 | 16 | 16/16 observed |
| Combined focused compatibility | 12 | 133 | 133/133 observed |
| Genuine U1B F5 | 6 | — | 6/6 developer-confirmed |

The five new U1B suites are inventoried separately in `tools/industrial_warfare_u1b_isolated_accepted.csv`:
- `res://tests/u1b_test.tscn`: B01–B06 (6)
- `res://tests/u1b_recovery_test.tscn`: B07–B08 (2)
- `res://tests/u1b_factory_test.tscn`: B09–B10 (2)
- `res://tests/u1b_routes_test.tscn`: B11–B14 (4)
- `res://tests/u1b_connections_test.tscn`: B15–B18 (4)

All five rendered runs were reported to terminate naturally with clean diagnostics. The focused matrix reported controlled closure and clean exits for all 12 counted runs. Ten suites/114 sections matched the original transcript parser exactly; P03 and P06 (19 sections) had four informational connection-label differences, explicitly reviewed and accepted by the developer. No gameplay section is credited for a diagnostic line. Preserve the excluded P07 observer attempt and separate fresh retry, the earlier import and coverage attempts, and raw evidence. Do not weaken the historical parser or conflate observed sections with exact transcript matches. Fully unattended historical execution has not been established.

## Distinct accepted inventory

| Component | Suites | Manifest-expected sections |
|---|---:|---:|
| Historical production | 112 | 1475 |
| Historical legacy | 4 | 61 |
| Combined historical (subtotal) | 116 | 1536 |
| Isolated U1A | 4 | 28 |
| Previously accepted distinct inventory (subtotal) | 120 | 1564 |
| Isolated U1B (new) | 5 | 18 |
| **Resulting distinct accepted inventory** | **125** | **1582** |

The 12/133 focused reruns are not additional distinct suites. U1A genuine F5 6/6 and U1B genuine F5 6/6 are separate manual evidence. The original 120/1564 inventory and manifests remain a pinned historical baseline. The separate U1B inventory does not modify the existing collector's pinned U1A selection or grant automation parity for untested suites. No fresh full 120-suite rerun is claimed.

## Scope and preservation

U1B adds guarded timed construction for belts (1 ingot/2 powered seconds), mergers and splitters (2/5 each), Large (8/20), each at demand 7, while retaining one mission slot, one logistics drone and one builder. Storage and Press policies, finite starter supply, previous configuration sources, historical scenes, tests and manifests remain intact. U1A resource audit and controlled cleanup acceptance and all 1455 preserved untracked metadata instances are historical developer-local facts; current local file equality has not been rechecked remotely.

Remote inspection before this documentation commit verified Main and the previous feature branch at `4cc18872918f04863f3c951eabb0c46116330fe2`, U1A at `fb7dca71b552f3929705f38fc534ff5b74f469b7`, and engineering foundation at `be2bb36a0c53fccd475f953c8c35e2155dd6907b`. The U1B runtime-to-parent diff contains only documentation. The three original approved manifest blobs are unchanged. No runtime or test edits, PR, merge, or protected branch update are authorized by this acceptance.

## Next gate

The developer authorizes P1 feasibility confirmation and conditional P2A only if all approved prerequisites pass, following [Opening Economy v0.2](Industrial_Warfare_Opening_Economy_v0.2.md) and D01–D10. See [P1 static review and remaining local gate](P1_OPENING_ECONOMY_FEASIBILITY.md). P2B, P2C, P3/U1C and other gameplay features remain outside the implementation scope. Do not treat this formal U1B acceptance as an automatically passing P1 physical feasibility test.
