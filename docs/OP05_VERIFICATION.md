# OP05 C | Electrical coverage and placement feedback

Provisional, awaiting genuine developer F5 and explicit acceptance. The separate [construction performance decision](CONSTRUCTION_PERFORMANCE_ACCEPTANCE.md) remains accepted at 159 distinct suites / 1,740 expected sections. OP05 adds one provisional scene with ten sections. No new numbered milestone, compatibility credit or full rerun.

## Checkpoints and scope

- Base e2f81635485fc25e3bf31f7fd5525ac67fdb44c2 tree 83811f0846d693e8e8d2438351f16d71f9f00d0d.
- Runtime f77338586ef47b45a70ce7eea4d5919f9771e318 tree d2c605f5962d0cf807c9255d5131c728232c2c26.
- Runtime and tests 17406f3d3f2581ce56335c77e8096b7e63229f7f tree 423db15b0f541526bfc6e841df89db1decb56682.

Only main_gameplay_p5c.tscn gains an ElectricalCoverage Node3D with scripts/electrical_coverage.gd. No project settings, bindings, saved resources or balance edits. Temporary unmodified physical O had no existing project or script binding. Build automatically shows coverage. O hides it until the next entry, or manually shows and pins it until toggled off. The queue line advertises the shortcut. No camera or character input changes.

A solid cyan circle marks energized electrical reach. Dashed amber shows inactive reach. The label follows the source. Ground rings may be occluded by structures or HUD. Small cyan dots and red crosses report individual corners. Green/red ghosts remain the existing placement decision. A covered footprint can still be obstructed or wait for a grant. An inactive source permits planning within the existing planning radius while providing no energized corners. No drone reach implied.

scripts/components/construction_power_coverage_network.gd returns optional transformed corners, winning node identity and bit mask from the existing best single energized node count with 0.0001 tolerance. No pooling across nodes. The display samples registered nodes only while visible and updates geometry on state changes. Two shared unit meshes, one visual per source and four reused markers. Pose, selection or source revision changes refresh corner details. No added scene-wide search, physics query, allocation request or admission cache. Existing Large 1.8 extent and strict plan radius are kept. Future network gameplay remains separate.

scripts/world_interaction.gd records ground and base failure context. scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd resets feedback each preview and records current planner or lane results. scripts/p5a1_plans.gd displays the selected item and current result, including plan overlap, inactive generation and occupied sites. Shared feedback also applies to earlier queue scenes. Generic geometry denials remain grouped where the authority only returns a boolean. Plant1 remains unexplained. The earlier construction/debug HUD overlap persists.

## Evidence and replay

Batch C48-9bf8a51d89624fc19ca554146a1287bf under E:/GameDev/Industrial-Warfare-P01-Staging and E:/GameDev/Industrial-Warfare-Regression-Evidence. Rendered Godot 4.6.2 stable 71f334935, Forward+ D3D12, RTX 2080 Ti, 1920×1080 standalone debug. Existing native collector, isolated Import then Test, one process pair at a time. Check observer window, natural engine and console zero exits, stream hashes, matching logs, no warnings/errors, empty stderr, ordered expected lines and final completion. No editor or release equivalence.

OP2 passed O01–O10. Rotated rectangle with overlapping sources, tolerance, actual boundary, Press and belt edge, single missed belt corner, denied click, stale feedback clearing, hidden/shown parity, camera pan and zoom, interruption and recovery, occupied plan, manual persistence, automatic exit and entry, paid grant, conservation, teardown. Screenshots in OP2/APPDATA/Godot/app_userdata/Industrial Warfare. Normal 4.5 radius, 12 generation, 120 s hostile preparation. No edits to historical tests.

Selected compatibility passed 15/15 expected sections. Grid1 p5a_grid (2), Normal1 p5a1_normal (1), Perf1 performance_checks (8), Line1 p5a1_line (4, original controlled radius 12 and suppressed hostiles). This covers separate islands and supply, normal placement, authority invalidation, cancellation, stale tokens, paid construction, HUD accounting and the six-job line with outage and resume. No claim for other historical suites.

