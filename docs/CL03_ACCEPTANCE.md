# CL03 | Formal acceptance of direct builder reassignment

**Accepted** for the current prototype. The developer's condition is satisfied. This decision closes the pending gate in [the original verification record](CL03_DIRECT_REASSIGNMENT.md). Its provisional status and the [original inventory](../tools/industrial_warfare_cl03_provisional.csv) remain as published.

| Checkpoint | Commit | Tree |
|---|---|---|
| Independent logistics acceptance | c8b916c05f37488dce6649dff75a9db17369e242 | f21716c73f8c8dd1be6923422d8af7ee1f133333 |
| CL03 runtime | 361fa9d3d598da4b93e2c0db4af5920762b5c515 | 2e5a6f8103c891341b645d8f2e60ac7617c2d207 |
| CL03 tests | b7a1441195f7360b7126ec5bbe800738df5bf6b3 | 30bf3d779b3231c758799007009c4edd1454b2e1 |
| Accepted candidate | 3e8c93b63fd5d860b04c52d2873d2cebb49a1d08 | 0d60c08a940eff289e222609c6a6587efb6ac77a |

## Genuine developer report, verbatim

The developer completed the genuine Direct-F5 exercise.

Reported results:

- Test A — Independent supply: PASS.
- Test B — First direct reassignment: PASS.
- Test C — Continued direct reassignment: PASS.
- Test D — Independent logistics during travel: PASS.
- Test E — Final Hub return: PASS.
- Test F — Inventory reconciliation: PASS.
- Test G — Gameplay responsiveness: PASS.

Final inventory readings:

- Construction panel Hub ingots: 6.
- Construction panel Free ingots: 6.
- Commander HUB ingots: 6.

Construction drone behavior:

Travels directly between sites as expected.

Gameplay performance:

Smooth and responsive.

Additional observations:

None provided.

Developer acceptance decision:

"Approve CL03 direct builder reassignment if verification supports acceptance."

## Evidence reconciliation

The reported six ingots agree with 15 starting ingots less five for the Press and four for the belts. Automated Guide1 recorded six physical, six free, nine committed and zero outstanding claims after one final Hub return. The timed fifth order exercised independent carrier departure during direct travel. The automated replay and the developer run are separate observations.

The retained Direct-F5 project matched all 1,333 manifest entries outside the Godot cache, with no additional inputs. Its normal P5C launch configuration matched Dispatch-F5. All other inputs matched the candidate worktree. Only the two test files, verification report and provisional inventory were added between the runtime and candidate checkpoints.

- Batch `C48-c06d1f341be64ef694749427c7d22bf3` under `E:\GameDev\Industrial-Warfare-Regression-Evidence` and `E:\GameDev\Industrial-Warfare-P01-Staging`.
- Direct-F5.sha256 digest `5FFEF2E1BCD550BE18AFDD5BDF24AE3A6381D22B04BACF0EBD5B89D75D9121EA`.
- project.godot SHA-256 `63C5E32211DF9AAB8AE4BF754A6805D4A3EB373E60F6E7D49034E4BB3F4E487F`.
- evidence.sha256 digest `15D5A8BAFED1D98F7035B546C123FA61193DBAF84DE5B630EF4B20BBA4F1ADDE`. Rechecked 671 evidence and staging entries.

Reconciled the archived Godot 4.6.2 Forward+ rendered imports and tests. Checked natural exits, both exit codes, captured windows, log hashes, matching streams, empty stderr, engine diagnostics, ordered labels and final markers. The eight suites matched the published construction scripts and F5 configuration. No new gameplay execution or full inventory rerun.

| Archived selection | Sections | Acceptance treatment |
|---|---:|---|
| Flight1 Y01–Y09 | 9 | New CL03 coverage |
| Custody1, Log1, Dispatch1 | 9 + 14 + 8 | Previously accepted |
| Guard1, Camera1, Edge1, Corner1 | 8 + 12 + 10 + 12 | Previously accepted |
| Total reconciled | 82 | Nine new sections |

Y01–Y05 establish physical movement, ordered selection, outage recovery, overlapping delivery, four arrivals without intermediate docking, one final return and stale mission rejection. Y06–Y09 cover cancellation, marker loss, physical recovery, restored priority after temporary obstruction and cancellation at retirement. Inherited checks retain one active site, custody and power integrity. See the [engineering closeout](CONSTRUCTION_LOGISTICS_CLOSEOUT.md) for the complete decision mapping and limits.

The [accepted inventory](../tools/industrial_warfare_cl03_accepted.csv) adds only direct_checks.tscn at the published test checkpoint. The [previous acceptance](INDEPENDENT_LOGISTICS_ACCEPTANCE.md) recorded 166 distinct suites and 1,824 expected sections. The accepted total is now **167 distinct suites and 1,833 expected sections**. Compatibility checks, benchmarks and manual results add no further inventory credit.
