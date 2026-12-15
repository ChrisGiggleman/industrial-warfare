# C4–C5 — manifest-driven Godot regression runner feasibility and validation proposal

Status: proposed, no implementation or execution approved. Goal: reduce repetitive F6 work while retaining evidence quality and genuine F5 manual gameplay tests. Do not replace the existing accepted records or modify tests to fit the runner.

## Immutable input matrix

| Configuration | Approved manifest | Suites/sections | Source |
|---|---|---:|---|
| U1A | tools/industrial_warfare_u1a_isolated_accepted.csv | 4/28 | 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a |
| Production | tools/industrial_warfare_u1a_historical_production_approved.csv | 112/1475 | 4cc18872918f04863f3c951eabb0c46116330fe2 project.godot |
| Legacy | tools/industrial_warfare_u1a_historical_legacy_approved.csv | 4/61 | 995bdcaf4116bee654819d50f691da6075de4289 project.godot |

All run against accepted runtime 942b0cd65273fb808be6f2d2ac0fc0c286c44a9a, tree 27de519f2b24c49df39b3e03bb4638d3b93b38fd. Config blobs respectively 38fe5557a3fe88f7c60bb2343386b3509bf057a3, 8cddcd7737b7c7a1240ec6104892ec01c561f700, 448ebf3578229d3d030289f825157060b0128681. Verify manifest blobs 051b5a2272701ae2aa280bef8deac82971c3d17f, e6d902fb0ee592cd04ff20ea2c56ff2e05cf1cdc, b0be550a111248dcaf1543c577bd0aae63d64d0c. Parse actual CSV schemas, preserve approved order and distinct scenes, require totals 120/1564. No manifest rewrite. Historic configs remain in source checkpoints/backups; never reuse restored verification worktrees for test automation.

## Feasibility pilot (separate approval)

Discover actual Godot executable/version locally; inspect existing scene/test scripts, completion markers, assertion behavior, exit paths, scene loading and dependencies (rendering, physics, input, timers, user:// state, restart pairs). Determine reliable launch flags from installed --help and official documentation. Use disposable dedicated test workspace(s) with verified source and configs, no tracked edits except separately authorized temporary config in those workspaces; no automatic cleanup/deletion. Isolate user data/import artifacts; prevent concurrent editor interference. Start with rendered CLI launches equivalent to F6; headless optional only after demonstrated parity. No forced timeout or artificial success marker treated as pass. No assumption that all suites self-terminate.

Pilot representative accepted tests from all three configs including simple logic, U1A integrated input/physics, actual factory throughput and legacy configuration-dependent suite; select exact paths after source inspection and approve pilot matrix. Inspect stateful suites and preserve writer/reader dependencies where applicable. Define per-suite expected labels and explicit completion evidence before running. Establish timeout and process termination rules scoped to launched child only; record timeouts as not passed. Demonstrate intentional failure detection using synthetic log fixtures or separately isolated disposable harness, not edits to accepted tests.

## Runner design

Propose external PowerShell runner, explicit engine path, workspace, immutable manifest, config and runtime checks, dry-run listing, deterministic sequential order, per-suite stdout/stderr and engine logs, timestamps/duration, exit code, section labels/counts, completion marker, timeout and error/warning classification, unique evidence directory outside repo, machine-readable CSV/JSON and human summary. No pass from exit code alone, no retries masking failure, no silent skipped suites, no manual evidence invented. Unknown log format or missing expected sections -> indeterminate/fail. Require pre/post tracked/staged/metadata inventory and config checks. Handle encoding, quoting and Windows paths. Keep cost controls; no external API needed for runner itself.

## Validation gates

1. Read-only source audit and exact pilot proposal.
2. Approve isolated workspace and runner implementation, then static review plus parser/timeout/failure-detection fixtures.
3. Approve representative pilot; compare actual labeled outcomes against accepted manual F6 evidence. Repeat targeted runs to check stability; document GUI/headless differences and limitations.
4. Approve expanded full matrix only after pilot parity. Report fresh results separately, production 112/1475, legacy 4/61, isolated 4/28. Preserve accepted inventory 120/1564. No automatic formal acceptance.
5. Genuine F5 manual gameplay remains required; no automation substitution. Approve runner adoption separately. No U1B, Main integration, PR or merge.

Open questions: exact installed CLI behavior, suite completion markers, stateful dependencies, reliable log parsing and renderer parity. No tool execution or empirical parity claimed; no code written.
