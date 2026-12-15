# U1A historical two-configuration regression — COMPLETE (2026-12-14)

Developer explicitly reports all four legacy-entry F6 scenes passed locally in Godot against 61/61 manifest-expected sections at accepted runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, legacy configuration and pre/post-worktree verification confirmed, outstanding scenes None, notes None. Accept developer-local results with historical legacy project.godot normalized blob 448ebf3578229d3d030289f825157060b0128681, entry uid://cu438d6ipbh1t. Production completion recorded at eddf9afb4df81557cb2632565469518498d54492: 112/112 suites /1475/1475 sections, historical production configuration blob 8cddcd7737b7c7a1240ec6104892ec01c561f700.

| Legacy scene | Expected sections | Reported result |
|---|---:|---|
| res://tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn | 16 | PASS |
| res://tests/main_construction_foundation_c5b_i1_test.tscn | 14 | PASS |
| res://tests/main_ordinary_construction_planning_c5b_i2a_test.tscn | 15 | PASS |
| res://tests/main_ordinary_construction_production_readiness_c5b_i2c_c0_test.tscn | 16 | PASS |

Fresh historical regression formally complete: production 112/112 /1475/1475, legacy 4/4 /61/61, combined 116/116 /1536/1536. Distinct accepted inventory unchanged 120/1564, including separately accepted U1A isolated 4/28; genuine F5 6/6 separately accepted. Counts are manifest-expected sections, not independently counted assertions. No independent local engine execution, filesystem inspection, full logs or exhaustive debugger audit claimed. Approved production manifest e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc, legacy b0be550a111248dcaf1543c577bd0aae63d64d0c, isolated 051b5a2272701ae2aa280bef8deac82971c3d17f unchanged. Main and previous feature branch verified at 4cc18872918f04863f3c951eabb0c46116330fe2. Final U1A acceptance remains pending resource serialization audit, controlled local cleanup and explicit approval.

## Next gate: read-only local inventory and resource serialization review

Close all Godot editors/running games in these worktrees. Inspect all three independently; do not fetch, switch, restore, stage, clean, delete, commit or remove worktrees. Each must have HEAD 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a. Expected tracked baseline:
- E:\GameDev\industrial-warfare-u1a-verify: project.godot blob 38fe5557a3fe88f7c60bb2343386b3509bf057a3, no tracked/staged modifications.
- E:\GameDev\industrial-warfare-u1a-historical-production: working project.godot blob 8cddcd7737b7c7a1240ec6104892ec01c561f700, only expected main_scene override to res://scenes/core/main_gameplay_c5b_i2c_c.tscn.
- E:\GameDev\industrial-warfare-u1a-historical-legacy: working project.godot blob 448ebf3578229d3d030289f825157060b0128681, only expected main_scene override to uid://cu438d6ipbh1t.

Record git worktree list --porcelain, rev-parse HEAD and HEAD^{tree}, symbolic-ref -q HEAD (detached expected in historical worktrees), hash-object --path=project.godot project.godot, status --porcelain=v1 --untracked-files=all, diff --name-status, diff --cached --name-status, diff --no-ext-diff --no-textconv --binary, diff --cached --no-ext-diff --no-textconv --binary. Save evidence outside repositories. Distinguish expected temporary configs, tracked resource serialization, other tracked edits, staged edits and untracked files. Do not infer serialization-only changes without reviewing actual diffs and accepted source. Missing worktree, wrong HEAD, blob mismatch, extra edits or failed command require review; do not overwrite. Review any generated .uid or import metadata, do not blanket remove. Ignored .godot cache need not be deleted.

After evidence review, propose controlled cleanup separately: back up any unexpected tracked/untracked artifacts outside worktrees, identify exact approved restoration targets, restore only reviewed paths, reverify runtime/tree, exact accepted configuration and clean tracked/staged state in original U1A; restore temporary historical configuration overrides to each worktree's HEAD only after approval, retain both historical worktrees unless separately authorized. No destructive cleanup, git clean/reset --hard, worktree removal, change to protected refs, U1B, PR or merge. Formal final U1A acceptance separate after documented cleanup confirmation.
