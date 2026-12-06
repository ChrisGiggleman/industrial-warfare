# I2B2-A proposed full fresh regression and I2B2-B next gate

2026-12-06 — DRAFT / NOT EXECUTED. Developer reports A 18/18 but names 33ee36f, the checkpoint with the observed parser error. Candidate corrected runtime f19ae5fd546dd6c177c9098d431b8d4b80dbebe1. Confirm actual tested SHA before formal acceptance. Protected Main 7763828e076ec2663fa614fc7d927eff567723d3. Accepted inventory 107/1397 until confirmation; projected 108/1415 thereafter. The 3/50 partial compatibility at f88dd31 is separate and does not replace a fresh rerun.

Manifest: [proposed regression CSV](../tools/industrial_warfare_c5b_i2b2a_proposed_regression.csv). Derived from all 107 unique existing manifest scenes (1397 checks) plus exact A scene (18 checks); prioritize A, I2B1, I1/I2A, material escrow, staging, allocation, readiness, then remaining existing order. No existing manifest edited.

| Wave | Suites | Expected sections |
|---|---:|---:|
| 1 | 15 | 250 |
| 2 | 15 | 270 |
| 3 | 15 | 210 |
| 4 | 15 | 168 |
| 5 | 15 | 175 |
| 6 | 15 | 158 |
| 7 | 15 | 151 |
| 8 | 3 | 33 |
| Total | 108 | 1415 |

After confirmed isolated acceptance and explicit approval of regression scope, run all waves against pinned corrected runtime, record each developer-local result separately; no new distinct coverage from reruns. Stop on failures. Do not merge or activate Main.

## Next construction milestone: I2B2-B scoped read-only audit proposal

After A gate, review exact builder role/berth and original site, job, generation, sealed receipt and allocation identity. Review scheduler slot contracts, independent one-shot grant/revoke/work permits, physical movement, actual arrival and bounded explicit driver (<=0.1 s, at most one quantum per physics frame). Recheck actual power, geometry, owner and escrow before each movement/work step; revoke/stop on fault while retaining material and progress. Audit terminal tick boundary so B cannot complete the building; no authoring duration change or legacy bypass. Determine exact allowlist, isolated test labels and compatibility scope from pinned code before implementation approval. No B runtime edits, completion, recovery, Main integration or merge authorized here.
