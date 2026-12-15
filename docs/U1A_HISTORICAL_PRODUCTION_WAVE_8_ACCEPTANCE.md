# U1A historical production regression — COMPLETE; legacy-entry verification ready (2026-12-14)

Developer explicitly confirms all 7/7 Wave 8 F6 scenes passed locally in Godot against 105/105 manifest-expected sections at accepted runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, historical production configuration and post-wave verification confirmed, outstanding scenes None, notes None. Accept developer-local Wave 8 results against historical production configuration blob 8cddcd7737b7c7a1240ec6104892ec01c561f700. Prior Waves 1–7 accepted 105/1370 at 9d3ca5aba052b113a910b496b75a0f92c5197e12. All eight production waves formally accepted 112/112 suites /1475/1475 expected sections. No independent engine execution, local filesystem inspection, full logs or exhaustive debugger audit claimed.

Combined fresh historical progress 112/116 suites /1475/1536 expected sections; legacy 0/4 /0/61. Distinct accepted inventory 120/1564, U1A isolated 4/28 and genuine F5 6/6 unchanged. Approved production manifest blob e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc, legacy blob b0be550a111248dcaf1543c577bd0aae63d64d0c; verified 116 unique historical scenes and totals. Main and previous feature branch verified at 4cc18872918f04863f3c951eabb0c46116330fe2. No final U1A acceptance inferred.

## Legacy-entry verification — 4 scenes /61 sections

Use existing separate detached worktree E:\GameDev\industrial-warfare-u1a-historical-legacy (created in approved setup if successfully executed), at EXACT runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, with only temporary working-tree project.godot restored from C0 995bdcaf4116bee654819d50f691da6075de4289, normalized blob 448ebf3578229d3d030289f825157060b0128681, entry uid://cu438d6ipbh1t. Preserve production worktree and original U1A worktree unchanged. Close production Godot before opening legacy. No checkout update or setup rerun if the worktree exists and verifies correctly; if missing or unexpected state, stop/report.

Read-only pre/post check (same original PowerShell session): Test-HistoricalWorktree -Dir $Legacy -Blob $LegacyBlob. If session lost, use independent verification: git -C <legacy path> rev-parse HEAD; git -C <legacy path> hash-object --path=project.godot project.godot; git -C <legacy path> diff --name-only (only project.godot); git -C <legacy path> diff --cached --name-only (empty); git -C <legacy path> diff -- project.godot (only run/main_scene changes from res://scenes/core/main_gameplay_u1a.tscn to uid://cu438d6ipbh1t); git -C <legacy path> status --short (review generated untracked files separately). Stop on unexpected tracked/staged changes or mismatch. Do not restore, stage, delete or push anything during testing. Godot 4.6.2 Stable Forward+/Jolt, F6 only in immutable manifest order:

| Order | Scene | Expected sections |
|---:|---|---:|
| 1 | res://tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn | 16 |
| 2 | res://tests/main_construction_foundation_c5b_i1_test.tscn | 14 |
| 3 | res://tests/main_ordinary_construction_planning_c5b_i2a_test.tscn | 15 |
| 4 | res://tests/main_ordinary_construction_production_readiness_c5b_i2c_c0_test.tscn | 16 |

Capture actual pass output and any errors; stop on unexpected failure. Close Godot and repeat verification after tests. If all four pass and configuration confirmed, combined fresh historical regression reaches 116/116 /1536/1536. Combined with separately accepted U1A 4/28, coverage of distinct inventory 120/1564. Then review resource serialization and local hygiene across three worktrees before controlled cleanup and separate final U1A acceptance. Do not claim all warnings resolved or independent local tests. No U1B, PR, merge or Main/prior branch changes.