Preserved attempts include On1, excluded because the collector rejected an older unrelated process identity despite a completion marker, and OP1, failed with exit 2. Its new fixture radius 1.1 missed even the nearer corners at sqrt(1.25). OP2 uses 1.2 and retains the two-corner assertion and separate tolerance probes. Label moved clear of the default hotbar, Press coverage added and power-off feedback clarified before OP2. The chained Off1 never launched. Eight verified pairs including baseline and both final timing cases. 244 project and evidence hashes rechecked. See verification.txt, frames.txt, projects.sha256, evidence.sha256 and per-case logs.

## Matched timing

Disposable opening_probe.gd and scene in each timing project. Normal P5C with three adjacent eastbound belts, 15 → 12 ingots, three committed, ten additional Build cycles. Post-draw wall intervals, FPS from frames / total sampled seconds. Nearest-rank p95 and maximum in ms. Each comparison is a single run, subject to startup and scheduling variance. Off disables the automatic overlay after the first four physics waits in the initial Build entry. Subsequent off cycles toggle immediately. On pins before initial sampling. Initial entry includes initialization and is not an isolated overlay cost.

|Phase|Accepted Base1 FPS|Off2 FPS|On2 FPS|Off / On p95|Off / On max|
|---|---:|---:|---:|---:|---:|
|Initial|127.46|117.60|118.27|8.73 / 8.73|32.65 / 25.03|
|Build entry|81.64|97.31|97.39|8.64 / 8.65|234.28 / 233.51|
|Moving belt|114.61|119.92|119.92|8.68 / 8.73|9.54 / 9.24|
|Three pending|120.05|119.92|119.91|8.71 / 8.69|10.43 / 8.90|
|Delivery and construction|117.85|118.15|118.26|19.66 / 18.57|124.10 / 132.07|
|Ten Build cycles|120.16|119.92|119.92|8.71 / 8.74|14.18 / 16.55|

On2 averaged 105 vs 94 draw calls moving the preview and 64.9 vs 61.9 during active work. Preview p95 rose 0.05 ms and repeated-entry p99 rose 11.98 → 14.73 ms. No sustained collapse. On2 needed at least 103 sampled intervals to span a second of active work. First entry still spiked, including 477.40 ms on Base1. The prior accepted normal three-belt measurement was 118.80 FPS. The short initial samples are noisy. No speedup inferred. Recursive census code unchanged, no new recursive queries in display code. No new function timing instrumentation, large-factory, combat load or release measurement.

## Developer check and rollback

Import E:/GameDev/Industrial-Warfare-P01-Staging/C48-9bf8a51d89624fc19ca554146a1287bf/Coverage-F5/project/project.godot in Godot 4.6.2. Normal disposable P5C entry, two drones, 15 ingots and zero ore. No observer, timer override or enemy suppression. Coverage-F5.sha256 digest 3C410CD5658AD58466A1471B70EF91BA51D67995EA803C2A86ADD2B83323E045. Relative to Performance-F5, five changed sources above plus overlay script and two test files, 1,314 inputs. OP2 matches those inputs with 34 extra generated UID sidecars.

1. Press F5, walk with arrows, B for Build. Verify cyan electrical ring. Use P if needed for Blueprint, then 8 for the Press.
2. Preview only at X −1.5, Z 5.5. Expect one cross, 3/4 and Outside power coverage. Move one cell north to Z 4.5. Expect green, all covered and no stale rejection. Leave Build with B and confirm automatic hiding.
3. O outside Build shows the boundary, O hides it. B should show it again. Select Blueprint, 5 and R three times from zero. Place one belt at X −2, Z 1, authorize with Ctrl+E, exit with B. Walk and briefly reopen Build while it builds. Report feedback, any lag or stalls and completion or blocker. F8 ends the exercise. No factory or combat required.

Retain all evidence. Rollback would require an authorized revert of this package together, preserving performance acceptance. No migration. No camera/WASD, belt connectivity, CL01–06, DR24 C, builder chaining, hostility timing, pole, Hub expansion or P6 changes.
