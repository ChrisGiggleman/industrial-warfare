# Main integration readiness review — proposal only (2026-12-11)

## Decision requested later, not authorized
I2C technical acceptance supports preparing integration of the accepted feature branch into protected Main, but no integration, PR or merge is authorized by this review. Local cleanup confirmation is complete per developer; explicit developer approval of the exact candidate and integration method remains required. Do not modify original scenes/core/main.tscn. No further full regression unless new substantive discrepancies are discovered.

## Verified source baseline
Protected Main 7763828e076ec2663fa614fc7d927eff567723d3; feature branch feature/e3d5c6f-stage-a-role-contracts pre-closeout HEAD 5521cb1c2b6852a2c7be86c8fbf30719317dbc82; accepted gameplay runtime 8217058c58efd89244875dfa7b1b26c1757770bc. GitHub comparison before this documentation commit: feature 641 commits ahead, zero behind; Main is ancestor. Complete recursive tree comparison: 244 differing paths, 220 added, 24 modified, zero deleted (77 docs, 1 project.godot, 45 scripts, 9 scenes, 86 test files, 26 tools). This is the entire branch delta, not just I2C. This closeout commit adds two documentation files and updates five existing docs; no runtime/test/manifest changes. Original scenes/core/main.tscn blob 194741e71d3356f51948255f184f3fd7295bdeaa matches Main, runtime, pre-closeout HEAD. Production entry scene scenes/core/main_gameplay_c5b_i2c_c.tscn blob bf5d284c196d7b06f036f0903e4fbf17e5a314e1. Main project.godot blob 448ebf3578229d3d030289f825157060b0128681, legacy uid entry; accepted feature production blob 8cddcd7737b7c7a1240ec6104892ec01c561f700, res://scenes/core/main_gameplay_c5b_i2c_c.tscn. Switching entry through the already accepted feature project.godot, rather than editing the original main.tscn, is the proposed integration outcome. No new entry change is proposed.

## Readiness and risks
- Developer-local fresh production 112/1475 and legacy 4/61, combined accepted 116/1536. Targeted 42/520, manual F5 12/12 preserved; static resource audit approved with cache/timing limitations.
- Scope is broad: review entire Main-to-feature tree delta and any non-I2C historical additions before authorizing integration. Do not conflate a passing I2C suite with independent review of every historical change. Confirm no secrets, generated metadata, temporary configs, or unrelated work in proposed tree. No independent engine execution by assistant.
- Local production worktree previously dirty due to audited serialization and generated metadata; legacy temporary config. Cleanup confirmation received: 10/10, production tracked/staged clean at a6657c5, legacy configuration restored and worktree safely retained. Do not stage local changes. Local original development checkout was reported at 134a3fa and may be stale; leave untouched until separate approved sync plan.
- Recheck remote Main and feature refs and ancestry immediately before any authorized integration. If either changes unexpectedly, stop for review. Respect branch protection and required checks; do not bypass protections.
- Proposed integration method: prefer a tree-identical fast-forward if repository policy permits and explicitly approved; otherwise use separately approved PR/merge method with candidate tree equality verification. No squash/cherry-pick or runtime edits assumed. No PR created. Review exact candidate commit after documentation closeout and confirm full diff and final tree equivalence.
- Post-integration verification proposal (requires separate approval): confirm Main points to approved candidate or exact same tree, project.godot production entry and original main.tscn hash, test/manifest hashes, and focused local F5 startup/ordinary construction smoke on clean Main-derived verification checkout. No automatic full regression; substantive differences trigger scoped review/retest and explicit decision. No results inferred.
- Rollback planning: retain pre-integration Main SHA and accepted feature SHA; if integration fails, stop and propose reviewed revert/recovery respecting branch protections, never force-reset shared Main without separate authorization.

## Approval gates
1. COMPLETE (developer-local): controlled restoration and safe retained legacy worktree confirmed.
2. Review exact closeout candidate and complete branch delta, integration method, required repository checks and rollback plan.
3. Obtain separate explicit developer approval before any Main integration, PR or merge.
4. Verify resulting tree and approved smoke checks before declaring Main integration complete.

No integration actions taken. This is readiness documentation, not merge approval.

## Superseding exact approval proposal (2026-12-11)
docs/DRONE_ROLE_SPECIALIZATION_E3D5C6F_STAGE_C5B_I2C_MAIN_INTEGRATION_APPROVAL_PROPOSAL.md records the final candidate, full scope, policy read limitations and proposed execution gates. This earlier readiness review remains historical where its counts or status differ.
